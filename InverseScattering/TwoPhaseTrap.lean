module

public import Mathlib.Basic.Complex.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! Finite steps of the two-mode concentration argument.
The norms, compactness and Dirichlet energy estimates are analytic inputs. -/
public section
set_option autoImplicit false
namespace InverseScattering.TwoPhaseTrap

/-- Rotation to annihilate one real moment while keeping a nonzero vector. -/
theorem killMoment (x y : ℝ) :
    ∃ a b : ℝ, a*x+b*y = 0 ∧ 0 < a^2+b^2 := by
  by_cases hx : x = 0
  · exact ⟨1,0,by simp [hx],by simp⟩
  · exact ⟨y,-x,by ring,by nlinarith [sq_pos_of_ne_zero hx, sq_nonneg y]⟩

/-- All linear combinations of two orthonormal limits obey the same energy bound. -/
theorem energy (e f g a b k : ℝ)
    (he : e ≤ k^2) (hf : f ≤ k^2) (hg : g^2 ≤ (k^2-e)*(k^2-f)) :
    e*a^2+2*g*a*b+f*b^2 ≤ k^2*(a^2+b^2) := by
  have ha := mul_nonneg (sub_nonneg.mpr he) (sq_nonneg a)
  have hb := mul_nonneg (sub_nonneg.mpr hf) (sq_nonneg b)
  have hc := mul_nonneg (sub_nonneg.mpr hg) (sq_nonneg (a*b))
  have hd : (2*g*a*b)^2 ≤ ((k^2-e)*a^2+(k^2-f)*b^2)^2 := by
    nlinarith [sq_nonneg ((k^2-e)*a^2-(k^2-f)*b^2)]
  nlinarith

/-- A lower bound on every phase forces both singular values, including after
    the first column is projected out of the second. -/
theorem schur (x y z t : ℝ) (hx : 0 < x) (ht : 0 ≤ t)
    (h : ∀ a b : ℝ, t*(a^2+b^2) ≤ x*a^2 + 2*y*a*b + z*b^2) :
    t*x ≤ x*z-y^2 := by
  apply le_of_mul_le_mul_left _ hx
  nlinarith [h (-y) x, mul_nonneg ht (sq_nonneg y)]

end InverseScattering.TwoPhaseTrap
