module

public import InverseScattering.MirrorMeridianResonance
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Push

/-! # Scalar azimuthal cutoff at an exposed orthogonal annulus -/

@[expose] public section

namespace InverseScattering

/-- An admissible Fourier order lies strictly below this bound in squared
order, for either common sign of the defect and the angular coefficient. -/
theorem annularMode_sq_lt {β b A n m : ℝ} (hn : 0 ≤ n) (hs : 0 < β * b)
    (h : 12 * β * (n + 1) * (n + 3) = A + (1 / 4 - m ^ 2) * b) :
    m ^ 2 < A / b + 1 / 4 := by
  have hb : b ≠ 0 := fun hb => by simp [hb] at hs
  have hratio : 0 < β / b := by
    rcases mul_pos_iff.mp hs with hpos | hneg
    · exact div_pos hpos.1 hpos.2
    · exact div_pos_of_neg_of_neg hneg.1 hneg.2
  have hpos : 0 < 12 * (β / b) * (n + 1) * (n + 3) := by positivity
  have hid : 12 * (β / b) * (n + 1) * (n + 3) =
      A / b + 1 / 4 - m ^ 2 := by
    field_simp [hb]
    nlinarith only [h]
  linarith

/-- The scaled angular coefficient of the quartic conformal chart is
positive on its geometric root. The scaling is by the fourth power of
the circle radius. -/
theorem annularMode_quartic_scaled_coefficient {R : ℝ}
    (hR : 2 * R ^ 3 - 2 * R - 1 = 0) :
    6 * (1 + 2 * R - R ^ 2) * R ^ 2 - 6 * (2 * R ^ 2 - 1) * R + 3 / 2 =
      3 * R + 3 / 2 := by
  nlinarith only [congrArg (fun x : ℝ => R * x) hR]

/-- For two normalized circles whose physical radii are in ratio two, the
resonances have incompatible integer constant terms. The integer arguments
can in particular be the degree factors and squared Fourier orders. -/
theorem annularMode_double_scale_exclusion {C : ℝ} (hC : ∀ q : ℚ, C ≠ (q : ℝ))
    (N₁ N₂ j₁ j₂ : ℤ)
    (h : C * (N₂ : ℝ) + j₂ - 1 / 4 = 4 * (C * (N₁ : ℝ) + j₁ - 1 / 4)) :
    False := by
  let a : ℤ := 4 * (N₂ - 4 * N₁)
  let b : ℤ := 4 * (4 * j₁ - j₂) - 3
  have hab : C * (a : ℝ) = (b : ℝ) := by
    dsimp [a, b]
    push_cast
    nlinarith only [h]
  have hb : b ≠ 0 := by dsimp [b]; omega
  have ha : a ≠ 0 := by
    intro ha
    rw [ha, Int.cast_zero, mul_zero] at hab
    exact hb (by exact_mod_cast hab.symm)
  apply hC ((b : ℚ) / (a : ℚ))
  push_cast
  exact (eq_div_iff (by exact_mod_cast ha)).2 hab

end InverseScattering
