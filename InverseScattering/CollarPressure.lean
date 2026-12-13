module

public import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-! # Scale-free tests for the two real pressure components on a port -/

public section

set_option autoImplicit false

namespace InverseScattering

/-- Collinearity after two independent normalizations controls the limiting
determinant. There is no lower bound on the transmission factor. -/
theorem port_pressure_det_bound {p₁ p₂ r₁ r₂ x₁ x₂ y₁ y₂ M e f : ℝ}
    (h : x₁ * y₂ = x₂ * y₁)
    (hp₁ : |p₁ - x₁| ≤ e) (hp₂ : |p₂ - x₂| ≤ e)
    (hr₁ : |r₁ - y₁| ≤ f) (hr₂ : |r₂ - y₂| ≤ f)
    (hx₁ : |x₁| ≤ M) (hx₂ : |x₂| ≤ M)
    (hm₁ : |r₁| ≤ M) (hm₂ : |r₂| ≤ M) :
    |p₁ * r₂ - p₂ * r₁| ≤ 2 * M * (e + f) := by
  have prod {a b A B : ℝ} (ha : |a| ≤ A) (hb : |b| ≤ B) : |a * b| ≤ A * B := by
    rw [abs_mul]
    exact mul_le_mul ha hb (abs_nonneg _) (le_trans (abs_nonneg _) ha)
  have h₁ := abs_le.mp (prod hp₁ hm₂)
  have h₂ := abs_le.mp (prod hp₂ hm₁)
  have h₃ := abs_le.mp (prod hx₁ hr₂)
  have h₄ := abs_le.mp (prod hx₂ hr₁)
  apply abs_le.mpr
  constructor <;> linarith only [h, h₁.1, h₁.2, h₂.1, h₂.2, h₃.1, h₃.2, h₄.1, h₄.2]

/-- A first moment deficit for the near part forces mass in the far part.
The statement is homogeneous in the positive measure, even at zero mass. -/
theorem port_remote_mass_bound {b D T W L : ℝ}
    (hL : b * T ≤ L) (hsplit : L ≤ b / 2 * T + D * W) :
    b * T ≤ 2 * D * W := by
  linarith only [hL, hsplit]

/-- Combine the mass estimate with the integrated two-phase pressure comparison.
No upper bound on the larger singular value enters. -/
theorem port_weak_phase_cost {b D T W L p μ S t C w : ℝ}
    (hb : 0 ≤ b) (hD : 0 ≤ D) (hS : 0 ≤ S) (ht : 0 ≤ t) (hC : 0 ≤ C)
    (hL : b * T ≤ L) (hsplit : L ≤ b / 2 * T + D * W)
    (hflux : p * μ ≤ S * t * C * T) (hremote : W ≤ w) :
    b * (p * μ) ≤ S * t * C * (2 * D * w) := by
  have hT := port_remote_mass_bound hL hsplit
  calc
    _ ≤ b * (S * t * C * T) := mul_le_mul_of_nonneg_left hflux hb
    _ = S * t * C * (b * T) := by ring
    _ ≤ _ := mul_le_mul_of_nonneg_left
      (hT.trans (mul_le_mul_of_nonneg_left hremote (mul_nonneg (by norm_num) hD)))
      (mul_nonneg (mul_nonneg hS ht) hC)

end InverseScattering
