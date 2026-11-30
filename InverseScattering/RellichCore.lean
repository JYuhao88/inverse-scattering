module

public import Mathlib.Analysis.Calculus.Deriv.Basic
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Tactic.Abel
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Radial mode uniqueness for the exterior Helmholtz equation -/

public section

open Filter Set Topology

set_option autoImplicit false

namespace InverseScattering

/-- If a real function and its second derivative tend to zero at infinity,
its first derivative also tends to zero. Use the slope on a unit interval
and bound the change in the first derivative over this interval. -/
theorem tendsto_derivative_zero_of_tendsto_zero
    {R : ℝ} {v dv ddv : ℝ → ℝ}
    (hv : ∀ r > R, HasDerivAt v (dv r) r)
    (hdv : ∀ r > R, HasDerivAt dv (ddv r) r)
    (hlim : Tendsto v atTop (𝓝 0)) (hlim₂ : Tendsto ddv atTop (𝓝 0)) :
    Tendsto dv atTop (𝓝 0) := by
  rw [Metric.tendsto_nhds] at hlim hlim₂ ⊢
  simp only [dist_zero_right] at hlim hlim₂ ⊢
  intro ε hε
  obtain ⟨A, hA⟩ := eventually_atTop.mp (hlim (ε / 4) (by positivity))
  obtain ⟨B, hB⟩ := eventually_atTop.mp (hlim₂ (ε / 4) (by positivity))
  refine eventually_atTop.mpr ⟨max (R + 1) (max A B), ?_⟩
  intro r hr
  have hRr : R < r := by
    have := (le_max_left (R + 1) (max A B)).trans hr
    linarith
  have hAr : A ≤ r := (le_max_left A B).trans ((le_max_right (R + 1) (max A B)).trans hr)
  have hBr : B ≤ r := (le_max_right A B).trans ((le_max_right (R + 1) (max A B)).trans hr)
  have hstep : r < r + 1 := lt_add_one r
  have hcont : ContinuousOn v (Icc r (r + 1)) :=
    fun x hx => (hv x (hRr.trans_le hx.1)).continuousAt.continuousWithinAt
  obtain ⟨c, hc, hslope⟩ := exists_hasDerivAt_eq_slope v dv hstep hcont
    (fun x hx => hv x (hRr.trans hx.1))
  have hdc : dv c = v (r + 1) - v r := by
    have hden : r + 1 - r = 1 := by ring
    simpa only [hden, div_one] using hslope
  have hsmall : ‖dv c‖ < ε / 2 := by
    calc
      ‖dv c‖ = ‖v (r + 1) - v r‖ := congrArg norm hdc
      _ ≤ ‖v (r + 1)‖ + ‖v r‖ := norm_sub_le _ _
      _ < ε / 2 := by
        have h₁ := hA r hAr
        have h₂ := hA (r + 1) (hAr.trans hstep.le)
        linarith
  have hdiff : ‖dv c - dv r‖ ≤ (ε / 4) * (c - r) :=
    norm_image_sub_le_of_norm_deriv_le_segment'
      (fun x hx => (hdv x (hRr.trans_le hx.1)).hasDerivWithinAt)
      (fun x hx => (hB x (hBr.trans hx.1)).le) c ⟨hc.1.le, hc.2.le⟩
  have hdiff' : ‖dv c - dv r‖ ≤ ε / 4 := by
    have hlen : c - r ≤ 1 := by linarith [hc.2]
    simpa only [mul_one] using
      hdiff.trans (mul_le_mul_of_nonneg_left hlen (by positivity : 0 ≤ ε / 4))
  calc
    ‖dv r‖ = ‖dv c - (dv c - dv r)‖ := by rw [sub_sub_cancel]
    _ ≤ ‖dv c‖ + ‖dv c - dv r‖ := norm_sub_le _ _
    _ < ε := by linarith

