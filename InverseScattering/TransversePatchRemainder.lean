module

public import InverseScattering.TransverseOscillatoryIntegral
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith

/-! # Two-stage integration by parts with a first-stage error -/

public section

set_option autoImplicit false

namespace InverseScattering

open MeasureTheory Set

/-- Use one genuine integration by parts on the full amplitude and apply a
second one only to the differentiable part of the first remainder. -/
theorem transversePatchRemainder_bound
    {φ q : ℝ → ℝ} {A B e C P Q : ℝ → ℂ} {a b k : ℝ}
    (hab : a ≤ b) (hk : 0 < k) (hφ : ContinuousOn φ (Icc a b))
    (hPhase : ∀ t ∈ Ioo a b, HasDerivAt φ (q t) t)
    (hA : ContinuousOn A (Icc a b)) (hB : ContinuousOn B (Icc a b))
    (he : ContinuousOn e (Icc a b)) (hC : ContinuousOn C (Icc a b))
    (hP : ContinuousOn P (Icc a b)) (hQ : ContinuousOn Q (Icc a b))
    (hPa : P a = 0) (hPb : P b = 0) (hQa : Q a = 0) (hQb : Q b = 0)
    (hFactA : ∀ t ∈ Ioo a b, A t = (q t : ℂ) * P t)
    (hFactB : ∀ t ∈ Ioo a b, B t = (q t : ℂ) * Q t)
    (hDerivP : ∀ t ∈ Ioo a b, HasDerivAt P (-(B t + e t)) t)
    (hDerivQ : ∀ t ∈ Ioo a b, HasDerivAt Q (-C t) t) :
    ‖∫ t in a..b, transverseOscillatoryPhase k φ t * A t‖ ≤
      (∫ t in a..b, ‖e t‖) / k + (∫ t in a..b, ‖C t‖) / k ^ 2 := by
  let W := transverseOscillatoryPhase k φ
  have hW : ContinuousOn W (Icc a b) := by
    unfold W transverseOscillatoryPhase
    exact Complex.continuous_exp.comp_continuousOn
      ((Complex.continuous_ofReal.comp_continuousOn (continuousOn_const.mul hφ)).mul continuousOn_const)
  have hBi : IntervalIntegrable (fun t => W t * B t) volume a b :=
    (hW.mul hB).intervalIntegrable_of_Icc hab
  have hei : IntervalIntegrable (fun t => W t * e t) volume a b :=
    (hW.mul he).intervalIntegrable_of_Icc hab
  have hfirst := transverseOscillatoryIntegral_step (k := k) hab hφ hPhase hA (hB.add he)
    hP hPa hPb hFactA hDerivP
  have hsecond := transverseOscillatoryIntegral_step (k := k) hab hφ hPhase hB hC
    hQ hQa hQb hFactB hDerivQ
  change ((k : ℂ) * Complex.I) * (∫ t in a..b, W t * A t) =
    ∫ t in a..b, W t * (B t + e t) at hfirst
  simp_rw [mul_add] at hfirst
  rw [intervalIntegral.integral_add hBi hei] at hfirst
  have herror :
      ‖∫ t in a..b, W t * e t‖ ≤ ∫ t in a..b, ‖e t‖ := by
    simpa only [W, norm_mul, norm_transverseOscillatoryPhase, one_mul] using
      (intervalIntegral.norm_integral_le_integral_norm
        (f := fun t => W t * e t) hab)
  have hterm :
      ‖∫ t in a..b, W t * C t‖ ≤ ∫ t in a..b, ‖C t‖ := by
    simpa only [W, norm_mul, norm_transverseOscillatoryPhase, one_mul] using
      (intervalIntegral.norm_integral_le_integral_norm
        (f := fun t => W t * C t) hab)
  have hBbound : k * ‖∫ t in a..b, W t * B t‖ ≤ ∫ t in a..b, ‖C t‖ := by
    rw [← hsecond] at hterm
    simpa only [norm_mul, Complex.norm_real, Complex.norm_I, mul_one,
      Real.norm_eq_abs, abs_of_pos hk] using hterm
  have hAbound : k * ‖∫ t in a..b, W t * A t‖ ≤
      ‖∫ t in a..b, W t * B t‖ + (∫ t in a..b, ‖e t‖) := by
    calc
      _ = ‖((k : ℂ) * Complex.I) * (∫ t in a..b, W t * A t)‖ := by
        simp only [norm_mul, Complex.norm_real, Complex.norm_I, mul_one,
          Real.norm_eq_abs, abs_of_pos hk]
      _ ≤ _ := by
        rw [hfirst]
        exact (norm_add_le _ _).trans (add_le_add le_rfl herror)
  calc
    _ ≤ (k * (∫ t in a..b, ‖e t‖) + (∫ t in a..b, ‖C t‖)) / k ^ 2 := by
      apply (le_div_iff₀ (sq_pos_of_pos hk)).2
      have hscaled := mul_le_mul_of_nonneg_left hAbound hk.le
      nlinarith only [hscaled, hBbound]
    _ = _ := by field_simp [hk.ne']

end InverseScattering
