module

public import Mathlib.Analysis.InnerProductSpace.Projection.Submodule

/-! # Orthogonal witnesses for normal trace mismatch -/

public section

open scoped InnerProductSpace

set_option autoImplicit false

namespace InverseScattering

/-- For a trace space admitting orthogonal projection, membership is
equivalent to vanishing against every orthogonal test. -/
theorem mem_trace_iff_orthogonal_tests_vanish
    {𝕜 H : Type*} [RCLike 𝕜] [NormedAddCommGroup H] [InnerProductSpace 𝕜 H]
    (traces : Submodule 𝕜 H) [traces.HasOrthogonalProjection] (g : H) :
    g ∈ traces ↔ ∀ φ ∈ tracesᗮ, ⟪g, φ⟫_𝕜 = 0 := by
  rw [← (tracesᗮ).mem_orthogonal' g, traces.orthogonal_orthogonal]

/-- A boundary test orthogonal to all attainable traces certifies mismatch if
it pairs nontrivially with the prescribed trace. -/
theorem not_mem_of_orthogonal_trace_witness
    {𝕜 H : Type*} [RCLike 𝕜] [NormedAddCommGroup H] [InnerProductSpace 𝕜 H]
    {traces : Submodule 𝕜 H} {g φ : H}
    (orthogonal : φ ∈ tracesᗮ) (detects : ⟪g, φ⟫_𝕜 ≠ 0) :
    g ∉ traces :=
  fun attainable => detects ((traces.mem_orthogonal φ).mp orthogonal g attainable)

/-- The same test bounds the residual against every attainable trace. -/
theorem norm_inner_le_trace_residual
    {𝕜 H : Type*} [RCLike 𝕜] [NormedAddCommGroup H] [InnerProductSpace 𝕜 H]
    {traces : Submodule 𝕜 H} {g φ t : H}
    (orthogonal : φ ∈ tracesᗮ) (attainable : t ∈ traces) :
    ‖⟪g, φ⟫_𝕜‖ ≤ ‖g - t‖ * ‖φ‖ := by
  have vanishes : ⟪t, φ⟫_𝕜 = 0 := (traces.mem_orthogonal φ).mp orthogonal t attainable
  calc
    ‖⟪g, φ⟫_𝕜‖ = ‖⟪g - t, φ⟫_𝕜‖ := by rw [inner_sub_left, vanishes, sub_zero]
    _ ≤ ‖g - t‖ * ‖φ‖ := norm_inner_le_norm (𝕜 := 𝕜) _ _

/-- An approximate orthogonal test bounds the residual after accounting for
its projection onto the trace space. -/
theorem norm_inner_le_projection_trace_residual
    {𝕜 H : Type*} [RCLike 𝕜] [NormedAddCommGroup H] [InnerProductSpace 𝕜 H]
    (traces : Submodule 𝕜 H) [traces.HasOrthogonalProjection] (g φ : H) :
    ‖⟪g, φ⟫_𝕜‖ ≤
      ‖g‖ * ‖traces.starProjection φ‖ +
        ‖g - traces.starProjection g‖ * ‖φ - traces.starProjection φ‖ := by
  have hResidual := norm_inner_le_trace_residual (traces := traces) (g := g)
    (Submodule.sub_starProjection_mem_orthogonal (K := traces) φ)
    (traces.starProjection_apply_mem g)
  calc
    ‖⟪g, φ⟫_𝕜‖ =
        ‖⟪g, traces.starProjection φ⟫_𝕜 + ⟪g, φ - traces.starProjection φ⟫_𝕜‖ := by
      rw [← inner_add_right, add_comm (traces.starProjection φ), sub_add_cancel]
    _ ≤ ‖⟪g, traces.starProjection φ⟫_𝕜‖ + ‖⟪g, φ - traces.starProjection φ⟫_𝕜‖ :=
      norm_add_le _ _
    _ ≤ _ := add_le_add (norm_inner_le_norm (𝕜 := 𝕜) _ _) hResidual

/-- An approximate orthogonal test certifies mismatch when its pairing with
the prescribed trace exceeds the bound for its projection. -/
theorem not_mem_of_approximate_trace_witness
    {𝕜 H : Type*} [RCLike 𝕜] [NormedAddCommGroup H] [InnerProductSpace 𝕜 H]
    {traces : Submodule 𝕜 H} [traces.HasOrthogonalProjection] {g φ : H}
    (detects : ‖g‖ * ‖traces.starProjection φ‖ < ‖⟪g, φ⟫_𝕜‖) :
    g ∉ traces := by
  intro hg
  have hbound := norm_inner_le_projection_trace_residual traces g φ
  rw [(Submodule.starProjection_eq_self_iff (K := traces)).mpr hg, sub_self, norm_zero,
    zero_mul, add_zero] at hbound
  exact (not_lt_of_ge hbound) detects

end InverseScattering
