module

public import Mathlib.Analysis.Normed.Field.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # A transverse pressure defect on a real plane

The boundary current and the three radiation Gram entries are scalar inputs.
-/

public section
set_option autoImplicit false
namespace InverseScattering.TransverseDefect

def defect (x y z b : ℝ) : ℝ := 4 * (x*z - y^2) - b^2

theorem change (x y z b p q r s : ℝ) :
    defect (p^2*x + 2*p*q*y + q^2*z)
      (p*r*x + (p*s+q*r)*y + q*s*z) (r^2*x + 2*r*s*y + s^2*z)
      ((p*s-q*r)*b) = (p*s-q*r)^2 * defect x y z b := by
  unfold defect
  ring

theorem physical (x y z b : ℝ) (h : b = x + z) :
    defect x y z b = -((x-z)^2 + 4*y^2) := by
  rw [h]
  unfold defect
  ring

theorem equality_case (x y z b : ℝ) (h : b = x + z)
    (hpos : 0 ≤ defect x y z b) : x = z ∧ y = 0 := by
  rw [physical x y z b h] at hpos
  have hx : (x-z)^2 ≤ 0 := by nlinarith only [hpos, sq_nonneg y]
  have hy : y^2 ≤ 0 := by nlinarith only [hpos, sq_nonneg (x-z)]
  constructor
  · have hzero : (x-z)^2 = 0 := le_antisymm hx (sq_nonneg _)
    exact sub_eq_zero.mp (sq_eq_zero_iff.mp hzero)
  · exact sq_eq_zero_iff.mp (le_antisymm hy (sq_nonneg _))

theorem rank_one (x y z b : ℝ) (h : b = x + z)
    (hr : x*z - y^2 = 0) (ht : 0 < x + z) : defect x y z b < 0 := by
  unfold defect
  rw [hr, h]
  nlinarith only [mul_pos ht ht]

end InverseScattering.TransverseDefect
