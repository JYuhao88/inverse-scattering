module

public import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
public import Mathlib.MeasureTheory.Integral.Prod
public import Mathlib.MeasureTheory.Measure.Haar.InnerProductSpace
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Horizontal translation energy across a nodal bridge -/

public section

open MeasureTheory Set
open scoped Interval

namespace InverseScattering

/-- Cauchy--Schwarz for an interval integral, proved by integrating a centered square. -/
theorem nodalBridge_interval_integral_sq_le
    {g : ℝ → ℝ} {l r : ℝ} (hlr : l < r) (hg : ContinuousOn g (Icc l r)) :
    (∫ t in l..r, g t) ^ 2 ≤ (r - l) * ∫ t in l..r, g t ^ 2 := by
  let c := (∫ t in l..r, g t) / (r - l)
  have hG : IntervalIntegrable g volume l r :=
    (by simpa [uIcc_of_le hlr.le] using hg : ContinuousOn g (uIcc l r)).intervalIntegrable
  have hG2 : IntervalIntegrable (fun t => g t ^ 2) volume l r := by
    apply ContinuousOn.intervalIntegrable
    change ContinuousOn (g ^ 2) (uIcc l r)
    rw [uIcc_of_le hlr.le]
    exact hg.pow 2
  have hGC : IntervalIntegrable (fun t => (2 * c) * g t) volume l r := hG.const_mul _
  have hPos : 0 ≤ ∫ t in l..r, (g t - c) ^ 2 :=
    intervalIntegral.integral_nonneg hlr.le fun t _ => sq_nonneg (g t - c)
  have hCenter : (r - l) * c = ∫ t in l..r, g t :=
    mul_div_cancel₀ _ (sub_ne_zero.mpr hlr.ne')
  rw [show (fun t => (g t - c) ^ 2) =
      (fun t => (g t ^ 2 - (2 * c) * g t) + c ^ 2) by ext; ring,
    intervalIntegral.integral_add (hG2.sub hGC) (intervalIntegrable_const),
    intervalIntegral.integral_sub hG2 hGC, intervalIntegral.integral_const_mul,
    intervalIntegral.integral_const, smul_eq_mul] at hPos
  have hMul := mul_nonneg (sub_nonneg.mpr hlr.le) hPos
  nlinarith [congrArg (fun x : ℝ => x ^ 2) hCenter,
    congrArg (fun x : ℝ => x * (∫ t in l..r, g t)) hCenter]

/-- The actual two-point bound on a real line, from the fundamental theorem of calculus. -/
theorem nodalBridge_line_sq_le
    {f g : ℝ → ℝ} {l r : ℝ} (hlr : l < r)
    (hf : ∀ t ∈ Icc l r, HasDerivAt f (g t) t) (hg : ContinuousOn g (Icc l r)) :
    f l ^ 2 ≤ 2 * f r ^ 2 + 2 * (r - l) * ∫ t in l..r, g t ^ 2 := by
  have hg' : ContinuousOn g (uIcc l r) := by simpa [uIcc_of_le hlr.le] using hg
  have hFTC := intervalIntegral.integral_eq_sub_of_hasDerivAt
    (fun x hx => hf x (by simpa [uIcc_of_le hlr.le] using hx)) hg'.intervalIntegrable
  have hCS := nodalBridge_interval_integral_sq_le hlr hg
  rw [hFTC] at hCS
  nlinarith [sq_nonneg (2 * f r - f l)]

/-- A measurable bridge cross section whose translate is outside the bridge has
its mass bounded by the outside mass and the full directional derivative energy.
This uses translation invariance and actual Fubini. -/
theorem nodalBridge_translation_mass_le
    {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [MeasurableSpace E] [BorelSpace E] [SecondCountableTopology E]
    (μ : Measure E) [SFinite μ] [μ.IsAddRightInvariant]
    {f g : E → ℝ} {S : Set E} {e : E} {w : ℝ} (hw : 0 < w)
    (hg : Continuous g) (hf2 : Integrable (fun x => f x ^ 2) μ)
    (hg2 : Integrable (fun x => g x ^ 2) μ)
    (hderiv : ∀ x t, HasDerivAt (fun s : ℝ => f (x + s • e)) (g (x + t • e)) t)
    (hshift : (fun x => x + w • e) '' S ⊆ Sᶜ) :
    (∫ x in S, f x ^ 2 ∂μ) ≤
      2 * (∫ x in Sᶜ, f x ^ 2 ∂μ) + 2 * w ^ 2 * (∫ x, g x ^ 2 ∂μ) := by
  let ν : Measure ℝ := volume.restrict (Ioc 0 w)
  let q (x : E) (t : ℝ) := g (x + t • e) ^ 2
  have hq (t : ℝ) : Integrable (fun x => q x t) μ :=
    ((measurePreserving_add_right μ (t • e)).integrable_comp_emb
      (MeasurableEquiv.addRight (t • e)).measurableEmbedding).mpr hg2
  have hqInt (t : ℝ) : (∫ x, q x t ∂μ) = ∫ x, g x ^ 2 ∂μ :=
    (measurePreserving_add_right μ (t • e)).integral_comp
      (MeasurableEquiv.addRight (t • e)).measurableEmbedding (fun x => g x ^ 2)
  have hqProd : Integrable (Function.uncurry q) (μ.prod ν) := by
    have hcont : Continuous (Function.uncurry q) := by
      exact (hg.comp (continuous_fst.add (continuous_snd.smul continuous_const))).pow 2
    refine (integrable_prod_iff' hcont.aestronglyMeasurable).mpr
      ⟨Filter.Eventually.of_forall hq, ?_⟩
    have hnorm (x : E) (t : ℝ) : ‖Function.uncurry q (x, t)‖ = q x t :=
      Real.norm_of_nonneg (sq_nonneg _)
    simp_rw [hnorm, hqInt]
    exact integrable_const _
  have hqProdS : Integrable (Function.uncurry q) ((μ.restrict S).prod ν) :=
    hqProd.mono_measure (Measure.prod_mono Measure.restrict_le_self le_rfl)
  have hqFubini :
      (∫ x in S, ∫ t, q x t ∂ν ∂μ) ≤ w * (∫ x, g x ^ 2 ∂μ) := by
    calc
      _ = ∫ t, ∫ x in S, q x t ∂μ ∂ν := integral_integral_swap hqProdS
      _ ≤ ∫ t, ∫ x, q x t ∂μ ∂ν := by
        apply integral_mono hqProdS.swap.integral_prod_left hqProd.swap.integral_prod_left
        intro t
        exact setIntegral_le_integral (hq t) (Filter.Eventually.of_forall fun _ => sq_nonneg _)
      _ = w * (∫ x, g x ^ 2 ∂μ) := by
        simp only [hqInt, ν, integral_const, measureReal_restrict_apply_univ,
          Real.volume_real_Ioc, sub_zero, max_eq_left hw.le, smul_eq_mul]
  have hfshift : Integrable (fun x => f (x + w • e) ^ 2) μ :=
    ((measurePreserving_add_right μ (w • e)).integrable_comp_emb
      (MeasurableEquiv.addRight (w • e)).measurableEmbedding).mpr hf2
  have hmass : (∫ x in S, f (x + w • e) ^ 2 ∂μ) ≤ ∫ x in Sᶜ, f x ^ 2 ∂μ := by
    rw [← (measurePreserving_add_right μ (w • e)).setIntegral_image_emb
      (MeasurableEquiv.addRight (w • e)).measurableEmbedding (fun x => f x ^ 2) S]
    exact setIntegral_mono_set hf2.integrableOn
      (Filter.Eventually.of_forall fun _ => sq_nonneg _)
      (Filter.Eventually.of_forall hshift)
  have hpoint (x : E) : f x ^ 2 ≤
      2 * f (x + w • e) ^ 2 + (2 * w) * ∫ t, q x t ∂ν := by
    have h := nodalBridge_line_sq_le hw (f := fun s : ℝ => f (x + s • e))
      (fun t _ => hderiv x t) (hg.comp
        (continuous_const.add (continuous_id.smul continuous_const))).continuousOn
    simpa [intervalIntegral.integral_of_le hw.le, ν, q, sub_zero] using h
  have hqS : Integrable (fun x => ∫ t, q x t ∂ν) (μ.restrict S) := hqProdS.integral_prod_left
  have htot : (∫ x in S, f x ^ 2 ∂μ) ≤
      ∫ x in S, 2 * f (x + w • e) ^ 2 + (2 * w) * (∫ t, q x t ∂ν) ∂μ :=
    integral_mono hf2.integrableOn
      ((hfshift.integrableOn.const_mul 2).add (hqS.const_mul (2 * w))) hpoint
  rw [integral_add (hfshift.integrableOn.const_mul 2)
    (hqS.const_mul (2 * w)), integral_const_mul, integral_const_mul] at htot
  nlinarith [mul_le_mul_of_nonneg_left hqFubini (show 0 ≤ 2 * w by linarith)]

/-- Translating an open projected disk by twice its radius in a unit transverse
direction moves it into the complementary region. -/
theorem nodalBridge_projectedDisk_shift_subset_compl
    {E V : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [NormedAddCommGroup V] [NormedSpace ℝ V]
    (P : E →L[ℝ] V) {e : E} {a : ℝ} (ha : 0 < a) (he : ‖P e‖ = 1) :
    (fun x => x + (2 * a) • e) '' {x | ‖P x‖ < a} ⊆ {x | ‖P x‖ < a}ᶜ := by
  rintro _ ⟨x, hx, rfl⟩
  change ‖P x‖ < a at hx
  change ¬ ‖P (x + (2 * a) • e)‖ < a
  have hnorm : ‖P (x + (2 * a) • e) - P x‖ = 2 * a := by
    rw [map_add, add_sub_cancel_left, map_smul, norm_smul, Real.norm_eq_abs,
      abs_of_pos (by linarith : 0 < 2 * a), he, mul_one]
  have htri := norm_sub_le (P (x + (2 * a) • e)) (P x)
  linarith

/-- Combining the shifted bridge mass bound with a vertical strip Poincaré bound. -/
theorem nodalBridge_mass_le_energy
    {inside outside Ez Ex k : ℝ} (hk : 0 < k) (hEz : 0 ≤ Ez)
    (hOutside : outside ≤ (4 / (25 * k ^ 2)) * Ez)
    (hInside : inside ≤ 2 * outside + (1 / (2 * k ^ 2)) * Ex) :
    2 * k ^ 2 * (inside + outside) ≤ Ez + Ex := by
  have hk2 : 0 < k ^ 2 := sq_pos_of_pos hk
  have hOut : (25 * k ^ 2) * outside ≤ 4 * Ez := by
    have h := (le_div_iff₀ (mul_pos (by norm_num) hk2)).mp
      (show outside ≤ (4 * Ez) / (25 * k ^ 2) by
        convert hOutside using 1
        ring)
    linarith
  have hIn : (2 * k ^ 2) * inside ≤ (2 * k ^ 2) * (2 * outside) + Ex := by
    have hx : inside - 2 * outside ≤ Ex / (2 * k ^ 2) := by
      rw [show Ex / (2 * k ^ 2) = (1 / (2 * k ^ 2)) * Ex by ring]
      linarith
    have h := (le_div_iff₀ (mul_pos (by norm_num) hk2)).mp hx
    nlinarith
  nlinarith

/-- On the projected tube of radius \(1/(4k)\), the bridge mass and an available
vertical strip estimate on its complement give the full gap \(2k^2\). -/
theorem nodalBridge_projectedDisk_energy
    {E V : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [NormedAddCommGroup V] [NormedSpace ℝ V]
    [MeasurableSpace E] [BorelSpace E] [SecondCountableTopology E]
    (μ : Measure E) [SFinite μ] [μ.IsAddRightInvariant]
    (P : E →L[ℝ] V) {f g : E → ℝ} {e : E} {k Ez : ℝ}
    (hk : 0 < k) (hEz : 0 ≤ Ez) (he : ‖P e‖ = 1)
    (hg : Continuous g) (hf2 : Integrable (fun x => f x ^ 2) μ)
    (hg2 : Integrable (fun x => g x ^ 2) μ)
    (hderiv : ∀ x t, HasDerivAt (fun s : ℝ => f (x + s • e)) (g (x + t • e)) t)
    (hOutside : (∫ x in {x | ‖P x‖ < 1 / (4 * k)}ᶜ, f x ^ 2 ∂μ) ≤
      (4 / (25 * k ^ 2)) * Ez) :
    2 * k ^ 2 * (∫ x, f x ^ 2 ∂μ) ≤ Ez + ∫ x, g x ^ 2 ∂μ := by
  let a := 1 / (4 * k)
  let S : Set E := {x | ‖P x‖ < a}
  have ha : 0 < a := div_pos one_pos (mul_pos (by norm_num) hk)
  have hMeas : MeasurableSet S := (isOpen_lt P.continuous.norm continuous_const).measurableSet
  have hInside := nodalBridge_translation_mass_le μ (f := f) (S := S)
    (show 0 < 2 * a by linarith) hg hf2 hg2 hderiv
    (nodalBridge_projectedDisk_shift_subset_compl P ha he)
  have hcoeff : 2 * (2 * a) ^ 2 = 1 / (2 * k ^ 2) := by
    dsimp [a]
    field_simp
    norm_num
  rw [hcoeff] at hInside
  change (∫ x in Sᶜ, f x ^ 2 ∂μ) ≤ (4 / (25 * k ^ 2)) * Ez at hOutside
  have hGap := nodalBridge_mass_le_energy hk hEz hOutside hInside
  rw [integral_add_compl hMeas hf2] at hGap
  exact hGap

end InverseScattering
