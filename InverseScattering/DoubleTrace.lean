module

public import Mathlib.Algebra.Field.Basic
import Mathlib.Tactic.LinearCombination

/-! Elimination in the two simultaneous zero graphs of round 1233.
The two columns are K = (k,j) and P' = (u,v).  The scale is q, the
horizontal integral is l, and T = (x,y) is the averaged trace. -/

public section
set_option autoImplicit false
namespace InverseScattering.DoubleTrace

variable {F : Type*} [Field F]

theorem close {k j u v x y l q : F}
    (hne : k * v - j * u ≠ 0) (ha : x * j - y * k = 0)
    (ht : (q*k+l*x)*v - (q*j+l*y)*u = 0) :
    q*k+l*x = 0 ∧ q*j+l*y = 0 := by
  constructor
  · apply (mul_eq_zero.mp (show (q*k+l*x)*(k*v-j*u) = 0 from by
      linear_combination k * ht - u * l * ha)).resolve_right hne
  · apply (mul_eq_zero.mp (show (q*j+l*y)*(k*v-j*u) = 0 from by
      linear_combination j * ht - v * l * ha)).resolve_right hne

theorem transport {k j u v x y l q dk dj dx dy dl dq a b : F}
    (hne : k * v - j * u ≠ 0)
    (hx : q*k+l*x = 0) (hy : q*j+l*y = 0)
    (hk : dk = -l*a) (hj : dj = -l*b) (ht : dx = q*a) (hw : dy = q*b)
    (hdx : dq*k+q*dk+dl*x+l*dx = 0) (hdy : dq*j+q*dj+dl*y+l*dy = 0) :
    dq*l - q*dl = 0 := by
  have hx' : dq*k+dl*x = 0 := by
    linear_combination hdx - q * hk - l * ht
  have hy' : dq*j+dl*y = 0 := by
    linear_combination hdy - q * hj - l * hw
  apply (mul_eq_zero.mp (show (dq*l-q*dl)*(k*v-j*u) = 0 from by
    linear_combination v*l*hx' - u*l*hy' - v*dl*hx + u*dl*hy)).resolve_right hne

end InverseScattering.DoubleTrace
