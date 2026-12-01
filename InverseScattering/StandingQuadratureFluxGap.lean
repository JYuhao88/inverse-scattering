module

public import InverseScattering.BilinearRadiationResidual
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Module

/-! # A flux certificate uniform over all real standing-wave quadratures -/

public noncomputable section

set_option autoImplicit false

namespace InverseScattering

variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H]

/-- Take the real part after multiplication by a complex phase. -/
@[expose] def standingQuadrature (J : H →ₗᵢ⋆[ℂ] H) (a : ℂ) (g : H) : H :=
  (1 / 2 : ℂ) • (a • g + J (a • g))

private theorem standingFlux_phase_invariant (K : H →L[ℂ] H) (r : H)
    {a : ℂ} (ha : ‖a‖ = 1) :
    inner ℂ (a • r) (K (a • r)) = inner ℂ r (K r) := by
  rw [map_smul, inner_smul_right, inner_smul_left]
  have h : a * (starRingEnd ℂ) a = 1 := by
    change a * star a = 1
    rw [Complex.star_def, Complex.mul_conj, Complex.normSq_eq_norm_sq, ha]
    norm_num
  rw [← mul_assoc, h, one_mul]

/-- For a unit phase \(a\), the real quadrature pairs exactly to the
sesquilinear term plus \(a^2\) times the bilinear one. -/
theorem standingQuadrature_pairing_eq (J : H →ₗᵢ⋆[ℂ] H) (K : H →L[ℂ] H)
    (r : H) {a : ℂ} (ha : ‖a‖ = 1) :
    2 * inner ℂ (standingQuadrature J a r) (K (a • r)) =
      inner ℂ r (K r) + a ^ 2 * radiationGreenPairing J K r r := by
  have hExpand : 2 * inner ℂ (standingQuadrature J a r) (K (a • r)) =
      inner ℂ (a • r) (K (a • r)) + radiationGreenPairing J K (a • r) (a • r) := by
    simp only [standingQuadrature, radiationGreenPairing, inner_smul_left, inner_add_left]
    have hhalf : (starRingEnd ℂ) (1 / 2) = 1 / 2 := by
      rw [map_div₀, map_one, map_ofNat]
    rw [hhalf]
    ring
  rw [hExpand, standingFlux_phase_invariant K r ha]
  simp only [← radiationGreenBilinear_apply, map_smul, smul_apply, smul_eq_mul, pow_two]
  ring

/-- The two full moduli give a phase-uniform gap by the reverse triangle inequality. -/
theorem standingQuadrature_modulus_gap (J : H →ₗᵢ⋆[ℂ] H) (K : H →L[ℂ] H)
    (r : H) {a : ℂ} (ha : ‖a‖ = 1) :
    |‖inner ℂ r (K r)‖ - ‖radiationGreenPairing J K r r‖| ≤
      2 * ‖standingQuadrature J a r‖ * ‖K r‖ := by
  let c := inner ℂ r (K r)
  let b := radiationGreenPairing J K r r
  have hb : ‖-(a ^ 2 * b)‖ = ‖b‖ := by
    rw [norm_neg, norm_mul, norm_pow, ha, one_pow, one_mul]
  have hRev := abs_norm_sub_norm_le c (-(a ^ 2 * b))
  rw [hb, sub_neg_eq_add] at hRev
  have hKz : ‖K (a • r)‖ = ‖K r‖ := by rw [map_smul, norm_smul, ha, one_mul]
  calc
    _ ≤ ‖c + a ^ 2 * b‖ := hRev
    _ = 2 * ‖inner ℂ (standingQuadrature J a r) (K (a • r))‖ := by
      rw [show c + a ^ 2 * b = _ from (standingQuadrature_pairing_eq J K r ha).symm,
        norm_mul, Complex.norm_two]
    _ ≤ 2 * ‖standingQuadrature J a r‖ * ‖K r‖ := by
      rw [← hKz, mul_assoc]
      exact mul_le_mul_of_nonneg_left (norm_inner_le_norm _ _) (by norm_num)

