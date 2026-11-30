module

public import Mathlib.Analysis.Complex.Trigonometric
import Mathlib.Tactic.Linarith

/-! # Comparing outgoing and incident phases on a complex radial graph -/

public section

namespace InverseScattering

/-- On the complex radial graph, the outgoing exponential has phase
\(kr\), while the incident exponential has phase \(kzr\). This estimate
keeps the sign of the outgoing phase on either radius sheet and bounds a
linear angular prefactor by an exponential. -/
theorem norm_scattered_lt_incident_of_radial_phase_margin
    {a k B C : ℝ} {r z scattered : ℂ}
    (ha : 0 < a) (hr : a ≤ ‖r‖)
    (hScattered : ‖scattered‖ ≤
      (a / ‖r‖) * (1 + ‖z‖) * Real.exp (C + B * ‖z‖ - k * r.im))
    (hMargin : C + (B + 1) * ‖z‖ < k * ((1 - z) * r).im) :
    ‖scattered‖ < ‖Complex.exp ((k : ℂ) * (z * r) * Complex.I)‖ := by
  have hRPos : 0 < ‖r‖ := ha.trans_le hr
  have hPrefactor : (a / ‖r‖) * (1 + ‖z‖) ≤ Real.exp ‖z‖ := calc
    _ ≤ 1 * (1 + ‖z‖) :=
      mul_le_mul_of_nonneg_right ((div_le_iff₀ hRPos).mpr (by simpa using hr))
        (add_nonneg zero_le_one (norm_nonneg z))
    _ = 1 + ‖z‖ := one_mul _
    _ ≤ _ := by simpa only [add_comm] using Real.add_one_le_exp ‖z‖
  have hExp : ‖Complex.exp ((k : ℂ) * (z * r) * Complex.I)‖ =
      Real.exp (-k * (z * r).im) := by
    rw [Complex.norm_exp_mul_I, Complex.mul_im]
    simp only [Complex.ofReal_re, Complex.ofReal_im, zero_mul, add_zero, neg_mul]
  rw [hExp]
  calc
    ‖scattered‖ ≤ _ := hScattered
    _ ≤ Real.exp ‖z‖ * Real.exp (C + B * ‖z‖ - k * r.im) :=
      mul_le_mul_of_nonneg_right hPrefactor (Real.exp_pos _).le
    _ < Real.exp (-k * (z * r).im) := by
      rw [← Real.exp_add, Real.exp_lt_exp]
      rw [sub_mul, one_mul, Complex.sub_im] at hMargin
      linarith only [hMargin]

end InverseScattering
