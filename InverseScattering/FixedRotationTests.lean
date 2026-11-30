module

public import Mathlib.Analysis.InnerProductSpace.Projection.Submodule
import Mathlib.Tactic.Ring

/-! # A quantitative two-trace bound from a skew moment -/

public section

open scoped InnerProductSpace

set_option autoImplicit false

namespace InverseScattering

variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H]

/-- A skew linear map may be unbounded on the ambient inner product space.
Its restriction to the attainable trace subspace controls the distance test. -/
theorem abs_skew_moment_le_trace_distances
    (D : H →ₗ[ℝ] H) (T : Submodule ℝ H) [T.HasOrthogonalProjection]
    (hSkew : ∀ x y : H, ⟪x, D y⟫_ℝ = -⟪D x, y⟫_ℝ)
    (hZero : ∀ x ∈ T, ∀ y ∈ T, ⟪x, D y⟫_ℝ = 0) {C : ℝ}
    (hC : 0 ≤ C) (hBound : ∀ x ∈ T, ‖D x‖ ≤ C * ‖x‖) (g h : H) :
    |⟪h, D g⟫_ℝ| ≤ ‖D g‖ * Metric.infDist h T + C * ‖h‖ * Metric.infDist g T := by
  have hPh : T.starProjection h ∈ T := T.starProjection_apply_mem h
  have hPg : T.starProjection g ∈ T := T.starProjection_apply_mem g
  have hDecompose : ⟪h, D g⟫_ℝ =
      ⟪h - T.starProjection h, D g⟫_ℝ - ⟪D (T.starProjection h), g - T.starProjection g⟫_ℝ := by
    rw [inner_sub_left, inner_sub_right]
    have hVanishing := hZero _ hPh _ hPg
    rw [hSkew (T.starProjection h) (T.starProjection g), neg_eq_zero] at hVanishing
    rw [hVanishing, sub_zero, hSkew (T.starProjection h) g]
    ring
  rw [← Real.norm_eq_abs, hDecompose, ← T.dist_starProjection_eq_infDist h,
    ← T.dist_starProjection_eq_infDist g, dist_eq_norm, dist_eq_norm]
  have hDPh : ‖D (T.starProjection h)‖ ≤ C * ‖h‖ :=
    (hBound _ hPh).trans (mul_le_mul_of_nonneg_left (T.norm_starProjection_apply_le h) hC)
  calc
    _ ≤ ‖⟪h - T.starProjection h, D g⟫_ℝ‖ +
        ‖⟪D (T.starProjection h), g - T.starProjection g⟫_ℝ‖ := norm_sub_le _ _
    _ ≤ ‖h - T.starProjection h‖ * ‖D g‖ +
        ‖D (T.starProjection h)‖ * ‖g - T.starProjection g‖ :=
      add_le_add (norm_inner_le_norm _ _) (norm_inner_le_norm _ _)
    _ ≤ _ := by
      rw [mul_comm ‖h - T.starProjection h‖]
      exact add_le_add_right (mul_le_mul_of_nonneg_right hDPh (norm_nonneg _))
        (‖D g‖ * ‖h - T.starProjection h‖)

/-- The normalized skew moment bounds the larger trace distance from below. -/
theorem skew_moment_div_le_max_trace_distance
    (D : H →ₗ[ℝ] H) (T : Submodule ℝ H) [T.HasOrthogonalProjection]
    (hSkew : ∀ x y : H, ⟪x, D y⟫_ℝ = -⟪D x, y⟫_ℝ)
    (hZero : ∀ x ∈ T, ∀ y ∈ T, ⟪x, D y⟫_ℝ = 0) {C : ℝ}
    (hC : 0 ≤ C) (hBound : ∀ x ∈ T, ‖D x‖ ≤ C * ‖x‖) (g h : H)
    (hDen : 0 < ‖D g‖ + C * ‖h‖) :
    |⟪h, D g⟫_ℝ| / (‖D g‖ + C * ‖h‖) ≤ max (Metric.infDist g T) (Metric.infDist h T) := by
  apply (div_le_iff₀ hDen).2
  refine (abs_skew_moment_le_trace_distances D T hSkew hZero hC hBound g h).trans ?_
  have hg := le_max_left (Metric.infDist g T) (Metric.infDist h T)
  have hh := le_max_right (Metric.infDist g T) (Metric.infDist h T)
  calc
    _ ≤ ‖D g‖ * max (Metric.infDist g T) (Metric.infDist h T) +
        C * ‖h‖ * max (Metric.infDist g T) (Metric.infDist h T) :=
      add_le_add (mul_le_mul_of_nonneg_left hh (norm_nonneg _))
        (mul_le_mul_of_nonneg_left hg (mul_nonneg hC (norm_nonneg _)))
    _ = _ := by ring

end InverseScattering
