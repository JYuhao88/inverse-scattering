module

public import InverseScattering.BoundaryGeneratorSpace
public import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
import Mathlib.Order.Minimal

/-! # Common eigenvectors in the stable differential core

The ambient space may be infinite-dimensional. The differentiation model,
the Helmholtz relation, and any conjugation or observation hypotheses must
be supplied by the application. Commutation is needed only on the core.
-/

public section

set_option autoImplicit false

namespace InverseScattering

variable {ι W : Type*} [AddCommGroup W] [Module ℂ W]

/-- The finite word test at depth dim E, using the existing descending spaces. -/
noncomputable abbrev differentialCore (D : ι → Module.End ℂ W) (E : Submodule ℂ W) :=
  boundaryGeneratorSpace D E (Module.finrank ℂ E)

/-- The stable space is the largest simultaneous invariant subspace of E.
This step does not need commutation. -/
theorem isGreatest_differentialCore (D : ι → Module.End ℂ W) (E : Submodule ℂ W)
    [FiniteDimensional ℂ E] :
    IsGreatest {U : Submodule ℂ W | U ≤ E ∧ ∀ i, ∀ x ∈ U, D i x ∈ U}
      (differentialCore D E) := by
  refine ⟨⟨boundaryGeneratorSpace_antitone D E (Nat.zero_le _), ?_⟩, ?_⟩
  · exact fun i _ hx => boundaryGeneratorSpace_mem_of_mem_stable D E hx i
  · exact fun U hU => le_boundaryGeneratorSpace_of_invariant D E U hU.1 hU.2 _

/-- For a joint eigenvector, membership in the input and in its core agree. -/
theorem jointEigenvector_mem_differentialCore_iff
    {D : ι → Module.End ℂ W} (E : Submodule ℂ W) {x : W}
    {χ : ι → ℂ} (hEig : ∀ i, D i x = χ i • x) :
    x ∈ differentialCore D E ↔ x ∈ E :=
  ⟨fun hx => boundaryGeneratorSpace_antitone D E (Nat.zero_le _) hx,
   fun hx => mem_boundaryGeneratorSpace_of_joint_eigenvector D E hx χ hEig _⟩

/-- Choose a nonzero invariant subspace of minimal dimension. Each restricted
eigenspace is again invariant, hence is the whole minimal subspace. This
works even for an infinite family of generators. -/
theorem exists_jointEigenvector_of_invariant
    (D : ι → Module.End ℂ W) (U : Submodule ℂ W) [FiniteDimensional ℂ U]
    (hU : U ≠ ⊥) (hInv : ∀ i, ∀ x ∈ U, D i x ∈ U)
    (hComm : ∀ i j, ∀ x ∈ U, D i (D j x) = D j (D i x)) :
    ∃ (x : W) (χ : ι → ℂ), x ∈ U ∧ x ≠ 0 ∧ ∀ i, D i x = χ i • x := by
  let P := fun F : Submodule ℂ W => F ≤ U ∧ F ≠ ⊥ ∧ ∀ i, ∀ x ∈ F, D i x ∈ F
  obtain ⟨F, ⟨hFU, hF, hFinv⟩, hMin⟩ := exists_minimalFor_of_wellFoundedLT
    P (fun F => Module.finrank ℂ F) ⟨U, le_rfl, hU, hInv⟩
  let _ : FiniteDimensional ℂ F :=
    Module.Finite.of_injective (Submodule.inclusion hFU) (Submodule.inclusion_injective hFU)
  let _ : Nontrivial F := Submodule.nontrivial_iff_ne_bot.mpr hF
  have hScalar (i : ι) : ∃ μ : ℂ, ∀ x ∈ F, D i x = μ • x := by
    let f : Module.End ℂ F := (D i).restrict (hFinv i)
    obtain ⟨μ, hμ⟩ := f.exists_eigenvalue
    obtain ⟨y, hy⟩ := hμ.exists_hasEigenvector
    have hyEq : D i y = μ • (y : W) :=
      congrArg (fun z : F => (z : W)) hy.apply_eq_smul
    let G := F ⊓ Module.End.eigenspace (D i) μ
    have hGF : G ≤ F := inf_le_left
    have hG : P G := by
      refine ⟨hGF.trans hFU, ?_, ?_⟩
      · exact G.ne_bot_iff.mpr ⟨(y : W), ⟨y.property,
          Module.End.mem_eigenspace_iff.mpr hyEq⟩, fun h => hy.2 (Subtype.ext h)⟩
      · intro j x hx
        refine ⟨hFinv j x hx.1, Module.End.mem_eigenspace_iff.mpr ?_⟩
        rw [hComm i j x (hFU hx.1), Module.End.mem_eigenspace_iff.mp hx.2, map_smul]
    have hEq : G = F := by
      by_contra hne
      have hlt := Submodule.finrank_lt_finrank_of_lt (lt_of_le_of_ne hGF hne)
      exact hlt.not_ge (hMin hG hlt.le)
    refine ⟨μ, fun x hx => Module.End.mem_eigenspace_iff.mp ?_⟩
    exact (show x ∈ G from hEq.symm ▸ hx).2
  choose χ hχ using hScalar
  obtain ⟨x, hx, hx0⟩ := Submodule.exists_mem_ne_zero_of_ne_bot hF
  exact ⟨x, χ, hFU hx, hx0, fun i => hχ i x hx⟩

