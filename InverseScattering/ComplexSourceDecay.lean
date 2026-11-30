module

public import InverseScattering.ComplexRaySpeed
public import InverseScattering.SphericalDecay
public import Mathlib.Analysis.Complex.Trigonometric
public import Mathlib.Topology.Algebra.Order.Field
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Real-infinity decay of the complex-center Helmholtz kernel -/

public noncomputable section

open Filter Topology
open scoped InnerProductSpace

set_option autoImplicit false

namespace InverseScattering

/-- Bilinear squared distance from a real point to the complex center `a + i b`. -/
@[expose] def complexSourceSquaredDistance (a b x : Space3) : ℂ :=
  ⟨‖x - a‖ ^ 2 - ‖b‖ ^ 2, -2 * ⟪x - a, b⟫_ℝ⟩

theorem abs_im_complexSource_root_le {a b x : Space3} {r : ℂ}
    (hr : r ^ 2 = complexSourceSquaredDistance a b x) :
    |r.im| ≤ ‖b‖ := by
  have hre := congrArg Complex.re hr
  have him := congrArg Complex.im hr
  simp only [complexSourceSquaredDistance, pow_two, Complex.mul_re, Complex.mul_im] at hre him
  have hnormSq : ‖r‖ ^ 2 = r.re ^ 2 + r.im ^ 2 := by
    rw [Complex.sq_norm, Complex.normSq_apply]
    simp only [pow_two]
  have hinner : ⟪x - a, b⟫_ℝ ^ 2 ≤ ‖x - a‖ ^ 2 * ‖b‖ ^ 2 := by
    simpa only [pow_two, real_inner_self_eq_norm_sq] using real_inner_mul_inner_self_le (x - a) b
  have hcross : r.re * r.im = -⟪x - a, b⟫_ℝ := by nlinarith only [him]
  have hprod : r.re ^ 2 * r.im ^ 2 ≤ ‖x - a‖ ^ 2 * ‖b‖ ^ 2 := by
    simpa only [← mul_pow, hcross, neg_sq] using hinner
  have hbound : ‖r‖ ^ 2 ≤ ‖x - a‖ ^ 2 + ‖b‖ ^ 2 := by
    have hsq : (‖r‖ ^ 2) ^ 2 ≤ (‖x - a‖ ^ 2 + ‖b‖ ^ 2) ^ 2 := by
      rw [hnormSq]
      have hdiff : r.re ^ 2 - r.im ^ 2 = ‖x - a‖ ^ 2 - ‖b‖ ^ 2 := by
        simpa only [pow_two] using hre
      nlinarith only [hprod, congrArg (fun y : ℝ => y ^ 2) hdiff]
    exact (sq_le_sq₀ (sq_nonneg _) (add_nonneg (sq_nonneg _) (sq_nonneg _))).1 hsq
  apply (sq_le_sq₀ (abs_nonneg _) (norm_nonneg _)).1
  rw [sq_abs]
  nlinarith only [hre, hnormSq, hbound]

theorem norm_le_norm_complexSource_root_add {a b x : Space3} {r : ℂ}
    (hr : r ^ 2 = complexSourceSquaredDistance a b x) :
    ‖x‖ ≤ ‖r‖ + ‖a‖ + ‖b‖ := by
  have hre := congrArg Complex.re hr
  simp only [complexSourceSquaredDistance, pow_two, Complex.mul_re] at hre
  have hshift : ‖x - a‖ ≤ ‖r‖ + ‖b‖ := by
    apply (sq_le_sq₀ (norm_nonneg _) (add_nonneg (norm_nonneg _) (norm_nonneg _))).1
    nlinarith only [hre, Complex.sq_norm r, Complex.normSq_apply r, sq_nonneg r.im,
      mul_nonneg (norm_nonneg r) (norm_nonneg b)]
  have htri : ‖x‖ ≤ ‖x - a‖ + ‖a‖ := by
    simpa only [sub_add_cancel] using norm_add_le (x - a) a
  linarith only [hshift, htri]

