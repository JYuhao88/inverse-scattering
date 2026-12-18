module

public import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

/-! # Wall pressure on two exposed pieces

The Taylor series domain handles the seam. Finite order of nonzero traces
and the analytic estimates are external.
-/

public section
set_option autoImplicit false

namespace InverseScattering.WallDirection

/-- Vanishing of two relations in Taylor series forces the determinant
of their coefficient pairs to vanish to all orders. -/
theorem seam {R : Type*} [CommRing R] [IsDomain R] (a b c d x y : R)
    (hx : x ≠ 0 ∨ y ≠ 0) (h : a*x + b*y = 0) (k : c*x + d*y = 0) :
    a*d - b*c = 0 := by
  rcases hx with hx | hy
  · have z : (a*d - b*c)*x = 0 := by
      calc
        _ = d*(a*x + b*y) - b*(c*x + d*y) := by ring
        _ = 0 := by rw [h, k]; ring
    exact (mul_eq_zero.mp z).resolve_right hx
  · have z : (a*d - b*c)*y = 0 := by
      calc
        _ = a*(c*x + d*y) - c*(a*x + b*y) := by ring
        _ = 0 := by rw [h, k]; ring
    exact (mul_eq_zero.mp z).resolve_right hy

/-- Coordinate identities for the bounded adjugate test. -/
theorem opposite (a b c d L : ℝ)
    (ha : -L ≤ a ∧ a ≤ L) (hb : -L ≤ b ∧ b ≤ L)
    (hc : -L ≤ c ∧ c ≤ L) (hd : -L ≤ d ∧ d ≤ L) :
    ∃ u v : ℝ, -2*L ≤ u ∧ u ≤ 2*L ∧ -2*L ≤ v ∧ v ≤ 2*L ∧
      a*u + b*v = -(a*d - b*c) ∧ c*u + d*v = a*d - b*c := by
  refine ⟨-d-b, c+a, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · linarith [hd.2, hb.2]
  · linarith [hd.1, hb.1]
  · linarith [hc.1, ha.1]
  · linarith [hc.2, ha.2]
  · ring
  · ring

end InverseScattering.WallDirection
