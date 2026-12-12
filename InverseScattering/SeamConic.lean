module

public import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Spherical seams and repeated gaps in azimuthal frequencies

The inputs to the first two lemmas are the cleared angular compatibility
equations. The last lemmas separate the degenerate conic from isolated
pairs with a given gap. Fourier propagation and the PDE are separate. -/

public section
set_option autoImplicit false
namespace InverseScattering

/-- First resonance at increment five. -/
theorem seamConic_five {n m H L : ℝ}
    (h : (n+1)*(n+4) + 3*H*(n+2)*(n+3) - (1/4 - m^2 + L) = 0) :
    m^2 + (1+3*H)*(n+2)*(n+3) = 9/4 + L := by
  linear_combination h

/-- Increment six includes the second-order path through increment three. -/
theorem seamConic_six {n m H L : ℝ}
    (h : 64*(n+1)*(n+5) + 128*H*(n+2)*(n+4) -
      96*(1/4 - m^2 + L) - 32*L = 0) :
    m^2 + ((2+4*H)/3)*(n+2)*(n+4) = 9/4 + 4*L/3 := by
  linear_combination h / 96

/-- The two pieces of the angular projection of the cubic interaction. -/
theorem seamConic_cubic {n L a b : ℝ}
    (ha : (n+1)*a = -3*L) (hb : (n+1)*(n+5)*b = L*(3*n+13)) :
    (n+1)*(n+5)*(a+b) = -2*L := by
  linear_combination (n+5)*ha + hb

/-- At frequency zero, positive right-hand side allows at most one order. -/
theorem seamConic_mean {x y c K a : ℝ} (hx : 0 < x) (hy : 0 < y) (hK : 0 < K)
    (h : c*(x^2-a) = K) (g : c*(y^2-a) = K) : x = y := by
  have hc : c ≠ 0 := by
    intro hc
    rw [hc, zero_mul] at h
    exact hK.ne h
  have hf : c * ((x-y)*(x+y)) = 0 := by linear_combination h - g
  exact sub_eq_zero.mp ((mul_eq_zero.mp ((mul_eq_zero.mp hf).resolve_left hc)).resolve_right
    (add_pos hx hy).ne')

/-- Eliminate the starting azimuthal frequency of a pair of points. -/
theorem seamConic_eliminate {x m A K p r : ℝ}
    (h : m^2 - A*x^2 = K) (g : (m+p)^2 - A*(x+r)^2 = K) :
    (p^2-A*r^2)*((p^2-A*r^2)-4*A*x*(x+r)) = 4*p^2*K := by
  have he : A*r^2 - p^2 + 2*A*x*r = 2*p*m := by linear_combination h - g
  calc
    _ = (A*r^2 - p^2 + 2*A*x*r)^2 - 4*p^2*A*x^2 := by ring
    _ = 4*p^2*K := by rw [he]; linear_combination 4*p^2*h

/-- Two distinct positive starting orders with the same positive azimuthal
and nonnegative order gaps force a conic consisting of two lines. -/
theorem seamConic_repeated {x y m l A K p r : ℝ}
    (hA : 0 < A) (hx : 0 < x) (hy : 0 < y) (hd : x ≠ y)
    (hp : 0 < p) (hr : 0 ≤ r)
    (hx₀ : m^2 - A*x^2 = K) (hx₁ : (m+p)^2 - A*(x+r)^2 = K)
    (hy₀ : l^2 - A*y^2 = K) (hy₁ : (l+p)^2 - A*(y+r)^2 = K) :
    K = 0 ∧ p^2 = A*r^2 := by
  have f := seamConic_eliminate hx₀ hx₁
  have g := seamConic_eliminate hy₀ hy₁
  have hz : (p^2 - A*r^2) * ((x-y)*(4*A*(x+y+r))) = 0 := by
    linear_combination g - f
  have hne : 0 < 4*A*(x+y+r) := by positivity
  have he := (mul_eq_zero.mp hz).resolve_right
    (mul_ne_zero (sub_ne_zero.mpr hd) hne.ne')
  rw [he, zero_mul] at f
  exact ⟨(mul_eq_zero.mp f.symm).resolve_left (by positivity), sub_eq_zero.mp he⟩

end InverseScattering
