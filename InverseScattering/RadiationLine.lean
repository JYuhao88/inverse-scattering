module

public import Mathlib.Basic.Real.Basic
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Direction tests with a single nonradiating mode

The transverse test, positivity of the angular integral and the physical
stress identities are hypotheses. These statements concern elimination
in the finite space of radiating columns.
-/

public section
set_option autoImplicit false

namespace InverseScattering.RadiationLine

variable {B : Type*} [AddCommGroup B] [Module ℝ B]

/-- At a common transverse direction, the same moment fixes the
radiating vector. The weighted quadratic form need only be strict. -/
theorem sameVector (W : B →ₗ[ℝ] B) (test : B → B →ₗ[ℝ] ℝ)
    (strict : ∀ z : B, z ≠ 0 → 0 < test z (W z))
    (r x y : B) (hx : r + W x = 0) (hy : r + W y = 0) : x = y := by
  by_contra ne
  have hh := strict (x-y) (sub_ne_zero.mpr ne)
  have eq : W x = W y := add_left_cancel (hx.trans hy.symm)
  rw [map_sub, eq, sub_self, map_zero] at hh
  exact lt_irrefl 0 hh

/-- Once a column is fixed, testing along the first unit direction
leaves only the two possible axial orientations. -/
theorem sameAxis (m t : ℝ) (hm : 0 < m) (eq : m = t^2*m) :
    t = 1 ∨ t = -1 := by
  have ht : t^2 = 1 := mul_right_cancel₀ hm.ne' (by rw [one_mul]; exact eq.symm)
  have h : (t-1)*(t+1) = 0 := by linarith only [ht]
  rcases mul_eq_zero.mp h with h | h
  · exact Or.inl (by linarith)
  · exact Or.inr (by linarith)

/-- The second pressure may vary with a different representative.
If the real layer pairing vanishes, the mixed force vanishes too,
so both representatives yield the same oriented component. -/
theorem oriented (a b c l q x y s t : ℝ) (hq : 0 < q)
    (mx : a = -x*l) (my' : a = -y*l)
    (px : b + s*a + s^2*c = -x*q) (py : b + t*a + t^2*c = -y*q)
    (dark : c = 0) : x = y := by
  subst c
  by_cases hl : l = 0
  · subst l
    have ha : a = 0 := by simpa using mx
    subst a
    apply mul_right_cancel₀ hq.ne'
    linarith only [px, py]
  · apply mul_right_cancel₀ hl
    linarith only [mx, my']

end InverseScattering.RadiationLine
