module

public import InverseScattering.SphericalHankelEnergy
public import InverseScattering.RellichCore
import Mathlib.Analysis.Calculus.Deriv.Polynomial
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Topology.Algebra.Order.Field
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-! # The differential equation of the outgoing spherical Hankel mode -/

public section

open Filter Set Topology Polynomial

set_option autoImplicit false

namespace InverseScattering

@[expose] noncomputable def hankelEnvelopeWave (p : ℂ[X]) (x : ℝ) : ℂ :=
  Complex.exp ((x : ℂ) * Complex.I) * p.eval ((x⁻¹ : ℝ) : ℂ)

@[expose] noncomputable def hankelEnvelopeWaveDerivative (p : ℂ[X]) : ℂ[X] :=
  inverseRadialDerivative p + C Complex.I * p

private theorem hasDerivAt_hankelEnvelopeWave (p : ℂ[X]) {x : ℝ} (hx : x ≠ 0) :
    HasDerivAt (hankelEnvelopeWave p) (hankelEnvelopeWave (hankelEnvelopeWaveDerivative p) x) x := by
  have hPhase : HasDerivAt (fun y : ℝ => Complex.exp ((y : ℂ) * Complex.I))
      (Complex.exp ((x : ℂ) * Complex.I) * Complex.I) x := by
    simpa only [id_eq, Complex.ofReal_one, one_mul] using ((hasDerivAt_id x).ofReal_comp.mul_const Complex.I).cexp
  have hInv := (hasDerivAt_inv hx).ofReal_comp
  have hEval := (p.hasDerivAt ((x⁻¹ : ℝ) : ℂ)).comp x hInv
  refine (hPhase.mul hEval).congr_deriv ?_
  simp only [hankelEnvelopeWave, hankelEnvelopeWaveDerivative, inverseRadialDerivative, eval_add,
    eval_mul, eval_C, eval_neg, eval_pow, eval_X, Function.comp_apply,
    Complex.ofReal_neg, Complex.ofReal_inv, Complex.ofReal_pow]
  rw [inv_pow]
  ring

private theorem hankelEnvelopeWaveDerivative_twice (l : ℕ) :
    hankelEnvelopeWaveDerivative (hankelEnvelopeWaveDerivative (outgoingSphericalEnvelope l)) =
      (C ((l : ℂ) * (l + 1)) * X ^ 2 - 1) * outgoingSphericalEnvelope l := by
  let p := outgoingSphericalEnvelope l
  have hp := outgoingSphericalEnvelope_ode l
  have hAdd (f g : ℂ[X]) :
      inverseRadialDerivative (f + g) = inverseRadialDerivative f + inverseRadialDerivative g := by
    simp only [inverseRadialDerivative, derivative_add, mul_add]
    ring
  have hC (c : ℂ) (f : ℂ[X]) :
      inverseRadialDerivative (C c * f) = C c * inverseRadialDerivative f := by
    simp only [inverseRadialDerivative, derivative_mul, derivative_C, zero_mul, zero_add]
    ring
  have hI : C Complex.I ^ 2 = (-1 : ℂ[X]) := by
    rw [← map_pow, Complex.I_sq, map_neg, map_one]
  have hTwo : C (2 * Complex.I) = 2 * C Complex.I := by
    rw [map_mul, map_ofNat]
  change hankelEnvelopeWaveDerivative (hankelEnvelopeWaveDerivative p) = _
  rw [hTwo] at hp
  simp only [hankelEnvelopeWaveDerivative, hAdd, hC]
  linear_combination hp + p * hI

/-- Radius times the spherical Hankel function in its finite outgoing representation. -/
@[expose] noncomputable def outgoingSphericalRadial (l : ℕ) (x : ℝ) : ℂ :=
  (-Complex.I) ^ (l + 1) * hankelEnvelopeWave (outgoingSphericalEnvelope l) x

/-- The first derivative of the radius-normalized outgoing mode. -/
@[expose] noncomputable def outgoingSphericalRadialDeriv (l : ℕ) (x : ℝ) : ℂ :=
  (-Complex.I) ^ (l + 1) *
    hankelEnvelopeWave (hankelEnvelopeWaveDerivative (outgoingSphericalEnvelope l)) x

