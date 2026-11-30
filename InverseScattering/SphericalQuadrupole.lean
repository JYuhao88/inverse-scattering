module

public import InverseScattering.CosineLoss
public import InverseScattering.SphericalRayBounds
import Mathlib.Analysis.SpecialFunctions.Trigonometric.ArctanDeriv
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.GCongr
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Real-part loss of the first two even outgoing modes -/

public section

namespace InverseScattering

open Set Polynomial

set_option autoImplicit false

private theorem sphericalTransfer_exp_envelope (l : ℕ) {b t : ℝ}
    (hb : 0 < b) (ht : 0 < t) :
    sphericalTransfer l b t = Complex.exp (((t - b : ℝ) : ℂ) * Complex.I) *
      ((outgoingSphericalEnvelope l).eval ((t⁻¹ : ℝ) : ℂ) /
        (outgoingSphericalEnvelope l).eval ((b⁻¹ : ℝ) : ℂ)) := by
  rw [sphericalTransfer, outgoingSphericalHankel, outgoingSphericalHankel,
    Complex.ofReal_sub, sub_mul, Complex.exp_sub, Complex.ofReal_div]
  have hb' : (b : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr hb.ne'
  have ht' : (t : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr ht.ne'
  have hi := pow_ne_zero (l + 1) (neg_ne_zero.mpr Complex.I_ne_zero)
  field_simp [Complex.exp_ne_zero, hb', ht', hi]

private theorem sphericalEnvelope_zero (z : ℂ) :
    (outgoingSphericalEnvelope 0).eval z = 1 := by
  simp [outgoingSphericalEnvelope, outgoingSphericalEnvelopeCoeff]

/-- The monopole transfer has unit radius and phase increment \(t-b\). -/
theorem sphericalTransfer_zero_loss {b t : ℝ} (hb : 0 < b) (hbt : b ≤ t) :
    1 - (sphericalTransfer 0 b t).re ≤ (147 / 200) * (t - b) := by
  rw [sphericalTransfer_exp_envelope 0 hb (hb.trans_le hbt),
    sphericalEnvelope_zero, sphericalEnvelope_zero, div_self one_ne_zero, mul_one,
    Complex.exp_ofReal_mul_I_re]
  exact one_sub_cos_le_mul (sub_nonneg.mpr hbt)

private noncomputable def quadrupoleAmplitudeSq (x : ℝ) : ℝ := 1 + 3 / x ^ 2 + 9 / x ^ 4

private noncomputable def quadrupoleAmplitude (x : ℝ) : ℝ :=
  Real.sqrt (quadrupoleAmplitudeSq x)

private noncomputable def quadrupoleAngle (x : ℝ) : ℝ := Real.arctan (3 * x / (x ^ 2 - 3))

private noncomputable def quadrupolePhase (x : ℝ) : ℝ := x + quadrupoleAngle x

private theorem one_le_amplitudeSq (x : ℝ) : 1 ≤ quadrupoleAmplitudeSq x := by
  unfold quadrupoleAmplitudeSq
  have h₂ : 0 ≤ (3 : ℝ) / x ^ 2 := by positivity
  have h₄ : 0 ≤ (9 : ℝ) / x ^ 4 := by positivity
  linarith

private theorem one_le_amplitude (x : ℝ) : 1 ≤ quadrupoleAmplitude x := by
  unfold quadrupoleAmplitude
  simpa using Real.sqrt_le_sqrt (one_le_amplitudeSq x)

