module

public import Mathlib.Analysis.Complex.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-! # The comoving Klein–Gordon multiplier for a folded wall -/

public noncomputable section

set_option autoImplicit false

namespace InverseScattering

/-- The real scalar product of the complex-valued wave components. -/
@[expose] def foldWavePair (u w : ℂ) : ℝ := u.re * w.re + u.im * w.im

/-- The stationary energy density for `u_TT - u_HH + v*u = f`. -/
@[expose] def foldWaveEnergyDensity (v : ℝ) (u uT uH : ℂ) : ℝ :=
  (foldWavePair uT uT + foldWavePair uH uH + v * foldWavePair u u) / 2

/-- The stress whose spatial derivative appears in the momentum identity. -/
@[expose] def foldWaveStress (v : ℝ) (u uT uH : ℂ) : ℝ :=
  (foldWavePair uT uT + foldWavePair uH uH - v * foldWavePair u u) / 2

/-- Pointwise balance after multiplying the wave equation by the comoving
derivative `u_T + a*u_H`. On the left are the Taylor-jet expressions for
`∂_T(e+a*j)`; on the right are `∂_H(j+a*P)` and the source terms. -/
theorem foldWave_comoving_balance
    {u uT uH uTT uTH uHH f : ℂ} {v vT a aT : ℝ}
    (hEq : uTT - uHH + (v : ℂ) * u = f) :
    foldWavePair uT uTT + foldWavePair uH uTH + v * foldWavePair u uT +
        vT * foldWavePair u u / 2 +
        a * (foldWavePair uTT uH + foldWavePair uT uTH) + aT * foldWavePair uT uH =
      foldWavePair uTH uH + foldWavePair uT uHH +
        a * (foldWavePair uT uTH + foldWavePair uH uHH - v * foldWavePair u uH) +
        foldWavePair (uT + (a : ℂ) * uH) f +
        aT * foldWavePair uT uH + vT * foldWavePair u u / 2 := by
  have h : uTT = uHH - (v : ℂ) * u + f := by
    linear_combination hEq
  rw [h]
  simp only [foldWavePair, Complex.add_re, Complex.add_im, Complex.sub_re, Complex.sub_im,
    Complex.mul_re, Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im,
    zero_mul, sub_zero, add_zero]
  ring

/-- For a Dirichlet wall moving at speed `a`, the comoving energy's full
lower-boundary contribution is zero. -/
theorem foldWave_comoving_wall_flux_eq_zero
    {u uT uH : ℂ} {v a : ℝ} (hu : u = 0) (hKin : uT = -(a : ℂ) * uH) :
    foldWavePair uT uH + a * foldWaveStress v u uT uH +
      a * (foldWaveEnergyDensity v u uT uH + a * foldWavePair uT uH) = 0 := by
  rw [hu, hKin]
  simp only [foldWaveStress, foldWaveEnergyDensity, foldWavePair, Complex.mul_re,
    Complex.mul_im, Complex.neg_re, Complex.neg_im, Complex.ofReal_re, Complex.ofReal_im,
    Complex.zero_re, Complex.zero_im, neg_zero, zero_mul, sub_zero, add_zero, mul_zero]
  ring

private theorem abs_foldWavePair_le_half_sum (u w : ℂ) :
    |foldWavePair u w| ≤ (foldWavePair u u + foldWavePair w w) / 2 := by
  unfold foldWavePair
  apply abs_le.2
  constructor
  · nlinarith only [sq_nonneg (u.re + w.re), sq_nonneg (u.im + w.im)]
  · nlinarith only [sq_nonneg (u.re - w.re), sq_nonneg (u.im - w.im)]

