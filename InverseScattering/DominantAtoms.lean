module

public import Mathlib.LinearAlgebra.Matrix.Gershgorin
public import Mathlib.LinearAlgebra.Dimension.Finite

/-! # Counting strictly dominant atom evaluations

In the application, the vector space is the matching kernel (or its atomic
projection). The linear readings give the masses of individual atoms.
The estimate of each finite off-diagonal sum by the residual total variation
is an input, so the argument needs no choice of a reference measure.
-/

public section

set_option autoImplicit false

namespace InverseScattering

variable {𝕜 E ι : Type*} [NormedField 𝕜] [AddCommGroup E] [Module 𝕜 E]

/-- Strict row dominance of the finite matrix of readings proves independence
of the witnesses themselves, even if the reading map has a kernel. -/
theorem linearIndependent_of_dominant_atom_rows [Fintype ι] [DecidableEq ι]
    (read : ι → E →ₗ[𝕜] 𝕜) (witness : ι → E)
    (h : ∀ i, ∑ j ∈ Finset.univ.erase i, ‖read j (witness i)‖ < ‖read i (witness i)‖) :
    LinearIndependent 𝕜 witness := by
  let A : Matrix ι ι 𝕜 := Matrix.of fun i j => read j (witness i)
  have hdet : A.det ≠ 0 := det_ne_zero_of_sum_row_lt_diag h
  exact LinearIndependent.of_comp (LinearMap.pi read)
    (Matrix.linearIndependent_rows_of_det_ne_zero hdet)

/-- For an arbitrary index type, every strictly dominant atom admits a
witness normalized to mass one. The hypotheses only bound the mass on
finite sets of other indices. Finiteness of the index type is a conclusion. -/
theorem finite_dominant_atoms_and_card_le [Module.Finite 𝕜 E]
    (read : ι → E →ₗ[𝕜] 𝕜)
    (h : ∀ i, ∃ v, read i v = 1 ∧
      ∀ s : Finset ι, i ∉ s → ∑ j ∈ s, ‖read j v‖ < 1) :
    Finite ι ∧ Nat.card ι ≤ Module.finrank 𝕜 E := by
  classical
  choose v hdiag hoff using h
  have hli : LinearIndependent 𝕜 v := by
    rw [linearIndependent_iff_finset_linearIndependent]
    intro s
    let e : s ↪ ι := ⟨Subtype.val, Subtype.val_injective⟩
    apply linearIndependent_of_dominant_atom_rows (fun i : s => read i)
    intro i
    have hi : (i : ι) ∉ (Finset.univ.erase i).map e := by
      intro hin
      obtain ⟨j, hj, he⟩ := Finset.mem_map.mp hin
      exact (Finset.mem_erase.mp hj).1 (e.injective he)
    have hsum := hoff i _ hi
    rw [Finset.sum_map] at hsum
    change ∑ j ∈ Finset.univ.erase i, ‖read j.val (v i.val)‖ < ‖read i.val (v i.val)‖
    rw [hdiag, norm_one]
    exact hsum
  let : Finite ι := hli.finite
  let := Fintype.ofFinite ι
  rw [Nat.card_eq_fintype_card]
  exact ⟨inferInstance, hli.fintype_card_le_finrank⟩

end InverseScattering
