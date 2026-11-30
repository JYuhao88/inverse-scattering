module

public import Mathlib.Analysis.Analytic.IsolatedZeros
public import Mathlib.Analysis.SpecialFunctions.Complex.Log
public import Mathlib.Topology.Maps.Proper.CompactlyGenerated
import Mathlib.Analysis.Normed.Group.Bounded
import Mathlib.Tactic.Linarith

/-! # Proper meridional projection and the one-variable analytic alternative -/

public section

open Set Filter Topology Metric
open scoped Topology

set_option autoImplicit false

namespace InverseScattering

/-- A closed relation has proper first projection if, over each compact part
of the base, its second coordinates stay in a common compact set. -/
theorem isProperMap_fst_of_compact_fiber_bounds {X Y : Type*}
    [TopologicalSpace X] [T2Space X] [CompactlyCoherentSpace X] [TopologicalSpace Y]
    {Z : Set (X × Y)} (hZ : IsClosed Z)
    (hBounds : ∀ K : Set X, IsCompact K → ∃ L : Set Y, IsCompact L ∧
      ∀ p ∈ Z, p.1 ∈ K → p.2 ∈ L) :
    IsProperMap (fun p : Z => p.val.1) := by
  refine isProperMap_iff_isCompact_preimage.mpr
    ⟨continuous_fst.comp continuous_subtype_val, ?_⟩
  intro K hK
  obtain ⟨L, hL, hb⟩ := hBounds K hK
  have hComp : IsCompact (Z ∩ Prod.fst ⁻¹' K) :=
    (hK.prod hL).of_isClosed_subset (hZ.inter (hK.isClosed.preimage continuous_fst))
      (fun p hp => ⟨hp.2, hb p hp.1 hp.2⟩)
  have hVal : IsClosed (range (Subtype.val : Z → X × Y)) := by
    rwa [Subtype.range_val]
  have hPre := IsInducing.subtypeVal.isCompact_preimage hVal hComp
  convert hPre using 1
  ext p
  simp

/-- Over a complex base domain, a uniform transverse norm bound on bounded
strips makes the first projection of the closed relation proper. -/
theorem isProperMap_meridional_of_strip_bound {U : Set ℂ} {Z : Set (U × ℂ)}
    (hZ : IsClosed Z) (hBounds : ∀ R : ℝ, ∃ C : ℝ, ∀ p ∈ Z,
      ‖(p.1 : ℂ)‖ ≤ R → ‖p.2‖ ≤ C) :
    IsProperMap (fun p : Z => p.val.1) := by
  apply isProperMap_fst_of_compact_fiber_bounds hZ
  intro K hK
  obtain ⟨R, _, hR⟩ := (hK.image (continuous_subtype_val : Continuous ((↑) : U → ℂ))).isBounded.exists_pos_norm_le
  obtain ⟨C, hC⟩ := hBounds R
  refine ⟨closedBall 0 C, isCompact_closedBall _ _, fun p hp hk => ?_⟩
  simpa only [mem_closedBall, dist_zero_right] using hC p hp (hR _ ⟨p.1, hk, rfl⟩)

/-- The transverse variable may lie in the punctured plane. In that case
a positive lower radius bound, as well as an upper bound, yields properness. -/
theorem isProperMap_meridional_of_annular_compact_bound
    {U : Set ℂ} {Z : Set (U × ({0}ᶜ : Set ℂ))} (hZ : IsClosed Z)
    (hBounds : ∀ K : Set U, IsCompact K → ∃ d C : ℝ, 0 < d ∧ ∀ p ∈ Z,
      p.1 ∈ K → d ≤ ‖(p.2 : ℂ)‖ ∧ ‖(p.2 : ℂ)‖ ≤ C) :
    IsProperMap (fun p : Z => p.val.1) := by
  apply isProperMap_fst_of_compact_fiber_bounds hZ
  intro K hK
  obtain ⟨d, C, hd, hC⟩ := hBounds K hK
  let A : Set ℂ := closedBall 0 C ∩ (norm : ℂ → ℝ) ⁻¹' Ici d
  have hA : IsCompact A :=
    (isCompact_closedBall _ _).inter_right (isClosed_Ici.preimage continuous_norm)
  have hArange : A ⊆ range ((↑) : ({0}ᶜ : Set ℂ) → ℂ) := by
    rw [Subtype.range_coe]
    intro w hw
    have hn : d ≤ ‖w‖ := hw.2
    simpa using (norm_pos_iff.mp (hd.trans_le hn))
  refine ⟨((↑) : ({0}ᶜ : Set ℂ) → ℂ) ⁻¹' A,
    IsInducing.subtypeVal.isCompact_preimage' hA hArange, fun p hp hk => ?_⟩
  obtain ⟨hl, hu⟩ := hC p hp hk
  exact ⟨by simpa only [mem_closedBall, dist_zero_right] using hu, hl⟩

/-- Uniform annular bounds over bounded strips are sufficient in the
punctured transverse plane. -/
theorem isProperMap_meridional_of_annular_strip_bound
    {U : Set ℂ} {Z : Set (U × ({0}ᶜ : Set ℂ))} (hZ : IsClosed Z)
    (hBounds : ∀ R : ℝ, ∃ d C : ℝ, 0 < d ∧ ∀ p ∈ Z,
      ‖(p.1 : ℂ)‖ ≤ R → d ≤ ‖(p.2 : ℂ)‖ ∧ ‖(p.2 : ℂ)‖ ≤ C) :
    IsProperMap (fun p : Z => p.val.1) := by
  apply isProperMap_meridional_of_annular_compact_bound hZ
  intro K hK
  obtain ⟨R, _, hR⟩ :=
    (hK.image (continuous_subtype_val : Continuous ((↑) : U → ℂ))).isBounded.exists_pos_norm_le
  obtain ⟨d, C, hd, hb⟩ := hBounds R
  exact ⟨d, C, hd, fun p hp hk => hb p hp (hR _ ⟨p.1, hk, rfl⟩)⟩

/-- Common continuous zeros are a closed relation, so the norm bound alone
suffices for properness of their projection. -/
theorem isProperMap_meridional_common_zeros {U : Set ℂ} {f g : U × ℂ → ℂ}
    (hf : Continuous f) (hg : Continuous g)
    (hBounds : ∀ R : ℝ, ∃ C : ℝ, ∀ p : U × ℂ, f p = 0 → g p = 0 →
      ‖(p.1 : ℂ)‖ ≤ R → ‖p.2‖ ≤ C) :
    IsProperMap (fun p : {p : U × ℂ | f p = 0 ∧ g p = 0} => p.val.1) := by
  apply isProperMap_meridional_of_strip_bound
  · exact (isClosed_eq hf continuous_const).inter (isClosed_eq hg continuous_const)
  · intro R
    obtain ⟨C, hC⟩ := hBounds R
    exact ⟨C, fun p hp hR => hC p hp.1 hp.2 hR⟩

/-- A set locally given by a one-variable holomorphic zero condition is
all of the connected base or has no accumulation point in it. The local
zero-set property is a premise, as would follow from an analytic-image theorem. -/
theorem meridional_analytic_image_eq_or_discrete {U P : Set ℂ} (hU : IsPreconnected U)
    (hPU : P ⊆ U)
    (hLocal : ∀ z ∈ U, ∃ f : ℂ → ℂ, AnalyticAt ℂ f z ∧
      ∀ᶠ w in 𝓝 z, (w ∈ P ↔ f w = 0)) :
    P = U ∨ ∀ z ∈ U, ∀ᶠ w in 𝓝[≠] z, w ∉ P := by
  have hInt (z : ℂ) (f : ℂ → ℂ)
      (h : ∀ᶠ w in 𝓝 z, (w ∈ P ↔ f w = 0))
      (hf : ∀ᶠ w in 𝓝 z, f w = 0) : z ∈ interior P :=
    mem_interior_iff_mem_nhds.mpr <| (h.and hf).mono fun _ he => he.1.mpr he.2
  have hClose : closure (interior P) ∩ U ⊆ interior P := by
    intro z hz
    by_contra hzNot
    obtain ⟨f, hf, hfP⟩ := hLocal z hz.2
    have hDiff : interior P \ {z} = interior P := by
      ext w
      by_cases hw : w = z
      · subst w
        simp [hzNot]
      · simp [hw]
    have hFreq : ∃ᶠ w in 𝓝[≠] z, w ∈ interior P :=
      mem_closure_ne_iff_frequently_within.mp (by rw [hDiff]; exact hz.1)
    have hZero : ∃ᶠ w in 𝓝[≠] z, f w = 0 :=
      (hFreq.and_eventually (hfP.filter_mono nhdsWithin_le_nhds)).mono
        (fun _ hp => hp.2.mp (interior_subset hp.1))
    exact hzNot (hInt z f hfP (hf.frequently_zero_iff_eventually_zero.mp hZero))
  by_cases hne : (interior P).Nonempty
  · left
    apply subset_antisymm hPU
    have hMeet : (U ∩ interior P).Nonempty := by
      obtain ⟨z, hz⟩ := hne
      exact ⟨z, hPU (interior_subset hz), hz⟩
    exact (hU.subset_of_closure_inter_subset isOpen_interior hMeet hClose).trans interior_subset
  · right
    intro z hz
    obtain ⟨f, hf, hfP⟩ := hLocal z hz
    rcases hf.eventually_eq_zero_or_eventually_ne_zero with hZero | hNoZero
    · exact (hne ⟨z, hInt z f hfP hZero⟩).elim
    · exact (hNoZero.and (hfP.filter_mono nhdsWithin_le_nhds)).mono
        fun _ h hw => h.1 (h.2.mp hw)

/-- A proper analytic image with a missing point in its connected base
cannot contain a nontrivial real interval. This uses the local analytic
image hypothesis explicitly. -/
theorem meridional_analytic_image_no_real_interval {U P : Set ℂ}
    (hU : IsPreconnected U) (hPU : P ⊆ U) (hne : P ≠ U)
    (hLocal : ∀ z ∈ U, ∃ f : ℂ → ℂ, AnalyticAt ℂ f z ∧
      ∀ᶠ w in 𝓝 z, (w ∈ P ↔ f w = 0))
    {a b : ℝ} (hab : a < b) : ¬ ∀ t ∈ Ioo a b, (t : ℂ) ∈ P := by
  intro hI
  let t : ℝ := (a + b) / 2
  have ht : t ∈ Ioo a b := ⟨by dsimp [t]; linarith, by dsimp [t]; linarith⟩
  have hIso := (meridional_analytic_image_eq_or_discrete hU hPU hLocal).resolve_left hne
  have hCast : Tendsto ((↑) : ℝ → ℂ) (𝓝[≠] t) (𝓝[≠] (t : ℂ)) := by
    apply tendsto_nhdsWithin_of_tendsto_nhds_of_eventually_within
    · exact Complex.continuous_ofReal.continuousAt.tendsto.mono_left nhdsWithin_le_nhds
    · filter_upwards [self_mem_nhdsWithin] with s hs
      simpa using hs
  have hEvent : ∀ᶠ s : ℝ in 𝓝[≠] t, (s : ℂ) ∉ P :=
    hCast.eventually (hIso _ (hPU (hI t ht)))
  have hIn : ∀ᶠ s in 𝓝[≠] t, s ∈ Ioo a b :=
    (isOpen_Ioo.eventually_mem ht).filter_mono nhdsWithin_le_nhds
  obtain ⟨s, hs, hn⟩ := (hIn.and hEvent).exists
  exact hn (hI s hs)

/-- A bounded imaginary component contributes only a bounded factor to a
complex plane wave, so any positive exponential damping forces it to zero. -/
theorem tendsto_damped_meridional_exponential {J : Type*} {l : Filter J}
    {T : J → ℝ} {z : J → ℂ} {M k : ℝ}
    (hT : Tendsto T l atTop) (hk : 0 < k) (hIm : ∀ᶠ j in l, |(z j).im| ≤ M) :
    Tendsto (fun j => Real.exp (-k * T j) *
      ‖Complex.exp (((k : ℂ) * z j) * Complex.I)‖) l (𝓝 0) := by
  have hExp := (Real.tendsto_exp_atBot.comp
    (hT.const_mul_atTop_of_neg (neg_lt_zero.mpr hk))).mul_const (Real.exp (k * M))
  simp only [zero_mul] at hExp
  refine squeeze_zero' (Eventually.of_forall fun _ => mul_nonneg (Real.exp_pos _).le (norm_nonneg _))
    ?_ hExp
  filter_upwards [hIm] with j hj
  apply mul_le_mul_of_nonneg_left _ (Real.exp_pos _).le
  rw [Complex.norm_exp_mul_I, Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im,
    zero_mul, add_zero]
  exact Real.exp_le_exp.mpr (by
    nlinarith [mul_le_mul_of_nonneg_left ((neg_le_abs _).trans hj) hk.le])

end InverseScattering
