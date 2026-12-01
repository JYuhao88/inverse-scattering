module

public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
public import Mathlib.MeasureTheory.Integral.Bochner.Basic
public import Mathlib.MeasureTheory.Measure.Typeclasses.Probability
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.FunProp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # A sharp directional second-moment bound for a zero Fourier sample -/

public section

set_option autoImplicit false

namespace InverseScattering

open Filter MeasureTheory Set

/-- The parabola supporting cosine at the two first zeros is a global
minorant. -/
theorem cosine_first_zero_parabola (t : ℝ) :
    Real.pi / 4 - t ^ 2 / Real.pi ≤ Real.cos t := by
  let F : ℝ → ℝ := fun x => Real.cos x + x ^ 2 / Real.pi
  have hd (x : ℝ) : HasDerivAt F (2 / Real.pi * x - Real.sin x) x := by
    dsimp only [F]
    convert (Real.hasDerivAt_cos x).add ((hasDerivAt_pow 2 x).div_const Real.pi) using 1
    simp only [Nat.cast_ofNat, Nat.reduceSub, pow_one]
    ring
  have hdiff : Differentiable ℝ F := fun x => (hd x).differentiableAt
  have hfirst : AntitoneOn F (Icc 0 (Real.pi / 2)) := by
    apply antitoneOn_of_deriv_nonpos (convex_Icc _ _) hdiff.continuous.continuousOn
      hdiff.differentiableOn
    intro x hx
    rw [(hd x).deriv]
    exact sub_nonpos.mpr (Real.mul_le_sin (interior_subset hx).1 (interior_subset hx).2)
  have hsecond : MonotoneOn F (Ici (Real.pi / 2)) := by
    apply monotoneOn_of_deriv_nonneg (convex_Ici _) hdiff.continuous.continuousOn
      hdiff.differentiableOn
    intro x hx
    rw [(hd x).deriv]
    apply sub_nonneg.mpr
    have hhalf := mul_le_mul_of_nonneg_left (interior_subset hx)
      (show 0 ≤ 2 / Real.pi by positivity)
    have hval : 2 / Real.pi * (Real.pi / 2) = 1 := by field_simp
    rw [hval] at hhalf
    exact (Real.sin_le_one x).trans hhalf
  have hmin : F (Real.pi / 2) ≤ F |t| := by
    by_cases ht : |t| ≤ Real.pi / 2
    · exact hfirst ⟨abs_nonneg t, ht⟩ ⟨Real.pi_div_two_pos.le, le_rfl⟩ ht
    · exact hsecond le_rfl (le_of_not_ge ht) (le_of_not_ge ht)
  have hzero : F (Real.pi / 2) = Real.pi / 4 := by
    dsimp only [F]
    rw [Real.cos_pi_div_two, zero_add]
    field_simp
    ring
  rw [hzero] at hmin
  dsimp only [F] at hmin
  rw [Real.cos_abs, sq_abs] at hmin
  linarith only [hmin]

/-- A probability average of cosine equal to zero forces the sharp
directional quadratic moment, centered at whichever origin was used in
the cosine sample. -/
theorem second_moment_ge_of_cosine_integral_zero {α : Type*} [MeasurableSpace α]
    {P : Measure α} [IsProbabilityMeasure P] {X : α → ℝ} {k : ℝ}
    (hk : 0 < k) (hX : AEStronglyMeasurable X P) (h2 : Integrable (fun x => X x ^ 2) P)
    (hcos : (∫ x, Real.cos (k * X x) ∂P) = 0) :
    Real.pi ^ 2 / (4 * k ^ 2) ≤ ∫ x, X x ^ 2 ∂P := by
  have hm : AEStronglyMeasurable (fun x => Real.cos (k * X x)) P :=
    Real.continuous_cos.comp_aestronglyMeasurable (continuous_const.mul continuous_id
      |>.comp_aestronglyMeasurable hX)
  have hc : Integrable (fun x => Real.cos (k * X x)) P := by
    apply (integrable_const (1 : ℝ)).mono' hm
    exact Eventually.of_forall fun x => by
      rw [Real.norm_eq_abs]
      exact Real.abs_cos_le_one _
  have hf : Integrable (fun x => (k ^ 2 / Real.pi) * X x ^ 2) P :=
    h2.const_mul _
  have hg := integral_mono_ae ((integrable_const (Real.pi / 4)).sub hf) hc
    (Eventually.of_forall fun x => by
      change Real.pi / 4 - (k ^ 2 / Real.pi) * X x ^ 2 ≤ Real.cos (k * X x)
      convert cosine_first_zero_parabola (k * X x) using 1
      ring)
  have hcalc : (∫ x, Real.pi / 4 - (k ^ 2 / Real.pi) * X x ^ 2 ∂P) =
      Real.pi / 4 - (k ^ 2 / Real.pi) * ∫ x, X x ^ 2 ∂P := by
    rw [integral_sub (integrable_const _) hf, integral_const_mul]
    simp
  change (∫ x, Real.pi / 4 - (k ^ 2 / Real.pi) * X x ^ 2 ∂P) ≤ _ at hg
  rw [hcalc, hcos] at hg
  apply (div_le_iff₀ (show 0 < 4 * k ^ 2 by positivity)).2
  have hmul := mul_le_mul_of_nonneg_left (sub_nonpos.mp hg) Real.pi_pos.le
  rw [show Real.pi * (k ^ 2 / Real.pi * ∫ x, X x ^ 2 ∂P) =
      k ^ 2 * ∫ x, X x ^ 2 ∂P by field_simp] at hmul
  linarith only [hmul, show Real.pi * (Real.pi / 4) = Real.pi ^ 2 / 4 by ring,
    show (∫ x, X x ^ 2 ∂P) * (4 * k ^ 2) = 4 * (k ^ 2 * ∫ x, X x ^ 2 ∂P) by ring]

end InverseScattering
