module

public import Mathlib.RingTheory.Valuation.IsTrivialOn
public import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.Ring

/-! # Valuations of squared distances at an algebraic end -/

public section

open scoped BigOperators

set_option autoImplicit false

namespace InverseScattering

/-- The bilinear squared distance to a source in three coordinates. -/
@[expose] def sourceSquaredDistance {F : Type*} [CommRing F] (x c : Fin 3 → F) : F :=
  ∑ j, (x j - c j) ^ 2

/-- The difference of the two quadratic distances has a linear part in the
observation point and a constant part depending only on the sources. -/
theorem sourceSquaredDistance_sub {F : Type*} [CommRing F] (x c c' : Fin 3 → F) :
    sourceSquaredDistance x c - sourceSquaredDistance x c' =
      2 * (∑ j, (c' j - c j) * x j) + ((∑ j, c j ^ 2) - ∑ j, (c' j) ^ 2) := by
  simp only [sourceSquaredDistance, Fin.sum_univ_three]
  ring

variable {K F Γ : Type*} [Field K] [Field F] [Algebra K F]
  [LinearOrderedCommGroupWithZero Γ]

/-- On an end where the linear source difference has a pole, the difference
of squared distances has exactly that pole. At least one of the two actual
squared distances has valuation at least as large. -/
theorem sourceSquaredDistance_pole_alternative
    (v : Valuation F Γ) [v.IsTrivialOn K] (h2 : (2 : K) ≠ 0)
    (x : Fin 3 → F) (c c' : Fin 3 → K)
    (hp : 1 < v (∑ j, algebraMap K F (c' j - c j) * x j)) :
    let q := sourceSquaredDistance x (fun j => algebraMap K F (c j))
    let q' := sourceSquaredDistance x (fun j => algebraMap K F (c' j))
    let θ := v (∑ j, algebraMap K F (c' j - c j) * x j)
    v (q - q') = θ ∧ (θ ≤ v q ∨ θ ≤ v q') := by
  dsimp only
  have hconst : v ((∑ j, (algebraMap K F (c j)) ^ 2) -
      ∑ j, (algebraMap K F (c' j)) ^ 2) ≤ 1 := by
    have hcast (a : Fin 3 → K) : algebraMap K F (∑ j, (a j) ^ 2) =
        ∑ j, (algebraMap K F (a j)) ^ 2 := by
      rw [map_sum]
      exact Finset.sum_congr rfl fun j _ => map_pow (algebraMap K F) (a j) 2
    rw [← hcast c, ← hcast c', ← map_sub]
    exact Valuation.IsTrivialOn.valuation_algebraMap_le_one v _
  have ht : v (2 : F) = 1 := by
    have hcast : algebraMap K F (2 : K) = (2 : F) := map_ofNat ..
    rw [← hcast]
    exact Valuation.IsTrivialOn.eq_one (v := v) (2 : K) h2
  have hline : v (2 * (∑ j, algebraMap K F (c' j - c j) * x j)) =
      v (∑ j, algebraMap K F (c' j - c j) * x j) := by
    rw [v.map_mul, ht, one_mul]
  have heq : v (sourceSquaredDistance x (fun j => algebraMap K F (c j)) -
      sourceSquaredDistance x (fun j => algebraMap K F (c' j))) =
      v (∑ j, algebraMap K F (c' j - c j) * x j) := by
    rw [sourceSquaredDistance_sub]
    simp only [← map_sub (algebraMap K F) _ _] -- convert the shift inside the sum
    rw [v.map_add_eq_of_lt_left, hline]
    rw [hline]
    exact hconst.trans_lt hp
  refine ⟨heq, le_max_iff.mp ?_⟩
  rw [← heq]
  exact v.map_sub _ _

/-- Translating the source by any constant changes the squared radius by
at most the coordinate valuation bound, uniformly in the chosen source. -/
theorem sourceSquaredDistance_sub_origin_le
    (v : Valuation F Γ) [v.IsTrivialOn K] (x : Fin 3 → F) (c : Fin 3 → K)
    {H : Γ} (hH : 1 ≤ H) (hx : ∀ j, v (x j) ≤ H) :
    v (sourceSquaredDistance x (fun j => algebraMap K F (c j)) - ∑ j, (x j) ^ 2) ≤ H := by
  have hexp : sourceSquaredDistance x (fun j => algebraMap K F (c j)) -
      ∑ j, (x j) ^ 2 = 2 * (∑ j, -(algebraMap K F (c j)) * x j) +
        ∑ j, (algebraMap K F (c j)) ^ 2 := by
    simpa [sourceSquaredDistance] using
      sourceSquaredDistance_sub x (fun j => algebraMap K F (c j)) (0 : Fin 3 → F)
  have hscalar (a : K) : v (algebraMap K F a) ≤ 1 :=
    Valuation.IsTrivialOn.valuation_algebraMap_le_one v a
  have htwo : v (2 : F) ≤ 1 := by
    have hcast : algebraMap K F (2 : K) = (2 : F) := map_ofNat ..
    rw [← hcast]
    exact hscalar 2
  have hlin : v (∑ j, -(algebraMap K F (c j)) * x j) ≤ H := by
    apply v.map_sum_le
    intro j _
    rw [v.map_mul, v.map_neg]
    exact ((mul_le_mul_of_nonneg_right (hscalar (c j)) zero_le).trans_eq
      (one_mul _)).trans (hx j)
  have hconst : v (∑ j, (algebraMap K F (c j)) ^ 2) ≤ 1 := by
    apply v.map_sum_le
    intro j _
    rw [v.map_pow]
    simpa only [one_pow] using (pow_le_pow_left₀ zero_le (hscalar (c j)) 2)
  rw [hexp]
  apply v.map_add_le _ (hconst.trans hH)
  rw [v.map_mul]
  exact ((mul_le_mul_of_nonneg_right htwo zero_le).trans_eq (one_mul _)).trans hlin

/-- If the leading squared-radius term cancels at an algebraic end, every
constant-source squared distance stays strictly below quadratic valuation. -/
theorem sourceSquaredDistance_lt_sq_of_origin_lt_sq
    (v : Valuation F Γ) [v.IsTrivialOn K] (x : Fin 3 → F) (c : Fin 3 → K)
    {H : Γ} (hH : 1 < H) (hx : ∀ j, v (x j) ≤ H)
    (hquad : v (∑ j, (x j) ^ 2) < H ^ 2) :
    v (sourceSquaredDistance x (fun j => algebraMap K F (c j))) < H ^ 2 := by
  have hHsq : H < H ^ 2 := by
    rw [pow_two]
    exact lt_mul_of_one_lt_right (zero_lt_one.trans hH) hH
  have hdiff := (sourceSquaredDistance_sub_origin_le v x c hH.le hx).trans_lt hHsq
  have h := v.map_add_lt hdiff hquad
  rwa [sub_add_cancel] at h

/-- At an isotropic leading end seen by the linear source difference, at
least one squared distance has valuation between the coordinate valuation
and its square, with strict inequality at the upper end. -/
theorem sourceSquaredDistance_isotropic_pole_alternative
    (v : Valuation F Γ) [v.IsTrivialOn K] (h2 : (2 : K) ≠ 0)
    (x : Fin 3 → F) (c c' : Fin 3 → K) {H : Γ}
    (hH : 1 < H) (hx : ∀ j, v (x j) ≤ H) (hquad : v (∑ j, (x j) ^ 2) < H ^ 2)
    (hlin : v (∑ j, algebraMap K F (c' j - c j) * x j) = H) :
    let q := sourceSquaredDistance x (fun j => algebraMap K F (c j))
    let q' := sourceSquaredDistance x (fun j => algebraMap K F (c' j))
    (H ≤ v q ∧ v q < H ^ 2) ∨ (H ≤ v q' ∧ v q' < H ^ 2) := by
  have hp : 1 < v (∑ j, algebraMap K F (c' j - c j) * x j) := hlin.symm ▸ hH
  obtain ⟨_, h⟩ := sourceSquaredDistance_pole_alternative v h2 x c c' hp
  rw [hlin] at h
  rcases h with hc | hc'
  · exact Or.inl ⟨hc, sourceSquaredDistance_lt_sq_of_origin_lt_sq v x c hH hx hquad⟩
  · exact Or.inr ⟨hc', sourceSquaredDistance_lt_sq_of_origin_lt_sq v x c' hH hx hquad⟩

end InverseScattering
