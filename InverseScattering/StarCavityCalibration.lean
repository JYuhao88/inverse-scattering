module

public import InverseScattering.ImpedanceCavityIteration
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Real.Sqrt
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Explicit constants for a star-shaped impedance cavity -/

public noncomputable section

set_option autoImplicit false

namespace InverseScattering

/-- The volume multiplier estimate controls the energy by the explicit
two-component Cauchy–Schwarz constant. -/
theorem starCavity_energy_le {k R X g u f : ℝ}
    (hk : 0 < k) (hR : 0 ≤ R) (hX : 0 ≤ X)
    (hg : 0 ≤ g) (hu : 0 ≤ u) (hf : 0 ≤ f)
    (hEnergy : X ^ 2 = g ^ 2 + k ^ 2 * u ^ 2)
    (hMultiplier : X ^ 2 ≤ 2 * f * (R * g + Real.sqrt (1 + (k * R) ^ 2) * u)) :
    X ≤ 2 * Real.sqrt (2 * R ^ 2 + k⁻¹ ^ 2) * f := by
  let s : ℝ := Real.sqrt (1 + (k * R) ^ 2) / k
  let C : ℝ := Real.sqrt (2 * R ^ 2 + k⁻¹ ^ 2)
  have hs : 0 ≤ s := div_nonneg (Real.sqrt_nonneg _) hk.le
  have hC : 0 ≤ C := Real.sqrt_nonneg _
  have hs' : s * k = Real.sqrt (1 + (k * R) ^ 2) := by
    exact div_mul_cancel₀ _ hk.ne'
  have hCoeff : R ^ 2 + s ^ 2 = C ^ 2 := by
    dsimp [C, s]
    rw [div_pow, Real.sq_sqrt (by positivity), Real.sq_sqrt (by positivity)]
    field_simp
    ring
  have hVec : g ^ 2 + (k * u) ^ 2 = X ^ 2 := by rw [hEnergy]; ring
  have hDotSq : (R * g + s * (k * u)) ^ 2 ≤ (C * X) ^ 2 := calc
    _ ≤ (R ^ 2 + s ^ 2) * (g ^ 2 + (k * u) ^ 2) := by
      nlinarith only [sq_nonneg (R * (k * u) - s * g)]
    _ = _ := by rw [hCoeff, hVec, mul_pow]
  have hDot := (sq_le_sq₀ (by positivity) (mul_nonneg hC hX)).1 hDotSq
  have hDot' : R * g + Real.sqrt (1 + (k * R) ^ 2) * u ≤ C * X := by
    simpa only [← mul_assoc, hs'] using hDot
  by_cases hz : X = 0
  · rw [hz]
    positivity
  have h := hMultiplier.trans (mul_le_mul_of_nonneg_left hDot' (by positivity))
  have hcancel : X * X ≤ (2 * C * f) * X := by nlinarith only [h]
  exact le_of_mul_le_mul_right hcancel (lt_of_le_of_ne hX (Ne.symm hz))

/-- The same bound controls the volume norm after dividing by the frequency. -/
theorem starCavity_volume_le {k R X g u f : ℝ}
    (hk : 0 < k) (hR : 0 ≤ R) (hX : 0 ≤ X)
    (hg : 0 ≤ g) (hu : 0 ≤ u) (hf : 0 ≤ f)
    (hEnergy : X ^ 2 = g ^ 2 + k ^ 2 * u ^ 2)
    (hMultiplier : X ^ 2 ≤ 2 * f * (R * g + Real.sqrt (1 + (k * R) ^ 2) * u)) :
    u ≤ ((2 / k) * Real.sqrt (2 * R ^ 2 + k⁻¹ ^ 2)) * f := by
  have hku : k * u ≤ X := by
    apply (sq_le_sq₀ (mul_nonneg hk.le hu) hX).1
    rw [mul_pow, hEnergy]
    exact le_add_of_nonneg_left (sq_nonneg g)
  have h := hku.trans (starCavity_energy_le hk hR hX hg hu hf hEnergy hMultiplier)
  rw [mul_comm k u, ← le_div_iff₀ hk] at h
  convert h using 1
  ring

/-- At the spherical impedance boundary the signed time-harmonic normal
condition cancels the normal contribution to the real multiplier flux. -/
theorem starCavity_spherical_boundary_flux (k κ R tangentNorm : ℝ) (u v : ℂ)
    (hκ : κ ^ 2 = k ^ 2) (hv : v = (κ : ℂ) * Complex.I * u) :
    2 * (v * star ((R : ℂ) * v + (1 - (κ : ℂ) * (R : ℂ) * Complex.I) * u)).re -
      R * (tangentNorm ^ 2 + ‖v‖ ^ 2 - k ^ 2 * ‖u‖ ^ 2) =
      -R * tangentNorm ^ 2 := by
  have hM : (R : ℂ) * v + (1 - (κ : ℂ) * (R : ℂ) * Complex.I) * u = u := by
    rw [hv]
    ring
  have hRe : (v * star u).re = 0 := by
    rw [hv, Complex.star_def]
    simp only [Complex.mul_re, Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im,
      Complex.I_re, Complex.I_im, Complex.conj_re, Complex.conj_im, mul_zero, zero_mul,
      mul_one, sub_zero, add_zero]
    ring
  have hNorm : ‖v‖ ^ 2 = k ^ 2 * ‖u‖ ^ 2 := by
    rw [hv, norm_mul, norm_mul, Complex.norm_I, mul_one, Complex.norm_real, Real.norm_eq_abs,
      mul_pow, sq_abs, hκ]
  rw [hM, hRe, hNorm]
  ring

/-- Operator norm constant for \(I+2k^2L\) from the multiplier estimate. -/
@[expose] def starCavityInverseBound (k R : ℝ) : ℝ :=
  1 + (2 * k ^ 2) * ((2 / k) * Real.sqrt (2 * R ^ 2 + k⁻¹ ^ 2))

/-- The inverse constant depends only on the dimensionless frequency-radius product. -/
theorem starCavityInverseBound_dimensionless {k : ℝ} (hk : 0 < k) (R : ℝ) :
    starCavityInverseBound k R = 1 + 4 * Real.sqrt (1 + 2 * (k * R) ^ 2) := by
  have hSq : k ^ 2 * (2 * R ^ 2 + k⁻¹ ^ 2) = 1 + 2 * (k * R) ^ 2 := by
    field_simp
    ring
  have hs := congrArg Real.sqrt hSq
  rw [Real.sqrt_mul (sq_nonneg k), Real.sqrt_sq hk.le] at hs
  unfold starCavityInverseBound
  rw [← hs]
  field_simp
  ring

theorem one_le_starCavityInverseBound {k : ℝ} (hk : 0 < k) (R : ℝ) :
    1 ≤ starCavityInverseBound k R := by
  unfold starCavityInverseBound
  apply le_add_of_nonneg_right
  positivity

section Operator

variable {𝕜 X : Type*} [RCLike 𝕜] [NormedAddCommGroup X] [InnerProductSpace 𝕜 X]

/-- The calibrated bound on the explicit left-inverse operator. -/
theorem norm_starCavity_inverse_le {k : ℝ} (hk : 0 < k) (R : ℝ) (L : X →L[𝕜] X)
    (hL : ‖L‖ ≤ (2 / k) * Real.sqrt (2 * R ^ 2 + k⁻¹ ^ 2)) :
    ‖(1 : X →L[𝕜] X) + ((2 * k ^ 2 : ℝ) : 𝕜) • L‖ ≤ starCavityInverseBound k R := by
  have hId : ‖(1 : X →L[𝕜] X)‖ ≤ 1 := ContinuousLinearMap.norm_id_le
  have hScale : 0 ≤ 2 * k ^ 2 := by positivity
  calc
    _ ≤ ‖(1 : X →L[𝕜] X)‖ + ‖((2 * k ^ 2 : ℝ) : 𝕜) • L‖ := norm_add_le _ _
    _ = ‖(1 : X →L[𝕜] X)‖ + (2 * k ^ 2) * ‖L‖ := by
      rw [norm_smul, RCLike.norm_ofReal, abs_of_nonneg hScale]
    _ ≤ _ := add_le_add hId (mul_le_mul_of_nonneg_left hL hScale)

/-- A left inverse of the calibrated form gives a positive lower singular bound. -/
theorem starCavity_lower_singular {k : ℝ} (hk : 0 < k) (R : ℝ)
    (B L : X →L[𝕜] X)
    (hL : ‖L‖ ≤ (2 / k) * Real.sqrt (2 * R ^ 2 + k⁻¹ ^ 2))
    (hInv : ((1 : X →L[𝕜] X) + ((2 * k ^ 2 : ℝ) : 𝕜) • L) ∘L B = 1)
    (x : X) : (starCavityInverseBound k R)⁻¹ * ‖x‖ ≤ ‖B x‖ := by
  let A : X →L[𝕜] X := 1 + ((2 * k ^ 2 : ℝ) : 𝕜) • L
  have hAx : A (B x) = x := congrArg (fun M : X →L[𝕜] X => M x) hInv
  have hx := (A.le_opNorm (B x)).trans
    (mul_le_mul_of_nonneg_right (norm_starCavity_inverse_le hk R L hL) (norm_nonneg _))
  rw [hAx] at hx
  rw [← div_eq_inv_mul]
  exact (div_le_iff₀ (zero_lt_one.trans_le (one_le_starCavityInverseBound hk R))).2
    (by simpa only [mul_comm] using hx)

/-- The same calibration gives a strict quantitative unit-step contraction. -/
theorem starCavity_unit_contraction [CompleteSpace X] {k : ℝ} (hk : 0 < k) (R : ℝ)
    (B L : X →L[𝕜] X) (hB : ‖B‖ ≤ 1)
    (hL : ‖L‖ ≤ (2 / k) * Real.sqrt (2 * R ^ 2 + k⁻¹ ^ 2))
    (hInv : ((1 : X →L[𝕜] X) + ((2 * k ^ 2 : ℝ) : 𝕜) • L) ∘L B = 1) :
    ‖cavityNormalError B 1‖ ≤ 1 - ((starCavityInverseBound k R)⁻¹) ^ 2 ∧
      1 - ((starCavityInverseBound k R)⁻¹) ^ 2 < 1 := by
  have h1 := one_le_starCavityInverseBound hk R
  have hpos := inv_pos.mpr (zero_lt_one.trans_le h1)
  refine ⟨norm_cavityNormalError_unit_le B hB hpos.le (inv_le_one_of_one_le₀ h1)
    (starCavity_lower_singular hk R B L hL hInv), ?_⟩
  exact sub_lt_self _ (sq_pos_of_pos hpos)

end Operator

end InverseScattering
