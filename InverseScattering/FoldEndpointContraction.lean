module

public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Uniform contraction on a finite returning endpoint -/

public noncomputable section

open Filter Set Topology

set_option autoImplicit false

namespace InverseScattering

/-- An eventual common norm bound on a possibly moving active section. -/
@[expose] def foldEndpointEventuallyBound {ι X : Type*} (l : Filter ι) (active : ι → X → Prop)
    (D : ι → X → ℂ) (M : ℝ) : Prop :=
  ∀ᶠ y in l, ∀ x, active y x → ‖D y x‖ ≤ M

/-- The finite endpoint estimate after normalizing by the incident height
weight. The slack in the hypothesis absorbs the finite early history. -/
theorem eventually_norm_sub_le_of_fold_endpoint_contraction
    {ι X : Type*} {l : Filter ι} {active : ι → X → Prop} {D : ι → X → ℂ}
    {seed : ι → ℂ} {c q : ℝ} (hc : 0 ≤ c) (hq : 0 ≤ q) (hq₁ : q < 1)
    (hSeed : Tendsto seed l (𝓝 (c : ℂ)))
    (hBound : ∃ M : ℝ, 0 ≤ M ∧ foldEndpointEventuallyBound l active D M)
    (hContract : ∀ M : ℝ, 0 ≤ M → foldEndpointEventuallyBound l active D M →
      ∀ δ : ℝ, 0 < δ → ∀ᶠ y in l, ∀ x, active y x → ‖D y x - seed y‖ ≤ q * M + δ)
    {ε : ℝ} (hε : 0 < ε) :
    ∀ᶠ y in l, ∀ x, active y x → ‖D y x - seed y‖ ≤ q * (c / (1 - q)) + ε := by
  let bounds : Set ℝ := {M | 0 ≤ M ∧ foldEndpointEventuallyBound l active D M}
  have hNonempty : bounds.Nonempty := hBound
  have hBelow : BddBelow bounds := ⟨0, fun _ hM => hM.1⟩
  have hUpper (δ : ℝ) (hδ : 0 < δ) :
      ∀ᶠ y in l, ‖seed y‖ < c + δ := by
    have hNorm : Tendsto (fun y => ‖seed y‖) l (𝓝 c) := by
      simpa only [Complex.norm_real, Real.norm_eq_abs, abs_of_nonneg hc] using hSeed.norm
    exact hNorm.eventually_lt_const (by linarith only [hδ])
  have hImprove (M : ℝ) (hM : M ∈ bounds) (δ : ℝ) (hδ : 0 < δ) :
      c + q * M + 2 * δ ∈ bounds := by
    refine ⟨add_nonneg (add_nonneg hc (mul_nonneg hq hM.1)) (by positivity), ?_⟩
    filter_upwards [hContract M hM.1 hM.2 δ hδ, hUpper δ hδ] with y hDy hSy x hx
    have htri : ‖D y x‖ ≤ ‖D y x - seed y‖ + ‖seed y‖ := by
      simpa only [sub_add_cancel] using norm_add_le (D y x - seed y) (seed y)
    linarith only [htri, hSy, hDy x hx]
  have hInf : sInf bounds ≤ c + q * sInf bounds := by
    apply le_of_forall_pos_le_add
    intro δ hδ
    obtain ⟨M, hM, hLarge⟩ :=
      exists_lt_of_csInf_lt hNonempty (show sInf bounds < sInf bounds + δ / 3 by
        linarith only [hδ])
    have hNext := csInf_le hBelow (hImprove M hM (δ / 3) (by linarith only [hδ]))
    have hMul := mul_le_mul_of_nonneg_left hLarge.le hq
    have hSmall := mul_le_mul_of_nonneg_right hq₁.le (show 0 ≤ δ / 3 by linarith only [hδ])
    linarith only [hNext, hMul, hSmall]
  have hInfBound : sInf bounds ≤ c / (1 - q) := by
    apply (le_div_iff₀ (sub_pos.mpr hq₁)).2
    linarith only [hInf]
  obtain ⟨M, hM, hLarge⟩ :=
    exists_lt_of_csInf_lt hNonempty (show sInf bounds < sInf bounds + ε / 2 by
      linarith only [hε])
  filter_upwards [hContract M hM.1 hM.2 (ε / 2) (by linarith only [hε])] with y hy x hx
  have hMul := mul_le_mul_of_nonneg_left hLarge.le hq
  have hInfMul := mul_le_mul_of_nonneg_left hInfBound hq
  have hSmall := mul_le_mul_of_nonneg_right hq₁.le (show 0 ≤ ε / 2 by linarith only [hε])
  linarith only [hy x hx, hMul, hInfMul, hSmall]

