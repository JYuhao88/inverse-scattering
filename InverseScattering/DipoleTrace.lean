module

public import InverseScattering.PocketVolume
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Weighted trace estimates at a critical sphere

Trace and PDE estimates are hypotheses. The iteration uses a common
upper bound for constants from a finite list of moment orders.
-/

public section
set_option autoImplicit false
namespace InverseScattering.DipoleTrace

/-- Three tests suffice to detect a pair of nonzero planar vectors. -/
theorem threeTests (x y a b : ℝ) (hx : x ≠ 0 ∨ y ≠ 0) (ha : a ≠ 0 ∨ b ≠ 0)
    (h₁ : x * a = 0) (h₂ : y * b = 0) :
    (x + y) * (a + b) ≠ 0 := by
  rcases mul_eq_zero.mp h₁ with hx₀ | ha₀ <;>
    rcases mul_eq_zero.mp h₂ with hy₀ | hb₀
  · exact (hx.elim (fun h => h hx₀) (fun h => h hy₀)).elim
  · rw [hx₀, hb₀, zero_add, add_zero]
    exact mul_ne_zero (hx.resolve_left (not_not.mpr hx₀)) (ha.resolve_right (not_not.mpr hb₀))
  · rw [ha₀, hy₀, add_zero, zero_add]
    exact mul_ne_zero (hx.resolve_right (not_not.mpr hy₀)) (ha.resolve_left (not_not.mpr ha₀))
  · exact (ha.elim (fun h => h ha₀) (fun h => h hb₀)).elim

/-- Absorption in the energy identity after removing the dipole projection. -/
theorem energyBound (D Q q gap M b : ℝ)
    (hD : D^2 / 2 ≤ Q) (hq : q ≤ D^2 / 4)
    (hid : Q = q + gap * M^2 + 2 * M * b) :
    D^2 ≤ 4 * gap * M^2 + 8 * M * b := by
  linarith only [hD, hq, hid]

/-- For each fixed number of steps, take K above all the coefficients
and x to be the square root of the scale. -/
theorem iterateTrace (T : ℕ → ℝ) (K x : ℝ) (n : ℕ)
    (hK : 0 ≤ K) (hx : 0 ≤ x) (hs : 2 * K * x ≤ 1)
    (hstep : ∀ i < n, T (i+1) ≤ K * (1 + x * T i)) :
    T n ≤ 2 * K + (K*x)^n * T 0 := by
  induction n with
  | zero =>
    rw [pow_zero, one_mul]
    linarith only [hK]
  | succ n ih =>
    have h₁ := hstep n (Nat.lt_succ_self n)
    have h₂ := mul_le_mul_of_nonneg_left
      (ih fun i hi => hstep i (Nat.lt_succ_of_lt hi)) (mul_nonneg hK hx)
    rw [pow_succ]
    linarith only [h₁, h₂, mul_le_mul_of_nonneg_left hs hK]

end InverseScattering.DipoleTrace