/-- A nonzero stable space is equivalent to a common eigenvector in the
original finite-dimensional space. Only commutation on the core is used. -/
theorem differentialCore_ne_bot_iff_jointEigenvector
    (D : ι → Module.End ℂ W) (E : Submodule ℂ W) [FiniteDimensional ℂ E]
    (hComm : ∀ i j, ∀ x ∈ differentialCore D E, D i (D j x) = D j (D i x)) :
    differentialCore D E ≠ ⊥ ↔
      ∃ (x : W) (χ : ι → ℂ), x ∈ E ∧ x ≠ 0 ∧ ∀ i, D i x = χ i • x := by
  obtain ⟨hLE, hInv⟩ := (isGreatest_differentialCore D E).1
  let _ : FiniteDimensional ℂ (differentialCore D E) :=
    Module.Finite.of_injective (Submodule.inclusion hLE) (Submodule.inclusion_injective hLE)
  constructor
  · intro h
    obtain ⟨x, χ, hx, hx0, hEig⟩ :=
      exists_jointEigenvector_of_invariant D _ h hInv hComm
    exact ⟨x, χ, hLE hx, hx0, hEig⟩
  · rintro ⟨x, χ, hx, hx0, hEig⟩
    exact (differentialCore D E).ne_bot_iff.mpr
      ⟨x, (jointEigenvector_mem_differentialCore_iff E hEig).mpr hx, hx0⟩

/-- Global pairwise commutation is a sufficient special case. -/
theorem differentialCore_ne_bot_iff_jointEigenvector_of_pairwise
    (D : ι → Module.End ℂ W) (E : Submodule ℂ W) [FiniteDimensional ℂ E]
    (hComm : Pairwise fun i j => Commute (D i) (D j)) :
    differentialCore D E ≠ ⊥ ↔
      ∃ (x : W) (χ : ι → ℂ), x ∈ E ∧ x ≠ 0 ∧ ∀ i, D i x = χ i • x := by
  apply differentialCore_ne_bot_iff_jointEigenvector
  intro i j x _
  by_cases h : i = j
  · rw [h]
  · exact congrArg (fun f : Module.End ℂ W => f x) (hComm h).eq

/-- The quadratic form is bilinear, without complex conjugation. -/
theorem sum_sq_jointEigenvalues_of_helmholtz
    {D : Fin 3 → Module.End ℂ W} {k : ℝ} {x : W} {χ : Fin 3 → ℂ}
    (hx : x ≠ 0) (hEig : ∀ i, D i x = χ i • x)
    (hHelm : ∑ i, D i (D i x) = -((k : ℂ) ^ 2) • x) :
    ∑ i, χ i ^ 2 = -((k : ℂ) ^ 2) := by
  apply smul_left_injective ℂ hx
  change (∑ i, χ i ^ 2) • x = -((k : ℂ) ^ 2) • x
  rw [Finset.sum_smul, ← hHelm]
  exact Finset.sum_congr rfl fun i _ => by rw [hEig i, map_smul, hEig i, smul_smul, sq]