/-- A real normalized spherical mode with vanishing limit is zero everywhere
in the exterior. The integrating factor gives an increasing nonnegative
energy even at radii where the coefficient of the mode changes sign. -/
theorem realRadialMode_eq_zero_of_tendsto_zero
    {k a R : ℝ} {v dv : ℝ → ℝ} (hk : 0 < k) (ha : 0 ≤ a) (hR : 0 ≤ R)
    (hv : ∀ r > R, HasDerivAt v (dv r) r)
    (hdv : ∀ r > R, HasDerivAt dv (-(k ^ 2 - a / r ^ 2) * v r) r)
    (hlim : Tendsto v atTop (𝓝 0)) : ∀ r > R, v r = 0 := by
  have hinv : Tendsto (fun r : ℝ => r⁻¹) atTop (𝓝 0) := tendsto_inv_atTop_zero
  have hcoeff : Tendsto (fun r : ℝ => -(k ^ 2 - a / r ^ 2)) atTop (𝓝 (-(k ^ 2))) := by
    simpa [div_eq_mul_inv, inv_pow] using
      (((tendsto_const_nhds (x := k ^ 2) (f := atTop)).sub
        ((hinv.pow 2).const_mul a)).neg)
  have hlim₂ : Tendsto (fun r : ℝ => -(k ^ 2 - a / r ^ 2) * v r) atTop (𝓝 0) := by
    simpa only [mul_zero] using hcoeff.mul hlim
  have hlim₁ := tendsto_derivative_zero_of_tendsto_zero hv hdv hlim hlim₂
  let exponent : ℝ → ℝ := fun r => -(a / k) * r⁻¹
  let energy : ℝ → ℝ := fun r => Real.exp (exponent r) * (dv r ^ 2 + k ^ 2 * v r ^ 2)
  have henergy (r : ℝ) (hr : R < r) :
      HasDerivAt energy (Real.exp (exponent r) * (a / (k * r ^ 2)) * (dv r + k * v r) ^ 2) r := by
    have hr0 : r ≠ 0 := (hR.trans_lt hr).ne'
    have hexp : HasDerivAt exponent (a / (k * r ^ 2)) r := by
      convert (hasDerivAt_inv hr0).const_mul (-(a / k)) using 1
      rw [div_eq_mul_inv, mul_inv_rev, div_eq_mul_inv]
      ring
    have hsum := ((hdv r hr).fun_pow 2).fun_add (((hv r hr).fun_pow 2).const_mul (k ^ 2))
    convert hexp.exp.fun_mul hsum using 1
    field_simp [hk.ne', hr0]
    ring
  have hmono : MonotoneOn energy (Ioi R) := by
    refine monotoneOn_of_deriv_nonneg (convex_Ioi R)
      (fun r hr => (henergy r hr).continuousAt.continuousWithinAt) ?_ ?_
    · rw [isOpen_Ioi.interior_eq]
      exact fun r hr => (henergy r hr).differentiableAt.differentiableWithinAt
    · rw [isOpen_Ioi.interior_eq]
      intro r hr
      rw [(henergy r hr).deriv]
      exact mul_nonneg (mul_nonneg (Real.exp_pos _).le
        (div_nonneg ha (mul_nonneg hk.le (sq_nonneg r)))) (sq_nonneg _)
  have hexpLim : Tendsto exponent atTop (𝓝 0) := by
    simpa only [exponent, mul_zero] using hinv.const_mul (-(a / k))
  have hnormLim : Tendsto (fun r => dv r ^ 2 + k ^ 2 * v r ^ 2) atTop (𝓝 0) := by
    simpa only [zero_pow (by decide : (2 : ℕ) ≠ 0), mul_zero, add_zero] using
      (hlim₁.pow 2).add ((hlim.pow 2).const_mul (k ^ 2))
  have henergyLim : Tendsto energy atTop (𝓝 0) := by
    have he := (Real.continuous_exp.continuousAt (x := 0)).tendsto.comp hexpLim
    simpa only [energy, Function.comp_def, mul_zero] using he.mul hnormLim
  intro r hr
  have hnonpos : energy r ≤ 0 :=
    ge_of_tendsto henergyLim ((eventually_ge_atTop r).mono
      (fun s hrs => hmono hr (hr.trans_le hrs) hrs))
  change Real.exp (exponent r) * (dv r ^ 2 + k ^ 2 * v r ^ 2) ≤ 0 at hnonpos
  have hsum : dv r ^ 2 + k ^ 2 * v r ^ 2 ≤ 0 :=
    nonpos_of_mul_nonpos_right hnonpos (Real.exp_pos _)
  have hprod : k ^ 2 * v r ^ 2 ≤ 0 := le_trans (le_add_of_nonneg_left (sq_nonneg _)) hsum
  have hsq : v r ^ 2 ≤ 0 := nonpos_of_mul_nonpos_right hprod (sq_pos_of_pos hk)
  exact sq_eq_zero_iff.mp (le_antisymm hsq (sq_nonneg _))

/-- A decaying complex spherical mode of the exterior Helmholtz equation
vanishes on its entire exterior radial interval. In degree `l`, the
normalized mode is the spherical coefficient multiplied by radius and the
parameter `a` is `l * (l + 1)`. -/
theorem radialMode_eq_zero_of_tendsto_zero
    {k a R : ℝ} {v dv : ℝ → ℂ} (hk : 0 < k) (ha : 0 ≤ a) (hR : 0 ≤ R)
    (hv : ∀ r > R, HasDerivAt v (dv r) r)
    (hdv : ∀ r > R, HasDerivAt dv (-((k ^ 2 - a / r ^ 2 : ℝ) : ℂ) * v r) r)
    (hlim : Tendsto v atTop (𝓝 0)) : ∀ r > R, v r = 0 := by
  have hRe : ∀ r > R, (v r).re = 0 := by
    apply realRadialMode_eq_zero_of_tendsto_zero (dv := fun r => (dv r).re) hk ha hR
    · intro r hr
      exact Complex.reCLM.hasFDerivAt.comp_hasDerivAt r (hv r hr)
    · intro r hr
      simpa only [Function.comp_def, Complex.reCLM_apply, ← Complex.ofReal_neg,
        Complex.mul_re, Complex.ofReal_re, Complex.ofReal_im, zero_mul, sub_zero] using
        Complex.reCLM.hasFDerivAt.comp_hasDerivAt r (hdv r hr)
    · simpa only [Function.comp_def, Complex.zero_re] using
        (Complex.continuous_re.continuousAt (x := 0)).tendsto.comp hlim
  have hIm : ∀ r > R, (v r).im = 0 := by
    apply realRadialMode_eq_zero_of_tendsto_zero (dv := fun r => (dv r).im) hk ha hR
    · intro r hr
      exact Complex.imCLM.hasFDerivAt.comp_hasDerivAt r (hv r hr)
    · intro r hr
      simpa only [Function.comp_def, Complex.imCLM_apply, ← Complex.ofReal_neg,
        Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im, zero_mul, add_zero] using
        Complex.imCLM.hasFDerivAt.comp_hasDerivAt r (hdv r hr)
    · simpa only [Function.comp_def, Complex.zero_im] using
        (Complex.continuous_im.continuousAt (x := 0)).tendsto.comp hlim
  intro r hr
  exact Complex.ext (by simpa only [Complex.zero_re] using hRe r hr)
    (by simpa only [Complex.zero_im] using hIm r hr)

/-- Vanishing initial data for a real spherical mode propagates toward
larger radii. The reciprocal integrating factor now gives decreasing energy. -/
theorem realRadialMode_eq_zero_of_initial_data
    {k a r₀ r₁ : ℝ} {v dv : ℝ → ℝ} (hk : 0 < k) (ha : 0 ≤ a) (hr₀ : 0 < r₀)
    (hv : ∀ r ∈ Ico r₀ r₁, HasDerivAt v (dv r) r)
    (hdv : ∀ r ∈ Ico r₀ r₁, HasDerivAt dv (-(k ^ 2 - a / r ^ 2) * v r) r)
    (hinit : v r₀ = 0) (hdinit : dv r₀ = 0) : ∀ r ∈ Ico r₀ r₁, v r = 0 := by
  let exponent : ℝ → ℝ := fun r => (a / k) * r⁻¹
  let energy : ℝ → ℝ := fun r => Real.exp (exponent r) * (dv r ^ 2 + k ^ 2 * v r ^ 2)
  have henergy (r : ℝ) (hr : r ∈ Ico r₀ r₁) :
      HasDerivAt energy (-(Real.exp (exponent r) * (a / (k * r ^ 2)) *
        (dv r - k * v r) ^ 2)) r := by
    have hr0 : r ≠ 0 := (hr₀.trans_le hr.1).ne'
    have hexp : HasDerivAt exponent (-(a / (k * r ^ 2))) r := by
      convert (hasDerivAt_inv hr0).const_mul (a / k) using 1
      rw [div_eq_mul_inv, mul_inv_rev, div_eq_mul_inv]
      ring
    have hsum := ((hdv r hr).fun_pow 2).fun_add (((hv r hr).fun_pow 2).const_mul (k ^ 2))
    convert hexp.exp.fun_mul hsum using 1
    field_simp [hk.ne', hr0]
    ring
  have hmono : AntitoneOn energy (Ico r₀ r₁) :=
    antitoneOn_of_deriv_nonpos (convex_Ico r₀ r₁)
      (fun r hr => (henergy r hr).continuousAt.continuousWithinAt)
      (fun r hr => (henergy r (interior_subset hr)).differentiableAt.differentiableWithinAt)
      (fun r hr => by
        rw [(henergy r (interior_subset hr)).deriv, neg_nonpos]
        exact mul_nonneg (mul_nonneg (Real.exp_pos _).le
          (div_nonneg ha (mul_nonneg hk.le (sq_nonneg r)))) (sq_nonneg _))
  intro r hr
  have hnonpos : energy r ≤ 0 := by
    have hinitial : energy r₀ = 0 := by simp [energy, hinit, hdinit]
    exact hinitial ▸ hmono ⟨le_rfl, hr.1.trans_lt hr.2⟩ hr hr.1
  change Real.exp (exponent r) * (dv r ^ 2 + k ^ 2 * v r ^ 2) ≤ 0 at hnonpos
  have hsum : dv r ^ 2 + k ^ 2 * v r ^ 2 ≤ 0 :=
    nonpos_of_mul_nonpos_right hnonpos (Real.exp_pos _)
  have hprod : k ^ 2 * v r ^ 2 ≤ 0 := le_trans (le_add_of_nonneg_left (sq_nonneg _)) hsum
  have hsq : v r ^ 2 ≤ 0 := nonpos_of_mul_nonpos_right hprod (sq_pos_of_pos hk)
  exact sq_eq_zero_iff.mp (le_antisymm hsq (sq_nonneg _))

/-- A complex spherical mode with zero initial value and derivative
vanishes throughout a bounded outward radial interval. -/
theorem radialMode_eq_zero_of_initial_data
    {k a r₀ r₁ : ℝ} {v dv : ℝ → ℂ} (hk : 0 < k) (ha : 0 ≤ a) (hr₀ : 0 < r₀)
    (hv : ∀ r ∈ Ico r₀ r₁, HasDerivAt v (dv r) r)
    (hdv : ∀ r ∈ Ico r₀ r₁, HasDerivAt dv (-((k ^ 2 - a / r ^ 2 : ℝ) : ℂ) * v r) r)
    (hinit : v r₀ = 0) (hdinit : dv r₀ = 0) : ∀ r ∈ Ico r₀ r₁, v r = 0 := by
  have hRe : ∀ r ∈ Ico r₀ r₁, (v r).re = 0 := by
    apply realRadialMode_eq_zero_of_initial_data (dv := fun r => (dv r).re) hk ha hr₀
    · intro r hr
      exact Complex.reCLM.hasFDerivAt.comp_hasDerivAt r (hv r hr)
    · intro r hr
      simpa only [Function.comp_def, Complex.reCLM_apply, ← Complex.ofReal_neg,
        Complex.mul_re, Complex.ofReal_re, Complex.ofReal_im, zero_mul, sub_zero] using
        Complex.reCLM.hasFDerivAt.comp_hasDerivAt r (hdv r hr)
    · simp [hinit]
    · simp [hdinit]
  have hIm : ∀ r ∈ Ico r₀ r₁, (v r).im = 0 := by
    apply realRadialMode_eq_zero_of_initial_data (dv := fun r => (dv r).im) hk ha hr₀
    · intro r hr
      exact Complex.imCLM.hasFDerivAt.comp_hasDerivAt r (hv r hr)
    · intro r hr
      simpa only [Function.comp_def, Complex.imCLM_apply, ← Complex.ofReal_neg,
        Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im, zero_mul, add_zero] using
        Complex.imCLM.hasFDerivAt.comp_hasDerivAt r (hdv r hr)
    · simp [hinit]
    · simp [hdinit]
  intro r hr
  exact Complex.ext (by simpa only [Complex.zero_re] using hRe r hr)
    (by simpa only [Complex.zero_im] using hIm r hr)

end InverseScattering
