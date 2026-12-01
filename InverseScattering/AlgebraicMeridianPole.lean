module

public import Mathlib.RingTheory.Valuation.IsTrivialOn

/-! # Pole orders for polynomial-height meridians -/

public section

open Polynomial

set_option autoImplicit false

namespace InverseScattering

variable {K F Γ : Type*} [Field K] [Field F] [Algebra K F]
  [LinearOrderedCommGroupWithZero Γ]

/-- For the multiplicative convention, a value greater than one denotes a pole.
A polynomial of degree at least two in the height `c * ξ * η` cannot have the
same value as the quadratic confocal expression if both coordinates have poles. -/
theorem meridian_coordinate_no_pole_of_polynomial_height
    (v : Valuation F Γ) [v.IsTrivialOn K] {P : K[X]} (hP : 2 ≤ P.natDegree)
    {c σ : K} (hc : c ≠ 0) {ξ η : F}
    (heq : P.aeval (algebraMap K F c * ξ * η) =
      (algebraMap K F c) ^ 2 *
        (ξ ^ 2 + algebraMap K F σ * η ^ 2 - algebraMap K F σ))
    (hξ : 1 < v ξ) : v η ≤ 1 := by
  by_contra! hη
  let z := algebraMap K F c * ξ * η
  have hvc : v (algebraMap K F c) = 1 := Valuation.IsTrivialOn.eq_one c hc
  have hvz : v z = v ξ * v η := by
    dsimp only [z]
    rw [v.map_mul, v.map_mul, hvc, one_mul]
  have hξz : v ξ < v z := hvz ▸ lt_mul_of_one_lt_right (zero_lt_one.trans hξ) hη
  have hηz : v η < v z := hvz ▸ lt_mul_left (zero_lt_one.trans hη) hξ
  have hz : 1 < v z := hξ.trans hξz
  have hξsq : v (ξ ^ 2) < (v z) ^ 2 := by
    rw [v.map_pow]
    exact pow_lt_pow_left₀ hξz zero_le (by decide)
  have hηsq : v (η ^ 2) < (v z) ^ 2 := by
    rw [v.map_pow]
    exact pow_lt_pow_left₀ hηz zero_le (by decide)
  have hσ : v (algebraMap K F σ) ≤ 1 :=
    Valuation.IsTrivialOn.valuation_algebraMap_le_one v σ
  have hmix : v (algebraMap K F σ * η ^ 2) < (v z) ^ 2 := by
    rw [v.map_mul]
    exact ((mul_le_mul_of_nonneg_right hσ zero_le).trans_eq (one_mul _)).trans_lt hηsq
  have hconst : v (algebraMap K F σ) < (v z) ^ 2 :=
    hσ.trans_lt (by simpa using (pow_lt_pow_left₀ hz zero_le (by decide : (2 : ℕ) ≠ 0)))
  have hupper : v (P.aeval z) < (v z) ^ 2 := by
    rw [heq, v.map_mul, v.map_pow, hvc, one_pow, one_mul]
    exact v.map_sub_lt (v.map_add_lt hξsq hmix) hconst
  have hPne : P ≠ 0 := by
    intro h
    simp [h] at hP
  have hlower : (v z) ^ 2 ≤ v (P.aeval z) := by
    rw [valuation_aeval_eq_valuation_X_pow_natDegree_of_one_lt_valuation_X z hz hPne]
    exact pow_le_pow_right₀ hz.le hP
  exact (not_lt_of_ge hlower) hupper

/-- Polynomial-height form of the pole test, with a transverse squared radius
`ρ₂ = P(z)` and the confocal identity for `ρ₂ + z²`. -/
theorem meridian_coordinate_no_pole_of_transverse_polynomial
    (v : Valuation F Γ) [v.IsTrivialOn K] {P : K[X]} (hP : 2 ≤ (P + X ^ 2).natDegree)
    {c σ : K} (hc : c ≠ 0) {ξ η z ρ₂ : F}
    (hz : z = algebraMap K F c * ξ * η) (hρ : ρ₂ = P.aeval z)
    (hconfocal : ρ₂ + z ^ 2 = (algebraMap K F c) ^ 2 *
      (ξ ^ 2 + algebraMap K F σ * η ^ 2 - algebraMap K F σ))
    (hξ : 1 < v ξ) : v η ≤ 1 := by
  refine meridian_coordinate_no_pole_of_polynomial_height v hP (σ := σ) hc ?_ hξ
  simpa [hz, hρ] using hconfocal

end InverseScattering
