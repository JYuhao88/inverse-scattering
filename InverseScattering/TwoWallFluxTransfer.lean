module

public import Mathlib.Analysis.Normed.Operator.Bilinear
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Rank forced by positive flux between two walls

The input is the sign of a physical flux on every nonzero parameter.
The algebra assumes only symmetry of the self block on the tested pairs.
The two trace spaces can be different and infinite-dimensional. Neither
solvability of a boundary problem nor positivity is inferred here.
-/

public section

set_option autoImplicit false

namespace InverseScattering

section Algebra

variable {X Y Z V : Type*} [AddCommGroup X] [Module ℝ X]
  [AddCommGroup Y] [Module ℝ Y] [AddCommGroup Z] [Module ℝ Z]
  [AddCommGroup V] [Module ℝ V]

/-- Only the cross block contributes to the antisymmetric flux. -/
theorem twoWall_flux_cancel_self (S : Y →ₗ[ℝ] Y →ₗ[ℝ] ℝ) (B : Y →ₗ[ℝ] X →ₗ[ℝ] ℝ)
    (x₁ x₂ : X) (y₁ y₂ : Y) (hS : S y₁ y₂ = S y₂ y₁) :
    S y₁ y₂ + B y₁ x₂ - S y₂ y₁ - B y₂ x₁ = B y₁ x₂ - B y₂ x₁ := by
  rw [hS, add_sub_cancel_left]

/-- The two traces on each wall must distinguish all parameters jointly.
Neither individual trace is claimed injective. -/
theorem twoWall_positive_cross_and_injective
    (S : Y →ₗ[ℝ] Y →ₗ[ℝ] ℝ) (B : Y →ₗ[ℝ] X →ₗ[ℝ] ℝ)
    (x₁ x₂ : Z →ₗ[ℝ] X) (y₁ y₂ : Z →ₗ[ℝ] Y)
    (hS : ∀ p, S (y₁ p) (y₂ p) = S (y₂ p) (y₁ p))
    (hFlux : ∀ p : Z, p ≠ 0 →
      0 < S (y₁ p) (y₂ p) + B (y₁ p) (x₂ p) - S (y₂ p) (y₁ p) - B (y₂ p) (x₁ p)) :
    (∀ p : Z, p ≠ 0 → 0 < B (y₁ p) (x₂ p) - B (y₂ p) (x₁ p)) ∧
      Function.Injective (x₁.prod x₂) ∧ Function.Injective (y₁.prod y₂) := by
  have hPos (p : Z) (hp : p ≠ 0) : 0 < B (y₁ p) (x₂ p) - B (y₂ p) (x₁ p) := by
    rw [← twoWall_flux_cancel_self S B _ _ _ _ (hS p)]
    exact hFlux p hp
  refine ⟨hPos, (injective_iff_map_eq_zero _).mpr ?_, (injective_iff_map_eq_zero _).mpr ?_⟩
  · intro p h
    have h₁ : x₁ p = 0 := congrArg Prod.fst h
    have h₂ : x₂ p = 0 := congrArg Prod.snd h
    by_contra hp
    have h := hPos p hp
    simp [h₁, h₂] at h
  · intro p h
    have h₁ : y₁ p = 0 := congrArg Prod.fst h
    have h₂ : y₂ p = 0 := congrArg Prod.snd h
    by_contra hp
    have h := hPos p hp
    simp [h₁, h₂] at h

omit [AddCommGroup Y] [Module ℝ Y] in
/-- For B(y,x) = P(y,T x), the two transferred traces are jointly
injective. The test pairing only needs to vanish on zero output. -/
theorem twoWall_transfer_injective
    (T : X →ₗ[ℝ] V) (x₁ x₂ : Z →ₗ[ℝ] X) (y₁ y₂ : Z → Y)
    (P : Y → V → ℝ) (hZero : ∀ y, P y 0 = 0)
    (hPos : ∀ p : Z, p ≠ 0 → 0 < P (y₁ p) (T (x₂ p)) - P (y₂ p) (T (x₁ p))) :
    Function.Injective ((T.comp x₁).prod (T.comp x₂)) := by
  apply (injective_iff_map_eq_zero _).mpr
  intro p h
  have h₁ : T (x₁ p) = 0 := congrArg Prod.fst h
  have h₂ : T (x₂ p) = 0 := congrArg Prod.snd h
  by_contra hp
  have h := hPos p hp
  rw [h₁, h₂, hZero, hZero, sub_zero] at h
  exact lt_irrefl _ h

/-- Each finite-rank channel can carry at most two real parameter
dimensions per rank. Finite dimensionality of Z follows from injection. -/
theorem twoWall_finrank_le_twice_transfer_rank
    (T : X →ₗ[ℝ] V) [FiniteDimensional ℝ (LinearMap.range T)] (x₁ x₂ : Z →ₗ[ℝ] X)
    (hInj : Function.Injective ((T.comp x₁).prod (T.comp x₂))) :
    FiniteDimensional ℝ Z ∧
      Module.finrank ℝ Z ≤ 2 * Module.finrank ℝ (LinearMap.range T) := by
  let J := (T.rangeRestrict.comp x₁).prod (T.rangeRestrict.comp x₂)
  have hJ : Function.Injective J := by
    intro p q h
    exact hInj (congrArg (fun z : LinearMap.range T × LinearMap.range T =>
      ((z.1 : V), (z.2 : V))) h)
  have hBound := J.finrank_le_finrank_of_injective hJ
  rw [Module.finrank_prod, ← two_mul] at hBound
  exact ⟨Module.Finite.of_injective J hJ, hBound⟩

