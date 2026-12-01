module

public import InverseScattering.ExplicitThinMirrorBounds
public import InverseScattering.GreenTraceProbe
import Mathlib.Analysis.Complex.Trigonometric
import Mathlib.Analysis.Real.Pi.Bounds
import Mathlib.MeasureTheory.Measure.Typeclasses.Probability
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # An odd Green probe for a thin mirror obstacle -/

public section

open MeasureTheory
open scoped ComplexConjugate

set_option autoImplicit false

namespace InverseScattering

/-- Rotate a nonzero incident value into the positive real direction. -/
@[expose] noncomputable def thinMirrorDemodulator (incident : ℂ) : ℂ :=
  conj incident / (‖incident‖ : ℂ)

/-- The incident part of the half difference of the physical traveling
field and its reflection. `phase` is the transverse incident phase. -/
@[expose] noncomputable def thinMirrorOddIncident (k dz phase z : ℝ) : ℂ :=
  ((k * dz : ℝ) : ℂ) * Complex.I *
    (Complex.exp ((phase : ℂ) * Complex.I) *
      (Real.sin (|k * dz| * z) / |k * dz| : ℝ))

/-- The sign convention agrees with the actual half difference of the two
traveling incident plane waves. -/
theorem thinMirrorOddIncident_eq_half_difference {k dz phase z : ℝ} (h : k * dz ≠ 0) :
    thinMirrorOddIncident k dz phase z =
      (Complex.exp ((phase : ℂ) * Complex.I + (k * dz * z : ℝ) * Complex.I) -
       Complex.exp ((phase : ℂ) * Complex.I - (k * dz * z : ℝ) * Complex.I)) / 2 := by
  have hscale : (k * dz) * (Real.sin (|k * dz| * z) / |k * dz|) = Real.sin (k * dz * z) := by
    by_cases hp : 0 ≤ k * dz
    · rw [abs_of_nonneg hp]
      field_simp [h]
      rw [mul_comm (k * dz), mul_div_cancel_right₀ _ h]
    · rw [abs_of_neg (lt_of_not_ge hp), neg_mul, Real.sin_neg]
      field_simp [h]
      rw [mul_comm (k * dz), mul_div_cancel_right₀ _ h]
  have hcScale : ((k * dz : ℝ) : ℂ) * (Real.sin (|k * dz| * z) / |k * dz| : ℝ) =
      (Real.sin (k * dz * z) : ℂ) := by exact_mod_cast hscale
  let e := Complex.exp ((phase : ℂ) * Complex.I)
  let θ : ℂ := (k * dz * z : ℝ)
  calc
    _ = e * (((k * dz : ℝ) : ℂ) * (Real.sin (|k * dz| * z) / |k * dz| : ℝ)) * Complex.I := by
      unfold thinMirrorOddIncident e
      ring
    _ = e * Complex.sin θ * Complex.I := by
      rw [hcScale]
      simp only [θ, Complex.ofReal_sin]
    _ = _ := by
      change _ = (Complex.exp ((phase : ℂ) * Complex.I + θ * Complex.I) -
        Complex.exp ((phase : ℂ) * Complex.I - θ * Complex.I)) / 2
      rw [show (phase : ℂ) * Complex.I - θ * Complex.I =
        (phase : ℂ) * Complex.I + (-θ) * Complex.I by ring, Complex.exp_add, Complex.exp_add,
        Complex.exp_mul_I θ, Complex.exp_mul_I (-θ), Complex.cos_neg, Complex.sin_neg]
      unfold e
      ring

