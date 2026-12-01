module

public import Mathlib.Algebra.Polynomial.Roots
public import Mathlib.Analysis.Real.Sqrt
public import Mathlib.MeasureTheory.Integral.Bochner.Set
public import Mathlib.MeasureTheory.Function.LocallyIntegrable
public import Mathlib.Order.Interval.Set.Infinite
public import Mathlib.Topology.Algebra.Polynomial
public import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Strict Hausdorff moments of the transverse-power measure -/

public noncomputable section

open Filter MeasureTheory Set

set_option autoImplicit false

namespace InverseScattering

/-- Positive measure on every nonempty open subinterval of the unit interval. -/
def TransverseFullSupport (μ : Measure ℝ) : Prop :=
  ∀ a b : ℝ, 0 ≤ a → a < b → b ≤ 1 → 0 < μ (Ioo a b)

/-- A continuous nonnegative function with a positive interior value has
strictly positive integral on the unit interval. -/
theorem transverseIntegral_pos_of_interior {μ : Measure ℝ} [IsFiniteMeasureOnCompacts μ]
    (hμ : TransverseFullSupport μ) {f : ℝ → ℝ} (hf : Continuous f)
    (h₀ : ∀ x ∈ Icc (0 : ℝ) 1, 0 ≤ f x)
    (h₁ : ∃ x ∈ Ioo (0 : ℝ) 1, 0 < f x) :
    0 < ∫ x in Icc (0 : ℝ) 1, f x ∂μ := by
  let I := Icc (0 : ℝ) 1
  have hint : Integrable f (μ.restrict I) := hf.integrableOn_Icc
  have haen : ∀ᵐ x ∂(μ.restrict I), 0 ≤ f x :=
    (ae_restrict_mem measurableSet_Icc).mono h₀
  apply (integral_pos_iff_support_of_nonneg_ae haen hint).2
  obtain ⟨x, hx, hfx⟩ := h₁
  have hOpen : IsOpen (Ioo (0 : ℝ) 1 ∩ {x | 0 < f x}) :=
    isOpen_Ioo.inter (isOpen_lt continuous_const hf)
  obtain ⟨a,b,hab,hsub⟩ := hOpen.exists_Ioo_subset ⟨x,hx,hfx⟩
  have hinterval : Ioo a b ⊆ Ioo (0 : ℝ) 1 := fun y hy => (hsub hy).1
  have ⟨ha,hb⟩ := (Ioo_subset_Ioo_iff hab).1 hinterval
  have hinI : Ioo a b ⊆ I := hinterval.trans Ioo_subset_Icc_self
  have hpos : 0 < (μ.restrict I) (Ioo a b) := by
    rw [Measure.restrict_apply measurableSet_Ioo, inter_eq_left.mpr hinI]
    exact hμ a b ha hab hb
  exact hpos.trans_le (measure_mono fun y hy => (hsub hy).2.ne')

/-- Positive weighted (L^2) norm for every nonzero polynomial. Powers
of either endpoint factor preserve strict positivity. -/
theorem transversePolynomial_sq_integral_pos {μ : Measure ℝ} [IsFiniteMeasureOnCompacts μ]
    (hμ : TransverseFullSupport μ) (m j : ℕ) {P : Polynomial ℝ} (hP : P ≠ 0) :
    0 < ∫ x in Icc (0 : ℝ) 1, x ^ m * (1 - x) ^ j * (P.eval x) ^ 2 ∂μ := by
  have hcont : Continuous (fun x : ℝ => x ^ m * (1 - x) ^ j * (P.eval x) ^ 2) :=
    ((continuous_id.pow m).mul ((continuous_const.sub continuous_id).pow j)).mul
      (P.continuous.pow 2)
  apply transverseIntegral_pos_of_interior hμ hcont
  · intro x hx
    exact mul_nonneg
      (mul_nonneg (pow_nonneg hx.1 _) (pow_nonneg (sub_nonneg.mpr hx.2) _)) (sq_nonneg _)
  · obtain ⟨x,hx,hxP⟩ :=
      (Ioo_infinite (a := (0 : ℝ)) (b := 1) zero_lt_one).exists_notMem_finite
        (Polynomial.finite_setOfPred_isRoot hP)
    exact ⟨x,hx,mul_pos
      (mul_pos (pow_pos hx.1 _) (pow_pos (sub_pos.mpr hx.2) _))
      (sq_pos_of_ne_zero hxP)⟩

/-- Mixed moments of the transverse-power variable, restricted to its
physical interval. -/
def transverseModeMoment (μ : Measure ℝ) (m j : ℕ) : ℝ :=
  ∫ x in Icc (0 : ℝ) 1, x ^ m * (1 - x) ^ j ∂μ

theorem transverseModeMoment_pos {μ : Measure ℝ} [IsFiniteMeasureOnCompacts μ]
    (hμ : TransverseFullSupport μ) (m j : ℕ) : 0 < transverseModeMoment μ m j := by
  simpa [transverseModeMoment] using
    transversePolynomial_sq_integral_pos hμ m j (P := 1) one_ne_zero

/-- Advancing the moment index is a strict decrease. The positive difference
is the next mixed moment with one more endpoint factor. -/
theorem transverseModeMoment_finiteDifference {μ : Measure ℝ} [IsFiniteMeasureOnCompacts μ]
    (m j : ℕ) :
    transverseModeMoment μ m j - transverseModeMoment μ (m + 1) j =
      transverseModeMoment μ m (j + 1) := by
  have hint (a b : ℕ) :
      IntegrableOn (fun x : ℝ => x ^ a * (1 - x) ^ b) (Icc (0 : ℝ) 1) μ :=
    ((continuous_id.pow a).mul ((continuous_const.sub continuous_id).pow b)).integrableOn_Icc
  unfold transverseModeMoment
  rw [← integral_sub (hint m j) (hint (m + 1) j)]
  apply integral_congr_ae
  exact Eventually.of_forall fun x => by simp only [pow_succ]; ring

theorem transverseModeMoment_succ_lt {μ : Measure ℝ} [IsFiniteMeasureOnCompacts μ]
    (hμ : TransverseFullSupport μ) (m j : ℕ) :
    transverseModeMoment μ (m + 1) j < transverseModeMoment μ m j := by
  apply sub_pos.mp
  rw [transverseModeMoment_finiteDifference]
  exact transverseModeMoment_pos hμ m (j + 1)

/-- The adjacent principal Hankel determinant is strictly positive, even
after arbitrary weighting by the two endpoint factors. -/
theorem transverseModeMoment_strict_hankel {μ : Measure ℝ} [IsFiniteMeasureOnCompacts μ]
    (hμ : TransverseFullSupport μ) (m j : ℕ) :
    transverseModeMoment μ (m + 1) j ^ 2 <
      transverseModeMoment μ m j * transverseModeMoment μ (m + 2) j := by
  let a := transverseModeMoment μ m j
  let b := transverseModeMoment μ (m + 1) j
  let c := transverseModeMoment μ (m + 2) j
  have ha : 0 < a := transverseModeMoment_pos hμ m j
  let P : Polynomial ℝ := Polynomial.C b - Polynomial.C a * Polynomial.X
  have hp : P ≠ 0 := by
    intro h
    have hc := congrArg (fun p : Polynomial ℝ => p.coeff 1) h
    simp [P, Polynomial.coeff_mul_X] at hc
    exact ha.ne' hc
  have hpos := transversePolynomial_sq_integral_pos hμ m j hp
  let I := Icc (0 : ℝ) 1
  have hint (n : ℕ) : Integrable (fun x : ℝ => x ^ n * (1 - x) ^ j) (μ.restrict I) :=
    ((continuous_id.pow n).mul ((continuous_const.sub continuous_id).pow j)).integrableOn_Icc
  have heval (x : ℝ) : x ^ m * (1 - x) ^ j * (P.eval x) ^ 2 =
      b ^ 2 * (x ^ m * (1 - x) ^ j) -
        (2 * a * b) * (x ^ (m + 1) * (1 - x) ^ j) +
        a ^ 2 * (x ^ (m + 2) * (1 - x) ^ j) := by
    simp only [P, Polynomial.eval_sub, Polynomial.eval_mul, Polynomial.eval_C, Polynomial.eval_X,
      pow_succ]
    ring
  simp_rw [heval] at hpos
  let F₀ (x : ℝ) := b ^ 2 * (x ^ m * (1 - x) ^ j)
  let F₁ (x : ℝ) := (2 * a * b) * (x ^ (m + 1) * (1 - x) ^ j)
  let F₂ (x : ℝ) := a ^ 2 * (x ^ (m + 2) * (1 - x) ^ j)
  have hF₀ : Integrable F₀ (μ.restrict I) := (hint m).const_mul _
  have hF₁ : Integrable F₁ (μ.restrict I) := (hint (m + 1)).const_mul _
  have hF₂ : Integrable F₂ (μ.restrict I) := (hint (m + 2)).const_mul _
  change 0 < ∫ x, ((F₀ - F₁) + F₂) x ∂(μ.restrict I) at hpos
  rw [integral_add' (hF₀.sub hF₁) hF₂, integral_sub' hF₀ hF₁] at hpos
  dsimp only [F₀, F₁, F₂] at hpos
  simp only [integral_const_mul] at hpos
  change 0 < b ^ 2 * a - (2 * a * b) * b + a ^ 2 * c at hpos
  have hprod : 0 < a * (a * c - b ^ 2) := by linarith only [hpos]
  exact sub_pos.mp ((mul_pos_iff_of_pos_left ha).mp hprod)

/-- Pushing angular power forward by the physical transverse variable
\(1-x^2\) preserves full support on the interval. In fact the positive
hemisphere alone suffices. -/
theorem transverseFullSupport_map_one_sub_sq {μ : Measure ℝ}
    (hμ : TransverseFullSupport μ) :
    TransverseFullSupport (Measure.map (fun x : ℝ => 1 - x ^ 2) μ) := by
  intro a b ha hab hb
  have hμfun : Measurable (fun x : ℝ => 1 - x ^ 2) :=
    (continuous_const.sub (continuous_id.pow 2)).measurable
  rw [Measure.map_apply hμfun measurableSet_Ioo]
  have hb' : 0 ≤ 1 - b := sub_nonneg.mpr hb
  have ha' : 0 ≤ 1 - a := sub_nonneg.mpr (hab.le.trans hb)
  have hsq₁ := Real.sq_sqrt hb'
  have hsq₂ := Real.sq_sqrt ha'
  have hs₁ : Real.sqrt (1 - b) < Real.sqrt (1 - a) :=
    Real.sqrt_lt_sqrt hb' (sub_lt_sub_left hab 1)
  have hs₂ : Real.sqrt (1 - a) ≤ 1 := Real.sqrt_le_one.mpr (by linarith)
  have hsub : Ioo (Real.sqrt (1 - b)) (Real.sqrt (1 - a)) ⊆
      (fun x : ℝ => 1 - x ^ 2) ⁻¹' Ioo a b := by
    intro x hx
    have hx₀ := (Real.sqrt_nonneg (1 - b)).trans hx.1.le
    have hl := (sq_lt_sq₀ (Real.sqrt_nonneg (1 - b)) hx₀).mpr hx.1
    have hr := (sq_lt_sq₀ hx₀ (Real.sqrt_nonneg (1 - a))).mpr hx.2
    change a < 1 - x ^ 2 ∧ 1 - x ^ 2 < b
    constructor <;> linarith
  exact (hμ _ _ (Real.sqrt_nonneg _) hs₁ hs₂).trans_le (measure_mono hsub)

end InverseScattering