/-- The same bound holds for both exponential signs, since the frequency is real. -/
theorem norm_complexSource_kernel_le {a b x : Space3} {r : ℂ}
    (hr : r ^ 2 = complexSourceSquaredDistance a b x) (k : ℝ) :
    ‖Complex.exp (((k : ℂ) * r) * Complex.I) / r‖ ≤ Real.exp (|k| * ‖b‖) / ‖r‖ := by
  rw [norm_div, Complex.norm_exp_mul_I]
  simp only [Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im, zero_mul, add_zero]
  apply div_le_div_of_nonneg_right _ (norm_nonneg _)
  apply Real.exp_le_exp.mpr
  calc
    -(k * r.im) ≤ |k * r.im| := neg_le_abs _
    _ = |k| * |r.im| := abs_mul _ _
    _ ≤ |k| * ‖b‖ := mul_le_mul_of_nonneg_left (abs_im_complexSource_root_le hr) (abs_nonneg _)

/-- Uniform real-infinity decay along any family of escaping points, even if
the choice of square-root sign varies along the filter. -/
theorem tendsto_complexSource_kernel_zero {ι : Type*} {l : Filter ι} {a b : Space3}
    {x : ι → Space3} {r : ι → ℂ} (k : ℝ) (hx : Tendsto (fun i => ‖x i‖) l atTop)
    (hr : ∀ᶠ i in l, r i ^ 2 = complexSourceSquaredDistance a b (x i)) :
    Tendsto (fun i => Complex.exp (((k : ℂ) * r i) * Complex.I) / r i) l (𝓝 0) := by
  have hnorm : Tendsto (fun i => ‖r i‖) l atTop := by
    refine tendsto_atTop.2 fun R => ?_
    filter_upwards [hr, (tendsto_atTop.1 hx (R + ‖a‖ + ‖b‖))] with i hi hRi
    linarith only [norm_le_norm_complexSource_root_add hi, hRi]
  have hbound : Tendsto (fun i => Real.exp (|k| * ‖b‖) / ‖r i‖) l (𝓝 0) := by
    simpa only [div_eq_mul_inv, mul_zero, Function.comp_apply] using
      (tendsto_const_nhds (x := Real.exp (|k| * ‖b‖))).mul
        ((tendsto_inv_atTop_zero (𝕜 := ℝ)).comp hnorm)
  exact squeeze_zero_norm' (hr.mono fun _ hi => norm_complexSource_kernel_le hi k) hbound

