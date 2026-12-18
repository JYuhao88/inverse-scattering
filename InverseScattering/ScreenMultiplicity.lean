module

public import InverseScattering.UpperPoleWindow
import Mathlib.Algebra.Order.Archimedean.Real.Basic
import Mathlib.Tactic.Linarith

/-! # Collapsing walls
The analytic inputs include a surface area lower density, a capacity
bound, the mod-two limit of the walls and the rigidity of equal perimeter.
-/

public section

set_option autoImplicit false
namespace InverseScattering.ScreenMultiplicity

/-- For d n = A(r)/r², a lower bound gives scales with A(2r) ≤ 16 A(r). -/
theorem goodScales (d : ℕ → ℝ) (lo : ℝ) (n : ℕ) (pos : 0 < lo)
    (low : ∀ m, n ≤ m → lo ≤ d m) :
    ∃ m, n ≤ m ∧ d m ≤ 4 * d (m + 1) := by
  by_contra! bad
  have h : ∀ j : ℕ, d (n + j) + j * lo ≤ d n := by
    intro j
    induction j with
    | zero => simp
    | succ j ih =>
      rw [Nat.add_succ, Nat.cast_succ]
      linarith only [ih, bad (n + j) (Nat.le_add_right n j),
        low (n + j + 1) (Nat.le_add_right n (j + 1)), pos]
  obtain ⟨j, hj⟩ := exists_nat_gt (d n / lo)
  have hj' := (div_lt_iff₀ pos).mp hj
  linarith only [h j, low (n+j) (Nat.le_add_right n j), hj', pos]

/-- Quantities are divided by the powers of the inner radius in (9).
The slack allows passage along the approximating sequence. -/
theorem traceBound (area outer curvature cap b energy C : ℝ)
    (ha : 0 < area) (hc : 0 ≤ cap) (hC : 0 ≤ C)
    (hd : outer ≤ 32 * area) (hs : curvature ≤ area)
    (potential : area ≤ C * cap * (curvature + outer))
    (test : b^2 * cap ≤ energy) :
    b^2 ≤ 33 * C * energy := by
  have h : area ≤ 33 * C * cap * area := by
    nlinarith only [potential, mul_le_mul_of_nonneg_left
      (show curvature + outer ≤ 33 * area by linarith) (mul_nonneg hC hc)]
  have h1 : 1 ≤ 33 * C * cap := by
    apply le_of_mul_le_mul_right _ ha
    simpa only [one_mul] using h
  nlinarith only [mul_le_mul_of_nonneg_left h1 (sq_nonneg b),
    mul_le_mul_of_nonneg_left test hC]

/-- Positive even wall multiplicity pays for both reduced boundaries. -/
theorem countBoth (a b n : ℕ) (ha : a ≤ 1) (hb : b ≤ 1)
    (pos : 0 < n) (parity : a = 1 → b = 1 → ∃ k, n = 2*k) :
    a + b ≤ n := by
  by_cases h : a = 1 ∧ b = 1
  · obtain ⟨k, hk⟩ := parity h.1 h.2
    omega
  · omega

/-- The perimeter loss of the minimizing hull and the double sphere
case together give a strict threshold. -/
theorem hullThreshold (r u area m : ℝ) (hr : 0 < r) (hu : 0 < u)
    (lower : 2*r^2 ≤ area) (loss : r^2 ≤ 2*u*(m-u))
    (hull : area - u^2 ≤ 2*u*(m-u))
    (rigidity : area = 2*r^2 → 2*r ≤ m) :
    3*r < 2*m := by
  by_contra! bad
  have bh := mul_le_mul_of_nonneg_left bad hu.le
  rcases lt_trichotomy u r with h|h|h
  · nlinarith only [lower, hull, bh, mul_pos (sub_pos.mpr h)
      (show 0 < 2*r-u by linarith)]
  · have ae : area = 2*r^2 := by
      subst u
      nlinarith only [lower,hull,bh]
    linarith [rigidity ae]
  · nlinarith only [loss, bh, mul_pos (sub_pos.mpr h)
      (show 0 < 2*u-r by linarith)]

end InverseScattering.ScreenMultiplicity