/-- A contraction factor below one half makes the real height derivative
strictly positive on all sufficiently late active sections. -/
theorem eventually_re_pos_of_fold_endpoint_contraction
    {ι X : Type*} {l : Filter ι} {active : ι → X → Prop} {D : ι → X → ℂ}
    {seed : ι → ℂ} {c q : ℝ} (hc : 0 < c) (hq : 0 ≤ q) (hqHalf : q < 1 / 2)
    (hSeed : Tendsto seed l (𝓝 (c : ℂ)))
    (hBound : ∃ M : ℝ, 0 ≤ M ∧ foldEndpointEventuallyBound l active D M)
    (hContract : ∀ M : ℝ, 0 ≤ M → foldEndpointEventuallyBound l active D M →
      ∀ δ : ℝ, 0 < δ → ∀ᶠ y in l, ∀ x, active y x → ‖D y x - seed y‖ ≤ q * M + δ) :
    ∀ᶠ y in l, ∀ x, active y x → 0 < (D y x).re := by
  have hq₁ : q < 1 := by linarith only [hqHalf]
  have hGap : 0 < c - q * (c / (1 - q)) := by
    apply sub_pos.mpr
    rw [← mul_div_assoc, div_lt_iff₀ (sub_pos.mpr hq₁)]
    nlinarith only [mul_pos hc (show 0 < 1 - 2 * q by linarith only [hqHalf])]
  let δ := (c - q * (c / (1 - q))) / 3
  have hδ : 0 < δ := by dsimp [δ]; positivity
  have hSeedRe : Tendsto (fun y => (seed y).re) l (𝓝 c) := by
    change Tendsto (Complex.re ∘ seed) l (𝓝 c)
    simpa only [Complex.ofReal_re] using
      (Complex.continuous_re.continuousAt.tendsto.comp hSeed)
  filter_upwards [eventually_norm_sub_le_of_fold_endpoint_contraction
    hc.le hq hq₁ hSeed hBound hContract hδ,
    hSeedRe.eventually_const_lt (show c - δ < c by linarith only [hδ])]
    with y hDy hSy x hx
  have hRe := (abs_le.mp (Complex.abs_re_le_norm (D y x - seed y))).1
  rw [Complex.sub_re] at hRe
  dsimp [δ] at hDy hSy
  linarith only [hDy x hx, hSy, hRe, hGap]

/-- The exponentially normalized vertical kernel costs at most one inverse
rate on any interval. -/
theorem foldEndpoint_exp_integral_le {lam b y : ℝ} (hlam : 0 < lam) :
    (∫ t in b..y, Real.exp (-lam * (y - t))) ≤ 1 / lam := by
  simp_rw [show ∀ t : ℝ, -lam * (y - t) = lam * t - lam * y by intro t; ring]
  rw [intervalIntegral.integral_comp_mul_sub Real.exp hlam.ne' (lam * y), sub_self,
    integral_exp, Real.exp_zero, smul_eq_mul, one_div]
  nth_rw 2 [← mul_one lam⁻¹]
  exact mul_le_mul_of_nonneg_left (sub_le_self _ (Real.exp_pos _).le) (by positivity)

/-- The contribution from heights before a fixed cutoff is exponentially
small in the height above that cutoff. -/
theorem foldEndpoint_early_exp_integral_le {lam b Y y : ℝ} (hlam : 0 < lam) :
    (∫ t in b..Y, Real.exp (-lam * (y - t))) ≤ Real.exp (-lam * (y - Y)) / lam := by
  have hFactor : (fun t : ℝ => Real.exp (-lam * (y - t))) =
      fun t => Real.exp (-lam * (y - Y)) * Real.exp (-lam * (Y - t)) := by
    funext t
    rw [← Real.exp_add]
    congr 1
    ring
  rw [hFactor, intervalIntegral.integral_const_mul, div_eq_mul_inv]
  exact mul_le_mul_of_nonneg_left
    (by simpa only [one_div] using (foldEndpoint_exp_integral_le (b := b) (y := Y) hlam))
    (Real.exp_pos _).le

