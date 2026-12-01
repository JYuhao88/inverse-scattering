module

public import InverseScattering.HolomorphicLayer
public import InverseScattering.PolynomialMeridianSupport
public import Mathlib.Analysis.Real.Sqrt
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # A holomorphic quartic meridian and its downward complex ray -/

public noncomputable section

set_option autoImplicit false

namespace InverseScattering

/-- The principal radius of the meridian \(\rho^2=1-z^2-z^4\). -/
@[expose] def quarticMeridianRadius (z : ℂ) : ℂ :=
  (1 - z ^ 2 - z ^ 4) ^ ((1 : ℂ) / 2)

/-- A Cartesian chart of the signed complex meridian. -/
@[expose] def quarticMeridianChart (i : Fin 3) (z : ℂ) : ℂ :=
  ![quarticMeridianRadius z, 0, z] i

/-- The principal branch domain for the quartic radius. -/
@[expose] def quarticMeridianDomain : Set ℂ :=
  {z | 1 - z ^ 2 - z ^ 4 ∈ Complex.slitPlane}

/-- The ray in the fourth quadrant, with its real endpoint on the equator. -/
@[expose] def quarticLowerRay (t : ℝ) : ℂ := (t : ℂ) - (t : ℂ) * Complex.I

/-- The positive scale associated with the real part of the radial radicand. -/
@[expose] def quarticRayScale (t : ℝ) : ℝ := Real.sqrt (1 + 4 * t ^ 4)

@[simp] theorem quarticLowerRay_re (t : ℝ) : (quarticLowerRay t).re = t := by
  simp [quarticLowerRay, Complex.mul_re]

@[simp] theorem quarticLowerRay_im (t : ℝ) : (quarticLowerRay t).im = -t := by
  simp [quarticLowerRay, Complex.mul_im]

@[simp] theorem quarticLowerRay_zero : quarticLowerRay 0 = 0 := by
  simp [quarticLowerRay]

theorem continuous_quarticLowerRay : Continuous quarticLowerRay := by
  unfold quarticLowerRay
  fun_prop

theorem quarticRayScale_sq (t : ℝ) : quarticRayScale t ^ 2 = 1 + 4 * t ^ 4 := by
  apply Real.sq_sqrt
  positivity

theorem quarticRayScale_nonneg (t : ℝ) : 0 ≤ quarticRayScale t :=
  Real.sqrt_nonneg _

/-- The real part of the radius radicand grows quartically on this ray. -/
theorem quarticMeridianRadicand_lowerRay (t : ℝ) :
    1 - quarticLowerRay t ^ 2 - quarticLowerRay t ^ 4 =
      ((1 + 4 * t ^ 4 : ℝ) : ℂ) + ((2 * t ^ 2 : ℝ) : ℂ) * Complex.I := by
  have hz₂ : quarticLowerRay t ^ 2 = -(2 : ℂ) * (t : ℂ) ^ 2 * Complex.I := by
    unfold quarticLowerRay
    linear_combination (t : ℂ) ^ 2 * Complex.I_mul_I
  have hz₄ : quarticLowerRay t ^ 4 = -(4 : ℂ) * (t : ℂ) ^ 4 := by
    rw [show quarticLowerRay t ^ 4 = (quarticLowerRay t ^ 2) ^ 2 by ring, hz₂]
    linear_combination (4 : ℂ) * (t : ℂ) ^ 4 * Complex.I_mul_I
  rw [hz₂, hz₄]
  push_cast
  ring

theorem quarticLowerRay_mem_quarticMeridianDomain (t : ℝ) :
    quarticLowerRay t ∈ quarticMeridianDomain := by
  change 1 - quarticLowerRay t ^ 2 - quarticLowerRay t ^ 4 ∈ Complex.slitPlane
  apply Complex.mem_slitPlane_iff.mpr
  left
  rw [quarticMeridianRadicand_lowerRay]
  simp only [Complex.add_re, Complex.ofReal_re, Complex.mul_re, Complex.I_re,
    Complex.I_im, Complex.ofReal_im, mul_zero, zero_mul, sub_zero, add_zero]
  positivity

theorem quarticMeridianRadius_sq_lowerRay (t : ℝ) :
    quarticMeridianRadius (quarticLowerRay t) ^ 2 =
      ((1 + 4 * t ^ 4 : ℝ) : ℂ) + ((2 * t ^ 2 : ℝ) : ℂ) * Complex.I := by
  exact ((principalSqrt_sq_and_re_pos (quarticLowerRay_mem_quarticMeridianDomain t)).1).trans
    (quarticMeridianRadicand_lowerRay t)

theorem quarticMeridianRadius_re_pos_lowerRay (t : ℝ) :
    0 < (quarticMeridianRadius (quarticLowerRay t)).re :=
  (principalSqrt_sq_and_re_pos (quarticLowerRay_mem_quarticMeridianDomain t)).2