end Algebra

section Approximation

variable {X Y Z : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X]
  [NormedAddCommGroup Y] [NormedSpace ℝ Y] [NormedAddCommGroup Z] [NormedSpace ℝ Z]

/-- Norm budget for an error in the actual cross-wall operator. -/
theorem twoWall_flux_norm_bound (T : X →L[ℝ] Y →L[ℝ] ℝ)
    (x₁ x₂ : Z →L[ℝ] X) (y₁ y₂ : Z →L[ℝ] Y) (p : Z) :
    |T (x₂ p) (y₁ p) - T (x₁ p) (y₂ p)| ≤
      ‖T‖ * (‖x₂‖ * ‖y₁‖ + ‖x₁‖ * ‖y₂‖) * ‖p‖ ^ 2 := by
  have hTerm (x : Z →L[ℝ] X) (y : Z →L[ℝ] Y) :
      |T (x p) (y p)| ≤ ‖T‖ * (‖x‖ * ‖p‖) * (‖y‖ * ‖p‖) := by
    rw [← Real.norm_eq_abs]
    exact T.le_of_opNorm₂_le_of_le le_rfl (x.le_opNorm p) (y.le_opNorm p)
  exact (abs_sub _ _).trans
    ((add_le_add (hTerm x₂ y₁) (hTerm x₁ y₂)).trans_eq (by ring))

/-- A finite-rank approximation A that resolves the coercive flux gap
retains the joint injection and hence the full rank lower bound. -/
theorem twoWall_rank_of_operator_approximation
    (T A : X →L[ℝ] Y →L[ℝ] ℝ) [FiniteDimensional ℝ (LinearMap.range A.toLinearMap)]
    (x₁ x₂ : Z →L[ℝ] X) (y₁ y₂ : Z →L[ℝ] Y) {c : ℝ}
    (hLower : ∀ p : Z, c * ‖p‖ ^ 2 ≤ T (x₂ p) (y₁ p) - T (x₁ p) (y₂ p))
    (hSmall : ‖T - A‖ * (‖x₂‖ * ‖y₁‖ + ‖x₁‖ * ‖y₂‖) < c) :
    Function.Injective ((A.toLinearMap.comp x₁.toLinearMap).prod
      (A.toLinearMap.comp x₂.toLinearMap)) ∧
    FiniteDimensional ℝ Z ∧
      Module.finrank ℝ Z ≤ 2 * Module.finrank ℝ (LinearMap.range A.toLinearMap) := by
  have hPos (p : Z) (hp : p ≠ 0) : 0 < A (x₂ p) (y₁ p) - A (x₁ p) (y₂ p) := by
    have hErr := (le_abs_self _).trans (twoWall_flux_norm_bound (T - A) x₁ x₂ y₁ y₂ p)
    have hGap := mul_lt_mul_of_pos_right hSmall (sq_pos_of_ne_zero (norm_ne_zero_iff.mpr hp))
    have h := hErr.trans_lt hGap
    change (T (x₂ p) (y₁ p) - A (x₂ p) (y₁ p)) -
      (T (x₁ p) (y₂ p) - A (x₁ p) (y₂ p)) < c * ‖p‖ ^ 2 at h
    linarith only [h, hLower p]
  have hInj := twoWall_transfer_injective A.toLinearMap x₁.toLinearMap x₂.toLinearMap
    y₁ y₂ (fun y v => v y) (fun _ => rfl) hPos
  exact ⟨hInj, twoWall_finrank_le_twice_transfer_rank _ _ _ hInj⟩

/-- If the two output channels cannot fit the parameter space, the
operator error must consume at least the entire flux gap. -/
theorem twoWall_low_rank_error_lower_bound
    (T A : X →L[ℝ] Y →L[ℝ] ℝ) [FiniteDimensional ℝ (LinearMap.range A.toLinearMap)]
    (x₁ x₂ : Z →L[ℝ] X) (y₁ y₂ : Z →L[ℝ] Y) {c : ℝ}
    (hLower : ∀ p : Z, c * ‖p‖ ^ 2 ≤ T (x₂ p) (y₁ p) - T (x₁ p) (y₂ p))
    (hLow : 2 * Module.finrank ℝ (LinearMap.range A.toLinearMap) < Module.finrank ℝ Z) :
    c ≤ ‖T - A‖ * (‖x₂‖ * ‖y₁‖ + ‖x₁‖ * ‖y₂‖) := by
  exact le_of_not_gt fun hSmall =>
    hLow.not_ge (twoWall_rank_of_operator_approximation T A x₁ x₂ y₁ y₂ hLower hSmall).2.2

end Approximation

end InverseScattering