/-- One vertical integration and one horizontal integration over a strip
of width at most δ have the combined norm factor C * δ / lam. -/
theorem norm_foldEndpoint_doubleIntegral_le
    {F : ℝ → ℝ → ℂ} {σ : ℝ → ℝ} {x₀ x y δ lam C : ℝ}
    (hlam : 0 < lam) (hC : 0 ≤ C) (hx : x₀ ≤ x) (hWidth : x - x₀ ≤ δ)
    (hActive : ∀ s ∈ Icc x₀ x, σ s ≤ y)
    (hKernel : ∀ s ∈ Icc x₀ x, ∀ t ∈ Icc (σ s) y,
      ‖F s t‖ ≤ C * Real.exp (-lam * (y - t))) :
    ‖∫ s in x₀..x, ∫ t in σ s..y, F s t‖ ≤ C * δ / lam := by
  have hInner (s : ℝ) (hs : s ∈ Icc x₀ x) :
      ‖∫ t in σ s..y, F s t‖ ≤ C / lam := by
    have hcont : Continuous (fun t : ℝ => C * Real.exp (-lam * (y - t))) := by fun_prop
    calc
      _ ≤ ∫ t in σ s..y, C * Real.exp (-lam * (y - t)) :=
        intervalIntegral.norm_integral_le_of_norm_le (hActive s hs)
          (Eventually.of_forall fun t ht => hKernel s hs t (Ioc_subset_Icc_self ht))
          (hcont.intervalIntegrable _ _)
      _ ≤ C * (1 / lam) := by
        rw [intervalIntegral.integral_const_mul]
        exact mul_le_mul_of_nonneg_left (foldEndpoint_exp_integral_le hlam) hC
      _ = _ := by simp only [div_eq_mul_inv, one_mul]
  calc
    _ ≤ ∫ s in x₀..x, C / lam :=
      intervalIntegral.norm_integral_le_of_norm_le hx
        (Eventually.of_forall fun s hs => hInner s (Ioc_subset_Icc_self hs))
        (continuous_const.intervalIntegrable _ _)
    _ = (x - x₀) * (C / lam) := by simp [smul_eq_mul, mul_div_assoc]
    _ ≤ δ * (C / lam) := mul_le_mul_of_nonneg_right hWidth (div_nonneg hC hlam.le)
    _ = C * δ / lam := by ring

/-- The actual exponential bound for the early history supplies the slack
required in the uniform contraction argument. -/
theorem eventually_re_pos_of_fold_endpoint_exp_history
    {X : Type*} {active : ℝ → X → Prop} {D : ℝ → X → ℂ}
    {seed : ℝ → ℂ} {c q lam : ℝ} (hc : 0 < c) (hq : 0 ≤ q) (hqHalf : q < 1 / 2)
    (hlam : 0 < lam) (hSeed : Tendsto seed atTop (𝓝 (c : ℂ)))
    (hBound : ∃ M : ℝ, 0 ≤ M ∧ foldEndpointEventuallyBound atTop active D M)
    (hHistory : ∀ M : ℝ, 0 ≤ M → foldEndpointEventuallyBound atTop active D M →
      ∃ Y C : ℝ, ∀ y ≥ Y, ∀ x, active y x →
        ‖D y x - seed y‖ ≤ q * M + C * Real.exp (-lam * (y - Y))) :
    ∀ᶠ y in atTop, ∀ x, active y x → 0 < (D y x).re := by
  refine eventually_re_pos_of_fold_endpoint_contraction hc hq hqHalf hSeed hBound ?_
  intro M hM hMbound δ hδ
  obtain ⟨Y, C, h⟩ := hHistory M hM hMbound
  have hShift : Tendsto (fun y : ℝ => y - Y) atTop atTop := by
    refine tendsto_atTop.2 fun b => ?_
    filter_upwards [eventually_ge_atTop (b + Y)] with y hy
    exact le_sub_iff_add_le.2 hy
  have hArg : Tendsto (fun y : ℝ => -lam * (y - Y)) atTop atBot :=
    hShift.const_mul_atTop_of_neg (neg_lt_zero.mpr hlam)
  have hExp : Tendsto (fun y : ℝ => Real.exp (-lam * (y - Y))) atTop (𝓝 0) :=
    Real.tendsto_exp_atBot.comp hArg
  have hOld : Tendsto (fun y : ℝ => C * Real.exp (-lam * (y - Y))) atTop (𝓝 0) := by
    simpa only [mul_zero] using hExp.const_mul C
  filter_upwards [eventually_ge_atTop Y, hOld.eventually_lt_const hδ] with y hy hOldy x hx
  exact (h y hy x hx).trans (add_le_add_right hOldy.le _)

end InverseScattering
