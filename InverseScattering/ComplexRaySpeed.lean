module

public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics
public import Mathlib.Topology.Algebra.Order.Field
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Imaginary speeds of complex distances along a meridian -/

public section

open Filter Topology

set_option autoImplicit false

namespace InverseScattering

/-- A complex distance with squared leading coefficient 1 + α² grows strictly
more slowly in imaginary part than the axial coordinate whenever Im α ≠ 0.
This treats the double root β = 0 and does not select a branch. -/
theorem abs_im_root_one_add_sq_lt {α β : ℂ} (h : β ^ 2 = 1 + α ^ 2)
    (hne : α.im ≠ 0) : |β.im| < |α.im| := by
  have hr := congrArg Complex.re h
  have hi := congrArg Complex.im h
  simp only [pow_two, Complex.mul_re, Complex.mul_im, Complex.add_re, Complex.add_im,
    Complex.one_re, Complex.one_im, zero_add] at hr hi
  have him : β.re * β.im = α.re * α.im := by nlinarith
  have hid : (α.im ^ 2 - β.im ^ 2) * (β.re ^ 2 + α.im ^ 2) = α.im ^ 2 := by
    calc
      _ = α.im ^ 2 * (β.re ^ 2 - β.im ^ 2 + α.im ^ 2) - (β.re * β.im)^2 := by ring
      _ = α.im ^ 2 := by rw [him]; nlinarith [congrArg (fun x : ℝ => x * α.im ^ 2) hr]
  have hp : 0 < (α.im ^ 2 - β.im ^ 2) * (β.re ^ 2 + α.im ^ 2) := by
    rw [hid]
    exact sq_pos_of_ne_zero hne
  have hs := pos_of_mul_pos_left hp (by positivity)
  nlinarith [sq_abs β.im, sq_abs α.im, abs_nonneg β.im, abs_nonneg α.im]

private theorem im_sq_from_square (z : ℂ) : z.im ^ 2 = (‖z ^ 2‖ - (z ^ 2).re) / 2 := by
  rw [norm_pow, Complex.sq_norm, Complex.normSq_apply]
  simp only [pow_two, Complex.mul_re]
  ring

/-- Convergence of the squares alone controls the imaginary speed. The roots
may switch signs arbitrarily along the filter. -/
theorem tendsto_sq_im_of_tendsto_sq {ι : Type*} {l : Filter ι}
    {q : ι → ℂ} {β : ℂ} (h : Tendsto (fun j => q j ^ 2) l (𝓝 (β ^ 2))) :
    Tendsto (fun j => (q j).im ^ 2) l (𝓝 (β.im ^ 2)) := by
  simp only [im_sq_from_square]
  exact (h.norm.sub (Complex.continuous_re.continuousAt.tendsto.comp h)).div_const _

/-- A strict limiting deficit persists on a whole tail, even when the complex
distances choose different square-root signs. Here q and z are scaled by
the same positive transverse radius. -/
theorem eventually_imaginary_speed_gap {ι : Type*} {l : Filter ι}
    {q z : ι → ℂ} {α β : ℂ} (hβ : β ^ 2 = 1 + α ^ 2) (hne : α.im ≠ 0)
    (hq : Tendsto (fun j => q j ^ 2) l (𝓝 (1 + α ^ 2))) (hz : Tendsto z l (𝓝 α)) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ᶠ j in l, |(q j).im| + δ < |(z j).im| := by
  have hAbs : Tendsto (fun j => |(q j).im|) l (𝓝 |β.im|) := by
    rw [← hβ] at hq
    simpa only [Real.sqrt_sq_eq_abs] using (tendsto_sq_im_of_tendsto_sq hq).sqrt
  have hzAbs : Tendsto (fun j => |(z j).im|) l (𝓝 |α.im|) :=
    (Complex.continuous_im.continuousAt.tendsto.comp hz).abs
  have hGap := abs_im_root_one_add_sq_lt hβ hne
  refine ⟨(|α.im| - |β.im|) / 2, by linarith, ?_⟩
  exact (hAbs.add tendsto_const_nhds).eventually_lt hzAbs (by linarith)

/-- A polynomially bounded multipole coefficient times a wave with a strict
imaginary-speed deficit disappears after normalization by the incident
growth. The complex distance can be replaced by its negative for the
incoming exponential. -/
theorem tendsto_normalized_multipole_norm_of_gap {ι : Type*} {l : Filter ι}
    {t τ : ι → ℝ} {q A : ι → ℂ} {C s k δ : ℝ} (ht : Tendsto t l atTop)
    (hk : 0 < k) (hδ : 0 < δ)
    (hA : ∀ᶠ j in l, ‖A j‖ ≤ C * (t j) ^ s)
    (hGap : ∀ᶠ j in l, |(q j).im| + δ * t j ≤ τ j) :
    Tendsto (fun j => Real.exp (-k * τ j) *
      ‖A j * Complex.exp (((k : ℂ) * q j) * Complex.I)‖) l (𝓝 0) := by
  have hUpper : Tendsto (fun j => C * ((t j) ^ s * Real.exp (-(k * δ) * t j))) l (𝓝 0) := by
    simpa using (tendsto_const_nhds (x := C)).mul
      ((tendsto_rpow_mul_exp_neg_mul_atTop_nhds_zero s (k * δ) (mul_pos hk hδ)).comp ht)
  apply squeeze_zero' (Eventually.of_forall fun j => by positivity) _ hUpper
  filter_upwards [hA, hGap] with j hAj hGj
  rw [norm_mul, Complex.norm_exp_mul_I, Complex.mul_im, Complex.ofReal_re,
    Complex.ofReal_im, zero_mul, add_zero]
  have hExp : -k * τ j + -(k * (q j).im) ≤ -(k * δ) * t j := by
    nlinarith [mul_nonneg hk.le
      (show 0 ≤ τ j - δ * t j + (q j).im by linarith [neg_abs_le (q j).im])]
  calc
    _ = ‖A j‖ * Real.exp (-k * τ j + -(k * (q j).im)) := by rw [Real.exp_add]; ring
    _ ≤ ‖A j‖ * Real.exp (-(k * δ) * t j) :=
      mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr hExp) (norm_nonneg _)
    _ ≤ _ := by rw [← mul_assoc]; exact mul_le_mul_of_nonneg_right hAj (Real.exp_pos _).le

end InverseScattering
