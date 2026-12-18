module

public import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Arithmetic for the one-dimensional harmonic cone

The angular decomposition, the existence of the least coincident exponent
and the Helmholtz jet equations are analytic inputs.
-/

public section
set_option autoImplicit false
namespace InverseScattering.ConeOrders

private theorem notMultiple (a b j r : ℕ) (hr : 0 < r) (hlt : r < a) :
    a * j ≠ a * b + r := by
  rcases le_or_gt j b with h | h
  · have h' := Nat.mul_le_mul_left a h
    omega
  · have h' := Nat.mul_le_mul_left a (show b + 1 ≤ j from h)
    rw [Nat.mul_add, Nat.mul_one] at h'
    omega

/-- For cone degree n = k + 3 neither family of initial exponents can
supply a new term one step after a collision. -/
theorem nextPower (k q j : ℕ) :
    let m := (k+3)*(k+2)*q
    (k+2)*j ≠ m + (2*k+5) ∧ (k+3)*j ≠ m + (2*k+5) := by
  dsimp only
  constructor
  · rw [show (k+3)*(k+2)*q+(2*k+5) = (k+2)*((k+3)*q+2)+1 by ring]
    exact notMultiple _ _ _ _ (by omega) (by omega)
  · rw [show (k+3)*(k+2)*q+(2*k+5) = (k+3)*((k+2)*q+1)+(k+2) by ring]
    exact notMultiple _ _ _ _ (by omega) (by omega)

/-- Equality of the two second coefficients, with denominators cleared,
forces harmonic degree m = cone degree n. -/
theorem equalCoefficients (m n t : ℝ) (hn : 3 ≤ n) (ht : 1 ≤ t)
    (hm : n*t ≤ m)
    (h : (m-n*t)*(m-n*t-1)*((n-1)*t+1) =
         (m-(n-1)*t)*(m-(n-1)*t-1)*(n*t+1)) :
    t = 1 ∧ m = n := by
  let x := m-n*t
  let y := m-(n-1)*t
  have hx : 0 ≤ x := by unfold x; linarith
  have hy : y = x+t := by unfold x y; ring
  have hy1 : 1 ≤ y := by linarith
  have hc : 0 < (n-1)*t+1 := by nlinarith
  have hle : x*(x-1) ≤ y*(y-1) := by
    nlinarith [mul_nonneg (show 0 ≤ y-x by linarith) (show 0 ≤ x+y-1 by linarith)]
  have hzero : y = 1 := by
    by_contra hne
    have hgt : 1 < y := lt_of_le_of_ne hy1 (Ne.symm hne)
    have hp := mul_pos (show 0 < y by linarith) (sub_pos.mpr hgt)
    have h1 := mul_le_mul_of_nonneg_right hle hc.le
    have h2 := mul_lt_mul_of_pos_left (show (n-1)*t+1 < n*t+1 by nlinarith) hp
    exact (ne_of_lt (lt_of_le_of_lt h1 h2)) h
  have he : t = 1 := by linarith
  have hx0 : x = 0 := by linarith
  unfold x at hx0
  rw [he, mul_one] at hx0
  exact ⟨he, by linarith⟩

/-- The incompatible transverse coefficient forces equal positive frequencies. -/
theorem frequency (n k k₀ a : ℝ) (hk : 0 < k) (hk₀ : 0 < k₀)
    (second : (4*n+6)*a = -(k^2-k₀^2))
    (third : k^2-k₀^2+(4*n+10)*a = 0) : k = k₀ := by
  have ha : a = 0 := by linarith
  rw [ha, mul_zero] at second
  nlinarith

end InverseScattering.ConeOrders
