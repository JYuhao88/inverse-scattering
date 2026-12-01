module

public import Mathlib.Analysis.Normed.Affine.AddTorsor
public import Mathlib.Geometry.Euclidean.Angle.Unoriented.Basic
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-! # An inscribed ball at a two-wall contact -/

@[expose] public section

open scoped InnerProductSpace
open InnerProductGeometry

namespace InverseScattering

section NormedSpace

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- Two radius-r inscribed balls contain a ball about the midpoint of their centers. -/
theorem contact_overlap_ball {D₁ D₂ : Set E} {c₁ c₂ : E} {r : ℝ}
    (h₁ : Metric.ball c₁ r ⊆ D₁) (h₂ : Metric.ball c₂ r ⊆ D₂) :
    Metric.ball (midpoint ℝ c₁ c₂) (r - dist c₁ c₂ / 2) ⊆ D₁ ∩ D₂ := by
  intro x hx
  change dist x (midpoint ℝ c₁ c₂) < r - dist c₁ c₂ / 2 at hx
  have hleft : dist (midpoint ℝ c₁ c₂) c₁ = dist c₁ c₂ / 2 := by
    rw [dist_midpoint_left]
    norm_num [Real.norm_eq_abs, div_eq_mul_inv, mul_comm]
  have hright : dist (midpoint ℝ c₁ c₂) c₂ = dist c₁ c₂ / 2 := by
    rw [dist_midpoint_right]
    norm_num [Real.norm_eq_abs, div_eq_mul_inv, mul_comm]
  refine ⟨h₁ ?_, h₂ ?_⟩
  · change dist x c₁ < r
    linarith [dist_triangle x (midpoint ℝ c₁ c₂) c₁]
  · change dist x c₂ < r
    linarith [dist_triangle x (midpoint ℝ c₁ c₂) c₂]

/-- The cosine separation bound gives an explicit common inscribed radius. -/
theorem contact_overlap_ball_of_center_dist_le {D₁ D₂ : Set E} {c₁ c₂ : E} {r M : ℝ}
    (h₁ : Metric.ball c₁ r ⊆ D₁) (h₂ : Metric.ball c₂ r ⊆ D₂)
    (hd : dist c₁ c₂ ≤ 2 * r * Real.cos (Real.pi / (2 * M))) :
    Metric.ball (midpoint ℝ c₁ c₂) (r * (1 - Real.cos (Real.pi / (2 * M)))) ⊆ D₁ ∩ D₂ := by
  refine Set.Subset.trans (Metric.ball_subset_ball ?_) (contact_overlap_ball h₁ h₂)
  linarith only [hd]

end NormedSpace

section InnerProductSpace

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

/-- The centers of two tangent balls at a common point are separated by the
chord of the angle between the two outward unit normals. -/
theorem contact_center_dist_eq_two_mul_sin_half_angle {p n₁ n₂ : E} {r : ℝ}
    (hr : 0 ≤ r) (h₁ : ‖n₁‖ = 1) (h₂ : ‖n₂‖ = 1) :
    dist (p - r • n₁) (p - r • n₂) = 2 * r * Real.sin (angle n₁ n₂ / 2) := by
  have hcos : Real.cos (angle n₁ n₂) = ⟪n₁, n₂⟫_ℝ := by
    simp [cos_angle, h₁, h₂]
  have hnonneg : 0 ≤ Real.sin (angle n₁ n₂ / 2) :=
    Real.sin_nonneg_of_nonneg_of_le_pi (by linarith [angle_nonneg n₁ n₂])
      (by linarith [angle_le_pi n₁ n₂, Real.pi_pos])
  have hnorm : ‖n₁ - n₂‖ = 2 * Real.sin (angle n₁ n₂ / 2) := by
    apply (sq_eq_sq₀ (norm_nonneg _) (mul_nonneg (by norm_num) hnonneg)).mp
    rw [norm_sub_sq_real, h₁, h₂, ← hcos]
    have hdouble := Real.cos_two_mul_eq_one_sub (angle n₁ n₂ / 2)
    rw [show 2 * (angle n₁ n₂ / 2) = angle n₁ n₂ by ring] at hdouble
    nlinarith only [hdouble]
  have hdiff : (p - r • n₁) - (p - r • n₂) = r • (n₂ - n₁) := by
    rw [smul_sub]
    abel
  rw [dist_eq_norm, hdiff, norm_smul, Real.norm_of_nonneg hr, norm_sub_rev n₂ n₁, hnorm]
  ring

/-- An upper bound on the contact angle gives the explicit overlap ball
at the midpoint of the two inward offsets of the contact point. -/
theorem contact_overlap_ball_of_angle_le {D₁ D₂ : Set E} {p n₁ n₂ : E} {r M : ℝ}
    (hr : 0 ≤ r) (hM : 1 ≤ M)
    (hn₁ : ‖n₁‖ = 1) (hn₂ : ‖n₂‖ = 1)
    (h₁ : Metric.ball (p - r • n₁) r ⊆ D₁) (h₂ : Metric.ball (p - r • n₂) r ⊆ D₂)
    (hangle : angle n₁ n₂ ≤ Real.pi - Real.pi / M) :
    Metric.ball (midpoint ℝ (p - r • n₁) (p - r • n₂))
      (r * (1 - Real.cos (Real.pi / (2 * M)))) ⊆ D₁ ∩ D₂ := by
  apply contact_overlap_ball_of_center_dist_le h₁ h₂
  rw [contact_center_dist_eq_two_mul_sin_half_angle hr hn₁ hn₂]
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  rw [← Real.sin_pi_div_two_sub]
  have hhalf : (Real.pi / M) / 2 = Real.pi / (2 * M) := by rw [div_div, mul_comm M]
  exact Real.sin_le_sin_of_le_of_le_pi_div_two
    (by linarith [angle_nonneg n₁ n₂, Real.pi_pos])
    (sub_le_self _ (div_nonneg Real.pi_pos.le (by positivity)))
    (by linarith)

end InnerProductSpace

end InverseScattering
