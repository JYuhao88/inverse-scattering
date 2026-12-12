module

public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.LinearAlgebra.Dimension.Constructions

/-! # A one-row and one-column rank test

A tested minor consists of an invertible block A, a column b, a row c,
and an entry d. A nonzero scalar Schur complement forces an additional
rank in the original operator. No choice of coordinates, differentiability,
or assumptions about how the test maps were obtained are needed.
-/

public section

set_option autoImplicit false

namespace InverseScattering

open Module LinearMap

variable {𝕜 E F U V : Type*} [Field 𝕜]
  [AddCommGroup E] [Module 𝕜 E] [AddCommGroup F] [Module 𝕜 F]
  [AddCommGroup U] [Module 𝕜 U] [AddCommGroup V] [Module 𝕜 V]

/-- The tested minor is injective exactly when the scalar Schur complement
is nonzero. The singular case has the explicit null vector (-A⁻¹ b, 1). -/
theorem pressure_minor_injective_iff
    (T : E × 𝕜 →ₗ[𝕜] F × 𝕜) (A : E ≃ₗ[𝕜] F) (b : F) (c : E →ₗ[𝕜] 𝕜) (d : 𝕜)
    (hT : ∀ (x : E) (t : 𝕜), T (x, t) = (A x + t • b, c x + t * d)) :
    Function.Injective T ↔ d ≠ c (A.symm b) := by
  constructor
  · intro hInj hd
    have h : T (-A.symm b, 1) = T 0 := by
      rw [hT, map_zero, hd]
      simp
    exact one_ne_zero (congrArg Prod.snd (hInj h))
  · intro hd
    apply (injective_iff_map_eq_zero T).mpr
    rintro ⟨x, t⟩ h
    rw [hT] at h
    have hx : A x + t • b = 0 := congrArg Prod.fst h
    have ht : c x + t * d = 0 := congrArg Prod.snd h
    have hx' : x = -(t • A.symm b) := by
      apply A.injective
      rw [map_neg, map_smul, A.apply_symm_apply]
      exact eq_neg_of_add_eq_zero_left hx
    rw [hx', map_neg, map_smul, smul_eq_mul, add_comm, ← sub_eq_add_neg, ← mul_sub] at ht
    have ht' := (mul_eq_zero.mp ht).resolve_right (sub_ne_zero.mpr hd)
    simp [hx', ht']

/-- A successful test makes the original map injective on the selected
columns. Neither injectivity of J nor surjectivity of P is needed as input. -/
theorem pressure_selected_columns_injective
    (M : U →ₗ[𝕜] V) (J : E × 𝕜 →ₗ[𝕜] U) (P : V →ₗ[𝕜] F × 𝕜)
    (A : E ≃ₗ[𝕜] F) (b : F) (c : E →ₗ[𝕜] 𝕜) (d : 𝕜)
    (hTest : ∀ (x : E) (t : 𝕜), P (M (J (x, t))) = (A x + t • b, c x + t * d))
    (hd : d ≠ c (A.symm b)) : Function.Injective (M.comp J) := by
  have h := (pressure_minor_injective_iff (P.comp (M.comp J)) A b c d hTest).mpr hd
  exact fun _ _ hxy => h (congrArg P hxy)

/-- The range of M may sit in an infinite-dimensional ambient space. -/
theorem pressure_rank_lift
    (M : U →ₗ[𝕜] V) [FiniteDimensional 𝕜 (range M)]
    (J : E × 𝕜 →ₗ[𝕜] U) (P : V →ₗ[𝕜] F × 𝕜)
    (A : E ≃ₗ[𝕜] F) (b : F) (c : E →ₗ[𝕜] 𝕜) (d : 𝕜)
    (hTest : ∀ (x : E) (t : 𝕜), P (M (J (x, t))) = (A x + t • b, c x + t * d))
    (hd : d ≠ c (A.symm b)) : finrank 𝕜 E + 1 ≤ finrank 𝕜 (range M) := by
  have h := pressure_selected_columns_injective M J P A b c d hTest hd
  let T := M.rangeRestrict.comp J
  have hT : Function.Injective T := fun _ _ hxy => h (congrArg Subtype.val hxy)
  have hFin : FiniteDimensional 𝕜 (E × 𝕜) := Module.Finite.of_injective T hT
  have hE : FiniteDimensional 𝕜 E :=
    Module.Finite.of_injective (LinearMap.inl 𝕜 E 𝕜) (fun _ _ hxy => congrArg Prod.fst hxy)
  have hBound := T.finrank_le_finrank_of_injective hT
  rw [Module.finrank_prod, Module.finrank_self] at hBound
  exact hBound

/-- If no additional rank is available, every such tested entry must
factor through the invertible block. -/
theorem pressure_entry_eq_of_rank_le
    (M : U →ₗ[𝕜] V) [FiniteDimensional 𝕜 (range M)]
    (J : E × 𝕜 →ₗ[𝕜] U) (P : V →ₗ[𝕜] F × 𝕜)
    (A : E ≃ₗ[𝕜] F) (b : F) (c : E →ₗ[𝕜] 𝕜) (d : 𝕜)
    (hTest : ∀ (x : E) (t : 𝕜), P (M (J (x, t))) = (A x + t • b, c x + t * d))
    (hRank : finrank 𝕜 (range M) ≤ finrank 𝕜 E) : d = c (A.symm b) := by
  by_contra hd
  exact (Nat.not_succ_le_self _) ((pressure_rank_lift M J P A b c d hTest hd).trans hRank)

end InverseScattering