private theorem thinMirrorDemodulator_mul {p : ℂ} (hp : p ≠ 0) :
    thinMirrorDemodulator p * p = (‖p‖ : ℂ) := by
  have hn : (‖p‖ : ℂ) ≠ 0 := by exact_mod_cast norm_ne_zero_iff.mpr hp
  unfold thinMirrorDemodulator
  rw [div_mul_eq_mul_div, Complex.conj_mul']
  field_simp

private theorem norm_thinMirrorDemodulator {p : ℂ} (hp : p ≠ 0) :
    ‖thinMirrorDemodulator p‖ = 1 := by
  unfold thinMirrorDemodulator
  rw [norm_div, Complex.norm_conj, Complex.norm_real, norm_norm,
    div_self (norm_ne_zero_iff.mpr hp)]

/-- Strict positivity of the explicit trace margin at nongrazing incidence. -/
theorem thinMirror_trace_margin_pos {dz : ℝ} (hdz : dz ≠ 0) :
    0 < |dz| * (2 / Real.pi - 135 / 256) := by
  apply mul_pos (abs_pos.mpr hdz)
  apply sub_pos.mpr
  apply (lt_div_iff₀ Real.pi_pos).mpr
  linarith only [Real.pi_lt_d2]

/-- The scalar margin for the phase-corrected physical odd field on an
excluded periodic plane. The correction `s` is for normalized incidence. -/
theorem thinMirror_odd_re_margin {k dz phase z : ℝ} {s : ℂ}
    (hk : 0 < k) (hdz : dz ≠ 0)
    (hsep : ∀ m : ℤ, 1 / k ≤ |z - (m : ℝ) * (Real.pi / |k * dz|)|)
    (hs : ‖s‖ ≤ 135 / (256 * k)) :
    |dz| * (2 / Real.pi - 135 / 256) ≤
      (thinMirrorDemodulator (thinMirrorOddIncident k dz phase z) *
        (thinMirrorOddIncident k dz phase z + ((k * dz : ℝ) : ℂ) * Complex.I * s)).re := by
  let p := thinMirrorOddIncident k dz phase z
  have habs : 0 < |k * dz| := abs_pos.mpr (mul_ne_zero hk.ne' hdz)
  have hpNorm : ‖p‖ = (k * |dz|) * |Real.sin (|k * dz| * z) / (|k * dz|)| := by
    unfold p thinMirrorOddIncident
    simp only [norm_mul, Complex.norm_I, mul_one, Complex.norm_exp_mul_I, Complex.ofReal_im,
      neg_zero, Real.exp_zero, one_mul, Complex.norm_real, Real.norm_eq_abs, abs_mul, abs_of_pos hk]
  have hSine := le_abs_normalized_sin_of_periodic_separation habs hsep
  have hpLower : |dz| * (2 / Real.pi) ≤ ‖p‖ := by
    rw [hpNorm]
    calc
      _ = (k * |dz|) * (2 * (1 / k) / Real.pi) := by field_simp
      _ ≤ _ := mul_le_mul_of_nonneg_left hSine (by positivity)
  have hp : p ≠ 0 := norm_pos_iff.mp ((by positivity : 0 < |dz| * (2 / Real.pi)).trans_le hpLower)
  let err := ((k * dz : ℝ) : ℂ) * Complex.I * s
  have hErr : ‖thinMirrorDemodulator p * err‖ ≤ |dz| * (135 / 256) := by
    simp only [norm_mul, norm_thinMirrorDemodulator hp, one_mul, err, Complex.norm_I, mul_one,
      Complex.norm_real, Real.norm_eq_abs, abs_of_pos hk]
    calc
      _ ≤ (k * |dz|) * (135 / (256 * k)) := mul_le_mul_of_nonneg_left hs (by positivity)
      _ = _ := by field_simp
  have hErrRe := (neg_le_abs _).trans ((Complex.abs_re_le_norm _).trans hErr)
  change |dz| * (2 / Real.pi - 135 / 256) ≤ (thinMirrorDemodulator p * (p + err)).re
  rw [mul_add, thinMirrorDemodulator_mul hp, Complex.add_re, Complex.ofReal_re]
  linarith only [hpLower, hErrRe]

/-- The stronger axial margin at a patch where the incident sine is near an
antinode. The proof keeps the unnormalized physical phase. -/
theorem thinMirror_axial_odd_re_margin {k z : ℝ} {s : ℂ}
    (hk : 0 < k) (hAntinode : (255 / 256 : ℝ) ≤ |Real.sin (k * z)|)
    (hs : ‖s‖ ≤ 135 / (256 * k)) :
    (15 / 32 : ℝ) ≤ (thinMirrorDemodulator (thinMirrorOddIncident k 1 0 z) *
      (thinMirrorOddIncident k 1 0 z + (k : ℂ) * Complex.I * s)).re := by
  let p := thinMirrorOddIncident k 1 0 z
  have hpNorm : ‖p‖ = |Real.sin (k * z)| := by
    unfold p thinMirrorOddIncident
    simp only [mul_one, abs_of_pos hk, Complex.ofReal_zero, zero_mul, Complex.exp_zero, one_mul,
      norm_mul, Complex.norm_I, Complex.norm_real, Real.norm_eq_abs, abs_div]
    rw [← mul_div_assoc, mul_comm k, mul_div_cancel_right₀ _ hk.ne']
  have hp : p ≠ 0 := norm_pos_iff.mp ((by norm_num : (0 : ℝ) < 255 / 256).trans_le
    (hAntinode.trans_eq hpNorm.symm))
  have hErr : ‖thinMirrorDemodulator p * ((k : ℂ) * Complex.I * s)‖ ≤ 135 / 256 := by
    simp only [norm_mul, norm_thinMirrorDemodulator hp, Complex.norm_real, Real.norm_eq_abs,
      abs_of_pos hk, Complex.norm_I, mul_one, one_mul]
    calc
      _ ≤ k * (135 / (256 * k)) := mul_le_mul_of_nonneg_left hs hk.le
      _ = _ := by field_simp
  have hErrRe := (neg_le_abs _).trans ((Complex.abs_re_le_norm _).trans hErr)
  change (15 / 32 : ℝ) ≤ (thinMirrorDemodulator p * (p + (k : ℂ) * Complex.I * s)).re
  rw [mul_add, thinMirrorDemodulator_mul hp, Complex.add_re, Complex.ofReal_re, hpNorm]
  linarith only [hAntinode, hErrRe]

/-- Form the odd half difference from the two traveling Green identities at
an observation and its reflection. -/
theorem integral_thinMirror_reflected_kernel_eq
    {Y : Type*} [MeasurableSpace Y] {σ : Measure Y} {K Kr e : Y → ℂ} {u ur : ℂ}
    (hK : Integrable (fun y => K y * e y) σ) (hKr : Integrable (fun y => Kr y * e y) σ)
    (hU : (∫ y, K y * e y ∂σ) = u) (hUr : (∫ y, Kr y * e y ∂σ) = ur) :
    (∫ y, ((K y - Kr y) / 2) * e y ∂σ) = (u - ur) / 2 := by
  simp_rw [div_mul_eq_mul_div, sub_mul]
  rw [integral_div, integral_sub hK hKr, hU, hUr]

/-- Convert the explicit footprint estimate to the normalized scattered
amplitude used by the odd probe. -/
theorem norm_thinMirror_normalized_scattered_le {k A δ : ℝ} {s : ℂ}
    (hk : 0 < k) (hthin : k ^ 2 * A * δ ≤ 1 / 64)
    (hs : ‖s‖ ≤ (135 / 4) * k * A * δ) : ‖s‖ ≤ 135 / (256 * k) := by
  apply (le_div_iff₀ (by positivity : 0 < 256 * k)).mpr
  calc
    ‖s‖ * (256 * k) ≤ ((135 / 4) * k * A * δ) * (256 * k) :=
      mul_le_mul_of_nonneg_right hs (by positivity)
    _ = 8640 * (k ^ 2 * A * δ) := by ring
    _ ≤ 135 := by linarith only [hthin]

/-- The averaged reflected Green probe. The paired layer identity uses the
half difference of two traveling-field observations, so the unnormalized
odd incidence has factor `i * k * dz`. The probability measure represents
the observation patch, and the residual is measured in surface `L²`. -/
theorem thinMirror_odd_greenTraceProbe_margin_le_l2_product
    {X Y : Type*} [MeasurableSpace X] [MeasurableSpace Y]
    {μ : Measure X} {σ : Measure Y} [IsProbabilityMeasure μ] [SFinite σ]
    {k dz : ℝ} {phase z : X → ℝ} {s : X → ℂ} {K Kr : X → Y → ℂ} {e : Y → ℂ}
    (hk : 0 < k) (hdz : dz ≠ 0)
    (hsep : ∀ᵐ x ∂μ, ∀ m : ℤ, 1 / k ≤ |z x - (m : ℝ) * (Real.pi / |k * dz|)|)
    (hs : ∀ᵐ x ∂μ, ‖s x‖ ≤ 135 / (256 * k))
    (hId : ∀ᵐ x ∂μ, (∫ y, ((K x y - Kr x y) / 2) * e y ∂σ) =
      thinMirrorOddIncident k dz (phase x) (z x) + ((k * dz : ℝ) : ℂ) * Complex.I * s x)
    (he : MemLp e (ENNReal.ofReal 2) σ) :
    let L (x : X) (y : Y) := thinMirrorDemodulator (thinMirrorOddIncident k dz (phase x) (z x)) *
      ((K x y - Kr x y) / 2)
    Integrable (Function.uncurry (fun x y => L x y * e y)) (μ.prod σ) →
    MemLp (fun y => ∫ x, L x y ∂μ) (ENNReal.ofReal 2) σ →
    |dz| * (2 / Real.pi - 135 / 256) ≤
      Real.sqrt (∫ y, ‖∫ x, L x y ∂μ‖ ^ 2 ∂σ) * Real.sqrt (∫ y, ‖e y‖ ^ 2 ∂σ) := by
  dsimp only
  intro hKer hW
  refine greenTraceProbe_margin_le_l2_product (U := fun x =>
    thinMirrorDemodulator (thinMirrorOddIncident k dz (phase x) (z x)) *
      (thinMirrorOddIncident k dz (phase x) (z x) + ((k * dz : ℝ) : ℂ) * Complex.I * s x))
    hKer ?_ ?_ hW he
  · filter_upwards [hId] with x hx
    simp only [mul_assoc, integral_const_mul, hx]
  · filter_upwards [hsep, hs] with x hx hsc
    exact thinMirror_odd_re_margin hk hdz hx hsc

/-- Averaging the axial antinode probe gives the stronger surface `L²`
trace margin on any probability patch within the antinode region. -/
theorem thinMirror_axial_greenTraceProbe_margin_le_l2_product
    {X Y : Type*} [MeasurableSpace X] [MeasurableSpace Y]
    {μ : Measure X} {σ : Measure Y} [IsProbabilityMeasure μ] [SFinite σ]
    {k : ℝ} {z : X → ℝ} {s : X → ℂ} {K Kr : X → Y → ℂ} {e : Y → ℂ}
    (hk : 0 < k)
    (hAntinode : ∀ᵐ x ∂μ, (255 / 256 : ℝ) ≤ |Real.sin (k * z x)|)
    (hs : ∀ᵐ x ∂μ, ‖s x‖ ≤ 135 / (256 * k))
    (hId : ∀ᵐ x ∂μ, (∫ y, ((K x y - Kr x y) / 2) * e y ∂σ) =
      thinMirrorOddIncident k 1 0 (z x) + (k : ℂ) * Complex.I * s x)
    (he : MemLp e (ENNReal.ofReal 2) σ) :
    let L (x : X) (y : Y) := thinMirrorDemodulator (thinMirrorOddIncident k 1 0 (z x)) *
      ((K x y - Kr x y) / 2)
    Integrable (Function.uncurry (fun x y => L x y * e y)) (μ.prod σ) →
    MemLp (fun y => ∫ x, L x y ∂μ) (ENNReal.ofReal 2) σ →
    (15 / 32 : ℝ) ≤
      Real.sqrt (∫ y, ‖∫ x, L x y ∂μ‖ ^ 2 ∂σ) * Real.sqrt (∫ y, ‖e y‖ ^ 2 ∂σ) := by
  dsimp only
  intro hKer hW
  refine greenTraceProbe_margin_le_l2_product (U := fun x =>
    thinMirrorDemodulator (thinMirrorOddIncident k 1 0 (z x)) *
      (thinMirrorOddIncident k 1 0 (z x) + (k : ℂ) * Complex.I * s x))
    hKer ?_ ?_ hW he
  · filter_upwards [hId] with x hx
    simp only [mul_assoc, integral_const_mul, hx]
  · filter_upwards [hAntinode, hs] with x hx hsc
    exact thinMirror_axial_odd_re_margin hk hx hsc

end InverseScattering
