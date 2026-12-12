module

public import InverseScattering.DifferentialCore
public import Mathlib.Analysis.InnerProductSpace.Adjoint
import Mathlib.Tactic.Linarith

/-! # Explicit strict dual for a two-mode subspace with one invariant line

The derivatives act in the ambient space, including the part outside the
two modes. A Hermitian off-diagonal block pairs with that part and removes
the mixed term exactly. No commutation, differential equation or spectral
upper bound on the derivatives is assumed.
-/

public section

open InnerProductSpace
open scoped InnerProduct InnerProductSpace ComplexConjugate

set_option autoImplicit false

namespace InverseScattering

variable {H ι : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]
  [Fintype ι]

/-- The inclusion of E into the ambient space is implicit in x. -/
@[expose] def HasStrictHermitianDual (D : ι → Module.End ℂ H) (E : Submodule ℂ H) : Prop :=
  ∃ Y : ι → H →L[ℂ] H, (∀ j, (Y j)† = Y j) ∧
    ∀ x ∈ E, x ≠ 0 → 0 < 2 * (∑ j, ⟪Y j x, D j x⟫_ℂ).re

/-- One purely imaginary joint eigenvector obstructs a strict dual in
any dimension. No other part of the spectrum need be known. -/
theorem not_strictHermitianDual_of_imaginary_jointEigenvector
    {D : ι → Module.End ℂ H} {E : Submodule ℂ H} {u : H} {χ : ι → ℂ}
    (hu : u ∈ E) (hu0 : u ≠ 0) (hEig : ∀ j, D j u = χ j • u)
    (hIm : ∀ j, (χ j).re = 0) : ¬ HasStrictHermitianDual D E := by
  rintro ⟨Y, hY, hPos⟩
  have hZero (j : ι) : (⟪Y j u, D j u⟫_ℂ).re = 0 := by
    have hReal : conj ⟪Y j u, u⟫_ℂ = ⟪Y j u, u⟫_ℂ := by
      rw [inner_conj_symm, ← (Y j).adjoint_inner_right, hY]
    have him := congrArg Complex.im hReal
    rw [Complex.conj_im] at him
    have hi : (⟪Y j u, u⟫_ℂ).im = 0 := by linarith
    rw [hEig, inner_smul_right, Complex.mul_re, hIm, hi, zero_mul, mul_zero, sub_zero]
  have h := hPos u hu hu0
  simp only [Complex.re_sum, hZero, Finset.sum_const_zero, mul_zero, lt_self_iff_false] at h

/-- A two-sided rank-one correction is self-adjoint and gives the desired
pairing on the hyperplane orthogonal to r. -/
theorem hermitianCorrection_pairing (r t : H) :
    let Q := rankOne ℂ r t + rankOne ℂ t r
    Q† = Q ∧ ∀ x : H, ⟪r, x⟫_ℂ = 0 → ∀ y : H, ⟪Q x, y⟫_ℂ = ⟪x, t⟫_ℂ * ⟪r, y⟫_ℂ := by
  constructor
  · simp [add_comm]
  · intro x hx y
    simp [rankOne_apply, hx, inner_smul_left, inner_conj_symm]

