module

public import InverseScattering.BoundaryGeneratorSpace

/-! # Transferring boundary-generator tests between walls -/

public section

set_option autoImplicit false

namespace InverseScattering

variable {𝕜 E F ι : Type*} [Field 𝕜]
  [AddCommGroup E] [Module 𝕜 E] [AddCommGroup F] [Module 𝕜 F]

/-- Intertwining each generator also intertwines every finite derivative word. -/
theorem boundaryDensityTransfer_word
    (K : E →ₗ[𝕜] F) (D : ι → E →ₗ[𝕜] E) (D' : ι → F →ₗ[𝕜] F)
    (hK : ∀ i v, K (D i v) = D' i (K v)) (w : List ι) (v : E) :
    K (boundaryGeneratorWordAction D w v) =
      boundaryGeneratorWordAction D' w (K v) := by
  induction w generalizing v with
  | nil => rfl
  | cons i w ih =>
    change K (boundaryGeneratorWordAction D w (D i v)) =
      boundaryGeneratorWordAction D' w (D' i (K v))
    rw [ih, hK]

/-- An injective transfer reflects membership in the trace space after
any derivative word. -/
theorem boundaryDensityTransfer_word_mem_iff
    (K : E →ₗ[𝕜] F) (D : ι → E →ₗ[𝕜] E) (D' : ι → F →ₗ[𝕜] F)
    (hK : ∀ i v, K (D i v) = D' i (K v)) (hinj : Function.Injective K)
    (T : Submodule 𝕜 E) (w : List ι) (v : E) :
    boundaryGeneratorWordAction D' w (K v) ∈ T.map K ↔
      boundaryGeneratorWordAction D w v ∈ T := by
  rw [← boundaryDensityTransfer_word K D D' hK]
  constructor
  · rintro ⟨u, hu, heq⟩
    exact hinj heq ▸ hu
  · exact Submodule.mem_map_of_mem

/-- Every finite-depth test is unchanged by an injective intertwining
transfer, without any dimension assumption on the trace space. -/
theorem boundaryDensityTransfer_depth_mem_iff
    (K : E →ₗ[𝕜] F) (D : ι → E →ₗ[𝕜] E) (D' : ι → F →ₗ[𝕜] F)
    (hK : ∀ i v, K (D i v) = D' i (K v)) (hinj : Function.Injective K)
    (T : Submodule 𝕜 E) (n : ℕ) (v : E) :
    K v ∈ boundaryGeneratorSpace D' (T.map K) n ↔
      v ∈ boundaryGeneratorSpace D T n := by
  rw [mem_boundaryGeneratorSpace_iff_words, mem_boundaryGeneratorSpace_iff_words]
  exact ⟨fun h w hw => (boundaryDensityTransfer_word_mem_iff K D D' hK hinj T w v).1 (h w hw),
    fun h w hw => (boundaryDensityTransfer_word_mem_iff K D D' hK hinj T w v).2 (h w hw)⟩

/-- The transferred depth space is the full depth space on the other wall,
since the empty word already places its elements in the image of the transfer. -/
theorem boundaryDensityTransfer_depth_map
    (K : E →ₗ[𝕜] F) (D : ι → E →ₗ[𝕜] E) (D' : ι → F →ₗ[𝕜] F)
    (hK : ∀ i v, K (D i v) = D' i (K v)) (hinj : Function.Injective K)
    (T : Submodule 𝕜 E) (n : ℕ) :
    (boundaryGeneratorSpace D T n).map K = boundaryGeneratorSpace D' (T.map K) n := by
  ext y
  constructor
  · rintro ⟨v, hv, rfl⟩
    exact (boundaryDensityTransfer_depth_mem_iff K D D' hK hinj T n v).2 hv
  · intro hy
    have hy0 : y ∈ T.map K :=
      (mem_boundaryGeneratorSpace_iff_words D' (T.map K) n y).1 hy [] (by simp)
    obtain ⟨v, _, rfl⟩ := hy0
    exact ⟨v, (boundaryDensityTransfer_depth_mem_iff K D D' hK hinj T n v).1 hy, rfl⟩

/-- On the agreement space, the outgoing-incoming transfer mismatch
of a differentiated trace is the difference of the two inner generators
applied to the common transferred trace. -/
theorem boundaryDensityTransfer_generator_mismatch
    (Kout Kin : E →ₗ[𝕜] F) (D : E →ₗ[𝕜] E) (Dout Din : F →ₗ[𝕜] F)
    (hout : ∀ v, Kout (D v) = Dout (Kout v))
    (hin : ∀ v, Kin (D v) = Din (Kin v))
    {v : E} (hv : v ∈ LinearMap.ker (Kout - Kin)) :
    (Kout - Kin) (D v) = (Dout - Din) (Kout v) := by
  have hcommon : Kout v = Kin v := sub_eq_zero.mp (LinearMap.mem_ker.mp hv)
  change Kout (D v) - Kin (D v) = Dout (Kout v) - Din (Kout v)
  rw [hout, hin, hcommon]

/-- Testing every outer derivative for transfer agreement is equivalent
to testing equality of the outgoing and incoming transferred word actions
up to the same depth. -/
theorem boundaryDensityTransfer_agreement_depth_iff
    (Kout Kin : E →ₗ[𝕜] F) (D : ι → E →ₗ[𝕜] E)
    (Dout Din : ι → F →ₗ[𝕜] F)
    (hout : ∀ i v, Kout (D i v) = Dout i (Kout v))
    (hin : ∀ i v, Kin (D i v) = Din i (Kin v))
    (n : ℕ) (v : E) :
    v ∈ boundaryGeneratorSpace D (LinearMap.ker (Kout - Kin)) n ↔
      ∀ w : List ι, w.length ≤ n →
        boundaryGeneratorWordAction Dout w (Kout v) =
          boundaryGeneratorWordAction Din w (Kin v) := by
  rw [mem_boundaryGeneratorSpace_iff_words]
  simp only [LinearMap.mem_ker, LinearMap.sub_apply, sub_eq_zero,
    boundaryDensityTransfer_word Kout D Dout hout,
    boundaryDensityTransfer_word Kin D Din hin]

end InverseScattering
