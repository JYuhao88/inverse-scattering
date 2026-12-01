module

public import Mathlib.LinearAlgebra.FiniteDimensional.Basic

/-! # Disjoint-range perturbations and synthesis of singular inputs -/

public section

set_option autoImplicit false

namespace InverseScattering

/-- A nonzero perturbation through a disjoint range adds no cancellation.
The kernel consists precisely of the vectors killed by both maps. -/
theorem ker_add_smul_eq_inf_of_disjoint_range
    {K V W : Type*} [Field K]
    [AddCommGroup V] [Module K V] [AddCommGroup W] [Module K W]
    (D P : V →ₗ[K] W) {c : K} (hc : c ≠ 0)
    (hRange : Disjoint (LinearMap.range D) (LinearMap.range P)) :
    LinearMap.ker (D + c • P) = LinearMap.ker D ⊓ LinearMap.ker P := by
  ext x
  constructor
  · intro hx
    have he : D x + c • P x = 0 := LinearMap.mem_ker.mp hx
    have hd : D x = -(c • P x) := eq_neg_of_add_eq_zero_left he
    have hdP : D x ∈ LinearMap.range P := by
      rw [hd]
      exact (LinearMap.range P).neg_mem ((LinearMap.range P).smul_mem c ⟨x, rfl⟩)
    have hdx : D x = 0 := Submodule.disjoint_def.mp hRange (D x) ⟨x, rfl⟩ hdP
    have hpx : P x = 0 := by
      rw [hdx, zero_add] at he
      exact (smul_eq_zero.mp he).resolve_left hc
    exact ⟨LinearMap.mem_ker.mpr hdx, LinearMap.mem_ker.mpr hpx⟩
  · rintro ⟨hd, hp⟩
    apply LinearMap.mem_ker.mpr
    change D x + c • P x = 0
    rw [LinearMap.mem_ker.mp hd, LinearMap.mem_ker.mp hp, smul_zero, add_zero]

/-- If the update is injective on the original kernel, disjointness of the
ranges makes the updated operator injective on its whole input space. -/
theorem injective_add_smul_of_disjoint_range_and_ker
    {K V W : Type*} [Field K]
    [AddCommGroup V] [Module K V] [AddCommGroup W] [Module K W]
    (D P : V →ₗ[K] W) {c : K} (hc : c ≠ 0)
    (hRange : Disjoint (LinearMap.range D) (LinearMap.range P))
    (hKer : Disjoint (LinearMap.ker D) (LinearMap.ker P)) :
    Function.Injective (D + c • P) := by
  apply LinearMap.ker_eq_bot.mp
  rw [ker_add_smul_eq_inf_of_disjoint_range D P hc hRange]
  exact hKer.eq_bot

/-- An injective operator on the larger incidence space does not permit
the output of a singular input to be synthesized from the regular subspace. -/
theorem not_mem_map_of_injective_of_not_mem
    {K V W : Type*} [Field K]
    [AddCommGroup V] [Module K V] [AddCommGroup W] [Module K W]
    (F : V →ₗ[K] W) (hF : Function.Injective F) (reg : Submodule K V)
    {a : V} (ha : a ∉ reg) : F a ∉ reg.map F := by
  rintro ⟨v, hv, he⟩
  exact ha (hF he ▸ hv)

end InverseScattering
