module

public import Mathlib.Analysis.SpecialFunctions.Trigonometric.ArctanDeriv
public import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Analysis.Real.Pi.Bounds
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.FunProp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # The first degree-one Dirichlet frequency of a concentric annulus -/

public section

open MeasureTheory Set

set_option autoImplicit false

namespace InverseScattering

/-- The reduced degree-one radial phase, with its constant phase removed. -/
@[expose] noncomputable def annularDipolePhase (x : ℝ) : ℝ := x - Real.arctan x

theorem hasDerivAt_annularDipolePhase (x : ℝ) :
    HasDerivAt annularDipolePhase (x ^ 2 / (1 + x ^ 2)) x := by
  have h := (hasDerivAt_id x).sub (Real.hasDerivAt_arctan x)
  have hrate : 1 - 1 / (1 + x ^ 2) = x ^ 2 / (1 + x ^ 2) := by
    field_simp [show 1 + x ^ 2 ≠ 0 by positivity]
    ring
  exact hrate ▸ h

private theorem continuous_dipolePhaseRate : Continuous (fun x : ℝ ↦ x ^ 2 / (1 + x ^ 2)) :=
  (continuous_id.pow 2).div (by fun_prop) (fun x ↦ by positivity)

private theorem dipolePhaseRate_mono {x y : ℝ} (hx : 0 ≤ x) (hxy : x ≤ y) :
    x ^ 2 / (1 + x ^ 2) ≤ y ^ 2 / (1 + y ^ 2) := by
  apply (div_le_div_iff₀ (by positivity) (by positivity)).2
  nlinarith [pow_le_pow_left₀ hx hxy 2]

/-- The phase difference has at most one positive root at any given radial level
for every inner-to-outer ratio in \([0,1)\). -/
theorem strictMonoOn_annularDipolePhaseDiff {t : ℝ} (ht₀ : 0 ≤ t) (ht₁ : t < 1) :
    StrictMonoOn (fun x ↦ annularDipolePhase x - annularDipolePhase (t * x)) (Ici 0) := by
  have hcont : Continuous annularDipolePhase := continuous_id.sub Real.continuous_arctan
  refine strictMonoOn_of_deriv_pos (convex_Ici _) ?_ ?_
  · exact (hcont.sub (hcont.comp (continuous_const.mul continuous_id))).continuousOn
  · intro x hx
    have hx₀ : 0 < x := by simpa only [interior_Ici, mem_Ioi] using hx
    have hderiv := (hasDerivAt_annularDipolePhase x).sub
      ((hasDerivAt_annularDipolePhase (t * x)).comp x ((hasDerivAt_id x).const_mul t))
    have heq : (annularDipolePhase - annularDipolePhase ∘ fun z : ℝ ↦ t * z) =
        (fun z : ℝ ↦ annularDipolePhase z - annularDipolePhase (t * z)) := by
      funext z
      rfl
    rw [← heq, hderiv.deriv, mul_one]
    have htx : t * x ≤ x := by nlinarith [mul_nonneg (sub_nonneg.2 ht₁.le) hx₀.le]
    have hmono := dipolePhaseRate_mono (mul_nonneg ht₀ hx₀.le) htx
    have hrate : 0 < x ^ 2 / (1 + x ^ 2) := div_pos (pow_pos hx₀ _) (by positivity)
    exact sub_pos.2 ((mul_le_mul_of_nonneg_right hmono ht₀).trans_lt (by
      simpa using mul_lt_mul_of_pos_left ht₁ hrate))

theorem strictMonoOn_annularDipolePhase : StrictMonoOn annularDipolePhase (Ici 0) := by
  have hzero : annularDipolePhase 0 = 0 := by simp [annularDipolePhase]
  simpa only [zero_mul, hzero, sub_zero] using
    (strictMonoOn_annularDipolePhaseDiff (t := 0) (by norm_num) (by norm_num))

private theorem integral_dipolePhaseRate (y : ℝ) :
    (∫ x in (0 : ℝ)..y, x ^ 2 / (1 + x ^ 2)) = annularDipolePhase y := by
  have h := intervalIntegral.integral_eq_sub_of_hasDerivAt
    (fun x (_ : x ∈ uIcc (0 : ℝ) y) ↦ hasDerivAt_annularDipolePhase x)
    (continuous_dipolePhaseRate.intervalIntegrable 0 y)
  simpa [annularDipolePhase, Real.arctan_zero] using h