/-- The real radial advance exceeds the imaginary axial height by more
than \(3/5\) along the entire lower ray. -/
theorem quarticMeridianRadius_re_sub_abs_im_gt {t : ℝ} (ht : 0 ≤ t) :
    (3 / 5 : ℝ) <
      (quarticMeridianRadius (quarticLowerRay t)).re - |(quarticLowerRay t).im| := by
  let ρ := quarticMeridianRadius (quarticLowerRay t)
  have hre : ρ.re ^ 2 - ρ.im ^ 2 = 1 + 4 * t ^ 4 := by
    have hh := congrArg Complex.re (quarticMeridianRadius_sq_lowerRay t)
    simpa only [ρ, pow_two, Complex.mul_re, Complex.add_re, Complex.ofReal_re,
      Complex.I_re, Complex.ofReal_im, mul_zero, zero_mul, sub_zero, add_zero]
      using hh
  have hsq : (t + 3 / 5) ^ 2 < ρ.re ^ 2 := by
    nlinarith only [hre, sq_nonneg ρ.im,
      sq_nonneg (2 * t ^ 2 - 1 / 2), sq_nonneg (t - 3 / 5)]
  have hgap : t + 3 / 5 < ρ.re :=
    (sq_lt_sq₀ (by positivity) (quarticMeridianRadius_re_pos_lowerRay t).le).mp hsq
  rw [quarticLowerRay_im, abs_neg, abs_of_nonneg ht]
  linarith only [hgap]

/-- A useful sharp simple upper bound for the axial coordinate of the ray. -/
theorem norm_quarticLowerRay_le (t : ℝ) : ‖quarticLowerRay t‖ ≤ quarticRayScale t := by
  apply (sq_le_sq₀ (norm_nonneg _) (quarticRayScale_nonneg t)).mp
  rw [Complex.sq_norm, Complex.normSq_apply, quarticLowerRay_re, quarticLowerRay_im,
    quarticRayScale_sq]
  nlinarith only [sq_nonneg (2 * t ^ 2 - 1 / 2)]

theorem norm_quarticLowerRay_le_two_scale (t : ℝ) :
    ‖quarticLowerRay t‖ ≤ 2 * quarticRayScale t :=
  (norm_quarticLowerRay_le t).trans (by linarith only [quarticRayScale_nonneg t])

theorem norm_quarticMeridianRadius_lowerRay_le (t : ℝ) :
    ‖quarticMeridianRadius (quarticLowerRay t)‖ ≤ 2 * quarticRayScale t := by
  have hA : 0 ≤ 1 + 4 * t ^ 4 := by positivity
  have hB : 0 ≤ 2 * t ^ 2 := by positivity
  have hn : ‖quarticMeridianRadius (quarticLowerRay t)‖ ^ 2 ≤ 1 + 4 * t ^ 4 + 2 * t ^ 2 := by
    rw [← norm_pow, quarticMeridianRadius_sq_lowerRay]
    calc
      _ ≤ ‖((1 + 4 * t ^ 4 : ℝ) : ℂ)‖ + ‖((2 * t ^ 2 : ℝ) : ℂ) * Complex.I‖ :=
        norm_add_le _ _
      _ = _ := by
        rw [norm_mul, Complex.norm_I, mul_one, Complex.norm_real, Complex.norm_real,
          Real.norm_of_nonneg hA, Real.norm_of_nonneg hB]
  apply (sq_le_sq₀ (norm_nonneg _) (by positivity [quarticRayScale_nonneg t])).mp
  rw [mul_pow, quarticRayScale_sq]
  nlinarith only [hn, hA, sq_nonneg (2 * t ^ 2 - 1 / 2)]

theorem isOpen_quarticMeridianDomain : IsOpen quarticMeridianDomain := by
  exact Complex.isOpen_slitPlane.preimage (by fun_prop : Continuous fun z : ℂ => 1 - z ^ 2 - z ^ 4)

theorem analyticOnNhd_quarticMeridianRadius :
    AnalyticOnNhd ℂ quarticMeridianRadius quarticMeridianDomain := by
  intro z hz
  have hp : AnalyticAt ℂ (fun z : ℂ => 1 - z ^ 2 - z ^ 4) z := by fun_prop
  exact hp.cpow analyticAt_const hz

theorem analyticOnNhd_quarticMeridianChart (i : Fin 3) :
    AnalyticOnNhd ℂ (quarticMeridianChart i) quarticMeridianDomain := by
  intro z hz
  fin_cases i
  · exact analyticOnNhd_quarticMeridianRadius z hz
  · exact analyticAt_const
  · exact analyticAt_id

