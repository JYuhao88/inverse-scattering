module

public import Mathlib.Analysis.Analytic.IsolatedZeros
public import Mathlib.Analysis.Analytic.Constructions
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-! # Propagation of accumulated zero graphs in a complex meridian -/

public section

open Filter Set Topology

set_option autoImplicit false

namespace InverseScattering

/-- A sequence of zero points tending to an interior point without
eventually hitting that point yields punctured accumulation of zeros. -/
theorem essentialMeridian_frequently_zero_of_seq {g : ℂ → ℂ}
    {z : ℕ → ℂ} {z₀ : ℂ} (ht : Tendsto z atTop (𝓝 z₀))
    (hne : ∀ᶠ n in atTop, z n ≠ z₀)
    (hz : ∀ᶠ n in atTop, g (z n) = 0) :
    ∃ᶠ w in 𝓝[≠] z₀, g w = 0 := by
  have ht' : Tendsto z atTop (𝓝[≠] z₀) :=
    tendsto_nhdsWithin_iff.mpr ⟨ht, by simpa using hne⟩
  exact ht'.frequently hz.frequently

/-- The affine transverse coordinate transports accumulation through the
punctured neighborhoods whenever its slope is nonzero. -/
theorem essentialMeridian_affine_tendsto_nhdsNE {a c b₀ : ℂ} (hc : c ≠ 0) :
    Tendsto (fun b : ℂ => a + c * b) (𝓝[≠] b₀) (𝓝[≠] (a + c * b₀)) := by
  apply tendsto_nhdsWithin_iff.mpr
  refine ⟨?_, ?_⟩
  · have hh : Continuous (fun b : ℂ => a + c * b) :=
      continuous_const.add (continuous_const.mul continuous_id)
    exact hh.continuousAt.tendsto.mono_left nhdsWithin_le_nhds
  · filter_upwards [self_mem_nhdsWithin] with b hb
    simp only [mem_compl_iff, mem_singleton_iff] at hb ⊢
    exact fun he => hb (mul_left_cancel₀ hc (add_left_cancel he))

/-- First propagate each zero graph in the longitudinal coordinate, then
propagate across each transverse slice using the accumulating labels. The
graph domain may be smaller than the longitudinal domain of the field. -/
theorem essentialMeridian_zero_transverse_slices {U : ℂ × ℂ → ℂ} {f c : ℂ → ℂ}
    {T Z Z₀ labels : Set ℂ} {z₀ b₀ : ℂ}
    (hU : AnalyticOnNhd ℂ U (T ×ˢ Z)) (hf : AnalyticOnNhd ℂ f Z₀)
    (hc : AnalyticOnNhd ℂ c Z₀) (hsub : Z₀ ⊆ Z) (hT : IsPreconnected T)
    (hZ₀ : IsPreconnected Z₀) (hz₀ : z₀ ∈ Z₀)
    (hacc : AccPt b₀ (𝓟 labels))
    (hchart : ∀ b ∈ labels, ∀ z ∈ Z₀, f z + c z * b ∈ T)
    (hcenter : ∀ z ∈ Z₀, c z ≠ 0 → f z + c z * b₀ ∈ T)
    (hzeros : ∀ b ∈ labels, ∃ᶠ z in 𝓝[≠] z₀, U (f z + c z * b, z) = 0) :
    ∀ z ∈ Z₀, c z ≠ 0 → ∀ t ∈ T, U (t, z) = 0 := by
  have hgraph (b : ℂ) (hb : b ∈ labels) : EqOn (fun z => U (f z + c z * b, z)) 0 Z₀ := by
    have ha : AnalyticOnNhd ℂ (fun z : ℂ => (f z + c z * b, z)) Z₀ :=
      (hf.add (hc.mul analyticOnNhd_const)).prod analyticOnNhd_id
    have hm : MapsTo (fun z : ℂ => (f z + c z * b, z)) Z₀ (T ×ˢ Z) :=
      fun z hz => ⟨hchart b hb z hz, hsub hz⟩
    exact (hU.comp ha hm).eqOn_zero_of_preconnected_of_frequently_eq_zero
      hZ₀ hz₀ (hzeros b hb)
  intro z hz hnz
  have ha : AnalyticOnNhd ℂ (fun t : ℂ => (t, z)) T :=
    analyticOnNhd_id.prod analyticOnNhd_const
  have hm : MapsTo (fun t : ℂ => (t, z)) T (T ×ˢ Z) :=
    fun _ ht => ⟨ht, hsub hz⟩
  have hb : ∃ᶠ b in 𝓝[≠] b₀, b ∈ labels := accPt_iff_frequently_nhdsNE.mp hacc
  have hzfreq : ∃ᶠ t in 𝓝[≠] (f z + c z * b₀), U (t, z) = 0 :=
    (essentialMeridian_affine_tendsto_nhdsNE (a := f z) (b₀ := b₀) hnz).frequently
      (hb.mono fun b hbl => hgraph b hbl hz)
  exact (hU.comp ha hm).eqOn_zero_of_preconnected_of_frequently_eq_zero
    hT (hcenter z hz hnz) hzfreq