/-- A cubic lower bound for the size of the phase lost to a positive inner core. -/
theorem annularDipolePhase_cubic_le {y : ℝ} (hy : 0 ≤ y) :
    y ^ 3 / (3 * (1 + y ^ 2)) ≤ annularDipolePhase y := by
  have hc : Continuous (fun x : ℝ ↦ x ^ 2 / (1 + y ^ 2)) := (continuous_id.pow 2).div_const _
  calc
    _ = ∫ x in (0 : ℝ)..y, x ^ 2 / (1 + y ^ 2) := by
      have hpow : (∫ x in (0 : ℝ)..y, x ^ 2) = y ^ 3 / 3 := by
        rw [integral_pow]
        norm_num
      rw [intervalIntegral.integral_div, hpow, div_div]
    _ ≤ ∫ x in (0 : ℝ)..y, x ^ 2 / (1 + x ^ 2) := by
      refine intervalIntegral.integral_mono_on hy (hc.intervalIntegrable _ _)
        (continuous_dipolePhaseRate.intervalIntegrable _ _) ?_
      intro x hx
      exact div_le_div_of_nonneg_left (sq_nonneg x) (by positivity)
        (by linarith only [pow_le_pow_left₀ hx.1 hx.2 2])
    _ = _ := integral_dipolePhaseRate y

/-- A root with a positive core is separated from the no-core threshold by an explicit
quantity of order \(t^3\) as the inner-to-outer ratio \(t\) tends to zero. -/
theorem annularDipolePhase_root_cubic_gap {t α x : ℝ} (ht : 0 < t)
    (hα : 0 < α) (hx : 0 < x)
    (hball : annularDipolePhase α = Real.pi)
    (hann : annularDipolePhase x - annularDipolePhase (t * x) = Real.pi) :
    α + (t * α) ^ 3 / (3 * (1 + (t * α) ^ 2)) < x := by
  have htx : 0 < t * x := mul_pos ht hx
  have hF0 : annularDipolePhase 0 = 0 := by simp [annularDipolePhase]
  have hpositive : 0 < annularDipolePhase (t * x) := by
    rw [← hF0]
    exact strictMonoOn_annularDipolePhase (by simp) htx.le htx
  have hax : α < x := by
    by_contra! h
    have hle := strictMonoOn_annularDipolePhase.monotoneOn hx.le hα.le h
    linarith
  have hcompare := strictMonoOn_annularDipolePhase.monotoneOn
    (mul_nonneg ht.le hα.le) htx.le (mul_le_mul_of_nonneg_left hax.le ht.le)
  have hgap : annularDipolePhase x - annularDipolePhase α < x - α := by
    unfold annularDipolePhase
    linarith [Real.arctan_strictMono hax]
  have hcubic := annularDipolePhase_cubic_le (mul_nonneg ht.le hα.le)
  linarith

/-- A complementary elementary estimate, useful for evaluating the root condition. -/
theorem annularDipolePhase_le_cubic {y : ℝ} (hy : 0 ≤ y) :
    annularDipolePhase y ≤ y ^ 3 / 3 := by
  rw [← integral_dipolePhaseRate]
  calc
    _ ≤ ∫ x in (0 : ℝ)..y, x ^ 2 := by
      refine intervalIntegral.integral_mono_on hy (continuous_dipolePhaseRate.intervalIntegrable _ _)
        ((continuous_id.pow 2).intervalIntegrable _ _) (fun x _ ↦ ?_)
      apply (div_le_iff₀ (by positivity)).2
      nlinarith [sq_nonneg (x ^ 2)]
    _ = _ := by rw [integral_pow]; norm_num

/-- For core-to-outer ratio \(1/3\), the degree-one root lies above \(26/5\). -/
theorem annularDipolePhase_one_third_at_twenty_six_fifths :
    annularDipolePhase (26 / 5) - annularDipolePhase ((1 / 3) * (26 / 5)) < Real.pi := by
  have hangle : Real.arctan (26 / 5) - Real.arctan (26 / 15) = Real.arctan (260 / 751) := by
    have h := Real.arctan_add (x := (26 : ℝ) / 5) (y := -(26 / 15)) (by norm_num)
    rw [Real.arctan_neg, ← sub_eq_add_neg] at h
    convert h using 2
    norm_num
  have hsmall := annularDipolePhase_le_cubic (by norm_num : (0 : ℝ) ≤ 260 / 751)
  unfold annularDipolePhase at hsmall ⊢
  rw [show (1 / 3 : ℝ) * (26 / 5) = 26 / 15 by norm_num]
  have hpi : (157 : ℝ) / 50 < Real.pi := by
    linarith [Real.pi_gt_d2]
  linarith

end InverseScattering
