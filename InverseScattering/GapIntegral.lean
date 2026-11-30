module

public import InverseScattering.WallResidue
public import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.MeasureTheory.Integral.Bochner.Set
import Mathlib.Tactic.Ring

/-! # Divergence of the positive real integral in a narrowing wall gap -/

public noncomputable section

open Set Filter Topology MeasureTheory

set_option autoImplicit false

namespace InverseScattering

/-- The weighted real contribution from an ordered pair of wall graphs. -/
@[expose] def realWallGapIntegral (a b : ℝ) (lower upper weight : ℝ → ℝ) : ℝ :=
  ∫ x in a..b, weight x / (upper x - lower x)

/-- A finite window on which the gap is at most `D` already contributes
its length times the weight floor divided by `D`. This bound has no
smallness requirement on the gap. -/
theorem realWallGapIntegral_ge_window
    {a b u v c D : ℝ} {lower upper weight : ℝ → ℝ}
    (hau : a ≤ u) (huv : u ≤ v) (hvb : v ≤ b) (hc : 0 ≤ c)
    (hLower : ContinuousOn lower (Icc a b)) (hUpper : ContinuousOn upper (Icc a b))
    (hWeight : ContinuousOn weight (Icc a b))
    (hOrdered : ∀ x ∈ Icc a b, lower x < upper x)
    (hNonneg : ∀ x ∈ Icc a b, 0 ≤ weight x)
    (hWindow : ∀ x ∈ Icc u v, c ≤ weight x ∧ upper x - lower x ≤ D) :
    c * (v - u) / D ≤ realWallGapIntegral a b lower upper weight := by
  have hab := hau.trans (huv.trans hvb)
  have hSub : Icc u v ⊆ Icc a b := Icc_subset_Icc hau hvb
  have hF : IntegrableOn (fun x => weight x / (upper x - lower x)) (Icc a b) volume :=
    (hWeight.div (hUpper.sub hLower) (fun x hx => sub_ne_zero.mpr (hOrdered x hx).ne')).integrableOn_compact
      isCompact_Icc
  have hConst : IntegrableOn (fun _ : ℝ => c / D) (Icc u v) volume :=
    continuousOn_const.integrableOn_compact isCompact_Icc
  rw [realWallGapIntegral, intervalIntegral.integral_of_le hab, ← integral_Icc_eq_integral_Ioc]
  calc
    _ = ∫ _ in Icc u v, c / D := by
      rw [setIntegral_const, Real.volume_real_Icc_of_le huv, smul_eq_mul]
      ring
    _ ≤ ∫ x in Icc u v, weight x / (upper x - lower x) :=
      setIntegral_mono_on hConst (hF.mono_set hSub) measurableSet_Icc (by
        intro x hx
        have hpos := sub_pos.mpr (hOrdered x (hSub hx))
        exact (div_le_div_of_nonneg_left hc hpos (hWindow x hx).2).trans
          (div_le_div_of_nonneg_right (hWindow x hx).1 hpos.le))
    _ ≤ _ := setIntegral_mono_set hF
      ((ae_restrict_mem measurableSet_Icc).mono fun x hx =>
        div_nonneg (hNonneg x hx) (sub_nonneg.mpr (hOrdered x hx).le)) hSub.eventuallySubset

/-- The finite-window bound preserves the full contact order. It permits
choosing the window radius on the scale of the opening. -/
theorem realWallGapIntegral_ge_power_window
    {a b p r δ C c : ℝ} {m : ℕ} {lower upper weight : ℝ → ℝ}
    (hap : a ≤ p) (hpb : p + r ≤ b) (hr : 0 ≤ r) (hC : 0 ≤ C) (hc : 0 ≤ c)
    (hLower : ContinuousOn lower (Icc a b)) (hUpper : ContinuousOn upper (Icc a b))
    (hWeight : ContinuousOn weight (Icc a b))
    (hOrdered : ∀ x ∈ Icc a b, lower x < upper x)
    (hNonneg : ∀ x ∈ Icc a b, 0 ≤ weight x)
    (hLocal : ∀ x ∈ Icc p (p + r),
      c ≤ weight x ∧ upper x - lower x ≤ δ + C * |x - p| ^ m) :
    c * r / (δ + C * r ^ m) ≤ realWallGapIntegral a b lower upper weight := by
  have hw := realWallGapIntegral_ge_window (D := δ + C * r ^ m)
    hap (show p ≤ p + r by linarith) hpb hc
    hLower hUpper hWeight hOrdered hNonneg (by
      intro x hx
      refine ⟨(hLocal x hx).1, (hLocal x hx).2.trans ?_⟩
      have h0 := sub_nonneg.mpr hx.1
      rw [abs_of_nonneg h0]
      exact add_le_add le_rfl (mul_le_mul_of_nonneg_left
        (pow_le_pow_left₀ h0 (by linarith [hx.2]) m) hC))
  simpa only [add_sub_cancel_left] using hw

private theorem integral_affine_gap
    {p r δ C c : ℝ} (hr : 0 ≤ r) (hδ : 0 < δ) (hC : 0 < C) :
    (∫ x in Icc p (p + r), c / (δ + C * (x - p))) =
      (c / C) * Real.log ((δ + C * r) / δ) := by
  rw [integral_Icc_eq_integral_Ioc, ← intervalIntegral.integral_of_le (by linarith : p ≤ p + r)]
  simp_rw [div_eq_mul_inv]
  rw [intervalIntegral.integral_const_mul]
  have hFun : (fun x : ℝ => (δ + C * (x - p))⁻¹) =
      (fun x : ℝ => (C * x + (δ - C * p))⁻¹) := by
    funext x
    congr 1
    ring
  rw [hFun, intervalIntegral.integral_comp_mul_add (fun x : ℝ => x⁻¹) hC.ne',
    show C * p + (δ - C * p) = δ by ring,
    show C * (p + r) + (δ - C * p) = δ + C * r by ring,
    integral_inv_of_pos hδ (by positivity), smul_eq_mul]
  simp only [div_eq_mul_inv, mul_assoc]

/-- A positive ordered wall gap bounded by a contact model of any positive
integer order gives a logarithmic lower bound. Both walls may vary.
The weight only needs a positive floor on the contact window. -/
theorem realWallGapIntegral_ge_log_right
    {a b p r δ C c : ℝ} {m : ℕ} {lower upper weight : ℝ → ℝ}
    (hap : a ≤ p) (hpb : p + r ≤ b) (hr : 0 < r) (hr₁ : r ≤ 1)
    (hδ : 0 < δ) (hC : 0 < C) (hc : 0 < c) (hm : m ≠ 0)
    (hLower : ContinuousOn lower (Icc a b)) (hUpper : ContinuousOn upper (Icc a b))
    (hWeight : ContinuousOn weight (Icc a b))
    (hOrdered : ∀ x ∈ Icc a b, lower x < upper x)
    (hNonneg : ∀ x ∈ Icc a b, 0 ≤ weight x)
    (hLocal : ∀ x ∈ Icc p (p + r),
      c ≤ weight x ∧ upper x - lower x ≤ δ + C * |x - p| ^ m) :
    (c / C) * Real.log ((δ + C * r) / δ) ≤ realWallGapIntegral a b lower upper weight := by
  have hab : a ≤ b := by linarith
  have hSub : Icc p (p + r) ⊆ Icc a b := Icc_subset_Icc hap hpb
  have hF : IntegrableOn (fun x => weight x / (upper x - lower x)) (Icc a b) volume :=
    (hWeight.div (hUpper.sub hLower) (fun x hx => sub_ne_zero.mpr (hOrdered x hx).ne')).integrableOn_compact
      isCompact_Icc
  have hDen (x : ℝ) (hx : x ∈ Icc p (p + r)) : 0 < δ + C * (x - p) :=
    add_pos_of_pos_of_nonneg hδ (mul_nonneg hC.le (sub_nonneg.mpr hx.1))
  have hG : IntegrableOn (fun x => c / (δ + C * (x - p))) (Icc p (p + r)) volume :=
    (continuousOn_const.div
      (continuousOn_const.add (continuousOn_const.mul (continuousOn_id.sub continuousOn_const)))
      (fun x hx => (hDen x hx).ne')).integrableOn_compact isCompact_Icc
  rw [← integral_affine_gap hr.le hδ hC, realWallGapIntegral,
    intervalIntegral.integral_of_le hab, ← integral_Icc_eq_integral_Ioc]
  calc
    _ ≤ ∫ x in Icc p (p + r), weight x / (upper x - lower x) :=
      setIntegral_mono_on hG (hF.mono_set hSub) measurableSet_Icc (by
        intro x hx
        have h0 := sub_nonneg.mpr hx.1
        have hpow : |x - p| ^ m ≤ x - p := by
          rw [abs_of_nonneg h0]
          exact pow_le_of_le_one h0 (by linarith [hx.2]) hm
        have hH : upper x - lower x ≤ δ + C * (x - p) :=
          (hLocal x hx).2.trans (add_le_add le_rfl (mul_le_mul_of_nonneg_left hpow hC.le))
        have hpos := sub_pos.mpr (hOrdered x (hSub hx))
        exact (div_le_div_of_nonneg_left hc.le hpos hH).trans
          (div_le_div_of_nonneg_right (hLocal x hx).1 hpos.le))
    _ ≤ _ := setIntegral_mono_set hF
      ((ae_restrict_mem measurableSet_Icc).mono fun x hx =>
        div_nonneg (hNonneg x hx) (sub_nonneg.mpr (hOrdered x hx).le)) hSub.eventuallySubset

private theorem tendsto_wallGapIntegral_atTop_right
    {J : Type*} {l : Filter J} {a b p C c ρ : ℝ} {m : ℕ}
    {lower upper weight : J → ℝ → ℝ} {δ : J → ℝ}
    (ha : a ≤ p) (hb : p < b) (hρ : 0 < ρ) (hC : 0 < C) (hc : 0 < c)
    (hm : m ≠ 0) (hδ : Tendsto δ l (𝓝[>] (0 : ℝ)))
    (hReg : ∀ᶠ j in l, ContinuousOn (lower j) (Icc a b) ∧
      ContinuousOn (upper j) (Icc a b) ∧ ContinuousOn (weight j) (Icc a b))
    (hPos : ∀ᶠ j in l, ∀ x ∈ Icc a b, lower j x < upper j x ∧ 0 ≤ weight j x)
    (hNear : ∀ᶠ j in l, ∀ x ∈ Icc a b, |x - p| ≤ ρ →
      c ≤ weight j x ∧ upper j x - lower j x ≤ δ j + C * |x - p| ^ m) :
    Tendsto (fun j => realWallGapIntegral a b (lower j) (upper j) (weight j)) l atTop := by
  let r := min (min ρ 1) (b - p)
  have hr : 0 < r := lt_min (lt_min hρ zero_lt_one) (sub_pos.mpr hb)
  have hr₁ : r ≤ 1 := (min_le_left _ _).trans (min_le_right _ _)
  have hrρ : r ≤ ρ := (min_le_left _ _).trans (min_le_left _ _)
  have hrb : p + r ≤ b := by have hh : r ≤ b - p := min_le_right _ _; linarith
  have hδpos : ∀ᶠ j in l, 0 < δ j := hδ.eventually self_mem_nhdsWithin
  have hInv : Tendsto (fun j => (C * r) / δ j) l atTop := by
    simpa only [div_eq_mul_inv, Pi.inv_apply] using
      (hδ.inv_tendsto_nhdsGT_zero.const_mul_atTop (mul_pos hC hr))
  have hRatio : Tendsto (fun j => (δ j + C * r) / δ j) l atTop := by
    refine tendsto_atTop_mono' l ?_ hInv
    exact hδpos.mono fun j hj =>
      div_le_div_of_nonneg_right (by linarith) hj.le
  have hLog : Tendsto (fun j => (c / C) * Real.log ((δ j + C * r) / δ j)) l atTop :=
    (Real.tendsto_log_atTop.comp hRatio).const_mul_atTop (div_pos hc hC)
  refine tendsto_atTop_mono' l ?_ hLog
  filter_upwards [hδpos, hReg, hPos, hNear] with j hδj hRegj hPosj hNearj
  apply realWallGapIntegral_ge_log_right (m := m) ha hrb hr hr₁ hδj hC hc hm
    hRegj.1 hRegj.2.1 hRegj.2.2 (fun x hx => (hPosj x hx).1) (fun x hx => (hPosj x hx).2)
  intro x hx
  have hSub := Icc_subset_Icc ha hrb hx
  apply hNearj x hSub
  rw [abs_of_nonneg (sub_nonneg.mpr hx.1)]
  linarith [hx.2]

/-- The weighted real integral diverges near a contact anywhere in a
nondegenerate closed interval. The result includes endpoint contacts and
arbitrary filters of strictly ordered continuous graphs. -/
theorem tendsto_wallGapIntegral_atTop
    {J : Type*} {l : Filter J} {a b p C c ρ : ℝ} {m : ℕ}
    {lower upper weight : J → ℝ → ℝ} {δ : J → ℝ}
    (hab : a < b) (hp : p ∈ Icc a b) (hρ : 0 < ρ) (hC : 0 < C) (hc : 0 < c)
    (hm : m ≠ 0) (hδ : Tendsto δ l (𝓝[>] (0 : ℝ)))
    (hReg : ∀ᶠ j in l, ContinuousOn (lower j) (Icc a b) ∧
      ContinuousOn (upper j) (Icc a b) ∧ ContinuousOn (weight j) (Icc a b))
    (hPos : ∀ᶠ j in l, ∀ x ∈ Icc a b, lower j x < upper j x ∧ 0 ≤ weight j x)
    (hNear : ∀ᶠ j in l, ∀ x ∈ Icc a b, |x - p| ≤ ρ →
      c ≤ weight j x ∧ upper j x - lower j x ≤ δ j + C * |x - p| ^ m) :
    Tendsto (fun j => realWallGapIntegral a b (lower j) (upper j) (weight j)) l atTop := by
  by_cases hb : p < b
  · exact tendsto_wallGapIntegral_atTop_right hp.1 hb hρ hC hc hm hδ hReg hPos hNear
  have hpa : a < p := by linarith [hp.2]
  have hn (x : ℝ) (hx : x ∈ Icc (-b) (-a)) : -x ∈ Icc a b :=
    ⟨by linarith [hx.2], by linarith [hx.1]⟩
  have hReg' : ∀ᶠ j in l,
      ContinuousOn (fun x => lower j (-x)) (Icc (-b) (-a)) ∧
      ContinuousOn (fun x => upper j (-x)) (Icc (-b) (-a)) ∧
      ContinuousOn (fun x => weight j (-x)) (Icc (-b) (-a)) :=
    hReg.mono fun j hj => ⟨hj.1.comp continuous_neg.continuousOn hn,
      hj.2.1.comp continuous_neg.continuousOn hn, hj.2.2.comp continuous_neg.continuousOn hn⟩
  have h := tendsto_wallGapIntegral_atTop_right (p := -p) (neg_le_neg hp.2) (neg_lt_neg hpa)
    hρ hC hc hm hδ hReg' (hPos.mono fun j hj x hx => hj (-x) (hn x hx)) (hNear.mono ?_)
  · refine h.congr fun j => ?_
    unfold realWallGapIntegral
    simpa only [neg_neg] using intervalIntegral.integral_comp_neg
      (fun x => weight j x / (upper j x - lower j x)) (a := -b) (b := -a)
  · intro j hj x hx hClose
    have hd : |-x - p| = |x - -p| := by rw [show -x - p = -(x - -p) by ring, abs_neg]
    rw [← hd] at hClose ⊢
    exact hj (-x) (hn x hx) hClose

/-- Independent uniform perturbations of the two walls give the contact
model with the sum of their errors. A positive lower bound for the varying
weight near the limiting contact is sufficient. -/
theorem tendsto_wallGapIntegral_atTop_of_two_wall_perturbations
    {J : Type*} {l : Filter J} {a b p C c ρ : ℝ} {m : ℕ}
    {lower upper weight : J → ℝ → ℝ} {lower₀ upper₀ : ℝ → ℝ} {ε₁ ε₂ : J → ℝ}
    (hab : a < b) (hp : p ∈ Icc a b) (hρ : 0 < ρ) (hC : 0 < C) (hc : 0 < c)
    (hm : m ≠ 0) (hε : Tendsto (fun j => ε₁ j + ε₂ j) l (𝓝 (0 : ℝ)))
    (hReg : ∀ᶠ j in l, ContinuousOn (lower j) (Icc a b) ∧
      ContinuousOn (upper j) (Icc a b) ∧ ContinuousOn (weight j) (Icc a b))
    (hPos : ∀ᶠ j in l, ∀ x ∈ Icc a b, lower j x < upper j x ∧ 0 ≤ weight j x)
    (hModel : ∀ x ∈ Icc a b, |x - p| ≤ ρ → upper₀ x - lower₀ x ≤ C * |x - p| ^ m)
    (hNear : ∀ᶠ j in l, ∀ x ∈ Icc a b, |x - p| ≤ ρ →
      c ≤ weight j x ∧ |lower j x - lower₀ x| ≤ ε₁ j ∧ |upper j x - upper₀ x| ≤ ε₂ j) :
    Tendsto (fun j => realWallGapIntegral a b (lower j) (upper j) (weight j)) l atTop := by
  have hEnvelope : ∀ᶠ j in l, ∀ x ∈ Icc a b, |x - p| ≤ ρ →
      c ≤ weight j x ∧ upper j x - lower j x ≤ (ε₁ j + ε₂ j) + C * |x - p| ^ m :=
    hNear.mono fun j hj x hx hClose => by
    obtain ⟨hw, hlo, hup⟩ := hj x hx hClose
    refine ⟨hw, ?_⟩
    linarith [(abs_le.mp hlo).1, (abs_le.mp hup).2, hModel x hx hClose]
  have hBudget : Tendsto (fun j => ε₁ j + ε₂ j) l (𝓝[>] (0 : ℝ)) := by
    apply tendsto_nhdsWithin_iff.mpr
    refine ⟨hε, ?_⟩
    filter_upwards [hPos, hEnvelope] with j hj hEnv
    have hg := (hEnv p hp (by simpa only [sub_self, abs_zero] using hρ.le)).2
    simp only [sub_self, abs_zero, zero_pow hm, mul_zero, add_zero] at hg
    exact (sub_pos.mpr (hj p hp).1).trans_le hg
  exact tendsto_wallGapIntegral_atTop hab hp hρ hC hc hm hBudget hReg hPos hEnvelope

/-- A divergent real segment contradicts any uniform complex arc bound
when the contour identity requires the total real part to vanish. -/
theorem eventually_wallGapContour_re_pos
    {J : Type*} {l : Filter J} {a b M : ℝ}
    {lower upper weight : J → ℝ → ℝ} {arc : J → ℂ}
    (hGap : Tendsto (fun j => realWallGapIntegral a b (lower j) (upper j) (weight j)) l atTop)
    (hArc : ∀ᶠ j in l, ‖arc j‖ ≤ M) :
    ∀ᶠ j in l, 0 < ((realWallGapIntegral a b (lower j) (upper j) (weight j) : ℂ) + arc j).re := by
  filter_upwards [hGap.eventually (eventually_gt_atTop M), hArc] with j hj hjArc
  exact wallContour_re_pos_of_segment_dominates (hjArc.trans_lt hj)

end InverseScattering
