module

public import InverseScattering.ComplexCylindricalRadius
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # Bounds for the beam-demodulated kernel on a clear complex line -/

public section

set_option autoImplicit false

namespace InverseScattering

/-- The imaginary speed bound holds for either square-root sign. The real
parameter `b` is the transverse distance of the source to the line. -/
theorem clearLineRoot_abs_im_le {z R : ℂ} {b : ℝ}
    (hR : R ^ 2 = z ^ 2 + (b : ℂ) ^ 2) : |R.im| ≤ |z.im| := by
  simpa only [Complex.ofReal_im, zero_pow (by decide : 2 ≠ 0), add_zero,
    Real.sqrt_sq_eq_abs] using complexCylindricalRadius_abs_im_le hR

/-- A real-part lower bound for the denominator of the kernel. -/
theorem clearLineRoot_re_sq_lower {z R : ℂ} {b : ℝ}
    (hR : R ^ 2 = z ^ 2 + (b : ℂ) ^ 2) :
    z.re ^ 2 + b ^ 2 - z.im ^ 2 ≤ ‖R‖ ^ 2 := by
  have hre := congrArg Complex.re hR
  simp only [pow_two, Complex.mul_re, Complex.add_re, Complex.ofReal_re,
    Complex.ofReal_im, mul_zero, sub_zero] at hre
  rw [Complex.sq_norm, Complex.normSq_apply]
  nlinarith [sq_nonneg R.im]

/-- The imaginary-part deficit has an exact polynomial identity. -/
theorem clearLineRoot_im_deficit_mul {z R : ℂ} {b : ℝ}
    (hR : R ^ 2 = z ^ 2 + (b : ℂ) ^ 2) :
    (z.im ^ 2 - R.im ^ 2) * (R.re ^ 2 + z.im ^ 2) = b ^ 2 * z.im ^ 2 := by
  have hre := congrArg Complex.re hR
  have him := congrArg Complex.im hR
  simp only [pow_two, Complex.mul_re, Complex.add_re, Complex.ofReal_re,
    Complex.ofReal_im, mul_zero, sub_zero] at hre
  simp only [pow_two, Complex.mul_im, Complex.add_im, Complex.ofReal_re,
    Complex.ofReal_im, mul_zero, zero_mul, add_zero] at him
  have hm : R.re * R.im = z.re * z.im := by linarith
  calc
    _ = z.im ^ 2 * (R.re ^ 2 - R.im ^ 2 + z.im ^ 2) -
        (R.re * R.im) ^ 2 := by ring
    _ = _ := by rw [hm]; nlinarith [congrArg (fun u : ℝ => z.im ^ 2 * u) hre]