/-- Exact diagonalization. A single external row r at a single index ℓ
with nonzero pairing suffices. The correction is supported only at ℓ. -/
theorem exists_twoMode_hermitian_diagonal
    {D : ι → Module.End ℂ H} {u v r : H} {χ : ι → ℂ} {ℓ : ι}
    (hu : ⟪u, u⟫_ℂ = 1) (hv : ⟪v, v⟫_ℂ = 1) (huv : ⟪u, v⟫_ℂ = 0)
    (hEig : ∀ j, D j u = χ j • u)
    (hru : ⟪r, u⟫_ℂ = 0) (hrv : ⟪r, v⟫_ℂ = 0) (hr : ⟪r, D ℓ v⟫_ℂ ≠ 0) :
    ∃ Y : ι → H →L[ℂ] H, (∀ j, (Y j)† = Y j) ∧
      (∑ j, ⟪Y j u, D j u⟫_ℂ).re = (∑ j, (χ j).re ^ 2) ∧
      (∑ j, ⟪Y j u, D j v⟫_ℂ) = 0 ∧ (∑ j, ⟪Y j v, D j u⟫_ℂ) = 0 ∧
      (∑ j, ⟪Y j v, D j v⟫_ℂ) = 1 := by
  classical
  let A := fun j : ι => ((χ j).re : ℂ) • rankOne ℂ u u
  let m := ∑ j, ⟪A j u, D j v⟫_ℂ
  let ρ := ⟪r, D ℓ v⟫_ℂ
  let t := (-m / ρ) • u + (1 / ρ) • v
  let Q := rankOne ℂ r t + rankOne ℂ t r
  let Y := fun j : ι => A j + if j = ℓ then Q else 0
  obtain ⟨hQ, hPair⟩ := hermitianCorrection_pairing r t
  have hA (j : ι) : (A j)† = A j := by
    simp only [A, map_smulₛₗ, adjoint_rankOne, Complex.conj_ofReal]
  have hY (j : ι) : (Y j)† = Y j := by
    by_cases h : j = ℓ
    · simp only [Y, ite_eq_left h, map_add, hA, show Q† = Q from hQ]
    · simp only [Y, ite_eq_right h, add_zero, hA]
  have hSum (x y : H) : (∑ j, ⟪Y j x, D j y⟫_ℂ) =
      (∑ j, ⟪A j x, D j y⟫_ℂ) + ⟪Q x, D ℓ y⟫_ℂ := by
    simp only [Y, add_apply, inner_add_left, Finset.sum_add_distrib]
    congr 1
    rw [Finset.sum_eq_single ℓ]
    · simp
    · intro j _ hj
      simp [hj]
    · simp
  have hvu : ⟪v, u⟫_ℂ = 0 := by rw [← inner_conj_symm, huv, map_zero]
  have hut : ⟪u, t⟫_ℂ = -m / ρ := by
    simp only [t, inner_add_right, inner_smul_right, hu, huv, mul_one, mul_zero, add_zero]
  have hvt : ⟪v, t⟫_ℂ = 1 / ρ := by
    simp only [t, inner_add_right, inner_smul_right, hv, hvu, mul_one, mul_zero, zero_add]
  have hAv (j : ι) : A j v = 0 := by simp [A, rankOne_apply, huv]
  have hQr (x : H) (hx : ⟪r, x⟫_ℂ = 0) : ⟪Q x, D ℓ u⟫_ℂ = 0 := by
    rw [show ⟪Q x, D ℓ u⟫_ℂ = _ from hPair x hx _, hEig, inner_smul_right, hru, mul_zero, mul_zero]
  refine ⟨Y, hY, ?_, ?_, ?_, ?_⟩
  · rw [hSum, hQr u hru, add_zero, Complex.re_sum]
    refine Finset.sum_congr rfl fun j _ => ?_
    have hAu : A j u = ((χ j).re : ℂ) • u := by
      simp only [A, smul_apply, rankOne_apply, hu, one_smul]
    rw [hAu, hEig, inner_smul_left, inner_smul_right, hu, mul_one,
      Complex.conj_ofReal, Complex.mul_re, Complex.ofReal_re, Complex.ofReal_im,
      zero_mul, sub_zero, sq]
  · rw [hSum, show ⟪Q u, D ℓ v⟫_ℂ = _ from hPair u hru _, hut]
    change m + (-m / ρ) * ρ = 0
    rw [div_mul_cancel₀ _ hr, add_neg_cancel]
  · simp [hSum, hQr v hrv, hAv]
  · rw [hSum, show ⟪Q v, D ℓ v⟫_ℂ = _ from hPair v hrv _, hvt]
    simp only [hAv, inner_zero_left, Finset.sum_const_zero, zero_add]
    exact div_mul_cancel₀ 1 hr