/-- A positive flux minus the bilinear backscatter modulus controls every
phase-normalized real quadrature of the same residual. -/
theorem standingQuadrature_flux_gap (J : H →ₗᵢ⋆[ℂ] H) (K : H →L[ℂ] H)
    (r : H) {a : ℂ} (ha : ‖a‖ = 1) :
    (inner ℂ r (K r)).im - ‖radiationGreenPairing J K r r‖ ≤
      2 * ‖standingQuadrature J a r‖ * ‖K r‖ := by
  refine le_trans ?_ (standingQuadrature_modulus_gap J K r ha)
  have hi := (le_abs_self (inner ℂ r (K r)).im).trans (Complex.abs_im_le_norm _)
  exact (sub_le_sub_right hi _).trans (le_abs_self _)

/-- An invariant trace space has a conjugation-equivariant best projection. -/
theorem standingConjugation_commutes_starProjection (J : H →ₗᵢ⋆[ℂ] H)
    (hInv : ∀ x, J (J x) = x) (T : Submodule ℂ H) [T.HasOrthogonalProjection]
    (hT : ∀ x ∈ T, J x ∈ T) (x : H) :
    J (T.starProjection x) = T.starProjection (J x) := by
  let p := J (T.starProjection x)
  let q := T.starProjection (J x)
  have hp : p ∈ T := hT _ (T.starProjection_apply_mem x)
  have hq : q ∈ T := T.starProjection_apply_mem (J x)
  have hmin := Metric.infDist_le_dist_of_mem (x := x) (hT q hq)
  rw [← T.dist_starProjection_eq_infDist x, dist_eq_norm, dist_eq_norm] at hmin
  have hn (v w : H) : ‖J v - J w‖ = ‖v - w‖ := by rw [← map_sub, J.norm_map]
  have hle : ‖J x - p‖ ≤ ‖J x - q‖ := by
    change ‖J x - J (T.starProjection x)‖ ≤ ‖J x - q‖
    rw [hn, ← hInv q, hn]
    exact hmin
  have hpyth : ‖J x - p‖ ^ 2 = ‖J x - q‖ ^ 2 + ‖q - p‖ ^ 2 := by
    rw [← sub_add_sub_cancel (J x) q p]
    simpa only [pow_two] using norm_add_sq_eq_norm_sq_add_norm_sq_of_inner_eq_zero
      (J x - q) (q - p) (Submodule.starProjection_inner_eq_zero (J x) (q - p) (T.sub_mem hq hp))
  have hsq := pow_le_pow_left₀ (norm_nonneg _) hle 2
  have hzero : ‖q - p‖ ^ 2 = 0 := by nlinarith only [hpyth, hsq, sq_nonneg ‖q - p‖]
  exact (sub_eq_zero.mp (norm_eq_zero.mp (sq_eq_zero_iff.mp hzero))).symm

/-- If conjugation commutes with the candidate trace projection, taking a
quadrature commutes with forming the best-projection residual. -/
theorem standingQuadrature_projectionResidual (J : H →ₗᵢ⋆[ℂ] H)
    (T : Submodule ℂ H) [T.HasOrthogonalProjection]
    (hJ : ∀ x, J (T.starProjection x) = T.starProjection (J x)) (a : ℂ) (g : H) :
    standingQuadrature J a (g - T.starProjection g) =
      standingQuadrature J a g - T.starProjection (standingQuadrature J a g) := by
  simp only [standingQuadrature, map_smul, map_add, smul_sub, map_sub, ← hJ]
  module

/-- The bound applies to the actual distance of each rephased quadrature
to the same shell trace subspace. -/
theorem standingQuadrature_flux_gap_le_infDist (J : H →ₗᵢ⋆[ℂ] H)
    (K : H →L[ℂ] H) (T : Submodule ℂ H) [T.HasOrthogonalProjection]
    (hJ : ∀ x, J (T.starProjection x) = T.starProjection (J x)) (g : H)
    {a : ℂ} (ha : ‖a‖ = 1) :
    let r := g - T.starProjection g
    (inner ℂ r (K r)).im - ‖radiationGreenPairing J K r r‖ ≤
      2 * Metric.infDist (standingQuadrature J a g) T * ‖K r‖ := by
  dsimp only
  have h := standingQuadrature_flux_gap J K (g - T.starProjection g) ha
  have hD := T.dist_starProjection_eq_infDist (standingQuadrature J a g)
  rw [dist_eq_norm] at hD
  simpa only [standingQuadrature_projectionResidual J T hJ, hD] using h