/-- The rescaled squared distance to an axial complex source has the same
limit for every eventually bounded, possibly varying source location. -/
theorem tendsto_axial_complexSource_root_sq {ι : Type*} {l : Filter ι}
    {t : ι → ℝ} {z a r : ι → ℂ} {α : ℂ} {C : ℝ}
    (ht : Tendsto t l atTop) (hz : Tendsto (fun i => z i / (t i : ℂ)) l (𝓝 α))
    (ha : ∀ᶠ i in l, ‖a i‖ ≤ C)
    (hr : ∀ᶠ i in l, r i ^ 2 =
      (z i + Complex.I * (t i : ℂ) - a i) * (z i - Complex.I * (t i : ℂ) - a i)) :
    Tendsto (fun i => (r i / (t i : ℂ)) ^ 2) l (𝓝 (1 + α ^ 2)) := by
  have hpos : ∀ᶠ i in l, 0 < t i := (tendsto_atTop.1 ht 1).mono fun _ hi =>
    zero_lt_one.trans_le hi
  have hbound : Tendsto (fun i => C / t i) l (𝓝 0) := by
    simpa only [div_eq_mul_inv, mul_zero, Function.comp_apply] using
      (tendsto_const_nhds (x := C)).mul ((tendsto_inv_atTop_zero (𝕜 := ℝ)).comp ht)
  have ha' : Tendsto (fun i => a i / (t i : ℂ)) l (𝓝 0) := by
    apply squeeze_zero_norm' _ hbound
    filter_upwards [ha, hpos] with i hi hti
    rw [norm_div, Complex.norm_real, Real.norm_eq_abs, abs_of_pos hti]
    exact div_le_div_of_nonneg_right hi hti.le
  have hlim : Tendsto (fun i => 1 + (z i / (t i : ℂ) - a i / (t i : ℂ)) ^ 2) l
      (𝓝 (1 + α ^ 2)) := by
    simpa only [sub_zero] using (tendsto_const_nhds (x := 1)).add ((hz.sub ha').pow 2)
  apply hlim.congr'
  filter_upwards [hr, hpos] with i hi hti
  have hprod : (z i + Complex.I * (t i : ℂ) - a i) *
      (z i - Complex.I * (t i : ℂ) - a i) = (z i - a i) ^ 2 + (t i : ℂ) ^ 2 := by
    calc
      _ = (z i - a i) ^ 2 - (Complex.I * (t i : ℂ)) ^ 2 := by ring
      _ = _ := by rw [mul_pow, Complex.I_sq]; ring
  rw [div_pow, hi, hprod]
  have hn : (t i : ℂ) ≠ 0 := by exact_mod_cast hti.ne'
  field_simp
  ring

/-- A uniform strict imaginary-speed deficit for every source location on a
bounded axial complex carrier, including at the double-root limit. -/
theorem eventually_axial_complexSource_speed_gap {ι : Type*} {l : Filter ι}
    {t : ι → ℝ} {z a r : ι → ℂ} {α : ℂ} {C : ℝ}
    (ht : Tendsto t l atTop) (hz : Tendsto (fun i => z i / (t i : ℂ)) l (𝓝 α))
    (ha : ∀ᶠ i in l, ‖a i‖ ≤ C)
    (hr : ∀ᶠ i in l, r i ^ 2 =
      (z i + Complex.I * (t i : ℂ) - a i) * (z i - Complex.I * (t i : ℂ) - a i))
    (hα : α.im ≠ 0) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ᶠ i in l, |(r i).im| + δ * t i < |(z i).im| := by
  have hβ := Complex.cpow_ofNat_inv_pow (1 + α ^ 2) 2
  obtain ⟨δ, hδ, h⟩ := eventually_imaginary_speed_gap hβ hα
    (tendsto_axial_complexSource_root_sq ht hz ha hr) hz
  refine ⟨δ, hδ, ?_⟩
  filter_upwards [h, tendsto_atTop.1 ht 1] with i hi hti
  have hp : 0 < t i := zero_lt_one.trans_le hti
  simp only [Complex.div_ofReal_im, abs_div, abs_of_pos hp] at hi
  have hm := mul_lt_mul_of_pos_right hi hp
  rwa [add_mul, div_mul_cancel₀ _ hp.ne', div_mul_cancel₀ _ hp.ne'] at hm

/-- If both characteristic factors escape, every square root of their
product also escapes. No relation between the rates is required. -/
theorem tendsto_norm_root_atTop_of_factors {ι : Type*} {l : Filter ι}
    {s₁ s₂ r : ι → ℂ}
    (h₁ : Tendsto (fun i => ‖s₁ i‖) l atTop) (h₂ : Tendsto (fun i => ‖s₂ i‖) l atTop)
    (hr : ∀ᶠ i in l, r i ^ 2 = s₁ i * s₂ i) :
    Tendsto (fun i => ‖r i‖) l atTop := by
  refine tendsto_atTop.2 fun R => ?_
  filter_upwards [hr, tendsto_atTop.1 h₁ (|R| ^ 2), tendsto_atTop.1 h₂ 1] with i hi hi₁ hi₂
  have hsq : |R| ^ 2 ≤ ‖r i‖ ^ 2 := calc
    _ ≤ ‖s₁ i‖ * 1 := by simpa only [mul_one] using hi₁
    _ ≤ ‖s₁ i‖ * ‖s₂ i‖ := mul_le_mul_of_nonneg_left hi₂ (norm_nonneg _)
    _ = ‖r i‖ ^ 2 := by rw [← norm_mul, ← hi, norm_pow]
  exact (le_abs_self R).trans ((sq_le_sq₀ (abs_nonneg _) (norm_nonneg _)).1 hsq)

/-- Escape of the two unshifted characteristics gives uniform denominator
escape for bounded, possibly varying axial source locations. -/
theorem tendsto_norm_axial_complexSource_root_atTop {ι : Type*} {l : Filter ι}
    {t : ι → ℝ} {z a r : ι → ℂ} {C : ℝ}
    (hPlus : Tendsto (fun i => ‖z i + Complex.I * (t i : ℂ)‖) l atTop)
    (hMinus : Tendsto (fun i => ‖z i - Complex.I * (t i : ℂ)‖) l atTop)
    (ha : ∀ᶠ i in l, ‖a i‖ ≤ C)
    (hr : ∀ᶠ i in l, r i ^ 2 =
      (z i + Complex.I * (t i : ℂ) - a i) * (z i - Complex.I * (t i : ℂ) - a i)) :
    Tendsto (fun i => ‖r i‖) l atTop := by
  have hshift {s : ι → ℂ} (hs : Tendsto (fun i => ‖s i‖) l atTop) :
      Tendsto (fun i => ‖s i - a i‖) l atTop := by
    refine tendsto_atTop.2 fun R => ?_
    filter_upwards [ha, tendsto_atTop.1 hs (R + C)] with i hi hRi
    have htri : ‖s i‖ ≤ ‖s i - a i‖ + ‖a i‖ := by
      simpa only [sub_add_cancel] using norm_add_le (s i - a i) (a i)
    linarith only [hi, hRi, htri]
  exact tendsto_norm_root_atTop_of_factors (hshift hPlus) (hshift hMinus) hr

/-- A real transverse coordinate cannot increase the imaginary part of an
axial complex distance. Both square-root signs satisfy the same bound. -/
theorem abs_im_axial_complexSource_root_le {t : ℝ} {z a r : ℂ}
    (hr : r ^ 2 = (t : ℂ) ^ 2 + (z - a) ^ 2) :
    |r.im| ≤ |(z - a).im| := by
  have hnorm : ‖r‖ ^ 2 ≤ t ^ 2 + ‖z - a‖ ^ 2 := calc
    ‖r‖ ^ 2 = ‖r ^ 2‖ := (norm_pow r 2).symm
    _ = ‖(t : ℂ) ^ 2 + (z - a) ^ 2‖ := by rw [hr]
    _ ≤ ‖(t : ℂ) ^ 2‖ + ‖(z - a) ^ 2‖ := norm_add_le _ _
    _ = t ^ 2 + ‖z - a‖ ^ 2 := by
      simp only [norm_pow, Complex.norm_real, Real.norm_eq_abs, sq_abs]
  have hre := congrArg Complex.re hr
  simp only [Complex.add_re, pow_two, Complex.mul_re, Complex.ofReal_re,
    Complex.ofReal_im, zero_mul, sub_zero] at hre
  have hnorm_sq (w : ℂ) : ‖w‖ ^ 2 = w.re ^ 2 + w.im ^ 2 := by
    rw [Complex.sq_norm, Complex.normSq_apply]
    simp only [pow_two]
  rw [hnorm_sq r, hnorm_sq (z - a)] at hnorm
  apply (sq_le_sq₀ (abs_nonneg _) (abs_nonneg _)).1
  simp only [sq_abs]
  nlinarith only [hre, hnorm]

/-- After normalization by the axial incident growth, the complex-source
kernel is bounded by a constant depending on the axial source displacement
and the reciprocal distance. Either wave sign is represented by `k`. -/
theorem norm_normalized_axial_complexSource_kernel_le {t : ℝ} {z a r : ℂ}
    (hr : r ^ 2 = (t : ℂ) ^ 2 + (z - a) ^ 2) (k : ℝ) :
    Real.exp (-|k| * |z.im|) * ‖Complex.exp (((k : ℂ) * r) * Complex.I) / r‖ ≤
      Real.exp (|k| * |a.im|) / ‖r‖ := by
  have him : |r.im| ≤ |z.im| + |a.im| := calc
    _ ≤ |(z - a).im| := abs_im_axial_complexSource_root_le hr
    _ = |z.im - a.im| := by rw [Complex.sub_im]
    _ ≤ _ := abs_sub _ _
  have hExp : -|k| * |z.im| + -(k * r.im) ≤ |k| * |a.im| := by
    have hphase : -(k * r.im) ≤ |k| * |r.im| := by
      simpa only [abs_mul] using neg_le_abs (k * r.im)
    linarith only [hphase, mul_le_mul_of_nonneg_left him (abs_nonneg k)]
  rw [norm_div, Complex.norm_exp_mul_I]
  simp only [Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im, zero_mul, add_zero]
  rw [← mul_div_assoc, ← Real.exp_add]
  exact div_le_div_of_nonneg_right (Real.exp_le_exp.mpr hExp) (norm_nonneg _)

end InverseScattering
