module

public import Mathlib.MeasureTheory.Integral.Bochner.Set
import Mathlib.MeasureTheory.Measure.OpenPos
import Mathlib.Topology.ContinuousOn
import Mathlib.Tactic.Ring

/-! # Two equatorial moments and a single possible sign change -/

public section

open MeasureTheory Set

set_option autoImplicit false

namespace InverseScattering

/-- If the first moment weight is positive and the ratio of the second to
the first is strictly increasing, an oriented single sign change forces a
strict positive moment against the appropriate linear combination. A common
positive weight may be absorbed into both `f` and `g`. -/
theorem moment_combo_pos_of_one_sign_change
    (μ : Measure ℝ) [μ.IsOpenPosMeasure] {a b s : ℝ} (hs : s ∈ Ioo a b)
    {f g h : ℝ → ℝ} (hf : ContinuousOn f (Ioo a b))
    (hg : ContinuousOn g (Ioo a b)) (hh : ContinuousOn h (Ioo a b))
    (hpos : ∀ x ∈ Ioo a b, 0 < f x)
    (hratio : StrictMonoOn (fun x => g x / f x) (Ioo a b))
    (hleft : ∀ x ∈ Ioo a b, x < s → h x ≤ 0)
    (hright : ∀ x ∈ Ioo a b, s < x → 0 ≤ h x)
    (hne : ∃ x ∈ Ioo a b, x ≠ s ∧ h x ≠ 0)
    (hfi : IntegrableOn (fun x => f x * h x) (Ioo a b) μ)
    (hgi : IntegrableOn (fun x => g x * h x) (Ioo a b) μ) :
    0 < (∫ x in Ioo a b, g x * h x ∂μ) - (g s / f s) *
      (∫ x in Ioo a b, f x * h x ∂μ) := by
  let c := g s / f s
  let q : ℝ → ℝ := fun x => (g x - c * f x) * h x
  have hq : ContinuousOn q (Ioo a b) := (hg.sub (continuousOn_const.mul hf)).mul hh
  have hform (x : ℝ) (hx : x ∈ Ioo a b) :
      q x = f x * ((g x / f x - c) * h x) := by
    dsimp only [q]
    rw [← mul_assoc, mul_sub, mul_comm (f x) (g x / f x),
      div_mul_cancel₀ _ (hpos x hx).ne', mul_comm (f x) c]
  have hqpos (x : ℝ) (hx : x ∈ Ioo a b) : 0 ≤ q x := by
    rw [hform x hx]
    refine mul_nonneg (hpos x hx).le ?_
    rcases lt_trichotomy x s with hxs | rfl | hsx
    · exact mul_nonneg_of_nonpos_of_nonpos
        (sub_nonpos.mpr (hratio hx hs hxs).le) (hleft x hx hxs)
    · simp [c]
    · exact mul_nonneg (sub_nonneg.mpr (hratio hs hx hsx).le) (hright x hx hsx)
  obtain ⟨x, hx, hxs, hzero⟩ := hne
  have hxq : 0 < q x := by
    rw [hform x hx]
    apply mul_pos (hpos x hx)
    rcases lt_or_gt_of_ne hxs with hxs | hsx
    · exact mul_pos_of_neg_of_neg (sub_neg.mpr (hratio hx hs hxs))
        (lt_of_le_of_ne (hleft x hx hxs) hzero)
    · exact mul_pos (sub_pos.mpr (hratio hs hx hsx))
        (lt_of_le_of_ne (hright x hx hsx) hzero.symm)
  have hqeq : q = fun x => g x * h x - c * (f x * h x) := by
    funext y
    dsimp only [q]
    ring
  have hqi : IntegrableOn q (Ioo a b) μ := hqeq.symm ▸ hgi.sub (hfi.const_mul c)
  have hopen : IsOpen (Ioo a b ∩ q ⁻¹' Ioi 0) := hq.isOpen_inter_preimage isOpen_Ioo isOpen_Ioi
  have hμ : 0 < μ (Function.support q ∩ Ioo a b) := by
    apply (hopen.measure_pos μ ⟨x, hx, hxq⟩).trans_le
    exact measure_mono fun y hy => ⟨(show 0 < q y from hy.2).ne', hy.1⟩
  have hqa : 0 ≤ᵐ[μ.restrict (Ioo a b)] q :=
    (ae_restrict_mem measurableSet_Ioo).mono hqpos
  have hint := (setIntegral_pos_iff_support_of_nonneg_ae hqa hqi).mpr hμ
  calc
    0 < (∫ x in Ioo a b, q x ∂μ) := hint
    _ = (∫ x in Ioo a b, g x * h x ∂μ) - c * (∫ x in Ioo a b, f x * h x ∂μ) := by
      rw [hqeq, integral_sub hgi (hfi.const_mul c), integral_const_mul]

/-- Two zero moments therefore preclude the specified sign pattern. -/
theorem not_two_zero_moments_of_one_sign_change
    (μ : Measure ℝ) [μ.IsOpenPosMeasure] {a b s : ℝ} (hs : s ∈ Ioo a b)
    {f g h : ℝ → ℝ} (hf : ContinuousOn f (Ioo a b))
    (hg : ContinuousOn g (Ioo a b)) (hh : ContinuousOn h (Ioo a b))
    (hpos : ∀ x ∈ Ioo a b, 0 < f x)
    (hratio : StrictMonoOn (fun x => g x / f x) (Ioo a b))
    (hleft : ∀ x ∈ Ioo a b, x < s → h x ≤ 0)
    (hright : ∀ x ∈ Ioo a b, s < x → 0 ≤ h x)
    (hne : ∃ x ∈ Ioo a b, x ≠ s ∧ h x ≠ 0)
    (hfi : IntegrableOn (fun x => f x * h x) (Ioo a b) μ)
    (hgi : IntegrableOn (fun x => g x * h x) (Ioo a b) μ)
    (hfzero : (∫ x in Ioo a b, f x * h x ∂μ) = 0)
    (hgzero : (∫ x in Ioo a b, g x * h x ∂μ) = 0) : False := by
  have ht := moment_combo_pos_of_one_sign_change μ hs hf hg hh hpos hratio hleft hright hne hfi hgi
  simp [hfzero, hgzero] at ht

end InverseScattering
