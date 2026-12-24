module

public import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

/-! # Public-wall flux identities, round 1477

Coordinates in a tangent principal frame are s and t. The last component n
is along the normal into the fluid. The nodal Hessian estimate, surface
integration, PDE, pressure matching and radiation are external inputs.
-/

public section
set_option autoImplicit false
namespace InverseScattering.PublicWallFlux

/-- Directional Hessian at a Dirichlet wall. The mixed entries come
from the pressure gradient. The Helmholtz trace of the Hessian is zero. -/
noncomputable def jet (s t n k₁ k₂ y y₁ y₂ : ℝ) : ℝ :=
  s^2 * k₁ * y + t^2 * k₂ * y + 2*n*(s*y₁+t*y₂) - n^2*(k₁+k₂)*y

/-- Tangential divergence of n times the tangential projection of
the fixed direction times the product of two real pressures. -/
noncomputable def correction (s t n k₁ k₂ x x₁ x₂ y y₁ y₂ : ℝ) : ℝ :=
  (s^2*k₁+t^2*k₂-n^2*(k₁+k₂))*x*y +
    n*(s*(x₁*y+x*y₁)+t*(x₂*y+x*y₂))

theorem flux (s t n k₁ k₂ x x₁ x₂ y y₁ y₂ : ℝ) :
    n*x*(s*y₁+t*y₂-(k₁+k₂)*n*y) - n*y*(s*x₁+t*x₂-(k₁+k₂)*n*x)
      + correction s t n k₁ k₂ x x₁ x₂ y y₁ y₂ =
    x * jet s t n k₁ k₂ y y₁ y₂ := by
  unfold correction jet
  ring

theorem skew (s t n k₁ k₂ x x₁ x₂ y y₁ y₂ : ℝ) :
    x * jet s t n k₁ k₂ y y₁ y₂ + y * jet s t n k₁ k₂ x x₁ x₂ =
    2 * correction s t n k₁ k₂ x x₁ x₂ y y₁ y₂ := by
  unfold correction jet
  ring

/-- The integrated pairing of a real pressure with the Hessian of the
other phase is unchanged by rotation of the two phases. -/
theorem rotated {xx xy yx yy c s : ℝ} (hxx : xx = 0) (hyy : yy = 0)
    (hxy : xy + yx = 0) (h : c^2+s^2 = 1) :
    c*(-s)*xx + c*c*xy + s*(-s)*yx + s*c*yy = xy := by
  rw [hxx, hyy, show yx = -xy by linarith only [hxy]]
  calc
    _ = (c^2+s^2)*xy := by ring
    _ = xy := by rw [h, one_mul]

/-- The divergence-free current of a second directional derivative
gives twice the skew pairing. -/
theorem radiation {xy yx k m₂ m₀ d : ℝ}
    (hskew : xy + yx = 0)
    (hout : xy - yx = 2*k^3*(m₂-d^2*m₀)) :
    xy = k^3*(m₂-d^2*m₀) := by
  linarith only [hskew, hout]

end InverseScattering.PublicWallFlux
