module

public import Mathlib.Analysis.InnerProductSpace.Projection.Basic
public import Mathlib.Analysis.Real.Sqrt
import Mathlib.Analysis.Normed.Operator.Bilinear
import Mathlib.Tactic.Ring

/-! # Bilinear radiation bounds on best Neumann trace residuals -/

public noncomputable section

set_option autoImplicit false

namespace InverseScattering

variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H]

/-- The bilinear Green pairing uses conjugation in the first slot of the
Hermitian inner product. -/
@[expose] def radiationGreenPairing (J : H →ₗᵢ⋆[ℂ] H) (K : H →L[ℂ] H) (x y : H) : ℂ :=
  inner ℂ (J x) (K y)

/-- Boundedness with the norm of the Green trace operator. -/
theorem norm_radiationGreenPairing_le (J : H →ₗᵢ⋆[ℂ] H) (K : H →L[ℂ] H) (x y : H) :
    ‖radiationGreenPairing J K x y‖ ≤ ‖K‖ * ‖x‖ * ‖y‖ := by
  rw [radiationGreenPairing]
  calc
    _ ≤ ‖J x‖ * ‖K y‖ := norm_inner_le_norm _ _
    _ = ‖x‖ * ‖K y‖ := by rw [J.norm_map]
    _ ≤ ‖x‖ * (‖K‖ * ‖y‖) := mul_le_mul_of_nonneg_left (K.le_opNorm y) (norm_nonneg _)
    _ = _ := by ring

/-- The curried pairing is a bounded complex bilinear map. -/
@[expose] def radiationGreenBilinear (J : H →ₗᵢ⋆[ℂ] H) (K : H →L[ℂ] H) :
    H →L[ℂ] H →L[ℂ] ℂ :=
  LinearMap.mkContinuous₂
    { toFun := fun x => ((innerSL ℂ (J x)).comp K).toLinearMap
      map_add' := by
        intro x x'
        ext y
        simp
      map_smul' := by
        intro c x
        ext y
        simp [J.map_smulₛₗ] }
    ‖K‖ (norm_radiationGreenPairing_le J K)

@[simp]
theorem radiationGreenBilinear_apply (J : H →ₗᵢ⋆[ℂ] H) (K : H →L[ℂ] H) (x y : H) :
    radiationGreenBilinear J K x y = radiationGreenPairing J K x y := by
  simp [radiationGreenBilinear, radiationGreenPairing]

/-- A bilinear Green pairing of two best residuals is controlled by the
product of the two actual distances to the candidate subspaces. -/
theorem norm_radiationGreenPairing_projectionResidual_le
    (J : H →ₗᵢ⋆[ℂ] H) (K : H →L[ℂ] H)
    (S T : Submodule ℂ H) [S.HasOrthogonalProjection] [T.HasOrthogonalProjection] (g h : H) :
    ‖radiationGreenPairing J K (g - S.starProjection g) (h - T.starProjection h)‖ ≤
      ‖K‖ * Metric.infDist g S * Metric.infDist h T := by
  have hS := S.dist_starProjection_eq_infDist g
  have hT := T.dist_starProjection_eq_infDist h
  rw [dist_eq_norm] at hS hT
  simpa only [hS, hT] using
    norm_radiationGreenPairing_le J K (g - S.starProjection g) (h - T.starProjection h)

/-- An observation identity valid for every pair of candidate shell traces
can be evaluated at both orthogonal projections. -/
theorem norm_radiationObservation_le_infDist_product
    (J : H →ₗᵢ⋆[ℂ] H) (K : H →L[ℂ] H)
    (S T : Submodule ℂ H) [S.HasOrthogonalProjection] [T.HasOrthogonalProjection]
    (g h : H) {A : ℂ}
    (hA : ∀ p ∈ S, ∀ q ∈ T, A = radiationGreenPairing J K (g - p) (h - q)) :
    ‖A‖ ≤ ‖K‖ * Metric.infDist g S * Metric.infDist h T := by
  rw [hA (S.starProjection g) (S.starProjection_apply_mem g)
    (T.starProjection h) (T.starProjection_apply_mem h)]
  exact norm_radiationGreenPairing_projectionResidual_le J K S T g h

/-- A nonzero diagonal observation gives a square-root lower bound on
the best residual for that incidence. -/
theorem sqrt_radiationGreenDiagonal_le_infDist
    (J : H →ₗᵢ⋆[ℂ] H) (K : H →L[ℂ] H) (hK : 0 < ‖K‖)
    (T : Submodule ℂ H) [T.HasOrthogonalProjection] (g : H) {A : ℂ}
    (hA : A = radiationGreenPairing J K (g - T.starProjection g) (g - T.starProjection g)) :
    Real.sqrt (‖A‖ / ‖K‖) ≤ Metric.infDist g T := by
  have h := norm_radiationGreenPairing_projectionResidual_le J K T T g g
  rw [← hA] at h
  apply Real.sqrt_le_iff.mpr ⟨Metric.infDist_nonneg, (div_le_iff₀ hK).2 ?_⟩
  calc
    _ ≤ ‖K‖ * Metric.infDist g T * Metric.infDist g T := h
    _ = _ := by ring

