module

public import Mathlib.Analysis.Normed.Field.Basic
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! Algebra in the harmonic-layer two-source flux. -/

public section
set_option autoImplicit false
namespace InverseScattering.TiltFlux

/-- Cleared polynomial identities, Z and the shifted moments may be complex. -/
theorem kernel {R : Type*} [CommRing R] (q z a d t : R) :
    (1-q*z)+(q+1)*z = 1+z ∧
    1-q*z^2-(q-1)*z = (1+z)*(1-q*z) ∧
    2*a*(1-z)*(1-q*z)-(2*a*(1+q*z^2)+(q+1)*d*t) =
      -(q+1)*(2*a*z+d*t) := by
  constructor
  · ring
  constructor <;> ring

/-- Reabsorption for each positive mode after bounding the two neighbours.
Here m=A-|D|, b=|D|, t=1-(j-1)/(jQ). -/
theorem mode (m b k t f p : ℝ)
    (hm : 0 ≤ m) (hb : 0 ≤ b) (hk : k ≤ 2*m) (ht : 0 ≤ t)
    (hu : t ≤ 1) (hf : 0 ≤ f) (hp : 0 ≤ p) :
    k*p*t+(-2*(m+b)+k)*f-2*(m+b)*p+2*b*p ≤ 0 := by
  have hkt := (mul_le_mul_of_nonneg_right hk ht).trans
    (show 2*m*t ≤ 2*m by nlinarith only [mul_nonneg hm (sub_nonneg.mpr hu)])
  have h₁ := mul_le_mul_of_nonneg_right hkt hp
  have h₂ := mul_le_mul_of_nonneg_right (show k ≤ 2*(m+b) by linarith) hf
  linarith only [h₁, h₂]

/-- Tail starts with a₁, reindexed to a 0. -/
theorem tail (a : ℕ → ℝ) (N : ℕ) :
    (a 0)^2 + (a N)^2 ≤
      2*((a N)^2 + ∑ j ∈ Finset.range N, ((a j)^2 - a j * a (j+1))) := by
  induction N with
  | zero => simp; ring_nf; exact le_refl _
  | succ N ih =>
    rw [Finset.sum_range_succ]
    linarith only [ih, sq_nonneg (a N - a (N+1))]

/-- c = tan(tilt)/sqrt(Q-1), and 4Q c² ≤ Q-1. -/
theorem wall (x y c q : ℝ) (hq : 1 ≤ q) (hc : 4*q*c^2 ≤ q-1) :
    (q+1)*x^2 ≤ 2*q*(x^2 - 2*c*x*y + y^2/2) := by
  have h := mul_nonneg (show 0 ≤ q by linarith) (sq_nonneg (y - 2*c*x))
  linarith only [h, mul_le_mul_of_nonneg_right hc (sq_nonneg x)]

end InverseScattering.TiltFlux
