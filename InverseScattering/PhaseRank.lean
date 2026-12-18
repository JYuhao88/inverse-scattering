module

public import Mathlib.Analysis.Normed.Field.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Scalar eliminations for the local phase equations
The analytic expansions, the prolongation of the PDE, and continuation
of the coefficient identities are separate paper arguments.
-/

public section
set_option autoImplicit false

namespace InverseScattering.PhaseRank

/-- Determinant after removing the transverse trace row. -/
theorem minor (k b s Q J : ℝ) (sphere : s^2 + b^2 = -2*b) :
    (2*k*J*s^2)*(4*k^3*b^2*J*s) -
        (k^2*(b*(b-2)+s^2)*Q*s)*(2*k^2*b*Q*s^2) =
      8*k^4*b^2*s^3*(Q^2+J^2) := by
  have hc : b*(b-2)+s^2 = -4*b := by linarith
  rw [hc]
  ring

/-- The oscillatory first-order equation at order minus three.
u is the fast derivative of the third radial coefficient,
v that of the third axial coefficient, J the imaginary part
of the leading far field, and W the real angular derivative. -/
theorem angular (k b s e u v J W : ℝ)
    (hb : b ≠ 0) (sphere : s^2 + b^2 = -2*b)
    (curl : b*u = s*v) (transport : k*v = k*s*e*J-W)
    (elliptic : k*(s*u+b*v)-2*k*s*e*J+2*W = 0) :
    W = k*s*e*J := by
  have he : s*u+b*v = -2*v := by
    apply mul_left_cancel₀ hb
    calc
      b*(s*u+b*v) = s*(b*u)+b^2*v := by ring
      _ = (s^2+b^2)*v := by rw [curl]; ring
      _ = b*(-2*v) := by rw [sphere]; ring
  rw [he] at elliptic
  linarith

/-- Once the angular derivative of a second mode is proportional
to the physical mode, the Dirichlet integration identity kills it. -/
theorem bounded (c mass : ℝ) (hm : 0 < mass) (h : c*mass = 0) :
    c = 0 := (mul_eq_zero.mp h).resolve_right (ne_of_gt hm)

end InverseScattering.PhaseRank

