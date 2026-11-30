module

public import Mathlib.Analysis.Calculus.Deriv.MeanValue
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.MeasureTheory.Integral.DominatedConvergence
import Mathlib.Tactic.Linarith

/-! # Uniform derivative estimates on a Schwarz continuation tail -/

public noncomputable section

open Filter MeasureTheory Set Topology

set_option autoImplicit false

namespace InverseScattering

/-- Dominated convergence on one fixed interval controls all the partial
integrals ending at its right endpoint, including endpoints moving with the
filter. The integrand can already be extended by zero outside a moving section. -/
theorem eventually_norm_partial_intervalIntegral_lt_of_dominated
    {ι : Type*} {l : Filter ι} [l.IsCountablyGenerated]
    {a x₀ : ℝ} {F : ι → ℝ → ℂ} {bound : ℝ → ℝ}
    (hMeas : ∀ᶠ i in l, AEStronglyMeasurable (F i) (volume.restrict (Ioc a x₀)))
    (hDom : ∀ᶠ i in l, ∀ᵐ s ∂volume.restrict (Ioc a x₀), ‖F i s‖ ≤ bound s)
    (hBound : IntegrableOn bound (Ioc a x₀))
    (hLim : ∀ s ∈ Ioo a x₀, Tendsto (fun i => F i s) l (𝓝 0))
    {ε : ℝ} (hε : 0 < ε) :
    ∀ᶠ i in l, ∀ x ∈ Icc a x₀, ‖∫ s in x..x₀, F i s‖ < ε := by
  let μ := volume.restrict (Ioc a x₀)
  have hLimAE : ∀ᵐ s ∂μ, Tendsto (fun i => ‖F i s‖) l (𝓝 (0 : ℝ)) := by
    change ∀ᵐ s ∂volume.restrict (Ioc a x₀), _
    rw [← restrict_Ioo_eq_restrict_Ioc]
    exact (ae_restrict_iff' measurableSet_Ioo).2
      (Eventually.of_forall fun s hs => by simpa only [norm_zero] using (hLim s hs).norm)
  have hIntegral : Tendsto (fun i => ∫ s, ‖F i s‖ ∂μ) l (𝓝 (0 : ℝ)) := by
    simpa only [Real.norm_eq_abs, abs_norm, integral_zero] using
      tendsto_integral_filter_of_dominated_convergence bound
        (hMeas.mono fun _ hi => hi.norm)
        (hDom.mono fun _ hi => hi.mono fun _ hs => by simpa only [Real.norm_eq_abs, abs_norm] using hs)
        hBound hLimAE
  filter_upwards [hMeas, hDom, hIntegral.eventually_lt_const hε] with i hi hdi hSmall x hx
  have hI : Integrable (F i) μ := hBound.mono' hi hdi
  have hSubset : Ioc x x₀ ⊆ Ioc a x₀ := fun _ hs => ⟨hx.1.trans_lt hs.1, hs.2⟩
  calc
    ‖∫ s in x..x₀, F i s‖ ≤ ∫ s in Ioc x x₀, ‖F i s‖ := by
      rw [← intervalIntegral.integral_of_le hx.2]
      exact intervalIntegral.norm_integral_le_integral_norm hx.2
    _ ≤ ∫ s, ‖F i s‖ ∂μ :=
      integral_mono_measure (Measure.restrict_mono hSubset le_rfl)
        (ae_of_all _ fun _ => norm_nonneg _) hI.norm
    _ < ε := hSmall

/-- A positive normalized incident derivative dominates both the characteristic
seed and every active partial integral of a dominated vanishing source. -/
theorem eventually_schwarzTail_deriv_re_pos
    {a x₀ c : ℝ} {u F : ℝ → ℝ → ℂ} {seed : ℝ → ℂ}
    {scale : ℝ → ℝ} {incident : ℝ → ℝ → ℝ} {active : ℝ → ℝ → Prop}
    (hc : 0 < c)
    (hMeas : ∀ᶠ y in atTop, AEStronglyMeasurable (F y) (volume.restrict (Ioc a x₀)))
    {bound : ℝ → ℝ}
    (hDom : ∀ᶠ y in atTop, ∀ᵐ s ∂volume.restrict (Ioc a x₀), ‖F y s‖ ≤ bound s)
    (hBound : IntegrableOn bound (Ioc a x₀))
    (hLim : ∀ s ∈ Ioo a x₀, Tendsto (fun y => F y s) atTop (𝓝 0))
    (hSeed : Tendsto seed atTop (𝓝 0))
    (hScale : ∀ᶠ y in atTop, 0 < scale y)
    (hFormula : ∀ᶠ y in atTop, ∀ x ∈ Icc a x₀, active x y →
      c ≤ incident x y ∧
      deriv (fun t => (u x t).re) y / scale y =
        incident x y + (seed y).re - (∫ s in x..x₀, F y s).re) :
    ∀ᶠ y in atTop, ∀ x ∈ Icc a x₀, active x y → 0 < deriv (fun t => (u x t).re) y := by
  have hSmall : 0 < c / 3 := by linarith only [hc]
  have hSeedNorm : Tendsto (fun y => ‖seed y‖) atTop (𝓝 (0 : ℝ)) := by
    simpa only [norm_zero] using hSeed.norm
  filter_upwards [eventually_norm_partial_intervalIntegral_lt_of_dominated
    hMeas hDom hBound hLim hSmall, hSeedNorm.eventually_lt_const hSmall, hScale, hFormula]
    with y hInt hSeedSmall hPos hForm x hx hActive
  obtain ⟨hInc, hId⟩ := hForm x hx hActive
  have hSeedRe := (abs_le.mp (Complex.abs_re_le_norm (seed y))).1
  have hIntRe := (abs_le.mp (Complex.abs_re_le_norm (∫ s in x..x₀, F y s))).2
  apply (div_pos_iff_of_pos_right hPos).1
  rw [hId]
  linarith only [hInc, hSeedRe, hIntRe, hInt x hx, hSeedSmall, hc]

/-- An open vertical segment with positive real derivative cannot join two
zeros of the same complex field. Continuity at both endpoints suffices. -/
theorem schwarzTail_no_two_zeros_of_deriv_re_pos {v : ℝ → ℂ} {b₁ b₂ : ℝ}
    (hOrder : b₁ < b₂) (hCont : ContinuousOn v (Icc b₁ b₂))
    (hDeriv : ∀ y ∈ Ioo b₁ b₂, 0 < deriv (fun t => (v t).re) y)
    (h₁ : v b₁ = 0) (h₂ : v b₂ = 0) : False := by
  have hMono : StrictMonoOn (fun t => (v t).re) (Icc b₁ b₂) := by
    refine strictMonoOn_of_deriv_pos (convex_Icc b₁ b₂)
      (f := fun t => (v t).re) (Complex.continuous_re.comp_continuousOn hCont) ?_
    rwa [interior_Icc]
  have h := hMono ⟨le_rfl, hOrder.le⟩ ⟨hOrder.le, le_rfl⟩ hOrder
  simp only [h₁, h₂, lt_self_iff_false] at h

/-- A common derivative threshold forbids a second zero in any active vertical
segment of the tail, with no positive lower bound on the segment length. -/
theorem schwarzTail_eventually_no_two_zeros
    {a x₀ : ℝ} {u : ℝ → ℝ → ℂ} {active : ℝ → ℝ → Prop}
    (hPos : ∀ᶠ y in atTop, ∀ x ∈ Icc a x₀, active x y → 0 < deriv (fun t => (u x t).re) y) :
    ∃ Y : ℝ, ∀ x ∈ Icc a x₀, ∀ b₁ b₂ : ℝ, Y ≤ b₁ → b₁ < b₂ →
      ContinuousOn (u x) (Icc b₁ b₂) → (∀ t ∈ Ioo b₁ b₂, active x t) →
      u x b₁ = 0 → u x b₂ = 0 → False := by
  obtain ⟨Y, hY⟩ := eventually_atTop.1 hPos
  refine ⟨Y, fun x hx b₁ b₂ hb hOrder hCont hActive h₁ h₂ => ?_⟩
  exact schwarzTail_no_two_zeros_of_deriv_re_pos hOrder hCont
    (fun t ht => hY t (hb.trans ht.1.le) x hx (hActive t ht)) h₁ h₂

end InverseScattering
