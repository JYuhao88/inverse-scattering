module

public import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.NormNum

/-! # A positive quadratic annihilating the axial pressure times the axial coordinate

The first three moments and the first spherical zero are analytic inputs.
The inequalities below use the entire interval 0 < u ≤ 1/16.
-/

public section
set_option autoImplicit false
namespace InverseScattering.DipolePressure

@[expose] def D (u : ℝ) := 1 + 3*u + 9*u^2
@[expose] def F (u : ℝ) := 1 + 6*u + 45*u^2 + 225*u^3
@[expose] def L (u : ℝ) := 1 + u - 3*u^2
@[expose] def N (u : ℝ) := 1 + u + 3*u^2
@[expose] def C (u : ℝ) := 1 + 21*u^2 + 135*u^3
@[expose] def T (u : ℝ) := 2*N u - L u * C u

/-- Apply this to both real coordinates of the first three complex moments. -/
theorem annihilate (u x a b m₂ m₃ : ℝ)
    (h₂ : D u * m₂ = N u * a + x * L u * b)
    (h₃ : F u * m₃ = C u * a + 2*x*b) :
    F u * L u * m₃ - 2*D u * m₂ + T u * a = 0 := by
  rw [mul_right_comm (F u) (L u), h₃, mul_assoc 2 (D u), h₂]
  unfold T
  ring

private theorem step {u v r : ℝ} (hu : 0 ≤ u) (hs : u ≤ 1 / 16)
    (h : r ≤ v) (hr : r ≤ 0) (a : ℝ) :
    a + r / 16 ≤ a + u*v := by
  nlinarith only [mul_le_mul_of_nonneg_left h hu, mul_le_mul_of_nonpos_right hs hr]

/-- The leading coefficient times the constant strictly exceeds the
square of the half-linear coefficient. -/
theorem determinant {u : ℝ} (hu : 0 < u) (hs : u ≤ 1 / 16) :
    (D u)^2 < F u * L u * T u := by
  have h₀ : (0 : ℝ) ≤ 200880 + u * (85050 + u * (-273375)) := by
    have : 0 ≤ 85050 + u * (-273375) := by linarith
    positivity
  have h₁ := step hu.le hs h₀ (le_refl _) (-4644)
  have h₂ := step hu.le hs h₁ (by norm_num) (-41688)
  have h₃ := step hu.le hs h₂ (by norm_num) (-11196)
  have h₄ := step hu.le hs h₃ (by norm_num) (-1479)
  have h₅ := step hu.le hs h₄ (by norm_num) 6
  have h₆ := step hu.le hs h₅ (by norm_num) 16
  have h₇ := step hu.le hs (le_trans (by norm_num : (0 : ℝ) ≤ _) h₆) (le_refl _) 2
  unfold T D L C F N
  linarith only [mul_le_mul_of_nonneg_left h₇ hu.le, hu]

theorem positiveWeight {u : ℝ} (hu : 0 < u) (hs : u ≤ 1 / 16) (z : ℝ) :
    0 < F u * L u * z^2 - 2*D u * z + T u := by
  have hF : 0 < F u := by unfold F; positivity
  have hL : 0 < L u := by
    unfold L
    nlinarith only [hu, mul_le_mul_of_nonneg_left hs hu.le]
  apply pos_of_mul_pos_right _ (mul_pos hF hL).le
  linarith only [sq_nonneg (F u * L u * z - D u), determinant hu hs]

end InverseScattering.DipolePressure
