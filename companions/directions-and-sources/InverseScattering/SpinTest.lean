module

public import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith

/-! Algebra of the polarized skew-adjoint tests for the supported
volume source. No Sobolev density, PDE or trace assertions are axioms
of the module. The tests below are hypotheses on a common smooth core. -/
public section
set_option autoImplicit false
namespace InverseScattering.SpinTest

variable {V : Type*} (B : V → V → ℝ) (L D Y : V → V)

theorem skewStep
    (s : ∀ u v, B u v = B v u)
    (l : ∀ u v, B (L u) v = B u (L v))
    (d : ∀ u v, B (D u) v = - B u (D v))
    (c : ∀ u, L (D u) = D (L u)) (u v : V) :
    B (D u) (L v) = - B (D v) (L u) := by
  rw [d, ← c, ← l, s (L u)]

theorem mixedTest
    (s : ∀ u v, B u v = B v u)
    (l : ∀ u v, B (L u) v = B u (L v))
    (d : ∀ u v, B (D u) v = - B u (D v))
    (y : ∀ u v, B (Y u) v = - B u (Y v))
    (c : ∀ u, L (D u) = D (L u))
    (e : ∀ u, L (Y u) = Y (L u)) (u v : V) :
    B (Y (D u)) (L v) + B (D (Y u)) (L v) =
    B (Y (D v)) (L u) + B (D (Y v)) (L u) := by
  have first : ∀ a b, B (Y (D a)) (L b) = B (D (Y b)) (L a) := by
    intro a b
    rw [y, ← e, skewStep B L D s l d c, neg_neg]
  rw [first u v, first v u, add_comm]

/-- Real and imaginary parts of the three transfers. The real numbers
A, T and R are the normalization, translation and rotation readings.
Z is the mass. l and m are the real and imaginary parts of the
conjugate spectral mismatch. -/
theorem transfer {l m A T R Z u v : ℝ}
    (mass : Z ≠ 0) (normal : l * A = Z) (phase : m * A = 0)
    (shift : m * T = -v * Z) (spin : v = 0 → m * R = -u * Z) :
    l ≠ 0 ∧ m = 0 ∧ v = 0 ∧ u = 0 := by
  have p : l * A ≠ 0 := by rw [normal]; exact mass
  have h : l ≠ 0 ∧ A ≠ 0 := ⟨left_ne_zero_of_mul p, right_ne_zero_of_mul p⟩
  have hm := (mul_eq_zero.mp phase).resolve_right h.2
  have hv : v = 0 := by
    rw [hm, zero_mul] at shift
    exact neg_eq_zero.mp ((mul_eq_zero.mp shift.symm).resolve_right mass)
  have hu : u = 0 := by
    have t := spin hv
    rw [hm, zero_mul] at t
    exact neg_eq_zero.mp ((mul_eq_zero.mp t.symm).resolve_right mass)
  exact ⟨h.1, hm, hv, hu⟩

/-- Independent real gauge proof, after justified weak integrations. -/
theorem transverse {ax bx az bz : ℝ}
    (ha : 0 ≤ ax) (hb : 0 ≤ bx)
    (z : az = bz) (spin : az - ax - bz - bx = 0) :
    ax = 0 ∧ bx = 0 := by
  constructor <;> linarith

end InverseScattering.SpinTest
