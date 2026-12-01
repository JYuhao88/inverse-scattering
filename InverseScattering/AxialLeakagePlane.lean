module

public import Mathlib.Analysis.Normed.Group.Quotient
public import Mathlib.LinearAlgebra.FiniteDimensional.Basic
public import Mathlib.LinearAlgebra.Quotient.Basic

/-! # The one-dimensional leakage of a two-generator shell plane -/

public noncomputable section

set_option autoImplicit false

namespace InverseScattering

section Algebra

variable {𝕜 E F : Type*} [Field 𝕜]
  [AddCommGroup E] [Module 𝕜 E] [AddCommGroup F] [Module 𝕜 F]

/-- In the target quotient, only the coefficient of the second generator
contributes if the first generator's image belongs to the target submodule. -/
theorem axialLeakage_quotient_apply (D : E →ₗ[𝕜] F) (W : Submodule 𝕜 F)
    {q c : E} (hq : D q ∈ W) (a b : 𝕜) :
    W.mkQ (D (a • q + b • c)) = b • W.mkQ (D c) := by
  have hqzero : W.mkQ (D q) = 0 := (Submodule.Quotient.mk_eq_zero W).2 hq
  simp only [map_add, map_smul, hqzero, smul_zero, zero_add]

/-- Within the two-generator plane, the vectors whose derivative remains
in the target submodule form exactly the span of the first generator. -/
theorem axialLeakage_plane_inf_comap (D : E →ₗ[𝕜] F) (W : Submodule 𝕜 F)
    {q c : E} (hq : D q ∈ W) (hc : D c ∉ W) :
    Submodule.span 𝕜 ({q, c} : Set E) ⊓ W.comap D =
      Submodule.span 𝕜 ({q} : Set E) := by
  have hcn : W.mkQ (D c) ≠ 0 := fun h => hc ((Submodule.Quotient.mk_eq_zero W).1 h)
  ext g
  constructor
  · rintro ⟨hg, hDg⟩
    obtain ⟨a, b, rfl⟩ := Submodule.mem_span_pair.mp hg
    have hz : W.mkQ (D (a • q + b • c)) = 0 :=
      (Submodule.Quotient.mk_eq_zero W).2 hDg
    rw [axialLeakage_quotient_apply D W hq] at hz
    have hb : b = 0 := (smul_eq_zero.mp hz).resolve_right hcn
    exact Submodule.mem_span_singleton.mpr ⟨a, by simp [hb]⟩
  · intro hg
    obtain ⟨a, rfl⟩ := Submodule.mem_span_singleton.mp hg
    exact ⟨Submodule.mem_span_pair.mpr ⟨a, 0, by simp⟩,
      show D (a • q) ∈ W by rw [map_smul]; exact W.smul_mem a hq⟩

/-- The quotient leakage range is spanned by the class of the second
generator's derivative. -/
theorem axialLeakage_plane_map_quotient (D : E →ₗ[𝕜] F) (W : Submodule 𝕜 F)
    {q c : E} (hq : D q ∈ W) :
    (Submodule.span 𝕜 ({q, c} : Set E)).map (W.mkQ.comp D) =
      Submodule.span 𝕜 ({W.mkQ (D c)} : Set (F ⧸ W)) := by
  have hqzero : W.mkQ (D q) = 0 := (Submodule.Quotient.mk_eq_zero W).2 hq
  rw [Submodule.map_span]
  simp only [Set.image_insert_eq, Set.image_singleton, LinearMap.comp_apply, hqzero,
    Submodule.span_insert_zero]

/-- If the second generator's derivative lies outside the target submodule,
then the quotient leakage range has dimension one. -/
theorem axialLeakage_plane_quotient_finrank (D : E →ₗ[𝕜] F) (W : Submodule 𝕜 F)
    {q c : E} (hq : D q ∈ W) (hc : D c ∉ W) :
    Module.finrank 𝕜 ((Submodule.span 𝕜 ({q, c} : Set E)).map (W.mkQ.comp D)) = 1 := by
  rw [axialLeakage_plane_map_quotient D W hq]
  exact finrank_span_singleton (fun h => hc ((Submodule.Quotient.mk_eq_zero W).1 h))

end Algebra

/-- The distance to the target submodule is exactly the norm of the leaking
coefficient times the distance of the second generator's derivative. -/
theorem axialLeakage_infDist_apply {𝕜 E F : Type*} [NormedField 𝕜]
    [AddCommGroup E] [Module 𝕜 E] [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    (D : E →ₗ[𝕜] F) (W : Submodule 𝕜 F) {q c : E} (hq : D q ∈ W) (a b : 𝕜) :
    Metric.infDist (D (a • q + b • c)) (W : Set F) =
      ‖b‖ * Metric.infDist (D c) (W : Set F) := by
  have norm_quotient (f : F) : ‖W.mkQ f‖ = Metric.infDist f (W : Set F) :=
    QuotientAddGroup.norm_mk (S := W.toAddSubgroup) f
  rw [← norm_quotient, ← norm_quotient, axialLeakage_quotient_apply D W hq, norm_smul]

end InverseScattering
