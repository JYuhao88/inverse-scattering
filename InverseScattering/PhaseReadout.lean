module

public import Mathlib.Basic.Real.Basic
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Two real phases on a curve and on a strip

The independent rotations, the two nondegenerate ellipses and the
Dirichlet spectral estimates are analytic inputs. These lemmas check the
fiberwise elimination and the dimension count used after those steps.
-/

public section
set_option autoImplicit false

namespace InverseScattering.PhaseReadout

/-- At fixed transverse coordinates the four choices of the two signs
give two opposite pairs with unequal squares. -/
theorem noCubic (a b c d x y : ℝ) (hx : x ≠ 0) (hy : y ≠ 0)
    (hne : x ^ 2 ≠ y ^ 2)
    (px : a + b*x + c*x^2 + d*x^3 = 0)
    (mx : a - b*x + c*x^2 - d*x^3 = 0)
    (py : a + b*y + c*y^2 + d*y^3 = 0)
    (my : a - b*y + c*y^2 - d*y^3 = 0) :
    a = 0 ∧ b = 0 ∧ c = 0 ∧ d = 0 := by
  have ox : b + d*x^2 = 0 :=
    (mul_eq_zero.mp (show (b + d*x^2)*x = 0 by linarith only [px, mx])).resolve_right hx
  have oy : b + d*y^2 = 0 :=
    (mul_eq_zero.mp (show (b + d*y^2)*y = 0 by linarith only [py, my])).resolve_right hy
  have hd : d = 0 :=
    (mul_eq_zero.mp (show d*(x^2-y^2) = 0 by linarith only [ox, oy])).resolve_right
      (sub_ne_zero.mpr hne)
  have hc : c = 0 :=
    (mul_eq_zero.mp (show c*(x^2-y^2) = 0 by linarith only [px, mx, py, my])).resolve_right
      (sub_ne_zero.mpr hne)
  subst c
  subst d
  have hb : b = 0 := by simpa using ox
  subst b
  exact ⟨by simpa using px, rfl, rfl, rfl⟩

/-- The two squared elliptical radii determine a monic quartic in the
coordinate along the common axis of the two planes. -/
theorem quartic (u v A B : ℝ) (hu : u^2 = A) (hv : v^2 = B) :
    ((u+v)^2-A-B)^2 - 4*A*B = 0 := by
  rw [← hu, ← hv]
  ring

/-- Two copies of the scalar trial space force twice as many spectral
coordinates below the threshold. The strict bound on their kernel is
the spectral input; the other inequalities are the energy comparison. -/
theorem doubleCount {V H : Type*} [AddCommGroup V] [Module ℝ V] [Module.Finite ℝ V]
    [AddCommGroup H] [Module ℝ H] [Module.Finite ℝ H]
    (read : (V × V) →ₗ[ℝ] H) (excess : V × V → ℝ) (bound : V → ℝ)
    (single : ∀ x, bound x ≤ 0)
    (pair : ∀ x, excess x ≤ bound x.1 + bound x.2)
    (gap : ∀ x, read x = 0 → x ≠ 0 → 0 < excess x) :
    2 * Module.finrank ℝ V ≤ Module.finrank ℝ H := by
  have inj : Function.Injective read := by
    intro x y h
    have hz : read (x - y) = 0 := by rw [map_sub, h, sub_self]
    by_contra hne
    have le : excess (x - y) ≤ 0 :=
      le_trans (pair (x - y)) (add_nonpos (single _) (single _))
    exact (not_lt_of_ge le) (gap _ hz (sub_ne_zero.mpr hne))
  simpa only [Module.finrank_prod, two_mul] using
    read.finrank_le_finrank_of_injective inj

end InverseScattering.PhaseReadout