/-- Transverse zero slices on an accumulating longitudinal set determine the
whole function on the larger preconnected longitudinal domain. -/
theorem essentialMeridian_eqOn_product_of_zero_slices {U : ℂ × ℂ → ℂ}
    {T Z slices : Set ℂ} {z₀ : ℂ}
    (hU : AnalyticOnNhd ℂ U (T ×ˢ Z)) (hZ : IsPreconnected Z) (hz₀ : z₀ ∈ Z)
    (hfreq : ∃ᶠ z in 𝓝[≠] z₀, z ∈ slices)
    (hzero : ∀ z ∈ slices, ∀ t ∈ T, U (t, z) = 0) :
    EqOn U 0 (T ×ˢ Z) := by
  rintro ⟨t,z⟩ ⟨ht,hz⟩
  have ha : AnalyticOnNhd ℂ (fun w : ℂ => (t, w)) Z :=
    analyticOnNhd_const.prod analyticOnNhd_id
  have hm : MapsTo (fun w : ℂ => (t, w)) Z (T ×ˢ Z) :=
    fun _ hw => ⟨ht, hw⟩
  exact (hU.comp ha hm).eqOn_zero_of_preconnected_of_frequently_eq_zero
    hZ hz₀ (hfreq.mono fun w hw => hzero w hw t ht) hz

/-- The complete two-variable continuation from an open graph disk
to the larger product, provided the affine slope at the accumulation
height is nonzero. -/
theorem essentialMeridian_eqOn_product_of_zero_graphs {U : ℂ × ℂ → ℂ} {f c : ℂ → ℂ}
    {T Z Z₀ labels : Set ℂ} {z₀ b₀ : ℂ}
    (hU : AnalyticOnNhd ℂ U (T ×ˢ Z)) (hf : AnalyticOnNhd ℂ f Z₀)
    (hc : AnalyticOnNhd ℂ c Z₀) (hsub : Z₀ ⊆ Z)
    (hT : IsPreconnected T) (hZ : IsPreconnected Z) (hZ₀ : IsPreconnected Z₀)
    (hopen : IsOpen Z₀) (hz₀ : z₀ ∈ Z₀) (hc₀ : c z₀ ≠ 0)
    (hacc : AccPt b₀ (𝓟 labels))
    (hchart : ∀ b ∈ labels, ∀ z ∈ Z₀, f z + c z * b ∈ T)
    (hcenter : ∀ z ∈ Z₀, c z ≠ 0 → f z + c z * b₀ ∈ T)
    (hzeros : ∀ b ∈ labels, ∃ᶠ z in 𝓝[≠] z₀, U (f z + c z * b, z) = 0) :
    EqOn U 0 (T ×ˢ Z) := by
  have hs := essentialMeridian_zero_transverse_slices hU hf hc hsub hT hZ₀ hz₀
    hacc hchart hcenter hzeros
  have hmem : ∀ᶠ z in 𝓝 z₀, z ∈ Z₀ := hopen.mem_nhds hz₀
  have hne : ∀ᶠ z in 𝓝 z₀, c z ≠ 0 := (hc z₀ hz₀).continuousAt.eventually_ne hc₀
  have hev : ∀ᶠ z in 𝓝[≠] z₀, z ∈ Z₀ ∧ c z ≠ 0 :=
    (hmem.and hne).filter_mono nhdsWithin_le_nhds
  exact essentialMeridian_eqOn_product_of_zero_slices hU hZ (hsub hz₀) hev.frequently
    (fun z hz => hs z hz.1 hz.2)

/-- Periodic exponential shifts give the same graph label at each
height generated by an integer shift. -/
theorem essentialMeridian_exp_add_period (w : ℂ) (j : ℤ) :
    Complex.exp (w + (j : ℂ) * (2 * (Real.pi : ℂ) * Complex.I)) = Complex.exp w := by
  rw [Complex.exp_add, Complex.exp_int_mul_two_pi_mul_I, mul_one]

end InverseScattering
