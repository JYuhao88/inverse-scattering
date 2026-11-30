module

public import Mathlib.LinearAlgebra.Dual.Lemmas
public import Mathlib.LinearAlgebra.Matrix.NonsingularInverse

/-! # Finite samples detecting nonmembership in a space of shell-layer fields -/

public section

open Set Module
set_option autoImplicit false

namespace InverseScattering

/-- Independent fields admit a square, invertible evaluation matrix. The
test sites can also be coefficient indices if the fields are represented
by their full coefficient sequences. -/
theorem exists_sample_det_ne_zero_of_linearIndependent
    {K X : Type*} [Field K] {n : ℕ} {fields : Fin n → X → K}
    (h : LinearIndependent K fields) :
    ∃ sites : Fin n → X, Matrix.det (Matrix.of fun i j => fields j (sites i)) ≠ 0 := by
  classical
  let V := Submodule.span K (range fields)
  let b : Basis (Fin n) K V := Basis.span h
  let _ : FiniteDimensional K V := Module.Finite.of_basis b
  let ev (x : X) : Module.Dual K V := (LinearMap.proj x).comp V.subtype
  have hSpan : Submodule.span K (range ev) = ⊤ := by
    apply Submodule.span_eq_top_of_ne_zero
    intro v hv
    have hx : ∃ x, v.val x ≠ 0 := by
      by_contra! hall
      exact hv (Subtype.ext (funext hall))
    obtain ⟨x, hx⟩ := hx
    exact ⟨ev x, mem_range_self x, hx⟩
  have hRank : Module.finrank K (Submodule.span K (range ev)) = n := by
    rw [hSpan, finrank_top, Subspace.dual_finrank_eq, Module.finrank_eq_card_basis b,
      Fintype.card_fin]
  have selection := Submodule.exists_fun_fin_finrank_span_eq K (range ev)
  rw [hRank] at selection
  obtain ⟨rows, hRows, _, hIndependent⟩ := selection
  choose sites hSites using hRows
  let M := Matrix.of fun (i j : Fin n) => fields j (sites i)
  have hRow : M.row = (b.constr (M' := K) K).symm ∘ rows := by
    funext i j
    change fields j (sites i) = rows i (b j)
    rw [← hSites i]
    change fields j (sites i) = (Basis.span h j : X → K) (sites i)
    simp
  have hM : LinearIndependent K M.row := by
    rw [hRow]
    let coordinates := (b.constr (M' := K) K).symm
    exact hIndependent.map' coordinates.toLinearMap coordinates.ker
  exact ⟨sites, ((Matrix.isUnit_iff_isUnit_det M).mp
    (Matrix.linearIndependent_row_iff_isUnit.mp hM)).ne_zero⟩

/-- A prescribed field misses an independent family of m fields if and only
if m+1 exact samples give a nonzero augmented determinant. -/
theorem not_mem_span_iff_exists_augmented_sample_det
    {K X : Type*} [Field K] {m : ℕ} {modes : Fin m → X → K}
    (h : LinearIndependent K modes) (incident : X → K) :
    incident ∉ Submodule.span K (range modes) ↔ ∃ sites : Fin (m + 1) → X,
      Matrix.det (Matrix.of fun i j => (Fin.snoc (α := fun _ => X → K) modes incident j) (sites i)) ≠ 0 := by
  constructor
  · intro hMiss
    exact exists_sample_det_ne_zero_of_linearIndependent (linearIndependent_finSnoc.mpr ⟨h, hMiss⟩)
  · rintro ⟨sites, hDet⟩
    let sample : (X → K) →ₗ[K] Fin (m + 1) → K :=
      LinearMap.pi fun i => LinearMap.proj (sites i)
    have hCols := Matrix.linearIndependent_cols_of_det_ne_zero hDet
    have hSample : LinearIndependent K (sample ∘ Fin.snoc modes incident) := hCols
    exact (linearIndependent_finSnoc.mp (hSample.of_comp sample)).2

end InverseScattering
