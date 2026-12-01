module

public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.InnerProductSpace.LinearMap
public import Mathlib.Algebra.Ring.Fin
public import Mathlib.LinearAlgebra.Span.Defs

/-! # Character selection for shifted cyclic generators -/

public noncomputable section

set_option autoImplicit false

namespace InverseScattering

open scoped InnerProductSpace ComplexConjugate

variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H]

/-- Distinct characters of a unitary rotation give a zero matrix element. -/
theorem cyclic_inner_eq_zero_of_distinct_characters (U : H ≃ₗᵢ[ℂ] H)
    {x y : H} {a b : ℂ} (ha : ‖a‖ = 1)
    (hx : U x = a • x) (hy : U y = b • y) (hab : a ≠ b) :
    ⟪x, y⟫_ℂ = 0 := by
  have h : ⟪x, y⟫_ℂ = conj a * (b * ⟪x, y⟫_ℂ) := by
    calc
      _ = ⟪U x, U y⟫_ℂ := (U.inner_map_map x y).symm
      _ = _ := by rw [hx, hy, inner_smul_left, inner_smul_right]
  have hm : a * ⟪x, y⟫_ℂ = b * ⟪x, y⟫_ℂ := calc
    _ = a * (conj a * (b * ⟪x, y⟫_ℂ)) := congrArg (a * ·) h
    _ = _ := by rw [← mul_assoc a, Complex.mul_conj', ha]; simp
  have hz : (a - b) * ⟪x, y⟫_ℂ = 0 := by rw [sub_mul, hm, sub_self]
  exact (mul_eq_zero.mp hz).resolve_left (sub_ne_zero.mpr hab)

/-- A rotation intertwiner with character multiplier `η` only couples
eigencharacters `a` and `b` when `a = η * b`. -/
theorem cyclic_shifted_matrix_element_eq_zero (U : H ≃ₗᵢ[ℂ] H)
    (D : H →ₗ[ℂ] H) {x y : H} {a b η : ℂ}
    (ha : ‖a‖ = 1) (hx : U x = a • x) (hy : U y = b • y)
    (hshift : U (D y) = η • D (U y)) (hne : a ≠ η * b) :
    ⟪x, D y⟫_ℂ = 0 := by
  apply cyclic_inner_eq_zero_of_distinct_characters U ha hx _ hne
  rw [hshift, hy, map_smul, smul_smul]

/-- Vanishing of the generator's matrix elements on all spanning pairs
implies zero compression to the full complex span. -/
theorem cyclic_compression_eq_zero_of_generators {ι : Type*} (v : ι → H)
    (D : H →ₗ[ℂ] H) (h : ∀ i j, ⟪v i, D (v j)⟫_ℂ = 0)
    {x y : H} (hx : x ∈ Submodule.span ℂ (Set.range v))
    (hy : y ∈ Submodule.span ℂ (Set.range v)) :
    ⟪x, D y⟫_ℂ = 0 := by
  refine Submodule.span_induction₂
    (p := fun a b _ _ => ⟪a, D b⟫_ℂ = 0) ?_ ?_ ?_ ?_ ?_ ?_ ?_ hx hy
  · rintro _ _ ⟨i, rfl⟩ ⟨j, rfl⟩
    exact h i j
  · intros; simp
  · intros; simp
  · intros; simp_all [inner_add_left]
  · intros; simp_all [inner_add_right]
  · intros; simp_all [inner_smul_left]
  · intros; simp_all [inner_smul_right]

/-- With no occupied neighboring residues, the axial generator
`(Dplus - Dminus) / (2i)` has zero compression to the stored character span.
The shift hypotheses are needed only on the spanning family. -/
theorem cyclic_axial_compression_eq_zero {ι : Type*} {N : ℕ} [NeZero N]
    (U : H ≃ₗᵢ[ℂ] H) (Dplus Dminus : H →ₗ[ℂ] H) (v : ι → H)
    (residue : ι → Fin N) (χ : Fin N → ℂ) (ηplus ηminus : ℂ)
    (hχ : Function.Injective χ) (hnorm : ∀ j, ‖χ (residue j)‖ = 1)
    (hU : ∀ j, U (v j) = χ (residue j) • v j)
    (hχplus : ∀ j, χ (residue j + 1) = ηplus * χ (residue j))
    (hχminus : ∀ j, χ (residue j - 1) = ηminus * χ (residue j))
    (hshiftPlus : ∀ j, U (Dplus (v j)) = ηplus • Dplus (U (v j)))
    (hshiftMinus : ∀ j, U (Dminus (v j)) = ηminus • Dminus (U (v j)))
    (hnoPlus : ∀ i j, residue i ≠ residue j + 1)
    (hnoMinus : ∀ i j, residue i ≠ residue j - 1)
    {x y : H} (hx : x ∈ Submodule.span ℂ (Set.range v))
    (hy : y ∈ Submodule.span ℂ (Set.range v)) :
    ⟪x, ((2 * Complex.I)⁻¹ : ℂ) • (Dplus y - Dminus y)⟫_ℂ = 0 := by
  have hp := cyclic_compression_eq_zero_of_generators v Dplus
    (fun i j => cyclic_shifted_matrix_element_eq_zero U Dplus
      (hnorm i) (hU i) (hU j) (hshiftPlus j) (by rw [← hχplus j]; exact fun h => hnoPlus i j (hχ h)))
    hx hy
  have hm := cyclic_compression_eq_zero_of_generators v Dminus
    (fun i j => cyclic_shifted_matrix_element_eq_zero U Dminus
      (hnorm i) (hU i) (hU j) (hshiftMinus j) (by rw [← hχminus j]; exact fun h => hnoMinus i j (hχ h)))
    hx hy
  simp [inner_smul_right, inner_sub_right, hp, hm]

/-- The cyclic residues of the two occupied orders and the order-four
character in the eightfold-symmetric example have no neighbors. -/
theorem cyclic_eightfold_storage_has_no_neighbors :
    ∀ a b : Fin 8, (a = 1 ∨ a = 7 ∨ a = 4) → (b = 1 ∨ b = 7 ∨ b = 4) →
      a ≠ b + 1 ∧ a ≠ b - 1 := by decide

end InverseScattering