/-- A cross observation or either diagonal observation detects a residual
among the two incidences. All three entries use the same operator. -/
theorem sqrt_radiationGreenTwoIncidences_le_max_infDist
    (J : H →ₗᵢ⋆[ℂ] H) (K : H →L[ℂ] H) (hK : 0 < ‖K‖)
    (S T : Submodule ℂ H) [S.HasOrthogonalProjection] [T.HasOrthogonalProjection]
    (g h : H) {A B C : ℂ}
    (hA : A = radiationGreenPairing J K (g - S.starProjection g) (g - S.starProjection g))
    (hB : B = radiationGreenPairing J K (h - T.starProjection h) (h - T.starProjection h))
    (hC : C = radiationGreenPairing J K (g - S.starProjection g) (h - T.starProjection h)) :
    Real.sqrt (max (max ‖A‖ ‖B‖) ‖C‖ / ‖K‖) ≤
      max (Metric.infDist g S) (Metric.infDist h T) := by
  let D := max (Metric.infDist g S) (Metric.infDist h T)
  have hD : 0 ≤ D := Metric.infDist_nonneg.trans (le_max_left _ _)
  have hbound (a b : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b) (haD : a ≤ D) (hbD : b ≤ D) :
      ‖K‖ * a * b ≤ D ^ 2 * ‖K‖ := by
    calc
      _ = ‖K‖ * (a * b) := mul_assoc _ _ _
      _ ≤ ‖K‖ * (D * D) := mul_le_mul_of_nonneg_left
        (mul_le_mul haD hbD hb hD) (norm_nonneg _)
      _ = _ := by ring
  have hg : Metric.infDist g S ≤ D := le_max_left _ _
  have hh : Metric.infDist h T ≤ D := le_max_right _ _
  have hg₀ : 0 ≤ Metric.infDist g S := Metric.infDist_nonneg
  have hh₀ : 0 ≤ Metric.infDist h T := Metric.infDist_nonneg
  apply Real.sqrt_le_iff.mpr ⟨hD, (div_le_iff₀ hK).2 ?_⟩
  apply max_le (max_le _ _) _
  · rw [hA]
    exact (norm_radiationGreenPairing_projectionResidual_le J K S S g g).trans
      (hbound _ _ hg₀ hg₀ hg hg)
  · rw [hB]
    exact (norm_radiationGreenPairing_projectionResidual_le J K T T h h).trans
      (hbound _ _ hh₀ hh₀ hh hh)
  · rw [hC]
    exact (norm_radiationGreenPairing_projectionResidual_le J K S T g h).trans
      (hbound _ _ hg₀ hh₀ hg hh)

/-- A reflection preserving the inner product and commuting with both the
conjugation and the trace operator preserves the Green bilinear form. -/
theorem radiationGreenBilinear_reflection
    (J : H →ₗᵢ⋆[ℂ] H) (K : H →L[ℂ] H) (P : H →ₗᵢ[ℂ] H)
    (hJ : ∀ x, J (P x) = P (J x)) (hK : ∀ x, K (P x) = P (K x)) (x y : H) :
    radiationGreenBilinear J K (P x) (P y) = radiationGreenBilinear J K x y := by
  simp only [radiationGreenBilinear_apply, radiationGreenPairing, hJ, hK, P.inner_map_map]

/-- Invariance under the simultaneous action separates vectors of opposite parity. -/
theorem radiationBilinear_cross_zero
    (B : H →L[ℂ] H →L[ℂ] ℂ) (P : H → H)
    (hP : ∀ x y, B (P x) (P y) = B x y)
    {x y : H} (hx : P x = x) (hy : P y = -y) :
    B x y = 0 ∧ B y x = 0 := by
  have hxy := hP x y
  have hyx := hP y x
  rw [hx, hy, map_neg, neg_eq_iff_add_eq_zero, ← two_mul] at hxy
  rw [hy, hx, map_neg, neg_apply, neg_eq_iff_add_eq_zero, ← two_mul] at hyx
  exact ⟨(mul_eq_zero.mp hxy).resolve_left two_ne_zero,
    (mul_eq_zero.mp hyx).resolve_left two_ne_zero⟩