/-- Below the real axis the demodulated phase gains a positive deficit.
The estimate holds for either root and has only geometric quantities on
its left side. -/
theorem clearLineRoot_lower_anchor_gain {z R : ℂ} {b t : ℝ}
    (hR : R ^ 2 = z ^ 2 + (b : ℂ) ^ 2) (hz : z.im = -t) (ht : 0 < t) :
    b ^ 2 * t / (2 * (z.re ^ 2 + b ^ 2 + 2 * t ^ 2)) ≤ t + R.im := by
  have ha := clearLineRoot_abs_im_le hR
  rw [hz, abs_neg, abs_of_pos ht] at ha
  have hv := abs_le.mp ha
  have hg : 0 ≤ t + R.im := by linarith [hv.1]
  have hnorm : ‖R‖ ^ 2 ≤ ‖z‖ ^ 2 + b ^ 2 := by
    calc
      ‖R‖ ^ 2 = ‖z ^ 2 + (b : ℂ) ^ 2‖ := by rw [← hR, Complex.norm_pow]
      _ ≤ ‖z‖ ^ 2 + b ^ 2 := by
        have hn := norm_add_le (z ^ 2) ((b : ℂ) ^ 2)
        rw [Complex.norm_pow z, Complex.norm_pow (b : ℂ), Complex.norm_real,
          Real.norm_eq_abs, sq_abs] at hn
        exact hn
  rw [Complex.sq_norm, Complex.normSq_apply, Complex.sq_norm, Complex.normSq_apply, hz]
    at hnorm
  have hQ : R.re ^ 2 + t ^ 2 ≤ z.re ^ 2 + b ^ 2 + 2 * t ^ 2 := by
    nlinarith [sq_nonneg R.im]
  have hb : 0 < 2 * (z.re ^ 2 + b ^ 2 + 2 * t ^ 2) := by positivity
  have he := clearLineRoot_im_deficit_mul hR
  rw [hz, neg_sq] at he
  apply (div_le_iff₀ hb).2
  have hstep : (t - R.im) * (R.re ^ 2 + t ^ 2) ≤
      2 * t * (z.re ^ 2 + b ^ 2 + 2 * t ^ 2) :=
    mul_le_mul (by linarith [hv.1]) hQ (by positivity) (by positivity)
  apply le_of_mul_le_mul_right _ ht
  calc
    b ^ 2 * t * t = (t + R.im) * ((t - R.im) * (R.re ^ 2 + t ^ 2)) := by
      calc
        _ = b ^ 2 * t ^ 2 := by ring
        _ = _ := by rw [← he]; ring
    _ ≤ (t + R.im) * (2 * (z.re ^ 2 + b ^ 2 + 2 * t ^ 2)) * t := by
      rw [mul_assoc, mul_right_comm (2 : ℝ)]
      exact mul_le_mul_of_nonneg_left hstep hg

/-- Exact norm of the beam-demodulated radial kernel. -/
theorem clearLineKernel_norm (k : ℝ) (z R : ℂ) :
    ‖Complex.exp ((k : ℂ) * (R - z) * Complex.I) / R‖ =
      Real.exp (k * (z.im - R.im)) / ‖R‖ := by
  rw [Complex.norm_div, Complex.norm_exp_mul_I]
  congr 2
  simp only [Complex.mul_im, Complex.ofReal_re, Complex.sub_im, Complex.ofReal_im]
  ring

/-- A full kernel estimate below the real axis, with a geometric attenuation
factor and the strip clearance in the denominator. -/
theorem clearLineKernel_lower_anchor {k b t : ℝ} {z R : ℂ}
    (hk : 0 ≤ k) (ht : 0 < t) (hbt : t < b)
    (hz : z.im = -t) (hR : R ^ 2 = z ^ 2 + (b : ℂ) ^ 2) :
    ‖Complex.exp ((k : ℂ) * (R - z) * Complex.I) / R‖ ≤
      Real.exp (-k * (b ^ 2 * t / (2 * (z.re ^ 2 + b ^ 2 + 2 * t ^ 2)))) /
        Real.sqrt (z.re ^ 2 + b ^ 2 - t ^ 2) := by
  rw [clearLineKernel_norm]
  have hgain := clearLineRoot_lower_anchor_gain hR hz ht
  have hnum : Real.exp (k * (z.im - R.im)) ≤
      Real.exp (-k * (b ^ 2 * t / (2 * (z.re ^ 2 + b ^ 2 + 2 * t ^ 2)))) := by
    apply Real.exp_le_exp.mpr
    rw [hz, show -t - R.im = -(t + R.im) by ring, mul_neg, neg_mul]
    exact neg_le_neg (mul_le_mul_of_nonneg_left hgain hk)
  have hlo := clearLineRoot_re_sq_lower hR
  rw [hz, neg_sq] at hlo
  have hpos : 0 < z.re ^ 2 + b ^ 2 - t ^ 2 := by
    nlinarith [mul_pos (sub_pos.mpr hbt) (show 0 < b + t by linarith),
      sq_nonneg z.re]
  have hden : Real.sqrt (z.re ^ 2 + b ^ 2 - t ^ 2) ≤ ‖R‖ := by
    simpa only [Real.sqrt_sq (norm_nonneg R)] using Real.sqrt_le_sqrt hlo
  exact div_le_div₀ (Real.exp_nonneg _) hnum (Real.sqrt_pos.2 hpos) hden

end InverseScattering