omit [CompleteSpace H] in
/-- The two diagonal moments and the vanishing mixed moments determine
the full real quadratic form for complex coefficients. -/
theorem twoMode_diagonal_form
    {D : ι → Module.End ℂ H} {Y : ι → H →L[ℂ] H} {u v : H} {a : ℝ}
    (h00 : (∑ j, ⟪Y j u, D j u⟫_ℂ).re = a)
    (h01 : (∑ j, ⟪Y j u, D j v⟫_ℂ) = 0) (h10 : (∑ j, ⟪Y j v, D j u⟫_ℂ) = 0)
    (h11 : (∑ j, ⟪Y j v, D j v⟫_ℂ) = 1) (z w : ℂ) :
    (∑ j, ⟪Y j (z • u + w • v), D j (z • u + w • v)⟫_ℂ).re =
      ‖z‖ ^ 2 * a + ‖w‖ ^ 2 := by
  simp only [map_add, map_smul, inner_add_left, inner_add_right, inner_smul_left,
    inner_smul_right, Finset.sum_add_distrib, ← Finset.mul_sum, h01, h10, h11, mul_zero,
    zero_add, add_zero, mul_one]
  rw [← mul_assoc, Complex.mul_conj', Complex.mul_conj', ← Complex.ofReal_pow,
    ← Complex.ofReal_pow, Complex.add_re, Complex.mul_re, Complex.ofReal_re, Complex.ofReal_im,
    zero_mul, sub_zero, Complex.ofReal_re, h00]

/-- A nonzero external row and an invariant first mode reduce strict dual
feasibility precisely to non-imaginarity of its joint eigenvalue. -/
theorem strictHermitianDual_span_pair_iff_of_external_row
    {D : ι → Module.End ℂ H} {u v r : H} {χ : ι → ℂ} {ℓ : ι}
    (hu : ⟪u, u⟫_ℂ = 1) (hv : ⟪v, v⟫_ℂ = 1) (huv : ⟪u, v⟫_ℂ = 0)
    (hEig : ∀ j, D j u = χ j • u)
    (hru : ⟪r, u⟫_ℂ = 0) (hrv : ⟪r, v⟫_ℂ = 0) (hr : ⟪r, D ℓ v⟫_ℂ ≠ 0) :
    HasStrictHermitianDual D (Submodule.span ℂ ({u, v} : Set H)) ↔
      ∃ j, (χ j).re ≠ 0 := by
  constructor
  · intro h
    by_contra! hIm
    have hu0 : u ≠ 0 := fun h0 => by simp [h0] at hu
    exact not_strictHermitianDual_of_imaginary_jointEigenvector
      (Submodule.subset_span (by simp : u ∈ ({u, v} : Set H))) hu0 hEig hIm h
  · rintro ⟨j, hj⟩
    have hPos : 0 < ∑ i, (χ i).re ^ 2 :=
      Finset.sum_pos' (fun i _ => sq_nonneg _) ⟨j, Finset.mem_univ _, sq_pos_of_ne_zero hj⟩
    obtain ⟨Y, hY, h00, h01, h10, h11⟩ :=
      exists_twoMode_hermitian_diagonal hu hv huv hEig hru hrv hr
    refine ⟨Y, hY, ?_⟩
    intro x hx hx0
    obtain ⟨z, w, rfl⟩ := Submodule.mem_span_pair.mp hx
    rw [twoMode_diagonal_form h00 h01 h10 h11]
    refine mul_pos (by norm_num) ?_
    by_cases hz : z = 0
    · have hw : w ≠ 0 := fun h => hx0 (by simp [hz, h])
      exact add_pos_of_nonneg_of_pos (mul_nonneg (sq_nonneg _) hPos.le)
        (sq_pos_of_ne_zero (norm_ne_zero_iff.mpr hw))
    · exact add_pos_of_pos_of_nonneg
        (mul_pos (sq_pos_of_ne_zero (norm_ne_zero_iff.mpr hz)) hPos) (sq_nonneg _)

