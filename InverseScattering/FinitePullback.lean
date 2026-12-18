module

public import InverseScattering.ChamberGround
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Energy lost under a finite affine pullback

The Helmholtz weak equation, the integral change of variables and the
displacement bound are inputs. No smooth dependence on a flow is needed.
-/

public section

set_option autoImplicit false
namespace InverseScattering.FinitePullback

variable {V : Type*} [AddCommGroup V] [Module ℝ V]

/-- The two vectors are the cut off field and its pullback. The quadratic
form is real and symmetric, including for complex fields after taking the
real part. The output retains the determinant and both weak residuals. -/
theorem cost (Q : V →ₗ[ℝ] V →ₗ[ℝ] ℝ) (x y : V)
    (d L m e : ℝ) (hd : 0 ≤ d) (hs : Q x y = Q y x)
    (transport : d * Q y y = Q x x - L)
    (weak : -e ≤ Q x y) (base : Q x x ≤ e)
    (mass : -m ≤ Q (y-x) (y-x)) :
    L ≤ d*m + (1+3*d)*e := by
  have h : Q (y-x) (y-x) = Q y y - Q x y - Q y x + Q x x := by
    simp only [map_sub, LinearMap.sub_apply]
    ring
  have hy : -m - 3*e ≤ Q y y := by linarith
  linarith only [mul_le_mul_of_nonneg_left hy hd, transport, base]

/-- Two-scale absorption. The recurrence gives a time t in [s/(2H),s],
and the inverse of H is h. The energy loss is linear in t. -/
theorem gap (t s h C a L : ℝ) (ht : 0 < t) (hh : 0 ≤ h)
    (hc : 0 ≤ C) (hi : s*h ≤ 2*t) (hu : t ≤ s)
    (small : 2*C*s ≤ a) (turn : 4*C*h < a*s)
    (lower : a*t ≤ L) (upper : L ≤ C*(t^2+h^2)) : False := by
  have hp : 0 < s := ht.trans_le hu
  have cost₁ : 2*C*t^2 ≤ a*t := by
    nlinarith only [mul_le_mul_of_nonneg_right small ht.le,
      mul_le_mul_of_nonneg_right hu (mul_nonneg hc ht.le)]
  have cost₂ : a*t ≤ 2*C*h^2 := by linarith
  have hpos : 0 < a*s :=
    lt_of_le_of_lt (mul_nonneg (mul_nonneg (by norm_num) hc) hh) turn
  have ha : 0 < a := pos_of_mul_pos_left hpos hp.le
  have hne : h ≠ 0 := by
    intro h0
    rw [h0] at cost₂
    nlinarith only [cost₂, mul_pos ha ht]
  have hlt := mul_lt_mul_of_pos_right turn (lt_of_le_of_ne hh (Ne.symm hne))
  linarith only [hlt, mul_le_mul_of_nonneg_left hi ha.le, cost₂]

end InverseScattering.FinitePullback
