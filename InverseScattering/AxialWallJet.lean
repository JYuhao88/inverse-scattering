module

public import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-! # Reality obstruction at an axial wall point

The analytic recovery of the three low modes and the wall jets is not formalized.
Here t is the scaled wavenumber and H the real mixed derivative of the radius.
The first two equations describe (-1+it)(x+iy)=it/2. The last two are the
mixed equation after multiplying by (-1+it), with b=B+iC.
-/

public section
set_option autoImplicit false
namespace InverseScattering.AxialWallJet

theorem transverse (t x y B C H : ℝ) (ht : 0 < t)
    (hx : -x - t*y = 0) (hy : t*x - y = t/2)
    (hb : B = x - t*y) (hc : C = t/2 - t*x - y)
    (hr : (1-t^2)*H - (x^2+y^2) + 2*(B*x-C*y) + t*(B*y+C*x) = 0)
    (hi : -2*t*H + t*(x^2+y^2) + 2*(B*y+C*x) - t*(B*x-C*y) = 0) :
    False := by
  have hB : B = 2*x := by linarith
  have hC : C = -2*y := by linarith
  rw [hB, hC] at hr hi
  have he : t * (5+t^2) * (x^2+y^2) = 0 := by
    linear_combination 2*t*hr + (1-t^2)*hi
  have hv : 0 < x^2+y^2 := by
    by_contra h
    have hxx : x = 0 := by nlinarith [sq_nonneg x, sq_nonneg y]
    have hyy : y = 0 := by nlinarith [sq_nonneg y]
    rw [hxx, hyy] at hy
    linarith
  exact (ne_of_gt (mul_pos (mul_pos ht (by nlinarith [sq_nonneg t])) hv)) he

/-- The two mixed phase equations agree only for the flat axial graph.
The common modulus equation at zero slope requires the opposite. -/
theorem longitudinal (t d H : ℝ) (ht : 0 < t) (hd : d ≠ 0)
    (phase : t*d*(H-1/2) = -(t*d*(H-1/2))) (hflat : H = 0) : False := by
  have h : t*d = 0 := by rw [hflat] at phase; linarith
  exact (mul_ne_zero (ne_of_gt ht) hd) h

end InverseScattering.AxialWallJet
