module

public import InverseScattering.FullAnnularThreshold
import Mathlib.Analysis.Real.Pi.Bounds
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.FunProp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # The degree-two radial phase and a rational annular cutoff -/

public section

open MeasureTheory Set

set_option autoImplicit false

namespace InverseScattering

/-- The derivative of the reduced degree-two phase. -/
@[expose] noncomputable def crossingAnnularPhaseRate (x : ℝ) : ℝ :=
  x ^ 4 / (x ^ 4 + 3 * x ^ 2 + 9)

/-- A branch of the reduced degree-two phase valid when \(x^2>3\). -/
@[expose] noncomputable def crossingAnnularPhasePrimitive (x : ℝ) : ℝ :=
  x + Real.arctan (3 * x / (x ^ 2 - 3))

private theorem continuous_crossingAnnularPhaseRate : Continuous crossingAnnularPhaseRate := by
  unfold crossingAnnularPhaseRate
  refine (continuous_id.pow 4).div (by fun_prop) (fun x ↦ ?_)
  positivity

theorem hasDerivAt_crossingAnnularPhasePrimitive {x : ℝ} (hx : 3 < x ^ 2) :
    HasDerivAt crossingAnnularPhasePrimitive (crossingAnnularPhaseRate x) x := by
  have hden : x ^ 2 - 3 ≠ 0 := (sub_pos.mpr hx).ne'
  have hquot := ((hasDerivAt_id x).const_mul 3).fun_div
    (((hasDerivAt_id x).pow 2).sub_const 3) hden
  have h := (hasDerivAt_id x).add hquot.arctan
  simp only [id_eq, Pi.pow_apply, Nat.reduceSub, Nat.cast_ofNat, pow_one, mul_one] at h
  have hfun :
      (id + (fun y : ℝ ↦ Real.arctan (3 * y / (y ^ 2 - 3)))) =
        crossingAnnularPhasePrimitive := by
    funext y
    rfl
  rw [hfun] at h
  convert h using 1
  unfold crossingAnnularPhaseRate
  have hden' : 1 + (3 * x / (x ^ 2 - 3)) ^ 2 ≠ 0 := by positivity
  field_simp [hden, hden', show x ^ 4 + 3 * x ^ 2 + 9 ≠ 0 by positivity]
  ring

/-- The definite phase can be evaluated by the displayed arctangent branch above radius two. -/
theorem integral_crossingAnnularPhaseRate_eq {a b : ℝ} (ha : 2 ≤ a) (hab : a ≤ b) :
    (∫ x in a..b, crossingAnnularPhaseRate x) =
      crossingAnnularPhasePrimitive b - crossingAnnularPhasePrimitive a := by
  refine intervalIntegral.integral_eq_sub_of_hasDerivAt (fun x hx ↦ ?_)
    (continuous_crossingAnnularPhaseRate.intervalIntegrable a b)
  rw [uIcc_of_le hab] at hx
  apply hasDerivAt_crossingAnnularPhasePrimitive
  have hx₂ := ha.trans hx.1
  nlinarith [sq_nonneg (x - 2)]

theorem crossingAnnularPhaseRate_monoOn : MonotoneOn crossingAnnularPhaseRate (Ici 0) := by
  intro x hx y _ hxy
  have hx₀ : 0 ≤ x := hx
  have h₂ := pow_le_pow_left₀ hx₀ hxy 2
  have h₄ := pow_le_pow_left₀ hx₀ hxy 4
  unfold crossingAnnularPhaseRate
  apply (div_le_div_iff₀ (by positivity) (by positivity)).2
  have hdiff : 0 ≤ 3 * x ^ 2 * y ^ 2 * (y ^ 2 - x ^ 2) + 9 * (y ^ 4 - x ^ 4) :=
    add_nonneg (mul_nonneg (by positivity) (sub_nonneg.mpr h₂))
      (mul_nonneg (by norm_num) (sub_nonneg.mpr h₄))
  nlinarith only [hdiff]

/-- For a fixed radius ratio strictly below one, the accumulated degree-two phase
is strictly increasing in the dimensionless outer frequency. -/
theorem strictMonoOn_crossingAnnularPhaseIntegral {t : ℝ} (ht₀ : 0 ≤ t) (ht₁ : t < 1) :
    StrictMonoOn (fun x ↦ ∫ y in t * x..x, crossingAnnularPhaseRate y) (Ici 0) := by
  let F := fun x : ℝ ↦ ∫ y in (0 : ℝ)..x, crossingAnnularPhaseRate y
  have hg := continuous_crossingAnnularPhaseRate
  have hF (x : ℝ) : HasDerivAt F (crossingAnnularPhaseRate x) x :=
    intervalIntegral.integral_hasDerivAt_right (hg.intervalIntegrable _ _)
      hg.aestronglyMeasurable.stronglyMeasurableAtFilter hg.continuousAt
  have hphase : (fun x ↦ ∫ y in t * x..x, crossingAnnularPhaseRate y) =
      (fun x ↦ F x - F (t * x)) := by
    funext x
    have h : (∫ y in (0 : ℝ)..t * x, crossingAnnularPhaseRate y) +
        (∫ y in t * x..x, crossingAnnularPhaseRate y) =
          ∫ y in (0 : ℝ)..x, crossingAnnularPhaseRate y :=
      intervalIntegral.integral_add_adjacent_intervals
        (hg.intervalIntegrable 0 (t * x)) (hg.intervalIntegrable (t * x) x)
    dsimp [F]
    linarith
  rw [hphase]
  have hcont : Continuous F := continuous_iff_continuousAt.mpr (fun x ↦ (hF x).continuousAt)
  refine strictMonoOn_of_deriv_pos (convex_Ici _) ?_ ?_
  · exact (hcont.sub (hcont.comp (continuous_const.mul continuous_id))).continuousOn
  · intro x hx
    have hx₀ : 0 < x := by simpa only [interior_Ici, mem_Ioi] using hx
    have hderiv := (hF x).sub
      ((hF (t * x)).comp x ((hasDerivAt_id x).const_mul t))
    have heq : (F - F ∘ fun z : ℝ ↦ t * z) = (fun z : ℝ ↦ F z - F (t * z)) := by
      funext z
      rfl
    rw [← heq, hderiv.deriv, mul_one]
    have htx : t * x ≤ x := by nlinarith [mul_nonneg (sub_nonneg.2 ht₁.le) hx₀.le]
    have hmono := crossingAnnularPhaseRate_monoOn (mul_nonneg ht₀ hx₀.le) hx₀.le htx
    have hrate : 0 < crossingAnnularPhaseRate x := by
      unfold crossingAnnularPhaseRate
      exact div_pos (pow_pos hx₀ _) (by positivity)
    exact sub_pos.2 ((mul_le_mul_of_nonneg_right hmono ht₀).trans_lt (by
      simpa using mul_lt_mul_of_pos_left ht₁ hrate))

/-- The degree-two phase has not yet reached its first Dirichlet root at \(kR=121/20\)
when the inner radius is \(R/3\). -/
theorem crossingAnnularPhase_one_third_at_one_hundred_twenty_one_twentieths :
    (∫ x in (121 : ℝ) / 60..(121 : ℝ) / 20, crossingAnnularPhaseRate x) < Real.pi := by
  rw [integral_crossingAnnularPhaseRate_eq (by norm_num) (by norm_num)]
  unfold crossingAnnularPhasePrimitive
  rw [show 3 * ((121 : ℝ) / 20) / (((121 : ℝ) / 20) ^ 2 - 3) = 7260 / 13441 by norm_num,
    show 3 * ((121 : ℝ) / 60) / (((121 : ℝ) / 60) ^ 2 - 3) = 21780 / 3841 by norm_num]
  have hangle :
      Real.arctan (21780 / 3841) - Real.arctan (7260 / 13441) =
        Real.arctan (264859320 / 209749681) := by
    have h := Real.arctan_add (x := (21780 : ℝ) / 3841)
      (y := -(7260 / 13441)) (by norm_num)
    rw [Real.arctan_neg, ← sub_eq_add_neg] at h
    convert h using 2
    norm_num
  have hlookup : Real.pi / 4 + Real.arctan (1 / 9) = Real.arctan (5 / 4) := by
    have h := Real.arctan_add (x := (1 : ℝ)) (y := (1 : ℝ) / 9) (by norm_num)
    rw [Real.arctan_one] at h
    convert h using 2
    norm_num
  have hmon : Real.arctan (5 / 4) < Real.arctan (264859320 / 209749681) :=
    Real.arctan_strictMono (by norm_num)
  have hsmall := annularDipolePhase_le_cubic (by norm_num : (0 : ℝ) ≤ 1 / 9)
  unfold annularDipolePhase at hsmall
  linarith [Real.pi_gt_d2]

/-- The certified cutoff controls the whole nonnegative interval below it. -/
theorem crossingAnnularPhase_one_third_below_pi {x : ℝ} (hx : 0 ≤ x) (hmax : x ≤ 121 / 20) :
    (∫ y in x / 3..x, crossingAnnularPhaseRate y) < Real.pi := by
  have hm := (strictMonoOn_crossingAnnularPhaseIntegral (t := 1 / 3)
    (by norm_num) (by norm_num)).monotoneOn hx (by norm_num : (0 : ℝ) ≤ 121 / 20) hmax
  change (∫ y in (1 / 3 : ℝ) * x..x, crossingAnnularPhaseRate y) ≤
    (∫ y in (1 / 3 : ℝ) * (121 / 20)..121 / 20, crossingAnnularPhaseRate y) at hm
  rw [show (1 / 3 : ℝ) * x = x / 3 by ring,
    show (1 / 3 : ℝ) * (121 / 20) = 121 / 60 by norm_num] at hm
  exact hm.trans_lt crossingAnnularPhase_one_third_at_one_hundred_twenty_one_twentieths

/-- The degree-one phase already exceeds its first root at \(kR=6\) at the same radius ratio. -/
theorem crossingAnnularDipole_one_third_at_six :
    Real.pi < annularDipolePhase 6 - annularDipolePhase 2 := by
  have hlo : Real.pi / 4 < Real.arctan 2 := by
    rw [← Real.arctan_one]
    exact Real.arctan_strictMono (by norm_num)
  unfold annularDipolePhase
  linarith [Real.arctan_lt_pi_div_two 6, Real.pi_lt_d2]

end InverseScattering