theorem outgoingSphericalRadial_eq_mul_hankel (l : ℕ) {x : ℝ} (hx : x ≠ 0) :
    outgoingSphericalRadial l x = (x : ℂ) * outgoingSphericalHankel l x := by
  simp only [outgoingSphericalRadial, outgoingSphericalHankel, hankelEnvelopeWave]
  have hx' : (x : ℂ) ≠ 0 := by exact_mod_cast hx
  field_simp

theorem hasDerivAt_outgoingSphericalRadial (l : ℕ) {x : ℝ} (hx : 0 < x) :
    HasDerivAt (outgoingSphericalRadial l) (outgoingSphericalRadialDeriv l x) x :=
  (hasDerivAt_hankelEnvelopeWave _ hx.ne').const_mul _

/-- The normalized scalar radial equation (q''+(1-l(l+1)/x²)q=0). -/
theorem hasDerivAt_outgoingSphericalRadialDeriv (l : ℕ) {x : ℝ} (hx : 0 < x) :
    HasDerivAt (outgoingSphericalRadialDeriv l)
      (-((1 - (l : ℝ) * (l + 1) / x ^ 2 : ℝ) : ℂ) * outgoingSphericalRadial l x) x := by
  have H := (hasDerivAt_hankelEnvelopeWave
    (hankelEnvelopeWaveDerivative (outgoingSphericalEnvelope l)) hx.ne').const_mul
      ((-Complex.I) ^ (l + 1))
  refine H.congr_deriv ?_
  simp only [outgoingSphericalRadial, hankelEnvelopeWaveDerivative_twice, hankelEnvelopeWave, eval_mul,
      eval_sub, eval_pow, eval_X, eval_one, eval_C, Complex.ofReal_sub,
      Complex.ofReal_one, Complex.ofReal_div, Complex.ofReal_mul, Complex.ofReal_add,
      Complex.ofReal_natCast, Complex.ofReal_pow, Complex.ofReal_inv]
  rw [inv_pow, div_eq_mul_inv]
  ring

private theorem tendsto_polynomial_inverse (p : ℂ[X]) :
    Tendsto (fun x : ℝ => p.eval ((x⁻¹ : ℝ) : ℂ)) atTop (𝓝 (p.eval 0)) := by
  have hinv : Tendsto (fun x : ℝ => (↑(x⁻¹) : ℂ)) atTop (𝓝 0) := by
    have H := (Complex.continuous_ofReal.continuousAt (x := (0 : ℝ))).tendsto.comp
      (tendsto_inv_atTop_zero (𝕜 := ℝ))
    change Tendsto (fun x : ℝ => ((x⁻¹ : ℝ) : ℂ)) atTop (𝓝 ((0 : ℝ) : ℂ)) at H
    simpa only [Complex.ofReal_zero] using H
  exact (p.hasDerivAt (0 : ℂ)).continuousAt.tendsto.comp hinv

private theorem demodulated_hankelEnvelopeWave (p : ℂ[X]) (x : ℝ) :
    Complex.exp (-(x : ℂ) * Complex.I) * hankelEnvelopeWave p x =
      p.eval ((x⁻¹ : ℝ) : ℂ) := by
  rw [hankelEnvelopeWave, ← mul_assoc, ← Complex.exp_add]
  simp

private theorem outgoingSphericalEnvelope_eval_zero (l : ℕ) :
    (outgoingSphericalEnvelope l).eval 0 = 1 := by
  rw [← coeff_zero_eq_eval_zero, outgoingSphericalEnvelope_coeff]
  rfl

/-- Demodulation by the outgoing phase converges to the Hankel phase factor. -/
theorem tendsto_demodulated_outgoingSphericalRadial (l : ℕ) :
    Tendsto (fun x : ℝ => Complex.exp (-(x : ℂ) * Complex.I) * outgoingSphericalRadial l x)
      atTop (𝓝 ((-Complex.I) ^ (l + 1))) := by
  have H := (tendsto_polynomial_inverse (outgoingSphericalEnvelope l)).const_mul
    ((-Complex.I) ^ (l + 1))
  rw [outgoingSphericalEnvelope_eval_zero, mul_one] at H
  apply H.congr
  intro x
  unfold outgoingSphericalRadial
  rw [mul_left_comm, demodulated_hankelEnvelopeWave]

theorem tendsto_demodulated_mul_outgoingSphericalHankel (l : ℕ) :
    Tendsto (fun x : ℝ =>
      Complex.exp (-(x : ℂ) * Complex.I) * ((x : ℂ) * outgoingSphericalHankel l x))
      atTop (𝓝 ((-Complex.I) ^ (l + 1))) := by
  apply (tendsto_demodulated_outgoingSphericalRadial l).congr'
  filter_upwards [eventually_gt_atTop (0 : ℝ)] with x hx
  rw [outgoingSphericalRadial_eq_mul_hankel l hx.ne']

/-- The usual outgoing derivative residual tends to zero for the normalized mode. -/
theorem tendsto_outgoingSphericalRadial_sommerfeld (l : ℕ) :
    Tendsto (fun x : ℝ => outgoingSphericalRadialDeriv l x -
      Complex.I * outgoingSphericalRadial l x) atTop (𝓝 0) := by
  let p := outgoingSphericalEnvelope l
  have hzero : (inverseRadialDerivative p).eval 0 = 0 := by
    simp [inverseRadialDerivative]
  have hlim := tendsto_polynomial_inverse (inverseRadialDerivative p)
  rw [hzero, Metric.tendsto_nhds] at hlim
  rw [Metric.tendsto_nhds]
  intro ε hε
  filter_upwards [hlim ε hε] with x hx
  have heq : outgoingSphericalRadialDeriv l x - Complex.I * outgoingSphericalRadial l x =
      (-Complex.I) ^ (l + 1) * Complex.exp ((x : ℂ) * Complex.I) *
        (inverseRadialDerivative p).eval ((x⁻¹ : ℝ) : ℂ) := by
    simp only [outgoingSphericalRadialDeriv, outgoingSphericalRadial, hankelEnvelopeWave,
      hankelEnvelopeWaveDerivative, eval_add, eval_mul, eval_C, p]
    ring
  rw [heq]
  simpa [dist_zero_right, Complex.norm_exp_ofReal_mul_I] using hx

/-- A normalized radial solution with an outgoing amplitude is the explicit
Hankel mode times the corresponding constant. -/
theorem radialMode_eq_outgoingSphericalRadial_of_amplitude
    (l : ℕ) {R : ℝ} (hR : 0 ≤ R) {v dv : ℝ → ℂ} {A : ℂ}
    (hv : ∀ x > R, HasDerivAt v (dv x) x)
    (hdv : ∀ x > R, HasDerivAt dv
      (-((1 - (l : ℝ) * (l + 1) / x ^ 2 : ℝ) : ℂ) * v x) x)
    (hlim : Tendsto (fun x : ℝ => Complex.exp (-(x : ℂ) * Complex.I) * v x)
      atTop (𝓝 A)) :
    ∀ x > R, v x = (A / (-Complex.I) ^ (l + 1)) * outgoingSphericalRadial l x := by
  let c : ℂ := A / (-Complex.I) ^ (l + 1)
  have hphase : (-Complex.I) ^ (l + 1) ≠ 0 := pow_ne_zero _ (neg_ne_zero.mpr Complex.I_ne_zero)
  have hc : c * (-Complex.I) ^ (l + 1) = A := div_mul_cancel₀ _ hphase
  let w (x : ℝ) := v x - c * outgoingSphericalRadial l x
  let dw (x : ℝ) := dv x - c * outgoingSphericalRadialDeriv l x
  have hw (x : ℝ) (hx : R < x) : HasDerivAt w (dw x) x :=
    (hv x hx).sub ((hasDerivAt_outgoingSphericalRadial l (hR.trans_lt hx)).const_mul c)
  have hdw (x : ℝ) (hx : R < x) :
      HasDerivAt dw (-((1 - (l : ℝ) * (l + 1) / x ^ 2 : ℝ) : ℂ) * w x) x := by
    convert (hdv x hx).sub
      ((hasDerivAt_outgoingSphericalRadialDeriv l (hR.trans_lt hx)).const_mul c) using 1
    simp only [w]
    ring
  have hscaled := (tendsto_demodulated_outgoingSphericalRadial l).const_mul c
  rw [hc] at hscaled
  have hmod : Tendsto (fun x : ℝ => Complex.exp (-(x : ℂ) * Complex.I) * w x)
      atTop (𝓝 0) := by
    have H := hlim.sub hscaled
    rw [sub_self] at H
    refine H.congr fun x => ?_
    simp only [w]
    ring
  have hzero : Tendsto w atTop (𝓝 0) := by
    rw [Metric.tendsto_nhds] at hmod ⊢
    intro ε hε
    filter_upwards [hmod ε hε] with x hx
    have hnorm : ‖Complex.exp (-(x : ℂ) * Complex.I)‖ = 1 := by
      rw [← Complex.ofReal_neg, Complex.norm_exp_ofReal_mul_I]
    simpa only [dist_zero_right, norm_mul, hnorm, one_mul] using hx
  have hvanish := radialMode_eq_zero_of_tendsto_zero (R := R) (k := 1)
    (a := (l : ℝ) * (l + 1)) zero_lt_one (by positivity) hR hw
    (fun x hx => by simpa only [one_pow] using hdw x hx) hzero
  intro x hx
  exact sub_eq_zero.mp (hvanish x hx)

/-- A continuous boundary value fixes the amplitude of an outgoing radial mode,
giving the normalized Hankel transfer used in partial-wave estimates. -/
theorem radialMode_eq_hankel_transfer_of_amplitude
    (l : ℕ) {b : ℝ} (hb : 0 < b) {v dv : ℝ → ℂ} {A : ℂ}
    (hv : ∀ x > b, HasDerivAt v (dv x) x)
    (hdv : ∀ x > b, HasDerivAt dv
      (-((1 - (l : ℝ) * (l + 1) / x ^ 2 : ℝ) : ℂ) * v x) x)
    (hlim : Tendsto (fun x : ℝ => Complex.exp (-(x : ℂ) * Complex.I) * v x)
      atTop (𝓝 A))
    (hcont : ContinuousWithinAt v (Ioi b) b) :
    ∀ x > b, v x =
      v b * (((x / b : ℝ) : ℂ) * (outgoingSphericalHankel l x / outgoingSphericalHankel l b)) := by
  let c : ℂ := A / (-Complex.I) ^ (l + 1)
  have hmode := radialMode_eq_outgoingSphericalRadial_of_amplitude l hb.le hv hdv hlim
  have hboundary : v b = c * outgoingSphericalRadial l b := by
    have H : Tendsto (fun x => c * outgoingSphericalRadial l x)
        (𝓝[Set.Ioi b] b) (𝓝 (c * outgoingSphericalRadial l b)) :=
      ((hasDerivAt_outgoingSphericalRadial l hb).const_mul c).continuousAt.continuousWithinAt
    have Heq : v =ᶠ[𝓝[Set.Ioi b] b] (fun x => c * outgoingSphericalRadial l x) := by
      filter_upwards [self_mem_nhdsWithin] with x hx
      exact hmode x hx
    exact tendsto_nhds_unique hcont (H.congr' Heq.symm)
  intro x hx
  have hbn : (b : ℂ) ≠ 0 := by exact_mod_cast hb.ne'
  have hh : outgoingSphericalHankel l b ≠ 0 := outgoingSphericalHankel_ne_zero l hb
  rw [hmode x hx, hboundary, outgoingSphericalRadial_eq_mul_hankel l hb.ne',
    outgoingSphericalRadial_eq_mul_hankel l (lt_trans hb hx).ne', Complex.ofReal_div]
  change c * ((x : ℂ) * outgoingSphericalHankel l x) =
    (c * ((b : ℂ) * outgoingSphericalHankel l b)) *
      (((x : ℂ) / (b : ℂ)) * (outgoingSphericalHankel l x / outgoingSphericalHankel l b))
  field_simp

end InverseScattering
