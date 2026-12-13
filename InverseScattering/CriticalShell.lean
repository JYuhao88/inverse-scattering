module

public import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Rigidity at the second Dirichlet threshold

These are consequences of real phase projection inequalities and of
orthonormality. The PDE limits and the boundary inequalities are inputs.
-/

public section

open scoped InnerProductSpace
set_option autoImplicit false
namespace InverseScattering

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

/-- If every scalar projection of the observed pressure lies between
zero and the corresponding modal projection, one attenuation suffices
for the entire real multiplet. This includes the zero modal vector. -/
theorem critical_pressure_segment (p q : E)
    (h : ∀ v : E, ⟪v,p⟫_ℝ ^ 2 ≤ ⟪v,p⟫_ℝ * ⟪v,q⟫_ℝ) :
    ∃ b : ℝ, 0 ≤ b ∧ b ≤ 1 ∧ p = b • q := by
  have perp : ∀ v : E, ⟪v,q⟫_ℝ = 0 → ⟪v,p⟫_ℝ = 0 := by
    intro v hv
    have ht := h v
    rw [hv, mul_zero] at ht
    nlinarith [sq_nonneg ⟪v,p⟫_ℝ]
  by_cases hz : q = 0
  · subst q
    have hp := perp p (inner_zero_right p)
    exact ⟨0, le_rfl, zero_le_one, by rw [zero_smul]; exact inner_self_eq_zero.mp hp⟩
  have hq : 0 < ⟪q,q⟫_ℝ := by
    rw [real_inner_self_eq_norm_sq]
    exact pow_pos (norm_pos_iff.mpr hz) 2
  have hpq : 0 ≤ ⟪q,p⟫_ℝ := by
    by_contra! hn
    have hn' := mul_neg_of_neg_of_pos hn hq
    exact (not_lt_of_ge (sq_nonneg _)) (lt_of_le_of_lt (h q) hn')
  have hle : ⟪q,p⟫_ℝ ≤ ⟪q,q⟫_ℝ := by
    by_contra! hn
    have ht := mul_lt_mul_of_pos_left hn (hq.trans hn)
    nlinarith [h q]
  let b : ℝ := ⟪q,p⟫_ℝ / ⟪q,q⟫_ℝ
  refine ⟨b, div_nonneg hpq hq.le, (div_le_iff₀ hq).2 (by simpa using hle), ?_⟩
  have hn : ⟪p - b • q,q⟫_ℝ = 0 := by
    rw [inner_sub_left, real_inner_smul_left, real_inner_comm q p]
    exact sub_eq_zero.mpr (div_mul_cancel₀ _ hq.ne').symm
  apply sub_eq_zero.mp
  apply (inner_self_eq_zero (𝕜 := ℝ)).mp
  rw [inner_sub_right, real_inner_smul_right, hn, perp _ hn, mul_zero, sub_zero]

/-- A unit phase is a linear combination of the two normalized columns.
This Euclidean inequality makes the lower bound simultaneous in phase. -/
theorem critical_phase_lower_bound (a b r s t u : ℝ)
    (h : (a*r + b*t)^2 + (a*s + b*u)^2 = 1) :
    1 ≤ (a^2 + b^2) * (r^2 + s^2 + t^2 + u^2) := by
  rw [← h]
  have hid : (a^2 + b^2) * (r^2 + s^2 + t^2 + u^2) =
      (a*r + b*t)^2 + (a*s + b*u)^2 + ((a*t - b*r)^2 + (a*u - b*s)^2) := by ring
  rw [hid]
  exact le_add_of_nonneg_right (add_nonneg (sq_nonneg _) (sq_nonneg _))

/-- The two-column gradient defect underlying the ground-gap argument,
in its denominator-free form. -/
theorem critical_gradient_defect (a b : ℝ) (u v : E) :
    (a^2 + b^2) * (‖u‖^2 + ‖v‖^2) =
      ‖a • u + b • v‖^2 + ‖a • v - b • u‖^2 := by
  rw [norm_add_sq_real, norm_sub_sq_real, real_inner_smul_left,
      real_inner_smul_right, real_inner_smul_left, real_inner_smul_right,
      real_inner_comm v u]
  simp only [norm_smul, Real.norm_eq_abs, mul_pow, sq_abs]
  ring

end InverseScattering
