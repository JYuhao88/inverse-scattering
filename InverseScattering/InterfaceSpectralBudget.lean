module

public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas

/-! # Radiating rank and the dimension budget across a split -/

public section

set_option autoImplicit false

namespace InverseScattering

variable {K V W X Y : Type*} [Field K]
  [AddCommGroup V] [Module K V] [Module.Finite K V]
  [AddCommGroup W] [Module K W] [Module.Finite K W]
  [AddCommGroup X] [Module K X] [Module.Finite K X]
  [AddCommGroup Y] [Module K Y]

/-- Compare the rank available in an ambient space with the rank of observations on one
part of a split space. In the shell application, the split space contains modes at or
below the given energy. The kernel of its projection onto strictly lower ambient modes
embeds into the nonradiating resonant shell trace space. -/
theorem finrank_split_add_radiatingRank_le (L : V × W →ₗ[K] X) (P : W →ₗ[K] Y)
    (J : LinearMap.ker L →ₗ[K] LinearMap.ker P) (hJ : Function.Injective J) :
    Module.finrank K V + Module.finrank K (LinearMap.range P) ≤ Module.finrank K X := by
  have hKer := J.finrank_le_finrank_of_injective hJ
  have hL := L.finrank_range_add_finrank_ker
  have hP := P.finrank_range_add_finrank_ker
  have hRange : Module.finrank K (LinearMap.range L) ≤ Module.finrank K X :=
    Submodule.finrank_le _
  rw [Module.finrank_prod] at hL
  omega

/-- A single nonzero radiating observation consumes at least one dimension of the
available ambient budget. -/
theorem finrank_split_add_one_le_of_observation (L : V × W →ₗ[K] X) (P : W →ₗ[K] Y)
    (J : LinearMap.ker L →ₗ[K] LinearMap.ker P) (hJ : Function.Injective J)
    {w : W} (hw : P w ≠ 0) :
    Module.finrank K V + 1 ≤ Module.finrank K X := by
  let z : LinearMap.range P := ⟨P w, ⟨w, rfl⟩⟩
  have hz : z ≠ 0 := by
    intro h
    exact hw (congrArg Subtype.val h)
  have hr : 0 < Module.finrank K (LinearMap.range P) :=
    Module.finrank_pos_iff_exists_ne_zero.mpr ⟨z, hz⟩
  have hb := finrank_split_add_radiatingRank_le L P J hJ
  omega

end InverseScattering