/-- Backscatter plus or minus forward scatter isolates the even or odd
quadratic pairing when the opposite parities do not couple. -/
theorem radiationBilinear_parity_sum_difference
    (B : H →L[ℂ] H →L[ℂ] ℂ) {x y : H}
    (hxy : B x y = 0) (hyx : B y x = 0) {back forward : ℂ}
    (hBack : back = B (x + y) (x + y)) (hForw : forward = B (x + y) (x - y)) :
    back + forward = 2 * B x x ∧ back - forward = 2 * B y y := by
  rw [hBack, hForw]
  simp only [map_add, map_sub, add_apply, hxy, hyx, add_zero,
    zero_add]
  constructor <;> ring

/-- The two parity observations give separate lower bounds on the distances
of the physical Neumann traces to the corresponding shell trace spaces. -/
theorem sqrt_radiationGreenParity_le_infDist
    (J : H →ₗᵢ⋆[ℂ] H) (K : H →L[ℂ] H) (hK : 0 < ‖K‖)
    (S T : Submodule ℂ H) [S.HasOrthogonalProjection] [T.HasOrthogonalProjection]
    (g h : H) {x y : H} (hx : x = g - S.starProjection g) (hy : y = h - T.starProjection h)
    (hxy : radiationGreenPairing J K x y = 0) (hyx : radiationGreenPairing J K y x = 0)
    {back forward : ℂ}
    (hBack : back = radiationGreenPairing J K (x + y) (x + y))
    (hForw : forward = radiationGreenPairing J K (x + y) (x - y)) :
    Real.sqrt (‖back + forward‖ / (2 * ‖K‖)) ≤ Metric.infDist g S ∧
      Real.sqrt (‖back - forward‖ / (2 * ‖K‖)) ≤ Metric.infDist h T := by
  have hn := radiationBilinear_parity_sum_difference (radiationGreenBilinear J K)
    (x := x) (y := y) (back := back) (forward := forward)
    (by simpa only [radiationGreenBilinear_apply] using hxy)
    (by simpa only [radiationGreenBilinear_apply] using hyx)
    (by simpa only [radiationGreenBilinear_apply] using hBack)
    (by simpa only [radiationGreenBilinear_apply] using hForw)
  simp only [radiationGreenBilinear_apply] at hn
  have hnorm (a : ℂ) : ‖2 * a‖ / (2 * ‖K‖) = ‖a‖ / ‖K‖ := by
    rw [norm_mul, Complex.norm_two, mul_div_mul_left _ _ two_ne_zero]
  rw [hn.1, hn.2, hnorm, hnorm]
  exact ⟨sqrt_radiationGreenDiagonal_le_infDist J K hK S g (by rw [hx]),
    sqrt_radiationGreenDiagonal_le_infDist J K hK T h (by rw [hy])⟩

/-- For traces in reflection sectors, the orthogonal-projection residuals
inherit parity, so commuting Green and conjugation operators give the two
separate observation bounds. -/
theorem sqrt_radiationGreenParity_le_infDist_of_reflection
    (J : H →ₗᵢ⋆[ℂ] H) (K : H →L[ℂ] H) (hK : 0 < ‖K‖)
    (P : H →ₗᵢ[ℂ] H) (hJP : ∀ x, J (P x) = P (J x)) (hKP : ∀ x, K (P x) = P (K x))
    (S T : Submodule ℂ H) [S.HasOrthogonalProjection] [T.HasOrthogonalProjection]
    (g h : H) (hg : P g = g) (hh : P h = -h)
    (hS : ∀ p ∈ S, P p = p) (hT : ∀ p ∈ T, P p = -p)
    {x y : H} (hx : x = g - S.starProjection g) (hy : y = h - T.starProjection h)
    {back forward : ℂ}
    (hBack : back = radiationGreenPairing J K (x + y) (x + y))
    (hForw : forward = radiationGreenPairing J K (x + y) (x - y)) :
    Real.sqrt (‖back + forward‖ / (2 * ‖K‖)) ≤ Metric.infDist g S ∧
      Real.sqrt (‖back - forward‖ / (2 * ‖K‖)) ≤ Metric.infDist h T := by
  have hxP : P x = x := by
    rw [hx, map_sub, hg, hS _ (S.starProjection_apply_mem g)]
  have hyP : P y = -y := by
    rw [hy, map_sub, hh, hT _ (T.starProjection_apply_mem h), neg_sub]
    simp [sub_eq_add_neg, add_comm]
  have hzero := radiationBilinear_cross_zero (radiationGreenBilinear J K) P
    (radiationGreenBilinear_reflection J K P hJP hKP) hxP hyP
  simp only [radiationGreenBilinear_apply] at hzero
  exact sqrt_radiationGreenParity_le_infDist J K hK S T g h hx hy hzero.1 hzero.2 hBack hForw

end InverseScattering