private theorem hasDerivAt_quadrupoleAmplitude {x : ℝ} (hx : 0 < x) :
    HasDerivAt quadrupoleAmplitude (-(3 / x ^ 3 + 18 / x ^ 5) / quadrupoleAmplitude x) x := by
  have hD : HasDerivAt quadrupoleAmplitudeSq (-(6 / x ^ 3 + 36 / x ^ 5)) x := by
    unfold quadrupoleAmplitudeSq
    have h₂ := (hasDerivAt_const x (3 : ℝ)).div (hasDerivAt_pow 2 x) (pow_ne_zero 2 hx.ne')
    have h₄ := (hasDerivAt_const x (9 : ℝ)).div (hasDerivAt_pow 4 x) (pow_ne_zero 4 hx.ne')
    convert ((hasDerivAt_const x (1 : ℝ)).add h₂).add h₄ using 1
    field_simp [hx.ne']
    ring
  have hp : 0 < quadrupoleAmplitudeSq x := lt_of_lt_of_le zero_lt_one (one_le_amplitudeSq _)
  convert hD.sqrt hp.ne' using 1
  · rfl
  · unfold quadrupoleAmplitude
    have hs : Real.sqrt (quadrupoleAmplitudeSq x) ≠ 0 := (Real.sqrt_pos.2 hp).ne'
    field_simp [hs, hx.ne']
    ring

private theorem quadrupoleAmplitude_bounds {b t : ℝ} (hb : 17 / 3 ≤ b) (hbt : b ≤ t) :
    quadrupoleAmplitude t ≤ quadrupoleAmplitude b ∧
      1 - quadrupoleAmplitude t / quadrupoleAmplitude b ≤ (t - b) / 50 := by
  have hD (x : ℝ) (hx : x ∈ Ici (17 / 3 : ℝ)) :=
    hasDerivAt_quadrupoleAmplitude (by linarith [show (17 / 3 : ℝ) ≤ x from hx] : 0 < x)
  have hcont : ContinuousOn quadrupoleAmplitude (Ici (17 / 3 : ℝ)) :=
    fun x hx => (hD x hx).continuousAt.continuousWithinAt
  have hdiff : DifferentiableOn ℝ quadrupoleAmplitude (interior (Ici (17 / 3 : ℝ))) :=
    fun x hx => (hD x (interior_subset hx)).differentiableAt.differentiableWithinAt
  have ht : t ∈ Ici (17 / 3 : ℝ) := hb.trans hbt
  have hUpper : ∀ x ∈ interior (Ici (17 / 3 : ℝ)), deriv quadrupoleAmplitude x ≤ 0 := by
    intro x hx
    have hx' : (17 / 3 : ℝ) ≤ x := interior_subset hx
    have hxPos : 0 < x := by linarith
    rw [(hD x (interior_subset hx)).deriv]
    have hpos : 0 ≤ quadrupoleAmplitude x := by linarith [one_le_amplitude x]
    exact div_nonpos_of_nonpos_of_nonneg
      (neg_nonpos.mpr (by positivity)) hpos
  have hLower : ∀ x ∈ interior (Ici (17 / 3 : ℝ)), -(1 / 50 : ℝ) ≤ deriv quadrupoleAmplitude x := by
    intro x hx
    have hx' : (17 / 3 : ℝ) ≤ x := interior_subset hx
    have hxPos : 0 < x := by linarith
    have h₃ : 3 / x ^ 3 ≤ 3 / (17 / 3 : ℝ) ^ 3 := by gcongr
    have h₅ : 18 / x ^ 5 ≤ 18 / (17 / 3 : ℝ) ^ 5 := by gcongr
    have hnum : 3 / x ^ 3 + 18 / x ^ 5 ≤ 1 / 50 := by
      norm_num at h₃ h₅
      linarith
    rw [(hD x (interior_subset hx)).deriv, neg_div, neg_le_neg_iff]
    apply (div_le_iff₀ (lt_of_lt_of_le zero_lt_one (one_le_amplitude x))).2
    linarith [one_le_amplitude x]
  have hsub := (convex_Ici (17 / 3 : ℝ)).image_sub_le_mul_sub_of_deriv_le hcont hdiff hUpper
    b hb t ht hbt
  have hbound := (convex_Ici (17 / 3 : ℝ)).mul_sub_le_image_sub_of_le_deriv hcont hdiff hLower
    b hb t ht hbt
  refine ⟨by linarith, ?_⟩
  have hB : 0 < quadrupoleAmplitude b := lt_of_lt_of_le zero_lt_one (one_le_amplitude b)
  rw [← div_self hB.ne', ← sub_div]
  apply (div_le_iff₀ hB).2
  have := mul_nonneg (sub_nonneg.mpr hbt) (sub_nonneg.mpr (one_le_amplitude b))
  linarith

private theorem hasDerivAt_quadrupolePhase {x : ℝ} (hx : 17 / 3 ≤ x) :
    HasDerivAt quadrupolePhase (x ^ 4 / (x ^ 4 + 3 * x ^ 2 + 9)) x := by
  have hx₀ : 0 < x := by linarith
  have hxs : x ^ 2 - 3 ≠ 0 := by nlinarith
  have hRatio := ((hasDerivAt_id' x).const_mul (3 : ℝ)).div
    ((hasDerivAt_pow 2 x).sub_const 3) hxs
  have hArc := (Real.hasDerivAt_arctan (3 * x / (x ^ 2 - 3))).comp x hRatio
  unfold quadrupolePhase quadrupoleAngle
  convert (hasDerivAt_id' x).add hArc using 1
  · rfl
  · have hden : x ^ 4 + 3 * x ^ 2 + 9 ≠ 0 := by positivity
    have harc : 1 + (3 * x / (x ^ 2 - 3)) ^ 2 ≠ 0 := by positivity
    field_simp [hxs, hden, harc]
    ring

private theorem quadrupolePhase_bounds {b t : ℝ} (hb : 17 / 3 ≤ b) (hbt : b ≤ t) :
    0 ≤ quadrupolePhase t - quadrupolePhase b ∧
      quadrupolePhase t - quadrupolePhase b ≤ t - b := by
  have hD (x : ℝ) (hx : x ∈ Ici (17 / 3 : ℝ)) := hasDerivAt_quadrupolePhase hx
  have hcont : ContinuousOn quadrupolePhase (Ici (17 / 3 : ℝ)) :=
    fun x hx => (hD x hx).continuousAt.continuousWithinAt
  have hdiff : DifferentiableOn ℝ quadrupolePhase (interior (Ici (17 / 3 : ℝ))) :=
    fun x hx => (hD x (interior_subset hx)).differentiableAt.differentiableWithinAt
  have ht : t ∈ Ici (17 / 3 : ℝ) := hb.trans hbt
  have hLower : ∀ x ∈ interior (Ici (17 / 3 : ℝ)), 0 ≤ deriv quadrupolePhase x := by
    intro x hx
    rw [(hD x (interior_subset hx)).deriv]
    positivity
  have hUpper : ∀ x ∈ interior (Ici (17 / 3 : ℝ)), deriv quadrupolePhase x ≤ 1 := by
    intro x hx
    rw [(hD x (interior_subset hx)).deriv]
    apply (div_le_iff₀ (by positivity)).2
    nlinarith [sq_nonneg x]
  constructor
  · simpa using (convex_Ici (17 / 3 : ℝ)).mul_sub_le_image_sub_of_le_deriv hcont hdiff
      hLower b hb t ht hbt
  · simpa using (convex_Ici (17 / 3 : ℝ)).image_sub_le_mul_sub_of_deriv_le hcont hdiff
      hUpper b hb t ht hbt

private theorem sphericalEnvelope_two (z : ℂ) :
    (outgoingSphericalEnvelope 2).eval z = 1 - 3 * z ^ 2 + 3 * Complex.I * z := by
  have hc₁ : outgoingSphericalEnvelopeCoeff 2 1 = 3 * Complex.I := by
    norm_num [outgoingSphericalEnvelopeCoeff]
    apply (div_eq_iff (mul_ne_zero (by norm_num) Complex.I_ne_zero)).2
    rw [show 3 * Complex.I * (2 * Complex.I) = 6 * Complex.I ^ 2 by ring, Complex.I_sq]
    norm_num
  have hc₂ : outgoingSphericalEnvelopeCoeff 2 2 = -3 := by
    have hStep : outgoingSphericalEnvelopeCoeff 2 2 =
        ((-4 : ℂ) / (2 * Complex.I * 2)) * outgoingSphericalEnvelopeCoeff 2 1 := by
      conv_lhs => rw [outgoingSphericalEnvelopeCoeff]
      norm_num
    rw [hStep, hc₁]
    have hden : (2 : ℂ) * Complex.I * 2 ≠ 0 := by
      exact mul_ne_zero (mul_ne_zero (by norm_num) Complex.I_ne_zero) (by norm_num)
    field_simp [hden]
    ring
  simp [outgoingSphericalEnvelope, Finset.sum_range_succ, hc₁, hc₂,
    show outgoingSphericalEnvelopeCoeff 2 0 = 1 from rfl]
  ring

private theorem quadrupolePolar {x : ℝ} (hx : 17 / 3 ≤ x) :
    (outgoingSphericalEnvelope 2).eval ((x⁻¹ : ℝ) : ℂ) =
      (quadrupoleAmplitude x : ℂ) * Complex.exp ((quadrupoleAngle x : ℂ) * Complex.I) := by
  have hx₀ : 0 < x := by linarith
  have hx₂ : 3 < x ^ 2 := by nlinarith
  let re := 1 - 3 / x ^ 2
  let g := 3 * x / (x ^ 2 - 3)
  have hre : 0 < re := by
    dsimp [re]
    exact sub_pos.mpr ((div_lt_iff₀ (sq_pos_of_ne_zero hx₀.ne')).2 (by simpa using hx₂))
  have hvg : re * g = 3 / x := by
    dsimp [re, g]
    field_simp [hx₀.ne', (sub_pos.mpr hx₂).ne']
  let D := Real.sqrt (1 + g ^ 2)
  have hD : 0 < D := Real.sqrt_pos.2 (by positivity)
  have hS : quadrupoleAmplitude x = re * D := by
    apply (sq_eq_sq₀ (le_trans zero_le_one (one_le_amplitude x)) (mul_nonneg hre.le hD.le)).1
    have hD₂ : D ^ 2 = 1 + g ^ 2 := Real.sq_sqrt (by positivity)
    unfold quadrupoleAmplitude
    rw [Real.sq_sqrt (le_trans zero_le_one (one_le_amplitudeSq x))]
    rw [mul_pow, hD₂, mul_add, mul_one, ← mul_pow, hvg]
    unfold quadrupoleAmplitudeSq re
    field_simp [hx₀.ne']
    ring
  have hRe : quadrupoleAmplitude x * Real.cos (quadrupoleAngle x) = re := by
    rw [hS, quadrupoleAngle, Real.cos_arctan]
    change re * D * (1 / D) = re
    field_simp
  have hIm : quadrupoleAmplitude x * Real.sin (quadrupoleAngle x) = 3 / x := by
    rw [hS, quadrupoleAngle, Real.sin_arctan]
    change re * D * (g / D) = 3 / x
    rw [← hvg]
    field_simp
  rw [sphericalEnvelope_two]
  apply Complex.ext
  · simp only [Complex.mul_re, Complex.ofReal_re, Complex.ofReal_im,
      Complex.exp_ofReal_mul_I_re, zero_mul, sub_zero]
    rw [hRe]
    dsimp [re]
    push_cast
    simp [pow_two, Complex.mul_re, Complex.mul_im]
    ring
  · simp only [Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im,
      Complex.exp_ofReal_mul_I_im, zero_mul, add_zero]
    rw [hIm]
    simp [pow_two, Complex.mul_re, Complex.mul_im, div_eq_mul_inv]
    field_simp [hx₀.ne']

private theorem sphericalTransfer_two_polar {b t : ℝ} (hb : 17 / 3 ≤ b) (hbt : b ≤ t) :
    sphericalTransfer 2 b t =
      ((quadrupoleAmplitude t / quadrupoleAmplitude b : ℝ) : ℂ) *
        Complex.exp (((quadrupolePhase t - quadrupolePhase b : ℝ) : ℂ) * Complex.I) := by
  have hb₀ : 0 < b := by linarith
  have ht₀ : 0 < t := hb₀.trans_le hbt
  rw [sphericalTransfer_exp_envelope 2 hb₀ ht₀, quadrupolePolar hb, quadrupolePolar (hb.trans hbt),
    Complex.ofReal_div]
  have hPhase : (((quadrupolePhase t - quadrupolePhase b : ℝ) : ℂ) * Complex.I) =
      (((t - b : ℝ) : ℂ) * Complex.I) +
        ((((quadrupoleAngle t : ℝ) : ℂ) * Complex.I) - (((quadrupoleAngle b : ℝ) : ℂ) * Complex.I)) := by
    unfold quadrupolePhase
    push_cast
    ring
  rw [hPhase, Complex.exp_add, Complex.exp_sub]
  ring

/-- The quadrupole loss includes the radial amplitude loss and the phase loss. -/
theorem sphericalTransfer_two_loss {b t : ℝ} (hb : 17 / 3 ≤ b) (hbt : b ≤ t) :
    1 - (sphericalTransfer 2 b t).re ≤ (151 / 200) * (t - b) := by
  obtain ⟨hamp, hampLoss⟩ := quadrupoleAmplitude_bounds hb hbt
  obtain ⟨hphase, hphase'⟩ := quadrupolePhase_bounds hb hbt
  rw [sphericalTransfer_two_polar hb hbt, Complex.mul_re,
    Complex.ofReal_re, Complex.ofReal_im, zero_mul, sub_zero, Complex.exp_ofReal_mul_I_re]
  apply one_sub_mul_cos_le_of_radius_phase _ hphase hphase' hampLoss
  exact (div_le_one (lt_of_lt_of_le zero_lt_one (one_le_amplitude b))).2 hamp

end InverseScattering
