module

public import Mathlib.MeasureTheory.Integral.Bochner.Basic
public import Mathlib.Data.Nat.Choose.Central
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Arcsine moments from the projected phase-energy balance -/

public noncomputable section

open Filter MeasureTheory

set_option autoImplicit false

namespace InverseScattering

@[expose] def targetPhaseMoment {X : Type*} [MeasurableSpace X] (μ : Measure X)
    (t w : X → ℝ) (n : ℕ) : ℝ :=
  ∫ x, t x ^ (2 * n) * w x ∂μ

@[expose] def arcsineEvenMoment (n : ℕ) : ℝ := (Nat.centralBinom n : ℝ) / 4 ^ n

theorem arcsineEvenMoment_zero : arcsineEvenMoment 0 = 1 := by
  simp [arcsineEvenMoment, Nat.centralBinom_zero]

theorem arcsineEvenMoment_succ (n : ℕ) :
    (2 * (n : ℝ) + 2) * arcsineEvenMoment (n + 1) =
      (2 * (n : ℝ) + 1) * arcsineEvenMoment n := by
  have hBinom : ((n : ℝ) + 1) * ((n + 1).centralBinom : ℝ) =
      2 * (2 * (n : ℝ) + 1) * (n.centralBinom : ℝ) := by
    exact_mod_cast Nat.succ_mul_centralBinom_succ n
  unfold arcsineEvenMoment
  rw [pow_succ]
  field_simp
  nlinarith only [hBinom]

private theorem integrable_targetPhaseMoment_density {X : Type*} [MeasurableSpace X]
    {μ : Measure X} {t w : X → ℝ} (ht : Measurable t) (hW : Integrable w μ)
    (hT : ∀ᵐ x ∂μ, |t x| ≤ 1) (n : ℕ) :
    Integrable (fun x => t x ^ (2 * n) * w x) μ := by
  apply hW.bdd_mul (ht.pow_const _).aestronglyMeasurable
  filter_upwards [hT] with x hx
  rw [norm_pow, Real.norm_eq_abs]
  simpa only [one_pow] using pow_le_pow_left₀ (abs_nonneg _) hx (2 * n)

/-- A projected Green moment and tangential Cauchy bound imply the next
arcsine recurrence with an explicit wall-error term. -/
theorem targetPhaseMoment_step_bound {X : Type*} [MeasurableSpace X] (μ : Measure X)
    {t w p : X → ℝ} (ht : Measurable t) (hW : Integrable w μ) (hP : Integrable p μ)
    (hT : ∀ᵐ x ∂μ, |t x| ≤ 1)
    (hProj : ∀ᵐ x ∂μ, p x ≤ (1 - t x ^ 2) * w x)
    (n : ℕ) (wall : ℝ)
    (hGreen : (2 * (n : ℝ) + 1) * targetPhaseMoment μ t p n -
       targetPhaseMoment μ t w (n + 1) = wall) :
    (2 * (n : ℝ) + 2) * targetPhaseMoment μ t w (n + 1) ≤
      (2 * (n : ℝ) + 1) * targetPhaseMoment μ t w n + |wall| := by
  have hInt (j : ℕ) := integrable_targetPhaseMoment_density ht hW hT j
  have hPInt := integrable_targetPhaseMoment_density ht hP hT n
  have hExpand (x : X) : t x ^ (2 * n) * ((1 - t x ^ 2) * w x) =
      t x ^ (2 * n) * w x - t x ^ (2 * (n + 1)) * w x := by
    rw [show 2 * (n + 1) = 2 * n + 2 by omega, pow_add]
    ring
  have hCmp : targetPhaseMoment μ t p n ≤
      targetPhaseMoment μ t w n - targetPhaseMoment μ t w (n + 1) := by
    unfold targetPhaseMoment
    rw [← integral_sub (hInt n) (hInt (n + 1))]
    apply integral_mono_ae hPInt ((hInt n).sub (hInt (n + 1)))
    filter_upwards [hProj] with x hx
    have hp : 0 ≤ t x ^ (2 * n) := by
      rw [mul_comm, pow_mul]
      positivity
    rw [Pi.sub_apply, ← hExpand]
    exact mul_le_mul_of_nonneg_left hx hp
  have hScaled := mul_le_mul_of_nonneg_left hCmp (by positivity : 0 ≤ 2 * (n : ℝ) + 1)
  nlinarith only [hScaled, hGreen, neg_abs_le wall]

