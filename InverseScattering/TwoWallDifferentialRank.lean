module

public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas

/-! # Kernel and rank of two-wall differential traces

In the application, A takes a pair of differential symbols to the associated
shell solution and L reads both Dirichlet traces. Only the kernel of L must
be finite dimensional. Injectivity of A and the dimension of the polynomial
symbol space are separate inputs.
-/

public section

set_option autoImplicit false

namespace InverseScattering

open Module LinearMap

variable {𝕜 D V B : Type*} [Field 𝕜]
  [AddCommGroup D] [Module 𝕜 D] [AddCommGroup V] [Module 𝕜 V]
  [AddCommGroup B] [Module 𝕜 B]

variable (L : V →ₗ[𝕜] B) [FiniteDimensional 𝕜 (ker L)] (A : D →ₗ[𝕜] V)

/-- The nullspace of the observed symbols embeds in the shell eigenspace.
This statement does not require finite-dimensional symbols. -/
theorem twoWall_symbol_kernel_bound (hA : Function.Injective A) :
    FiniteDimensional 𝕜 (ker (L.comp A)) ∧
      finrank 𝕜 (ker (L.comp A)) ≤ finrank 𝕜 (ker L) := by
  let J : ker (L.comp A) →ₗ[𝕜] ker L :=
    (A.comp (ker (L.comp A)).subtype).codRestrict (ker L) (fun x => x.property)
  have hJ : Function.Injective J := by
    intro x y h
    exact Subtype.ext (hA (congrArg Subtype.val h))
  exact ⟨Module.Finite.of_injective J hJ, J.finrank_le_finrank_of_injective hJ⟩

/-- A known nullspace of the full multiplicity accounts for every relation. -/
theorem twoWall_symbol_kernel_eq (hA : Function.Injective A) (C : Submodule 𝕜 D)
    (hC : C ≤ ker (L.comp A)) (hDim : finrank 𝕜 (ker L) ≤ finrank 𝕜 C) :
    ker (L.comp A) = C := by
  obtain ⟨hFin, hBound⟩ := twoWall_symbol_kernel_bound L A hA
  exact (Submodule.eq_of_le_of_finrank_eq hC
    (le_antisymm (Submodule.finrank_mono hC) (hBound.trans hDim))).symm

/-- Two symbol pairs have the same traces precisely when they differ by
an element of the known nullspace. -/
theorem twoWall_symbol_trace_eq_iff (hA : Function.Injective A) (C : Submodule 𝕜 D)
    (hC : C ≤ ker (L.comp A)) (hDim : finrank 𝕜 (ker L) ≤ finrank 𝕜 C) (p q : D) :
    L (A p) = L (A q) ↔ p - q ∈ C := by
  rw [← twoWall_symbol_kernel_eq L A hA C hC hDim, mem_ker, comp_apply, map_sub, map_sub,
    sub_eq_zero]

/-- At exact multiplicity two, a new null relation outside the two constants
contradicts injectivity of the symbol-to-solution map. -/
theorem twoWall_extra_relation_not_injective (hL : finrank 𝕜 (ker L) = 2)
    (C : Submodule 𝕜 D) (hC : C ≤ ker (L.comp A)) (hTwo : finrank 𝕜 C = 2)
    {p : D} (hp : p ∉ C) (hZero : L (A p) = 0) : ¬ Function.Injective A := by
  intro hA
  apply hp
  rw [← twoWall_symbol_kernel_eq L A hA C hC (hL.trans hTwo.symm).le]
  exact hZero

variable [FiniteDimensional 𝕜 D]

/-- Joint Dirichlet rank loses at most the whole shell multiplicity. -/
theorem twoWall_symbol_rank_bound (hA : Function.Injective A) :
    finrank 𝕜 D ≤ finrank 𝕜 (range (L.comp A)) + finrank 𝕜 (ker L) := by
  exact (L.comp A).finrank_range_add_finrank_ker.symm.trans_le
    (Nat.add_le_add_left (twoWall_symbol_kernel_bound L A hA).2 _)

/-- An explicit rank obstruction at any multiplicity and symbol degree. -/
theorem twoWall_symbol_rank_obstruction {m N : ℕ} (hL : finrank 𝕜 (ker L) = m)
    (hD : finrank 𝕜 D = 2 * (N + 1) ^ 2)
    (hRank : finrank 𝕜 (range (L.comp A)) + m < 2 * (N + 1) ^ 2) :
    ¬ Function.Injective A := by
  intro hA
  have h := twoWall_symbol_rank_bound L A hA
  rw [hD, hL] at h
  exact hRank.not_ge h

/-- The lower bound is sharp when the constant symbol pairs already span
the full two-dimensional kernel. -/
theorem twoWall_double_symbol_rank (hA : Function.Injective A) {N : ℕ}
    (hL : finrank 𝕜 (ker L) = 2) (hD : finrank 𝕜 D = 2 * (N + 1) ^ 2)
    (C : Submodule 𝕜 D) (hC : C ≤ ker (L.comp A)) (hTwo : finrank 𝕜 C = 2) :
    ker (L.comp A) = C ∧ finrank 𝕜 (range (L.comp A)) + 2 = 2 * (N + 1) ^ 2 := by
  have heq := twoWall_symbol_kernel_eq L A hA C hC (hL.trans hTwo.symm).le
  have h := (L.comp A).finrank_range_add_finrank_ker
  rw [heq, hTwo, hD] at h
  exact ⟨heq, h⟩

end InverseScattering
