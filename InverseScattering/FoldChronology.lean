module

public import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Tactic.Linarith

/-! # Slope required between a maximum of the abscissa and a later ordinate contact -/

public noncomputable section

open Set

set_option autoImplicit false

namespace InverseScattering

/-- At a later ordinate contact the mean fall in the radius exceeds the bound obtained
by moving that contact to the largest possible height, namely its ordinate. -/
theorem meridian_mean_fall_after_maximum {a b B H : ℝ}
    (hB : 0 < B) (hBH : B < H) (hHa : H < a) (hab : a < b) :
    b / a < (b + B) / (a - B) ∧
      (b + B) / (a - B) < (b + B + H - a) / (H - B) := by
  have hBa := hBH.trans hHa
  have ha := hB.trans hBa
  constructor
  · apply (div_lt_div_iff₀ ha (sub_pos.mpr hBa)).2
    nlinarith only [mul_pos (add_pos ha (ha.trans hab)) hB]
  · apply (div_lt_div_iff₀ (sub_pos.mpr hBa) (sub_pos.mpr hBH)).2
    have hwidth : 0 < b - a + 2 * B := by linarith
    nlinarith only [mul_pos (sub_pos.mpr hHa) hwidth]

/-- A wall reaching maximum abscissa b at B and later ordinate a at H contains
an actual point at which its radius descends faster than both geometric bounds. -/
theorem meridian_deriv_after_maximum {F : ℝ → ℝ} {a b B H : ℝ}
    (hB : 0 < B) (hBH : B < H) (hab : a < b)
    (hpos : 0 < F H) (hmax : F B - B = b) (hhit : F H + H = a)
    (hc : ContinuousOn F (Icc B H)) (hd : DifferentiableOn ℝ F (Ioo B H)) :
    ∃ ξ ∈ Ioo B H, -deriv F ξ = (b + B + H - a) / (H - B) ∧
      (b + B) / (a - B) < -deriv F ξ ∧ b / a < (b + B) / (a - B) := by
  have hHa : H < a := by linarith
  obtain ⟨ξ, hξ, hder⟩ := exists_deriv_eq_slope F hBH hc hd
  obtain ⟨hweak, hstrong⟩ := meridian_mean_fall_after_maximum hB hBH hHa hab
  have heq : -deriv F ξ = (b + B + H - a) / (H - B) := by
    rw [hder, ← neg_div]
    congr 1
    linarith
  exact ⟨ξ, hξ, heq, heq ▸ hstrong, hweak⟩

/-- An a priori lower derivative bound restricts how late the required maximum can occur. -/
theorem meridian_maximum_height_of_deriv_bound {F : ℝ → ℝ} {a b B H M : ℝ}
    (hB : 0 < B) (hBH : B < H) (hab : a < b)
    (hpos : 0 < F H) (hmax : F B - B = b) (hhit : F H + H = a)
    (hc : ContinuousOn F (Icc B H)) (hd : DifferentiableOn ℝ F (Ioo B H))
    (hbound : ∀ ξ ∈ Ioo B H, -M ≤ deriv F ξ) :
    b + (M + 1) * B < M * a := by
  obtain ⟨ξ, hξ, _, hfall, _⟩ :=
    meridian_deriv_after_maximum hB hBH hab hpos hmax hhit hc hd
  have hBa : B < a := by linarith
  have hlim : (b + B) / (a - B) < M := lt_of_lt_of_le hfall (by linarith [hbound ξ hξ])
  nlinarith only [(div_lt_iff₀ (sub_pos.mpr hBa)).1 hlim]

end InverseScattering
