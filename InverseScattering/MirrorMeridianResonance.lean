module

public import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Scalar resonance at a reflected orthogonal contact -/

@[expose] public section

namespace InverseScattering

/-- The difference of the two angular coefficients simplifies to the
nonzero-degree resonance factor. -/
theorem mirrorMeridian_resonance_factor {n : ℝ} (hn : 0 < n) :
    (1 / (4 * (n + 3)) - 1 / (12 * (n + 1))) / (2 * n) =
      1 / (12 * (n + 1) * (n + 3)) := by
  have h₀ : n ≠ 0 := hn.ne'
  have h₁ : n + 1 ≠ 0 := ne_of_gt (by linarith)
  have h₃ : n + 3 ≠ 0 := ne_of_gt (by linarith)
  field_simp
  ring

/-- A fixed nonzero conformal defect and potential coefficient determine
at most one positive leading degree. -/
theorem mirrorMeridian_resonance_degree_unique {β B n m : ℝ}
    (hn : 0 < n) (hm : 0 < m) (hβ : β ≠ 0)
    (hₙ : β = B / (12 * (n + 1) * (n + 3)))
    (hₘ : β = B / (12 * (m + 1) * (m + 3))) : n = m := by
  have hdₙ : 0 < 12 * (n + 1) * (n + 3) :=
    mul_pos (mul_pos (by norm_num) (by linarith)) (by linarith)
  have hdₘ : 0 < 12 * (m + 1) * (m + 3) :=
    mul_pos (mul_pos (by norm_num) (by linarith)) (by linarith)
  have hd : 12 * (n + 1) * (n + 3) = 12 * (m + 1) * (m + 3) :=
    mul_left_cancel₀ hβ ((eq_div_iff hdₙ.ne').mp hₙ |>.trans ((eq_div_iff hdₘ.ne').mp hₘ).symm)
  have hfactor : (n - m) * (n + m + 4) = 0 := by nlinarith only [hd]
  have hsum : n + m + 4 ≠ 0 := ne_of_gt (by linarith)
  exact sub_eq_zero.mp ((mul_eq_zero.mp hfactor).resolve_right hsum)

/-- The polar defect coefficient stays positive on the elementary
isolating interval of the orthogonal quartic. -/
theorem mirrorMeridian_quartic_defect_pos {R : ℝ} (h₁ : 1 ≤ R) (h₂ : R ≤ 2) :
    0 < 1 + 2 * R - R ^ 2 / 2 := by
  have hbound : 0 ≤ R * (2 - R) :=
    mul_nonneg (by linarith) (sub_nonneg.mpr h₂)
  nlinarith only [hbound, h₁]

/-- The real chart coefficients and the unnormalized fifth defect reduce
using only the cubic equation of the orthogonal rim. -/
theorem mirrorMeridian_quartic_fifth_coefficient {R : ℝ}
    (hR : 2 * R ^ 3 - 2 * R - 1 = 0) :
    let s := R ^ 2 - 1
    let a₂ := s + R ^ 2
    let a₃ := s * a₂ + R
    let a₄ := s * a₂ ^ 2 - 2 * R ^ 2 * a₃ + 2 * R * a₂ + 1 / 2
    16 * (-(s + 2 * R ^ 2) * a₄ + s * a₂ * a₃ + R * a₂ ^ 2 - R * a₃ + a₂) =
      -8 * R ^ 2 + 32 * R + 16 := by
  dsimp only
  have h₃ : R ^ 3 = R + 1 / 2 := by linarith
  have h₄ : R ^ 4 = R ^ 2 + R / 2 := by nlinarith only [congrArg (fun x => R * x) h₃]
  have a₂Sq : (R ^ 2 - 1 + R ^ 2) ^ 2 = 2 * R + 1 := by nlinarith only [h₄]
  have a₃Val : (R ^ 2 - 1) * (R ^ 2 - 1 + R ^ 2) + R = -R ^ 2 + 2 * R + 1 := by
    nlinarith only [h₄]
  rw [a₃Val, a₂Sq]
  ring_nf
  nlinarith only [h₃, h₄]

end InverseScattering
