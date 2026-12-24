module

public import Mathlib.Analysis.Calculus.Deriv.Mul
public import Mathlib.Analysis.Calculus.Deriv.Add
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith

/-! # Critical pressure and radial means, round 1473

We check the pointwise real Hessian estimate in a frame aligned with
the gradient and the one-variable comparison identity. The PDE estimates,
choice of frame, integration, and the geometric limit are separate.
-/

public section
set_option autoImplicit false

namespace InverseScattering.CriticalWallPressure

/-- Squared Hilbert-Schmidt norm, diagonal entries first. -/
noncomputable def hs (a b c x y z : ℝ) : ℝ :=
  a^2 + b^2 + c^2 + 2*(x^2 + y^2 + z^2)

/-- Here x,y are in the first row. The sharp homogeneous part loses
coercivity in the trace-free radial direction. -/
theorem trace_remainder (a b c x y z : ℝ) :
    2 * hs a b c x y z - 3*(a^2 + x^2 + y^2) + 2*a*(a+b+c) =
    (b-c)^2 + (a+b+c)^2 + x^2 + y^2 + 4*z^2 := by
  unfold hs
  ring

/-- With s = (1 + |grad u|^2)⁻¹, twice s times the Hessian part
retains s² times the full norm, at cost one squared trace. -/
theorem critical_bound (a b c x y z s : ℝ) (h0 : 0 ≤ s) (h1 : s ≤ 1) :
    s^2 * hs a b c x y z ≤
    2*s*hs a b c x y z - 3*s*(1-s)*(a^2+x^2+y^2) + (a+b+c)^2 := by
  have ht : 0 ≤ 1 - s := sub_nonneg.mpr h1
  apply sub_nonneg.mp
  rw [show 2*s*hs a b c x y z - 3*s*(1-s)*(a^2+x^2+y^2) + (a+b+c)^2 -
      s^2 * hs a b c x y z =
      s*(1-s)*((b-c)^2 + (a+b+c)^2 + x^2 + y^2 + 4*z^2) +
      (1-s)*(s*a-(a+b+c))^2 + s*(a+b+c)^2 +
      s^2*(s*a^2 + b^2 + c^2 + 2*(x^2+y^2+z^2)) by unfold hs; ring]
  positivity

/-- Adjoint test for the inequality m'' - m' ≥ A m - b. -/
theorem radial_test {m m₁ w w₁ : ℝ → ℝ} {t m₂ w₂ A b : ℝ}
    (hm : HasDerivAt m (m₁ t) t) (hm₁ : HasDerivAt m₁ m₂ t)
    (hw : HasDerivAt w (w₁ t) t) (hw₁ : HasDerivAt w₁ w₂ t)
    (em : A * m t - b ≤ m₂ - m₁ t) (ew : w₂ + w₁ t ≤ A * w t)
    (pm : 0 ≤ m t) (pw : 0 ≤ w t) :
    ∃ v : ℝ, HasDerivAt (fun x => w x * m₁ x - (w x + w₁ x) * m x) v t ∧
      -(w t * b) ≤ v := by
  refine ⟨_, (hw.mul hm₁).sub ((hw.add hw₁).mul hm), ?_⟩
  dsimp
  linarith only [mul_le_mul_of_nonneg_left em pw, mul_le_mul_of_nonneg_right ew pm]

end InverseScattering.CriticalWallPressure
