module

public import InverseScattering.PairedPullback
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Removing all poles at or below the working energy
The static lift, weak equations, exterior propagation and the trace
estimates are analytic inputs. The coefficient test includes resonance.
-/

public section

set_option autoImplicit false
namespace InverseScattering.UpperPoleWindow

/-- u is the physical coefficient and w the static one. A coefficient
at the working energy may be arbitrarily large. It has no static part. -/
theorem coefficient (lam u w δ : ℝ)
    (pos : 0 ≤ lam) (hd : 0 < δ)
    (weak : (lam - 1) * u = lam * w)
    (window : 1 < lam → lam < 1 + δ → w = 0) :
    u*w ≤ 2*w^2 + (2/δ)*(if 1 < lam ∧ lam < 2 then w^2 else 0) := by
  have eq : (lam - 1)*(u*w) = lam*w^2 := by
    simpa only [mul_assoc, sq] using congrArg (fun x : ℝ => x*w) weak
  rcases lt_trichotomy lam 1 with h|h|h
  · rw [ite_eq_right (fun p => (not_lt_of_ge h.le) p.1), mul_zero, add_zero]
    have hw : u*w ≤ 0 := by
      by_contra! hx
      have neg := mul_neg_of_neg_of_pos (sub_neg.mpr h) hx
      rw [eq] at neg
      exact (not_lt_of_ge (mul_nonneg pos (sq_nonneg w))) neg
    linarith [sq_nonneg w]
  · subst lam
    simp only [sub_self, zero_mul, one_mul] at weak
    simp [← weak]
  by_cases large : 2 ≤ lam
  · rw [ite_eq_right (fun p => (not_lt_of_ge large) p.2), mul_zero, add_zero]
    apply le_of_mul_le_mul_left _ (sub_pos.mpr h)
    rw [eq]
    nlinarith only [mul_nonneg (sub_nonneg.mpr large) (sq_nonneg w)]
  rw [ite_eq_left ⟨h,lt_of_not_ge large⟩]
  by_cases near : lam < 1 + δ
  · simp [window h near]
  have hw : 0 ≤ u*w := by
    apply nonneg_of_mul_nonneg_right _ (sub_pos.mpr h)
    rw [eq]
    exact mul_nonneg pos (sq_nonneg w)
  have bound : u*w ≤ 2/δ*w^2 := by
    rw [div_mul_eq_mul_div, le_div_iff₀ hd]
    nlinarith only [eq, mul_nonneg (sub_nonneg.mpr (le_of_not_gt near)) hw,
      mul_nonneg (sub_nonneg.mpr (lt_of_not_ge large).le) (sq_nonneg w)]
  linarith [sq_nonneg w]

/-- Apply the coefficient estimate before passing to the spectral limit. -/
theorem partialSum {ι : Type*} (s : Finset ι) (lam u w : ι → ℝ)
    (δ : ℝ) (hd : 0 < δ)
    (pos : ∀ i ∈ s, 0 ≤ lam i)
    (weak : ∀ i ∈ s, (lam i - 1)*u i = lam i*w i)
    (window : ∀ i ∈ s, 1 < lam i → lam i < 1 + δ → w i = 0) :
    ∑ i ∈ s, u i*w i ≤ ∑ i ∈ s,
      (2*(w i)^2 + (2/δ)*(if 1 < lam i ∧ lam i < 2 then (w i)^2 else 0)) := by
  exact Finset.sum_le_sum fun i hi =>
    coefficient _ _ _ _ (pos i hi) hd (weak i hi) (window i hi)

/-- Subtracting the low projection only improves the sign. -/
theorem subtractLow {V : Type*} [AddCommGroup V] [Module ℝ V]
    (Q : V →ₗ[ℝ] V →ₗ[ℝ] ℝ) (v p : V) (low : Q p p ≤ 0)
    (weak : Q v p = 0) (adj : Q p v = 0) :
    Q (v-p) (v-p) ≤ Q v v := by
  simp only [map_sub, LinearMap.sub_apply]
  linarith

end InverseScattering.UpperPoleWindow
