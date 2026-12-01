module

public import Mathlib.Analysis.Complex.Norm
public import Mathlib.Analysis.Real.Pi.Bounds
public import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-! # Amplitude forced by the energies of two measured quadratures -/

public section

open Set MeasureTheory
set_option autoImplicit false

namespace InverseScattering

/-- If the two quadratures together exceed the power of a uniformly bounded
field, a set of positive measure exceeds the proposed amplitude. -/
theorem measure_pos_norm_gt_of_quadrature_energy
    {X : Type*} [MeasurableSpace X] {μ : Measure X} [IsFiniteMeasure μ]
    {u : X → ℂ} {b : ℝ}
    (hr : Integrable (fun x => (u x).re ^ 2) μ)
    (hi : Integrable (fun x => (u x).im ^ 2) μ)
    (henergy : μ.real univ * b ^ 2 <
      (∫ x, (u x).re ^ 2 ∂μ) + ∫ x, (u x).im ^ 2 ∂μ) :
    0 < μ {x | b < ‖u x‖} := by
  by_contra! hzero
  have hbound : ∀ᵐ x ∂μ, ‖u x‖ ≤ b := by
    apply ae_iff.mpr
    simpa only [not_le] using (nonpos_iff_eq_zero.mp hzero)
  have hsum := integral_mono_ae (hr.add hi) (integrable_const (b ^ 2) (μ := μ)) (by
    filter_upwards [hbound] with x hx
    change (u x).re ^ 2 + (u x).im ^ 2 ≤ b ^ 2
    nlinarith [Complex.sq_norm_sub_sq_re (u x),
      mul_self_le_mul_self (norm_nonneg (u x)) hx])
  simp only [Pi.add_apply] at hsum
  rw [integral_add hr hi, integral_const, smul_eq_mul] at hsum
  exact (not_lt_of_ge hsum) henergy

/-- Numeric consequence of the two physical Robin-defect bounds on the
weighted focal disk. Both integral lower bounds are inputs to this theorem. -/
theorem focalTrace_measure_pos_norm_gt_at_six
    {X : Type*} [MeasurableSpace X] {μ : Measure X} [IsFiniteMeasure μ]
    {u : X → ℂ} (hm : μ.real univ ≤ 2 * Real.pi * Real.sqrt 24)
    (hr : Integrable (fun x => (u x).re ^ 2) μ)
    (hi : Integrable (fun x => (u x).im ^ 2) μ)
    (hreal : 668 / 14 < ∫ x, (u x).re ^ 2 ∂μ)
    (himag : 668 / 14 < ∫ x, (u x).im ^ 2 ∂μ) :
    0 < μ {x | 44 / 25 < ‖u x‖} := by
  apply measure_pos_norm_gt_of_quadrature_energy hr hi
  have hs : Real.sqrt 24 ≤ 49 / 10 := by
    nlinarith [Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 24)]
  have hm' : μ.real univ ≤ 2 * 3.1416 * (49 / 10) := by
    exact hm.trans (mul_le_mul (by linarith [Real.pi_lt_d4]) hs
      (Real.sqrt_nonneg _) (by norm_num))
  nlinarith only [hm', hreal, himag]

end InverseScattering
