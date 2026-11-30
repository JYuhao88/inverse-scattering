module

public import InverseScattering.Radiation
public import Mathlib.MeasureTheory.Integral.Bochner.Set
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Positive restricted flux of a radiating component

A fixed cap of positive far-field mass forces eventual positive flux through
any expanding-sphere restriction containing that cap. The proof tolerates
negative flux elsewhere because the error is uniform and the angular measure
is finite.
-/

public section

open Filter Set Topology MeasureTheory
open scoped ComplexConjugate

set_option autoImplicit false

namespace InverseScattering

/-- A uniform vanishing lower error preserves strictly positive restricted
integral on any moving set containing a fixed subset of positive integral. -/
theorem eventually_pos_restrictedIntegral_of_uniform_lower_error
    {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω) [IsFiniteMeasure μ]
    {cap : Set Ω} {C : ℝ → Set Ω} {L : Ω → ℝ} {F : ℝ → Ω → ℝ}
    (hL : Integrable L μ) (hLnonneg : ∀ ω, 0 ≤ L ω)
    (hcap : 0 < ∫ ω in cap, L ω ∂μ)
    (hcontain : ∀ᶠ r in atTop, cap ⊆ C r)
    (hF : ∀ᶠ r in atTop, IntegrableOn (F r) (C r) μ)
    (herror : ∀ ε : ℝ, 0 < ε → ∀ᶠ r in atTop, ∀ ω, L ω - ε ≤ F r ω) :
    ∀ᶠ r in atTop, 0 < ∫ ω in C r, F r ω ∂μ := by
  let a := ∫ ω in cap, L ω ∂μ
  let M := μ.real (univ : Set Ω)
  have ha : 0 < a := hcap
  have hM : 0 ≤ M := ENNReal.toReal_nonneg
  let ε : ℝ := a / (2 * (M + 1))
  have hden : 0 < 2 * (M + 1) := by positivity
  have hε : 0 < ε := div_pos ha hden
  have hεM : ε * (2 * (M + 1)) = a := div_mul_cancel₀ _ hden.ne'
  have hsmall : 0 < a - M * ε := by nlinarith
  filter_upwards [hcontain, hF, herror ε hε] with r hcr hFr her
  have hLr : IntegrableOn L (C r) μ := hL.integrableOn
  have hsub : a ≤ ∫ ω in C r, L ω ∂μ :=
    setIntegral_mono_set hLr (ae_of_all _ hLnonneg) (ae_of_all _ hcr)
  have hMeas : μ.real (C r) ≤ M := measureReal_mono (subset_univ _)
  have hbound : (∫ ω in C r, L ω - ε ∂μ) ≤ ∫ ω in C r, F r ω ∂μ :=
    integral_mono (hLr.sub (integrable_const ε)) hFr her
  rw [integral_sub hLr (integrable_const ε), setIntegral_const, smul_eq_mul] at hbound
  have hmul := mul_le_mul_of_nonneg_right hMeas hε.le
  linarith

/-- The radial flux density for a complex field and its radial derivative. -/
@[expose] def radialFluxDensity (f g : ℂ) : ℝ :=
  (conj f * g).im

/-- The demodulated value of a field at radius `r`, scaled by that radius. -/
@[expose] noncomputable def demodulatedRadialValue (k r : ℝ) (f : ℂ) : ℂ :=
  inverseOutgoingPhase k r * ((r : ℂ) * f)