/-- Equality of a phased real quadrature with its best projection forces
both complex pairings to cancel with the actual doubled phase. -/
theorem standingQuadrature_pairing_eq_neg_of_mem (J : H →ₗᵢ⋆[ℂ] H)
    (K : H →L[ℂ] H) (T : Submodule ℂ H) [T.HasOrthogonalProjection]
    (hJ : ∀ x, J (T.starProjection x) = T.starProjection (J x)) (g : H)
    {a : ℂ} (ha : ‖a‖ = 1) (hm : standingQuadrature J a g ∈ T) :
    let r := g - T.starProjection g
    inner ℂ r (K r) = -(a ^ 2 * radiationGreenPairing J K r r) := by
  dsimp only
  have h := standingQuadrature_pairing_eq J K (g - T.starProjection g) ha
  rw [standingQuadrature_projectionResidual J T hJ,
    T.starProjection_eq_self_iff.mpr hm, sub_self, inner_zero_left, mul_zero] at h
  exact eq_neg_iff_add_eq_zero.mpr h.symm

/-- Strict flux excess excludes all real quadratures indexed by unit phases. -/
theorem standingQuadrature_not_mem_of_flux_gap (J : H →ₗᵢ⋆[ℂ] H)
    (K : H →L[ℂ] H) (T : Submodule ℂ H) [T.HasOrthogonalProjection]
    (hJ : ∀ x, J (T.starProjection x) = T.starProjection (J x)) (g : H)
    (hGap : let r := g - T.starProjection g
      ‖radiationGreenPairing J K r r‖ < (inner ℂ r (K r)).im)
    {a : ℂ} (ha : ‖a‖ = 1) : standingQuadrature J a g ∉ T := by
  intro hm
  have h := standingQuadrature_flux_gap_le_infDist J K T hJ g ha
  dsimp only at hGap h
  rw [Metric.infDist_zero_of_mem hm, mul_zero, zero_mul] at h
  linarith

/-- Rephasing by \(A-iB\) gives the combination with real coefficients
\(A,B\) of the real and imaginary quadratures. -/
theorem standingQuadrature_real_combination (J : H →ₗᵢ⋆[ℂ] H) (g : H) (A B : ℝ) :
    standingQuadrature J ((A : ℂ) - (B : ℂ) * Complex.I) g =
      (A : ℂ) • standingQuadrature J 1 g + (B : ℂ) • standingQuadrature J (-Complex.I) g := by
  have hconj :
      (starRingEnd ℂ) ((A : ℂ) - (B : ℂ) * Complex.I) =
        (A : ℂ) + (B : ℂ) * Complex.I := by
    change star _ = _
    simp [sub_eq_add_neg]
  have hi : (starRingEnd ℂ) (-Complex.I) = Complex.I := by
    change star (-Complex.I) = _
    simp
  simp only [standingQuadrature, J.map_smulₛₗ, hconj, hi, one_smul]
  module

/-- Strict flux excess excludes every unit combination of the two physical
real quadratures, with no phase choice or minimization hypothesis. -/
theorem standingQuadrature_real_combination_not_mem_of_flux_gap (J : H →ₗᵢ⋆[ℂ] H)
    (K : H →L[ℂ] H) (T : Submodule ℂ H) [T.HasOrthogonalProjection]
    (hJ : ∀ x, J (T.starProjection x) = T.starProjection (J x)) (g : H)
    (hGap : let r := g - T.starProjection g
      ‖radiationGreenPairing J K r r‖ < (inner ℂ r (K r)).im)
    {A B : ℝ} (hUnit : A ^ 2 + B ^ 2 = 1) :
    (A : ℂ) • standingQuadrature J 1 g + (B : ℂ) • standingQuadrature J (-Complex.I) g ∉ T := by
  have hnorm : ‖(A : ℂ) - (B : ℂ) * Complex.I‖ = 1 := by
    have hsq : ‖(A : ℂ) - (B : ℂ) * Complex.I‖ ^ 2 = 1 := by
      rw [Complex.sq_norm, Complex.normSq_apply]
      simpa [Complex.mul_re, Complex.mul_im, pow_two] using hUnit
    nlinarith only [hsq, norm_nonneg ((A : ℂ) - (B : ℂ) * Complex.I)]
  rw [← standingQuadrature_real_combination]
  exact standingQuadrature_not_mem_of_flux_gap J K T hJ g hGap hnorm

end InverseScattering
