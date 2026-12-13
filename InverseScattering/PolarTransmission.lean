module

public import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Sign suppression and polar output dimension

Discrete energy loss in the thin layers, a normal-segment bound and the
finite-dimensional obstruction to a single local resonant direction.
Analytic input bounds are explicit hypotheses.
-/

public section
open scoped InnerProductSpace
set_option autoImplicit false
namespace InverseScattering

/-- A wrong sign at depth t, with trace cost u and normal energy v²,
forces t to lie within the indicated one-dimensional budget. -/
theorem sign_depth_cost (B t u v s : ℝ) (hp : 0 < B)
    (ht : s^2 = t) (h : B*t ≤ u + s*v) :
    B^2*t ≤ 2*B*u + v^2 := by
  have ha := sq_nonneg (B*s-v)
  have hb := mul_le_mul_of_nonneg_left h hp.le
  nlinarith only [ha, hb, congrArg (fun x => B^2*x) ht]

/-- Good layers give a strict contraction, all other layers preserve
monotonicity. The count is taken in the outward direction. -/
theorem sign_layer_product (E : ℕ → ℝ) (g : ℕ → ℕ) (C : ℝ)
    (hC : 0 < C) (base : g 0 = 0)
    (step : ∀ j, (g (j+1) = g j ∧ E j ≤ E (j+1)) ∨
      (g (j+1) = g j + 1 ∧ E j ≤ C * (E (j+1) - E j))) (n : ℕ) :
    E 0 ≤ (C/(1+C)) ^ (g n) * E n := by
  have h := add_pos zero_lt_one hC
  have hn := div_nonneg hC.le h.le
  induction n with
  | zero => simp [base]
  | succ n ih =>
    rcases step n with ⟨hg,hl⟩|⟨hg,hl⟩
    · rw [hg]
      exact ih.trans (mul_le_mul_of_nonneg_left hl (pow_nonneg hn _))
    · rw [hg, pow_succ, mul_assoc]
      have hb : E n ≤ C/(1+C) * E (n+1) := by
        rw [div_mul_eq_mul_div, le_div_iff₀ h]
        linarith
      exact ih.trans (mul_le_mul_of_nonneg_left hb (pow_nonneg hn _))

/-- The interpolation remainder stays controlled after division by
the polynomial of the poles outside the deleted disk. -/
theorem polar_quotient_bound (r d x A B : ℝ) (N : ℕ) (hr : 0 < r)
    (hb : 0 ≤ B) (hd : r^N ≤ d)
    (h : d*x ≤ A*d/r + B*r^(N+1)) :
    x ≤ A/r + B*r := by
  have hp := (pow_pos hr N).trans_le hd
  apply le_of_mul_le_mul_left _ hp
  have he := mul_le_mul_of_nonneg_left hd (mul_nonneg hb hr.le)
  rw [pow_succ] at h
  rw [mul_add, ← mul_div_assoc, mul_comm d A]
  exact h.trans (add_le_add le_rfl (by linarith only [he]))

/-- If a two-dimensional family is amplified in every complex
direction, it cannot be small on the orthogonal complement of just
one vector. The case of no polar directions uses p = 0. -/
theorem polar_one_direction_impossible {E : Type*}
    [NormedAddCommGroup E] [InnerProductSpace ℂ E] (p u v : E)
    (M m : ℝ) (hgap : m < M)
    (large : ∀ a b : ℂ, M*(‖a‖^2+‖b‖^2) ≤ ‖a • u+b • v‖^2)
    (small : ∀ a b : ℂ, ⟪p, a • u+b • v⟫_ℂ = 0 →
       ‖a • u+b • v‖^2 ≤ m*(‖a‖^2+‖b‖^2)) : False := by
  have kill : ∀ a b : ℂ, a ≠ 0 → ⟪p, a • u+b • v⟫_ℂ = 0 → False := by
    intro a b ha hh
    have pos := add_pos_of_pos_of_nonneg (pow_pos (norm_pos_iff.mpr ha) 2) (sq_nonneg ‖b‖)
    exact (not_lt_of_ge ((large a b).trans (small a b hh)))
      (mul_lt_mul_of_pos_right hgap pos)
  by_cases h : ⟪p,v⟫_ℂ = 0
  · have hh : ⟪p, (0:ℂ) • u + (1:ℂ) • v⟫_ℂ = 0 := by simpa using h
    have hc := (large 0 1).trans (small 0 1 hh)
    simp at hc
    exact (not_lt_of_ge hc) hgap
  · apply kill ⟪p,v⟫_ℂ (-⟪p,u⟫_ℂ) h
    rw [inner_add_right, inner_smul_right, inner_smul_right]
    ring

end InverseScattering