/-- The common unit phase cancels from the flux, leaving the area scaling. -/
theorem radialFluxDensity_demodulated (k r : ℝ) (f g : ℂ) :
    radialFluxDensity (demodulatedRadialValue k r f) (demodulatedRadialValue k r g) =
      r ^ 2 * radialFluxDensity f g := by
  let phase := inverseOutgoingPhase k r
  have hphase : conj phase * phase = 1 := by
    rw [Complex.conj_mul', show ‖phase‖ = 1 from norm_inverseOutgoingPhase k r]
    simp
  have hprod : conj (phase * ((r : ℂ) * f)) * (phase * ((r : ℂ) * g)) =
      ((r : ℂ) ^ 2) * (conj f * g) := by
    simp only [map_mul, Complex.conj_ofReal]
    linear_combination (r : ℂ) ^ 2 * conj f * g * hphase
  change (conj (phase * ((r : ℂ) * f)) * (phase * ((r : ℂ) * g))).im = _
  rw [hprod, ← Complex.ofReal_pow]
  simp only [radialFluxDensity, Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im,
    zero_mul, add_zero]

/-- An outgoing field and derivative have limiting flux density
`k * ‖A‖²` after removing the radial falloff. This proof uses uniform
convergence of the two demodulated quantities and a bound on their limit. -/
theorem uniform_radialFluxDensity_of_demodulated_limits
    {Ω : Type*} {k M : ℝ} {A : Ω → ℂ} {f g : ℝ → Ω → ℂ}
    (hM : 0 ≤ M) (hA : ∀ ω, ‖A ω‖ ≤ M)
    (hf : ∀ ε : ℝ, 0 < ε → ∀ᶠ r in atTop, ∀ ω,
      ‖demodulatedRadialValue k r (f r ω) - A ω‖ < ε)
    (hg : ∀ ε : ℝ, 0 < ε → ∀ᶠ r in atTop, ∀ ω,
      ‖demodulatedRadialValue k r (g r ω) - Complex.I * (k : ℂ) * A ω‖ < ε) :
    ∀ ε : ℝ, 0 < ε → ∀ᶠ r in atTop, ∀ ω,
      |r ^ 2 * radialFluxDensity (f r ω) (g r ω) - k * ‖A ω‖ ^ 2| < ε := by
  intro ε hε
  let B : ℝ := M + 1 + |k| * M
  have hB : 0 < B := by dsimp [B]; positivity
  let δ : ℝ := min 1 (ε / (2 * B))
  have hδ : 0 < δ := lt_min zero_lt_one (div_pos hε (by positivity))
  have hδone : δ ≤ 1 := min_le_left _ _
  have hδerr : δ * B ≤ ε / 2 := by
    calc
      δ * B ≤ (ε / (2 * B)) * B :=
        mul_le_mul_of_nonneg_right (min_le_right _ _) hB.le
      _ = ε / 2 := by field_simp
  filter_upwards [hf δ hδ, hg δ hδ] with r hrf hrg
  intro ω
  let p := demodulatedRadialValue k r (f r ω)
  let q := demodulatedRadialValue k r (g r ω)
  let a := A ω
  let b := Complex.I * (k : ℂ) * a
  have hp : ‖p - a‖ < δ := hrf ω
  have hq : ‖q - b‖ < δ := hrg ω
  have hpnorm : ‖p‖ ≤ M + 1 := by
    calc
      ‖p‖ = ‖p - a + a‖ := by rw [sub_add_cancel]
      _ ≤ ‖p - a‖ + ‖a‖ := norm_add_le _ _
      _ ≤ M + 1 := by linarith [hA ω]
  have hbnorm : ‖b‖ ≤ |k| * M := by
    change ‖Complex.I * (k : ℂ) * a‖ ≤ _
    simpa [norm_mul, Real.norm_eq_abs] using mul_le_mul_of_nonneg_left (hA ω) (abs_nonneg k)
  have hlimIm : (conj a * b).im = k * ‖a‖ ^ 2 := by
    have heq : conj a * b = Complex.I * (k : ℂ) * (conj a * a) := by
      dsimp [b]
      ring
    rw [heq, Complex.conj_mul', ← Complex.ofReal_pow]
    simp only [Complex.mul_im, Complex.mul_re, Complex.ofReal_re, Complex.ofReal_im,
      Complex.I_re, Complex.I_im, zero_mul, mul_zero, zero_add, one_mul, sub_zero]
  have hdecomp : conj p * q - conj a * b =
      conj p * (q - b) + conj (p - a) * b := by simp only [map_sub]; ring
  have hnorm : ‖conj p * q - conj a * b‖ ≤ δ * B := by
    rw [hdecomp]
    calc
      _ ≤ ‖conj p * (q - b)‖ + ‖conj (p - a) * b‖ := norm_add_le _ _
      _ = ‖p‖ * ‖q - b‖ + ‖p - a‖ * ‖b‖ := by simp only [norm_mul, Complex.norm_conj]
      _ ≤ (M + 1) * δ + δ * (|k| * M) := by
        exact add_le_add
          (mul_le_mul hpnorm hq.le (norm_nonneg _) (by positivity))
          (mul_le_mul hp.le hbnorm (norm_nonneg _) hδ.le)
      _ = δ * B := by dsimp [B]; ring
  rw [← radialFluxDensity_demodulated]
  change |(conj p * q).im - k * ‖a‖ ^ 2| < ε
  rw [← hlimIm, ← Complex.sub_im]
  exact (Complex.abs_im_le_norm _).trans_lt (hnorm.trans hδerr |>.trans_lt (half_lt_self hε))


/-- The Sommerfeld condition and the ordinary far field imply a far field
for the radial derivative, with amplitude multiplied by `ik`. -/
theorem radialDerivative_hasFarField_of_sommerfeld
    {Ω : Type*} {k : ℝ} {A : Ω → ℂ} {f g : ℝ → Ω → ℂ}
    (hf : HasFarField (atTop ×ˢ (⊤ : Filter Ω)) Prod.fst k
      (fun p => f p.1 p.2) (fun p => A p.2))
    (hg : SatisfiesSommerfeld (atTop ×ˢ (⊤ : Filter Ω)) Prod.fst k
      (fun p => f p.1 p.2) (fun p => g p.1 p.2)) :
    HasFarField (atTop ×ˢ (⊤ : Filter Ω)) Prod.fst k
      (fun p => g p.1 p.2) (fun p => Complex.I * (k : ℂ) * A p.2) := by
  let ℓ : Filter (ℝ × Ω) := atTop ×ˢ (⊤ : Filter Ω)
  let d (p : ℝ × Ω) := (p.1 : ℂ) * (g p.1 p.2 - (k : ℂ) * Complex.I * f p.1 p.2)
  have hd : Tendsto d ℓ (𝓝 0) := hg
  have hdPhase : Tendsto (fun p => inverseOutgoingPhase k p.1 * d p) ℓ (𝓝 0) := by
    rw [tendsto_zero_iff_norm_tendsto_zero] at hd ⊢
    simpa only [norm_mul, norm_inverseOutgoingPhase, one_mul] using hd
  unfold HasFarField at hf ⊢
  have htotal := hdPhase.add (hf.const_mul (Complex.I * (k : ℂ)))
  rw [mul_zero, add_zero] at htotal
  exact htotal.congr (fun p => by dsimp [d]; ring)

/-- The uniform far-field expansion and weighted Sommerfeld residual imply the
uniform flux asymptotic used by the restricted-integral estimate. -/
theorem uniform_radialFluxDensity_of_farField_and_sommerfeld
    {Ω : Type*} {k M : ℝ} {A : Ω → ℂ} {f g : ℝ → Ω → ℂ}
    (hM : 0 ≤ M) (hA : ∀ ω, ‖A ω‖ ≤ M)
    (hf : HasFarField (atTop ×ˢ (⊤ : Filter Ω)) Prod.fst k
      (fun p => f p.1 p.2) (fun p => A p.2))
    (hg : SatisfiesSommerfeld (atTop ×ˢ (⊤ : Filter Ω)) Prod.fst k
      (fun p => f p.1 p.2) (fun p => g p.1 p.2)) :
    ∀ ε : ℝ, 0 < ε → ∀ᶠ r in atTop, ∀ ω,
      |r ^ 2 * radialFluxDensity (f r ω) (g r ω) - k * ‖A ω‖ ^ 2| < ε := by
  have hgf := radialDerivative_hasFarField_of_sommerfeld hf hg
  apply uniform_radialFluxDensity_of_demodulated_limits hM hA
  · intro ε hε
    exact eventually_atTop.mpr (tendsto_zero_uniform_iff.mp hf ε hε)
  · intro ε hε
    exact eventually_atTop.mpr (tendsto_zero_uniform_iff.mp hgf ε hε)


/-- A measurable cap of positive measure has positive far-field mass if the
amplitude is bounded away from zero there. -/
theorem pos_restricted_farFieldMass_of_norm_lower_bound
    {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω) [IsFiniteMeasure μ]
    {cap : Set Ω} {A : Ω → ℂ} {b : ℝ}
    (hcap : MeasurableSet cap) (hμcap : 0 < μ cap)
    (hb : 0 < b) (hA : Integrable (fun ω => ‖A ω‖ ^ 2) μ)
    (hbound : ∀ ω ∈ cap, b ≤ ‖A ω‖) :
    0 < ∫ ω in cap, ‖A ω‖ ^ 2 ∂μ := by
  have hμ : 0 < μ.real cap := ENNReal.toReal_pos hμcap.ne' (measure_ne_top μ cap)
  have hle : (∫ _ in cap, b ^ 2 ∂μ) ≤ ∫ ω in cap, ‖A ω‖ ^ 2 ∂μ := by
    apply integral_mono_ae (integrable_const _) hA.integrableOn
    filter_upwards [ae_restrict_mem hcap] with ω hω
    exact pow_le_pow_left₀ hb.le (hbound ω hω) 2
  calc
    0 < μ.real cap * b ^ 2 := mul_pos hμ (sq_pos_of_pos hb)
    _ = ∫ _ in cap, b ^ 2 ∂μ := by rw [setIntegral_const, smul_eq_mul]
    _ ≤ ∫ ω in cap, ‖A ω‖ ^ 2 ∂μ := hle

/-- A fixed cap with positive far-field mass forces eventual positive
net flux on any measurable angular restriction containing it. -/
theorem eventually_pos_restricted_radialFlux_of_uniform_asymptotic
    {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω) [IsFiniteMeasure μ]
    {k : ℝ} {cap : Set Ω} {C : ℝ → Set Ω} {A : Ω → ℂ} {J : ℝ → Ω → ℝ}
    (hk : 0 < k) (hA : Integrable (fun ω => ‖A ω‖ ^ 2) μ)
    (hcap : 0 < ∫ ω in cap, ‖A ω‖ ^ 2 ∂μ)
    (hcontain : ∀ᶠ r in atTop, cap ⊆ C r)
    (hJ : ∀ᶠ r in atTop, IntegrableOn (J r) (C r) μ)
    (herror : ∀ ε : ℝ, 0 < ε → ∀ᶠ r in atTop, ∀ ω,
      |r ^ 2 * J r ω - k * ‖A ω‖ ^ 2| < ε) :
    ∀ᶠ r in atTop, 0 < ∫ ω in C r, J r ω ∂μ := by
  have hscaled : ∀ᶠ r in atTop, 0 < ∫ ω in C r, r ^ 2 * J r ω ∂μ := by
    refine eventually_pos_restrictedIntegral_of_uniform_lower_error μ (hA.const_mul k)
      (fun _ => mul_nonneg hk.le (sq_nonneg _)) ?_ hcontain ?_ ?_
    · rw [integral_const_mul]
      exact mul_pos hk hcap
    · exact hJ.mono fun r hr => hr.const_mul (r ^ 2)
    · intro ε hε
      filter_upwards [herror ε hε] with r hr
      intro ω
      have h := (abs_lt.mp (hr ω)).1
      linarith
  filter_upwards [hscaled] with r hr
  rw [integral_const_mul] at hr
  exact pos_of_mul_pos_right hr (sq_nonneg _)


/-- Far-field and Sommerfeld conditions for the field and its radial derivative
give positive restricted flux at large radii once a positive-mass cap persists. -/
theorem eventually_pos_restricted_radialFlux_of_farField_and_sommerfeld
    {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω) [IsFiniteMeasure μ]
    {k M : ℝ} {cap : Set Ω} {C : ℝ → Set Ω} {A : Ω → ℂ} {f g : ℝ → Ω → ℂ}
    (hk : 0 < k) (hM : 0 ≤ M) (hbound : ∀ ω, ‖A ω‖ ≤ M)
    (hf : HasFarField (atTop ×ˢ (⊤ : Filter Ω)) Prod.fst k
      (fun p => f p.1 p.2) (fun p => A p.2))
    (hg : SatisfiesSommerfeld (atTop ×ˢ (⊤ : Filter Ω)) Prod.fst k
      (fun p => f p.1 p.2) (fun p => g p.1 p.2))
    (hA : Integrable (fun ω => ‖A ω‖ ^ 2) μ)
    (hcap : 0 < ∫ ω in cap, ‖A ω‖ ^ 2 ∂μ)
    (hcontain : ∀ᶠ r in atTop, cap ⊆ C r)
    (hJ : ∀ᶠ r in atTop, IntegrableOn
      (fun ω => radialFluxDensity (f r ω) (g r ω)) (C r) μ) :
    ∀ᶠ r in atTop, 0 < ∫ ω in C r, radialFluxDensity (f r ω) (g r ω) ∂μ :=
  eventually_pos_restricted_radialFlux_of_uniform_asymptotic μ hk hA hcap hcontain hJ
    (uniform_radialFluxDensity_of_farField_and_sommerfeld hM hbound hf hg)

/-- Zero cutoff flux at arbitrarily large radii is incompatible with
eventual positive restricted flux. -/
theorem false_of_eventually_pos_and_frequently_zero_restricted_flux
    {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω) {C : ℝ → Set Ω} {J : ℝ → Ω → ℝ}
    (hpos : ∀ᶠ r in atTop, 0 < ∫ ω in C r, J r ω ∂μ)
    (hzero : ∃ᶠ r in atTop, (∫ ω in C r, J r ω ∂μ) = 0) :
    False := by
  obtain ⟨r, hrzero, hrpos⟩ := (hzero.and_eventually hpos).exists
  exact (ne_of_gt hrpos) hrzero

end InverseScattering