/-- For speeds bounded away from one the modified energy controls the
ordinary energy with its sharp algebraic coercivity factor. -/
theorem foldWave_comoving_energy_ge {u uT uH : ℂ} {v a : ℝ} (hv : 0 ≤ v) :
    (1 - |a|) * foldWaveEnergyDensity v u uT uH ≤
      foldWaveEnergyDensity v u uT uH + a * foldWavePair uT uH := by
  have hU : 0 ≤ foldWavePair u u := by
    unfold foldWavePair
    nlinarith only [sq_nonneg u.re, sq_nonneg u.im]
  have hJ : |foldWavePair uT uH| ≤ foldWaveEnergyDensity v u uT uH := by
    calc
      _ ≤ (foldWavePair uT uT + foldWavePair uH uH) / 2 :=
        abs_foldWavePair_le_half_sum uT uH
      _ ≤ _ := by
        unfold foldWaveEnergyDensity
        linarith only [mul_nonneg hv hU]
  have hA := mul_le_mul_of_nonneg_left hJ (abs_nonneg a)
  have hProd := neg_abs_le (a * foldWavePair uT uH)
  rw [abs_mul] at hProd
  calc
    _ = foldWaveEnergyDensity v u uT uH - |a| * foldWaveEnergyDensity v u uT uH := by ring
    _ ≤ _ := by linarith only [hA, hProd]

/-- The fixed half-line energy balance. The term with coefficient `2*a`
is itself a spatial flux, which integrates to zero with a fixed zero trace
of the time derivative. -/
theorem foldWave_fixed_r_energy_balance
    {u uT uR uTT uTR uRR f : ℂ} {a aT b bT v vT : ℝ}
    (hEq : uTT - ((2 * a : ℝ) : ℂ) * uTR - (b : ℂ) * uRR -
      (aT : ℂ) * uR + (v : ℂ) * u = f) :
    foldWavePair uT uTT + b * foldWavePair uR uTR + v * foldWavePair u uT +
        bT * foldWavePair uR uR / 2 + vT * foldWavePair u u / 2 =
      b * (foldWavePair uTR uR + foldWavePair uT uRR) +
        2 * a * foldWavePair uT uTR + foldWavePair uT (f + (aT : ℂ) * uR) +
        bT * foldWavePair uR uR / 2 + vT * foldWavePair u u / 2 := by
  have h : uTT = ((2 * a : ℝ) : ℂ) * uTR + (b : ℂ) * uRR +
      (aT : ℂ) * uR - (v : ℂ) * u + f := by
    linear_combination hEq
  rw [h]
  simp only [foldWavePair, Complex.add_re, Complex.add_im, Complex.sub_re, Complex.sub_im,
    Complex.mul_re, Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im,
    zero_mul, sub_zero, add_zero]
  ring

/-- In the time-differentiated equation, the only second spatial derivative
of the original field can be eliminated using the original wave equation. -/
theorem foldWave_fixed_r_commutator_elimination
    {u uR uTT uTR uRR f fT : ℂ} {a aT aTT b bT v vT : ℝ} (hb : b ≠ 0)
    (hEq : uTT - ((2 * a : ℝ) : ℂ) * uTR - (b : ℂ) * uRR -
      (aT : ℂ) * uR + (v : ℂ) * u = f) :
    fT + ((2 * aT : ℝ) : ℂ) * uTR + (bT : ℂ) * uRR +
        (aTT : ℂ) * uR - (vT : ℂ) * u =
      fT + ((2 * aT : ℝ) : ℂ) * uTR +
        ((bT : ℂ) / (b : ℂ)) *
          (uTT - ((2 * a : ℝ) : ℂ) * uTR - (aT : ℂ) * uR + (v : ℂ) * u - f) +
        (aTT : ℂ) * uR - (vT : ℂ) * u := by
  have h : uTT - ((2 * a : ℝ) : ℂ) * uTR - (aT : ℂ) * uR +
      (v : ℂ) * u - f = (b : ℂ) * uRR := by
    linear_combination hEq
  rw [h]
  have hbc : (b : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr hb
  field_simp [hbc]

/-- The frozen boundary lift with spatial factor `exp(-k*r)` has no
constant mass residual. Only the wall-speed and radius defects remain. -/
theorem foldWave_adiabatic_lift_mass_difference {k T a aT : ℝ} :
    (1 - a ^ 2) * k ^ 2 - k * aT - (k ^ 2 + 1 / (4 * T ^ 2)) =
      -(k ^ 2 * a ^ 2 + k * aT + 1 / (4 * T ^ 2)) := by
  ring

end InverseScattering
