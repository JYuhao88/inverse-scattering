module

public import Mathlib.Algebra.Order.Round
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
public import Mathlib.Analysis.Complex.Exponential
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # A standing-wave bound outside periodic slabs -/

public section

set_option autoImplicit false

namespace InverseScattering

/-- The normalized sine stays quantitatively nonzero when its argument height
is separated from all nodal planes. The factor is uniform in the positive
frequency parameter `a`, which may include a direction cosine. -/
theorem le_abs_normalized_sin_of_periodic_separation {a t z : ℝ} (ha : 0 < a)
    (hsep : ∀ m : ℤ, t ≤ |z - (m : ℝ) * (Real.pi / a)|) :
    2 * t / Real.pi ≤ |Real.sin (a * z) / a| := by
  let x := (a * z) / Real.pi
  let m := round x
  let u := a * z - (m : ℝ) * Real.pi
  have hscale : a * (z - (m : ℝ) * (Real.pi / a)) = u := by
    dsimp only [u]
    field_simp
  have hround : |x - (m : ℝ)| ≤ 1 / 2 := abs_sub_round x
  have hu : u = Real.pi * (x - (m : ℝ)) := by
    dsimp only [u, x]
    field_simp
  have husmall : |u| ≤ Real.pi / 2 := by
    rw [hu, abs_mul, abs_of_pos Real.pi_pos]
    simpa only [div_eq_mul_inv, one_mul] using
      mul_le_mul_of_nonneg_left hround Real.pi_pos.le
  have hsep' : a * t ≤ |u| := by
    simpa only [← hscale, abs_mul, abs_of_pos ha] using
      mul_le_mul_of_nonneg_left (hsep m) ha.le
  have hperiod : |Real.sin u| = |Real.sin (a * z)| := by
    rw [show u = a * z - (m : ℝ) * Real.pi by rfl,
      Real.sin_sub_int_mul_pi, abs_mul, abs_zpow]
    simp
  rw [abs_div, abs_of_pos ha, le_div_iff₀ ha, ← hperiod]
  calc
    _ = (2 / Real.pi) * (a * t) := by ring
    _ ≤ (2 / Real.pi) * |u| := mul_le_mul_of_nonneg_left hsep' (by positivity)
    _ ≤ _ := Real.mul_abs_le_abs_sin husmall

/-- A scattered correction smaller than the first-lobe margin cannot cancel
an oblique normalized odd incident field outside the periodic slabs. -/
theorem odd_plane_incidence_add_ne_zero_of_periodic_separation {a t z phase : ℝ}
    {scattered : ℂ} (ha : 0 < a) (hscattered : ‖scattered‖ < 2 * t / Real.pi)
    (hsep : ∀ m : ℤ, t ≤ |z - (m : ℝ) * (Real.pi / a)|) :
    Complex.exp ((phase : ℂ) * Complex.I) * (Real.sin (a * z) / a : ℝ) + scattered ≠ 0 := by
  intro hzero
  have hcancel := eq_neg_of_add_eq_zero_left hzero
  have hnorm : ‖Complex.exp ((phase : ℂ) * Complex.I) * (Real.sin (a * z) / a : ℝ)‖ =
      |Real.sin (a * z) / a| := by
    rw [norm_mul, Complex.norm_exp_mul_I, Complex.ofReal_im, neg_zero, Real.exp_zero, one_mul,
      Complex.norm_real, Real.norm_eq_abs]
  have h := le_abs_normalized_sin_of_periodic_separation ha hsep
  rw [← hnorm, hcancel, norm_neg] at h
  exact (not_lt_of_ge h) hscattered

end InverseScattering