/-- An escaping derivative gives an external row by subtracting its
two coordinates. No decomposition of the other derivatives is needed. -/
theorem strictHermitianDual_span_pair_iff_of_escape
    {D : ι → Module.End ℂ H} {u v : H} {χ : ι → ℂ} {ℓ : ι}
    (hu : ⟪u, u⟫_ℂ = 1) (hv : ⟪v, v⟫_ℂ = 1) (huv : ⟪u, v⟫_ℂ = 0)
    (hEig : ∀ j, D j u = χ j • u)
    (hEscape : D ℓ v ∉ Submodule.span ℂ ({u, v} : Set H)) :
    HasStrictHermitianDual D (Submodule.span ℂ ({u, v} : Set H)) ↔
      ∃ j, (χ j).re ≠ 0 := by
  let a := ⟪u, D ℓ v⟫_ℂ
  let b := ⟪v, D ℓ v⟫_ℂ
  let r := D ℓ v - (a • u + b • v)
  have hr : r ≠ 0 := fun h => hEscape
    (Submodule.mem_span_pair.mpr ⟨a, b, (sub_eq_zero.mp h).symm⟩)
  have hvu : ⟪v, u⟫_ℂ = 0 := by rw [← inner_conj_symm, huv, map_zero]
  have hru : ⟪r, u⟫_ℂ = 0 := by
    rw [← inner_conj_symm]
    simp only [r, inner_sub_right, inner_add_right, inner_smul_right, hu, huv,
      mul_one, mul_zero, add_zero, a, sub_self, map_zero]
  have hrv : ⟪r, v⟫_ℂ = 0 := by
    rw [← inner_conj_symm]
    simp only [r, inner_sub_right, inner_add_right, inner_smul_right, hv, hvu,
      mul_one, mul_zero, zero_add, b, sub_self, map_zero]
  have hPair : ⟪r, D ℓ v⟫_ℂ ≠ 0 := by
    have h : ⟪r, D ℓ v - (a • u + b • v)⟫_ℂ ≠ 0 := inner_self_ne_zero.mpr hr
    simpa only [inner_sub_right, inner_add_right, inner_smul_right, hru, hrv,
      mul_zero, add_zero, sub_zero] using h
  exact strictHermitianDual_span_pair_iff_of_external_row hu hv huv hEig hru hrv hPair

/-- The one-line core hypothesis alone supplies both an eigenvector and an
escaping derivative. In particular, no off-plane pairing data are required
as extra input for the criterion. -/
theorem strictHermitianDual_span_pair_iff_of_core_line
    {D : ι → Module.End ℂ H} {u v : H}
    (hu : ⟪u, u⟫_ℂ = 1) (hv : ⟪v, v⟫_ℂ = 1) (huv : ⟪u, v⟫_ℂ = 0)
    (hCore : differentialCore D (Submodule.span ℂ ({u, v} : Set H)) = ℂ ∙ u) :
    HasStrictHermitianDual D (Submodule.span ℂ ({u, v} : Set H)) ↔
      ∃ j, (⟪u, D j u⟫_ℂ).re ≠ 0 := by
  let E := Submodule.span ℂ ({u, v} : Set H)
  let _ : FiniteDimensional ℂ E := FiniteDimensional.span_of_finite ℂ (by simp)
  have hGreat := isGreatest_differentialCore D E
  have hU : u ∈ differentialCore D E := by
    rw [show differentialCore D E = ℂ ∙ u from hCore]
    exact Submodule.mem_span_singleton_self _
  have hEig (j : ι) : D j u = ⟪u, D j u⟫_ℂ • u := by
    have hDu : D j u ∈ ℂ ∙ u := hCore ▸ hGreat.1.2 j u hU
    obtain ⟨c, hc⟩ := Submodule.mem_span_singleton.mp hDu
    rw [← hc, inner_smul_right, hu, mul_one]
  have hEscape : ∃ j, D j v ∉ E := by
    by_contra! hAll
    have hInv (j : ι) : ∀ x ∈ E, D j x ∈ E := by
      intro x hx
      obtain ⟨a, b, rfl⟩ := Submodule.mem_span_pair.mp hx
      rw [map_add, map_smul, map_smul]
      exact E.add_mem (E.smul_mem _ (hGreat.1.1 (hGreat.1.2 j u hU)))
        (E.smul_mem _ (hAll j))
    have hSub : E ≤ differentialCore D E := hGreat.2 ⟨le_rfl, hInv⟩
    have hvE : v ∈ E := Submodule.subset_span (by simp)
    have hvLine : v ∈ ℂ ∙ u := hCore ▸ hSub hvE
    obtain ⟨c, hc⟩ := Submodule.mem_span_singleton.mp hvLine
    have hvu : ⟪v, u⟫_ℂ = 0 := by rw [← inner_conj_symm, huv, map_zero]
    have h : ⟪v, c • u⟫_ℂ = 1 := by rw [hc, hv]
    rw [inner_smul_right, hvu, mul_zero] at h
    exact zero_ne_one h
  obtain ⟨ℓ, hℓ⟩ := hEscape
  exact strictHermitianDual_span_pair_iff_of_escape hu hv huv hEig hℓ

end InverseScattering
