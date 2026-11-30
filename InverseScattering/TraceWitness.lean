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

end InverseScattering