/-- If every polynomial Green wall term vanishes, all even projected
energy moments are at most the central-binomial arcsine moments. -/
theorem targetPhaseMoment_le_arcsineEvenMoment {X : Type*} [MeasurableSpace X] (μ : Measure X)
    {t w p : X → ℝ} (ht : Measurable t) (hW : Integrable w μ) (hP : Integrable p μ)
    (hT : ∀ᵐ x ∂μ, |t x| ≤ 1)
    (hProj : ∀ᵐ x ∂μ, p x ≤ (1 - t x ^ 2) * w x)
    (hGreen : ∀ n : ℕ, (2 * (n : ℝ) + 1) * targetPhaseMoment μ t p n =
      targetPhaseMoment μ t w (n + 1)) (n : ℕ) :
    targetPhaseMoment μ t w n ≤ arcsineEvenMoment n * targetPhaseMoment μ t w 0 := by
  induction n with
  | zero => rw [arcsineEvenMoment_zero, one_mul]
  | succ n ih =>
    have hStep := targetPhaseMoment_step_bound μ ht hW hP hT hProj n 0
      (sub_eq_zero.mpr (hGreen n))
    apply le_of_mul_le_mul_left _ (by positivity : 0 < 2 * (n : ℝ) + 2)
    calc
      _ ≤ (2 * (n : ℝ) + 1) * targetPhaseMoment μ t w n := by
        simpa only [abs_zero, add_zero] using hStep
      _ ≤ (2 * (n : ℝ) + 1) * (arcsineEvenMoment n * targetPhaseMoment μ t w 0) :=
        mul_le_mul_of_nonneg_left ih (by positivity)
      _ = _ := by rw [← mul_assoc, ← arcsineEvenMoment_succ, mul_assoc]

/-- A nonincreasing solution of the scalar comparison equation converts
the projected Green balance and tangential Cauchy bound into an upper
bound for the actual comparison residual. In the hinge application the
comparison residual is the hinge minus its arcsine mean. -/
theorem targetProjection_integral_le_wall_of_comparison_probe
    {X : Type*} [MeasurableSpace X] (μ : Measure X)
    (t w p probe slope residual : X → ℝ)
    (hProj : ∀ᵐ x ∂μ, p x ≤ (1 - t x ^ 2) * w x)
    (hSlope : ∀ᵐ x ∂μ, slope x ≤ 0)
    (hComparison : ∀ᵐ x ∂μ, residual x =
      (1 - t x ^ 2) * slope x - t x * probe x)
    (hR : Integrable (fun x => residual x * w x) μ)
    (hP : Integrable (fun x => slope x * p x) μ)
    (hW : Integrable (fun x => t x * probe x * w x) μ)
    (wall : ℝ)
    (hBalance : (∫ x, slope x * p x ∂μ) - (∫ x, t x * probe x * w x ∂μ) = wall) :
    (∫ x, residual x * w x ∂μ) ≤ wall := by
  rw [← hBalance, ← integral_sub hP hW]
  apply integral_mono_ae hR (hP.sub hW)
  filter_upwards [hProj, hSlope, hComparison] with x hpx hsx hcx
  change residual x * w x ≤ slope x * p x - t x * probe x * w x
  rw [hcx]
  have hm := mul_le_mul_of_nonpos_left hpx hsx
  nlinarith only [hm]

end InverseScattering
