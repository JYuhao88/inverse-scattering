module

public import Mathlib.Analysis.Calculus.Deriv.Basic
public import Mathlib.Analysis.Complex.Exponential
public import Mathlib.Analysis.SpecialFunctions.Pow.Real
public import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.Complex.RealDeriv
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Equatorial odd single-layer bounds

The axial derivative contributes a height factor. We check its exact modulus and
its integrated estimate using a reciprocal-square azimuthal average. -/

public section

open MeasureTheory

set_option autoImplicit false

namespace InverseScattering

/-- Exact modulus of the axial derivative at an equatorial observation point,
normalized by the positive wavenumber. The (1/(4\pi)) is omitted. -/
theorem norm_equatorial_odd_kernel {k R z : ℝ} (hR : 0 < R) :
    ‖(z / R ^ 2 : ℝ) * Complex.exp ((k * R : ℝ) * Complex.I) *
      (Complex.I - (1 / (k * R) : ℝ))‖ =
      |z| * ((R ^ 2)⁻¹ * Real.sqrt (1 + ((k * R) ^ 2)⁻¹)) := by
  have hnorm : ‖Complex.I - (1 / (k * R) : ℝ)‖ = Real.sqrt (1 + ((k * R) ^ 2)⁻¹) := by
    rw [Complex.norm_def, Complex.normSq_apply]
    simp only [Complex.sub_re, Complex.I_re, Complex.ofReal_re, zero_sub,
      Complex.sub_im, Complex.I_im, Complex.ofReal_im, sub_zero]
    congr 1
    simp only [neg_mul_neg, one_mul, one_div]
    rw [← pow_two, inv_pow, add_comm]
  rw [norm_mul, norm_mul, Complex.norm_exp_mul_I, Complex.ofReal_im, neg_zero,
    Real.exp_zero, mul_one, hnorm, Complex.norm_real, Real.norm_eq_abs, abs_div, abs_pow, abs_of_pos hR]
  rw [div_eq_mul_inv, mul_assoc]