/-- On the real meridian the complex branch agrees with the positive real
square root whenever the radius is positive. -/
theorem quarticMeridianRadius_ofReal {x : ℝ} (hx : 0 < 1 - x ^ 2 - x ^ 4) :
    quarticMeridianRadius (x : ℂ) = (Real.sqrt (1 - x ^ 2 - x ^ 4) : ℂ) := by
  let r := Real.sqrt (1 - x ^ 2 - x ^ 4)
  have hr : 0 < r := Real.sqrt_pos.mpr hx
  have hsq : (r : ℂ) ^ 2 = 1 - (x : ℂ) ^ 2 - (x : ℂ) ^ 4 := by
    rw [← Complex.ofReal_pow, Real.sq_sqrt hx.le]
    push_cast
    rfl
  rw [quarticMeridianRadius, ← hsq, one_div]
  exact Complex.sq_cpow_two_inv (by simpa only [Complex.ofReal_re] using hr)

/-- The bilinear radial level is positive real along the complex ray. -/
theorem quarticLowerRay_radial_level (t : ℝ) :
    quarticMeridianRadius (quarticLowerRay t) ^ 2 + (quarticLowerRay t) ^ 2 =
      (quarticRayScale t : ℂ) ^ 2 := by
  have hz : quarticLowerRay t ^ 2 = -(2 : ℂ) * (t : ℂ) ^ 2 * Complex.I := by
    unfold quarticLowerRay
    linear_combination (t : ℂ) ^ 2 * Complex.I_mul_I
  rw [quarticMeridianRadius_sq_lowerRay, hz]
  conv_rhs => rw [← Complex.ofReal_pow, quarticRayScale_sq]
  push_cast
  ring

/-- The three support conditions rule out the branch cut for every point
of the lower ray. The starting point is handled on the real meridian. -/
theorem quarticLowerRay_squaredDistance_mem_slitPlane {t a b c : ℝ}
    (ht : 0 ≤ t) (ha : a < 1)
    (hsource : a ≤ 3 / 5 ∨ b ≤ 0 ∨ a + 2 * b ≤ 1) :
    (quarticMeridianRadius (quarticLowerRay t) - (a : ℂ)) ^ 2 + (c : ℂ) ^ 2 +
      (quarticLowerRay t - (b : ℂ)) ^ 2 ∈ Complex.slitPlane := by
  rcases ht.eq_or_lt with hzero | hpos
  · subst t
    have hzero : quarticMeridianRadius 0 = 1 := by simp [quarticMeridianRadius]
    rw [quarticLowerRay_zero, hzero, Complex.mem_slitPlane_iff]
    left
    norm_cast
    have hreal : 0 < (1 - a) ^ 2 + c ^ 2 + (-b) ^ 2 := by
      nlinarith only [sq_pos_of_pos (sub_pos.mpr ha), sq_nonneg c, sq_nonneg (-b)]
    simpa only [zero_sub] using hreal
  · let ρ := quarticMeridianRadius (quarticLowerRay t)
    have hρ : (ρ.re : ℂ) + (ρ.im : ℂ) * Complex.I = ρ := Complex.re_add_im ρ
    have hz : ((t : ℂ) + ((-t : ℝ) : ℂ) * Complex.I) = quarticLowerRay t := by
      push_cast
      unfold quarticLowerRay
      ring
    suffices meridianSquaredDistance ρ.re ρ.im t (-t) a b c ∈ Complex.slitPlane by
      simpa only [meridianSquaredDistance, hρ, hz] using this
    rcases hsource with htrans | htilt
    · exact meridianSquaredDistance_mem_slitPlane_of_transverse_lt
        (lt_of_le_of_lt htrans (by
          simpa only [quarticLowerRay_im] using quarticMeridianRadius_re_sub_abs_im_gt ht))
    · have hre : ρ.re ^ 2 - ρ.im ^ 2 = 1 + 4 * t ^ 4 := by
        simpa only [ρ, pow_two, Complex.mul_re, Complex.add_re, Complex.ofReal_re,
          Complex.I_re, Complex.ofReal_im, mul_zero, zero_mul, sub_zero, add_zero]
          using congrArg Complex.re (quarticMeridianRadius_sq_lowerRay t)
      have him : ρ.re * ρ.im = t ^ 2 := by
        have h := congrArg Complex.im (quarticMeridianRadius_sq_lowerRay t)
        simp only [pow_two, Complex.mul_im, Complex.add_im, Complex.ofReal_im,
          Complex.ofReal_re, Complex.I_re, Complex.I_im, mul_zero, add_zero, zero_add,
          mul_one] at h
        change ρ.re * ρ.im + ρ.im * ρ.re = 2 * (t * t) at h
        nlinarith only [h]
      have hu0 : 0 ≤ ρ.re := (quarticMeridianRadius_re_pos_lowerRay t).le
      have hux : 2 * t ≤ ρ.re := (sq_le_sq₀ (by positivity) hu0).mp (by
        nlinarith only [hre, sq_nonneg ρ.im, sq_nonneg (2 * t ^ 2 - 1)])
      have hu : 1 < ρ.re := (sq_lt_sq₀ (by norm_num) hu0).mp (by
        nlinarith only [hre, sq_nonneg ρ.im, pow_pos hpos 4])
      exact meridianSquaredDistance_mem_slitPlane_of_quartic_tilted_neg_im hpos hux hu him htilt

end InverseScattering