/-- Finite word tests detect a nonzero joint eigenvector with a Helmholtz
spectral parameter. This asserts no reality or radiation condition on χ. -/
theorem differentialCore_ne_bot_iff_helmholtz_jointEigenvector
    (D : Fin 3 → Module.End ℂ W) (E : Submodule ℂ W) [FiniteDimensional ℂ E]
    {k : ℝ} (hComm : ∀ i j, ∀ x ∈ differentialCore D E, D i (D j x) = D j (D i x))
    (hHelm : ∀ x ∈ differentialCore D E, ∑ i, D i (D i x) = -((k : ℂ) ^ 2) • x) :
    differentialCore D E ≠ ⊥ ↔
      ∃ (x : W) (χ : Fin 3 → ℂ), x ∈ E ∧ x ≠ 0 ∧ (∀ i, D i x = χ i • x) ∧
        ∑ i, χ i ^ 2 = -((k : ℂ) ^ 2) := by
  rw [differentialCore_ne_bot_iff_jointEigenvector D E hComm]
  constructor
  · rintro ⟨x, χ, hx, hx0, hEig⟩
    exact ⟨x, χ, hx, hx0, hEig, sum_sq_jointEigenvalues_of_helmholtz hx0 hEig
      (hHelm x ((jointEigenvector_mem_differentialCore_iff E hEig).mpr hx))⟩
  · rintro ⟨x, χ, hx, hx0, hEig, -⟩
    exact ⟨x, χ, hx, hx0, hEig⟩

/-- If an observation on U vanishes on its overlap with a conjugate copy
inside E, its rank costs at least that many additional dimensions in E.
U may in particular be the differential core. The observation need only
be defined on U. Neither trivial overlap nor injectivity is required. -/
theorem finrank_add_observationRank_le_of_conjugate_overlap
    {Y : Type*} [AddCommGroup Y] [Module ℂ Y]
    {E U : Submodule ℂ W} [FiniteDimensional ℂ E] (hU : U ≤ E)
    {C : W →ₛₗ[starRingEnd ℂ] W} (hC : Function.Involutive C) (hCU : U.map C ≤ E)
    (F : U →ₗ[ℂ] Y) (hOverlap : ∀ x : U, (x : W) ∈ U.map C → F x = 0) :
    Module.finrank ℂ U + Module.finrank ℂ (LinearMap.range F) ≤ Module.finrank ℂ E := by
  let _ : FiniteDimensional ℂ U :=
    Module.Finite.of_injective (Submodule.inclusion hU) (Submodule.inclusion_injective hU)
  have hDimC : Module.finrank ℂ (U.map C) = Module.finrank ℂ U := by
    let e : W ≃ₛₗ[starRingEnd ℂ] W := LinearEquiv.ofInvolutive C hC
    let q : U ≃ₛₗ[starRingEnd ℂ] (U.map C) := e.submoduleMap U
    have hr : Module.rank ℂ U = Module.rank ℂ (U.map C) :=
      rank_eq_of_equiv_equiv (starRingEnd ℂ) q.toAddEquiv star_involutive.bijective
        (fun c x => map_smulₛₗ q c x)
    exact congrArg Cardinal.toNat hr.symm
  have hSub : U ⊓ U.map C ≤ U := inf_le_left
  let J : ↥(U ⊓ U.map C) →ₗ[ℂ] LinearMap.ker F :=
    (Submodule.inclusion hSub).codRestrict (LinearMap.ker F)
      (fun x => LinearMap.mem_ker.mpr (hOverlap _ x.property.2))
  have hJ : Function.Injective J :=
    fun _ _ h => Submodule.inclusion_injective hSub (congrArg Subtype.val h)
  have hKer := J.finrank_le_finrank_of_injective hJ
  have hNull := F.finrank_range_add_finrank_ker
  have hDim := Submodule.finrank_sup_add_finrank_inf_eq U (U.map C)
  rw [hDimC] at hDim
  have hBound := Submodule.finrank_mono (sup_le hU hCU)
  omega

end InverseScattering
