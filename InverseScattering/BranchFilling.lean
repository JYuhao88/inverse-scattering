module

public import Mathlib.Algebra.Order.Archimedean.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-! # Filling the sum and difference of two traces

Round 1494. The sign flip uses equal trace norms. The quadratic
completion uses the outgoing spherical Hankel convention j + i y.
Dirichlet comparisons and the analytic contact test are separate.
-/

public section
set_option autoImplicit false

namespace InverseScattering.BranchFilling

theorem twoSheets {e₁ e₂ eSum eDif lower d₀ a b : ℝ}
    (hp : eSum + eDif = 2*(e₁ + e₂))
    (hs : lower ≤ eSum) (hd : d₀*b ≤ eDif) (he : a = b) :
    (lower + d₀*a)/2 ≤ e₁ + e₂ := by
  rw [he]
  linarith

theorem completed {α j y δ P : ℝ}
    (hj : j ≠ 0) (hp : P = α - y/j - δ*(j^2+y^2)) :
    (-α+2*δ*j^2)^2 + (-1-2*δ*j*y)^2 + 4*δ*j^2*P = 1+α^2 := by
  rw [hp]
  have hr : j * (y/j) = y := by rw [mul_comm, div_mul_cancel₀ _ hj]
  linear_combination -4*δ*j*hr

theorem realPair (m n u v x y : ℝ) :
    (m*u-n*v)*x+(n*u+m*v)*y =
    m*(u*x+v*y)+n*(u*y-v*x) := by ring

theorem tailMargin {p a r t : ℝ} (ha : 0 ≤ a)
    (hr : 0 ≤ r) (ht : t ≤ 1/2)
    (hp : p = a + r - t*r*(1+(1/2:ℝ)^2)) :
    (3/8)*r ≤ p := by
  nlinarith [mul_le_mul_of_nonneg_right ht hr]

end InverseScattering.BranchFilling