/-- Differentiate the vertical restriction of the outgoing Green kernel
in the real observation height. `A` is the squared horizontal distance. -/
theorem hasDerivAt_equatorial_odd_kernel {k A z : ℝ} (hk : 0 < k)
    (hA : 0 < A + z ^ 2) :
    let R := Real.sqrt (A + z ^ 2)
    HasDerivAt (fun t : ℝ =>
      Complex.exp ((k * Real.sqrt (A + (t - z) ^ 2) : ℝ) * Complex.I) /
        ((Real.sqrt (A + (t - z) ^ 2) : ℝ) : ℂ))
      (-(k : ℂ) * (z / R ^ 2 : ℝ) * Complex.exp ((k * R : ℝ) * Complex.I) *
        (Complex.I - (1 / (k * R) : ℝ))) 0 := by
  let R := Real.sqrt (A + z ^ 2)
  let Rv := fun t : ℝ => Real.sqrt (A + (t - z) ^ 2)
  have hRpos : 0 < R := Real.sqrt_pos_of_pos hA
  have hR0 : Rv 0 = R := by simp [Rv, R]
  have hsq : HasDerivAt (fun t : ℝ => A + (t - z) ^ 2) (-2 * z) 0 := by
    convert (((hasDerivAt_id' (0 : ℝ)).sub_const z).pow 2).const_add A using 1
    norm_num
  have hRv : HasDerivAt Rv (-z / R) 0 := by
    convert hsq.sqrt (by simpa using hA.ne') using 1
    rw [show Real.sqrt (A + (0 - z) ^ 2) = Rv 0 by rfl, hR0]
    field_simp
  have hRc := hRv.ofReal_comp
  have hphase := (hRc.const_mul (k : ℂ)).mul_const Complex.I
  have hden : (Rv 0 : ℂ) ≠ 0 := by simpa [hR0] using hRpos.ne'
  have hkernel := hphase.cexp.div hRc hden
  change HasDerivAt (fun t : ℝ =>
    Complex.exp ((k * Rv t : ℝ) * Complex.I) / (Rv t : ℂ)) _ 0
  simp only [Complex.ofReal_mul]
  convert hkernel using 1
  change (-(k : ℂ) * (z / R ^ 2 : ℝ) * Complex.exp ((k : ℂ) * (R : ℂ) * Complex.I) *
    (Complex.I - (1 / (k * R) : ℝ))) = _
  have hkC : (k : ℂ) ≠ 0 := by exact_mod_cast hk.ne'
  have hRC : (R : ℂ) ≠ 0 := by exact_mod_cast hRpos.ne'
  simp only [hR0, Complex.ofReal_div, Complex.ofReal_neg, Complex.ofReal_pow, Complex.ofReal_mul,
    Complex.ofReal_one]
  field_simp
  ring

private theorem sqrt_normalized_odd_kernel_le {k d R : ℝ}
    (hk : 0 < k) (hd : 0 < d) (hR : d ≤ R) :
    Real.sqrt (1 + ((k * R) ^ 2)⁻¹) ≤ Real.sqrt (1 + ((k * d) ^ 2)⁻¹) := by
  have hinv := inv_anti₀ (mul_pos hk hd) (mul_le_mul_of_nonneg_left hR hk.le)
  rw [← inv_pow, ← inv_pow]
  exact Real.sqrt_le_sqrt (add_le_add_right (pow_le_pow_left₀ (inv_nonneg.mpr (mul_nonneg hk.le (hd.le.trans hR))) hinv 2) 1)

/-- Extract the distance-dependent factor from the azimuthal integral. The
input `hmean` is the reciprocal-square average on the source orbit. -/
theorem norm_integral_equatorial_odd_kernel_le
    {A : Type*} [MeasurableSpace A] (μ : Measure A) {R : A → ℝ}
    {k z d s : ℝ} (hk : 0 < k) (hd : 0 < d)
    (hR : ∀ᵐ a ∂μ, d ≤ R a) (hRi : Integrable (fun a => ((R a) ^ 2)⁻¹) μ)
    (hmean : (∫ a, ((R a) ^ 2)⁻¹ ∂μ) = (d * s)⁻¹) :
    ‖∫ a, (z / (R a) ^ 2 : ℝ) * Complex.exp ((k * R a : ℝ) * Complex.I) *
      (Complex.I - (1 / (k * R a) : ℝ)) ∂μ‖ ≤
      (|z| * Real.sqrt (1 + ((k * d) ^ 2)⁻¹)) * (d * s)⁻¹ := by
  rw [← hmean, ← integral_const_mul]
  apply norm_integral_le_of_norm_le (hRi.const_mul _)
  filter_upwards [hR] with a ha
  rw [norm_equatorial_odd_kernel (hd.trans_le ha)]
  calc
    _ ≤ |z| * (((R a) ^ 2)⁻¹ * Real.sqrt (1 + ((k * d) ^ 2)⁻¹)) :=
      mul_le_mul_of_nonneg_left
        (mul_le_mul_of_nonneg_left (sqrt_normalized_odd_kernel_le hk hd ha) (by positivity))
        (abs_nonneg _)
    _ = _ := by ring

/-- The odd height factor controls both singular powers after the angular
average. Writing the odd density as `z * q` permits a bound independent of the
minimum distance to the source orbit. -/
theorem equatorial_odd_orbit_bound_of_divided_density {k d s z : ℝ} {q : ℂ}
    (hk : 0 < k) (hd : 0 < d) (hs : 0 < s) (hz : |z| ≤ d) :
    (|z| * ‖(z : ℂ) * q‖ * Real.sqrt (1 + ((k * d) ^ 2)⁻¹)) * (d * s)⁻¹ ≤
      (‖(z : ℂ) * q‖ + ‖q‖ / k) / s := by
  have hsqrt : Real.sqrt (1 + ((k * d) ^ 2)⁻¹) ≤ 1 + (k * d)⁻¹ := by
    have hkd : 0 ≤ (k * d)⁻¹ := by positivity
    apply Real.sqrt_le_iff.mpr
    exact ⟨by positivity, by rw [← inv_pow]; nlinarith⟩
  have hz' : |z| * ‖(z : ℂ) * q‖ ≤ d * ‖(z : ℂ) * q‖ :=
    mul_le_mul_of_nonneg_right hz (norm_nonneg _)
  have hquad : |z| * ‖(z : ℂ) * q‖ ≤ d ^ 2 * ‖q‖ := by
    rw [norm_mul, Complex.norm_real, Real.norm_eq_abs, ← mul_assoc, ← pow_two]
    exact mul_le_mul_of_nonneg_right (pow_le_pow_left₀ (abs_nonneg _) hz 2) (norm_nonneg _)
  calc
    _ ≤ (|z| * ‖(z : ℂ) * q‖ * (1 + (k * d)⁻¹)) * (d * s)⁻¹ :=
      mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hsqrt (by positivity)) (by positivity)
    _ = (|z| * ‖(z : ℂ) * q‖ + (|z| * ‖(z : ℂ) * q‖) * (k * d)⁻¹) * (d * s)⁻¹ := by ring
    _ ≤ (d * ‖(z : ℂ) * q‖ + (d ^ 2 * ‖q‖) * (k * d)⁻¹) * (d * s)⁻¹ :=
      mul_le_mul_of_nonneg_right
        (add_le_add hz' (mul_le_mul_of_nonneg_right hquad (by positivity))) (by positivity)
    _ = _ := by field_simp

end InverseScattering
