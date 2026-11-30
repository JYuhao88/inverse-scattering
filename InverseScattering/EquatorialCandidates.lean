module

public import Mathlib.Analysis.Analytic.IsolatedZeros
public import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Topology.Order.LeftRightNhds

/-! # Finitely many equatorial radii from nonvanishing at the ends -/

public section

open Filter Set Topology

set_option autoImplicit false

namespace InverseScattering

/-- Any finite-order one-sided asymptotic with nonzero leading coefficient
excludes zeros immediately to the right of the endpoint. -/
theorem eventually_ne_zero_right_of_normalized_limit
    {a c : ℝ} {m : ℕ} {f : ℝ → ℝ} (hc : c ≠ 0)
    (h : Tendsto (fun r => f r / (r - a) ^ m) (𝓝[>] a) (𝓝 c)) :
    ∀ᶠ r in 𝓝[>] a, f r ≠ 0 := by
  filter_upwards [h.eventually_ne hc] with r hr
  intro hz
  exact hr (by rw [hz, zero_div])

/-- A nontrivial real analytic function on a ray has no accumulation of zeros
at an interior point. -/
theorem eventually_ne_zero_punctured_of_analyticOnIoi
    {a q : ℝ} {f : ℝ → ℝ} (hf : AnalyticOnNhd ℝ f (Ioi a))
    (hnonzero : ∃ r > a, f r ≠ 0) (hq : a < q) :
    ∀ᶠ r in 𝓝[≠] q, f r ≠ 0 := by
  by_contra h
  have hisZero : ∃ᶠ r in 𝓝[≠] q, f r = 0 := by
    simpa only [Filter.Frequently, ne_eq] using h
  have hid := hf.eqOn_zero_of_preconnected_of_frequently_eq_zero isPreconnected_Ioi hq hisZero
  obtain ⟨r, hr, hrne⟩ := hnonzero
  exact hrne (hid hr)

/-- If the zeros of a real analytic function on a ray stay away from both
ends, they form a finite set. -/
theorem finite_zeros_above_of_eventually_ne_zero
    {a : ℝ} {f : ℝ → ℝ} (hf : AnalyticOnNhd ℝ f (Ioi a))
    (hnear : ∀ᶠ r in 𝓝[>] a, f r ≠ 0) (hfar : ∀ᶠ r in atTop, f r ≠ 0) :
    {r | a < r ∧ f r = 0}.Finite := by
  obtain ⟨b, hab, hb⟩ := (nhdsGT_basis a).eventually_iff.mp hnear
  obtain ⟨c, hc⟩ := eventually_atTop.mp hfar
  have hsubset : {r | a < r ∧ f r = 0} ⊆ Icc b c := by
    intro r hr
    exact ⟨le_of_not_gt (fun hrb => hb ⟨hr.1, hrb⟩ hr.2),
      (lt_of_not_ge (fun hcr => hc r hcr hr.2)).le⟩
  by_contra hInf
  obtain ⟨q, hq, hacc⟩ := Set.Infinite.exists_accPt_of_subset_isCompact hInf isCompact_Icc hsubset
  have hFreq : ∃ᶠ r in 𝓝[≠] q, f r = 0 :=
    (accPt_iff_frequently_nhdsNE.mp hacc).mono fun _ hr => hr.2
  have hnonzero : ∃ r > a, f r ≠ 0 := by
    refine ⟨max b c, hab.trans_le (le_max_left _ _), hc _ (le_max_right _ _)⟩
  exact hFreq (eventually_ne_zero_punctured_of_analyticOnIoi hf hnonzero (hab.trans_le hq.1))

/-- On a bounded component of the exterior equatorial cut, analyticity
and nonvanishing near both ends imply that only finitely many radii can
support a common boundary. -/
theorem finite_zeros_between_of_eventually_ne_zero
    {a b : ℝ} {f : ℝ → ℝ} (hf : AnalyticOnNhd ℝ f (Ioo a b))
    (hNonzero : ∃ x ∈ Ioo a b, f x ≠ 0)
    (hLeft : ∀ᶠ r in 𝓝[>] a, f r ≠ 0) (hRight : ∀ᶠ r in 𝓝[<] b, f r ≠ 0) :
    {r | r ∈ Ioo a b ∧ f r = 0}.Finite := by
  obtain ⟨c, hac, hc⟩ := (nhdsGT_basis a).eventually_iff.mp hLeft
  obtain ⟨d, hdb, hd⟩ := (nhdsLT_basis b).eventually_iff.mp hRight
  have hSubset : {r | r ∈ Ioo a b ∧ f r = 0} ⊆ Icc c d := by
    intro r hr
    exact ⟨le_of_not_gt (fun h => hc ⟨hr.1.1, h⟩ hr.2),
      le_of_not_gt (fun h => hd ⟨h, hr.1.2⟩ hr.2)⟩
  by_contra hInfinite
  obtain ⟨q, hq, hAcc⟩ := Set.Infinite.exists_accPt_of_subset_isCompact hInfinite
    isCompact_Icc hSubset
  have hFreq : ∃ᶠ r in 𝓝[≠] q, f r = 0 :=
    (accPt_iff_frequently_nhdsNE.mp hAcc).mono fun _ hr => hr.2
  have hIdentity := hf.eqOn_zero_of_preconnected_of_frequently_eq_zero isPreconnected_Ioo
    (show q ∈ Ioo a b from ⟨hac.trans_le hq.1, hq.2.trans_lt hdb⟩) hFreq
  obtain ⟨x, hx, hnx⟩ := hNonzero
  exact hnx (hIdentity hx)

/-- An analytic equatorial trace has only finitely many zeros above the inner
radius if it has nonzero leading coefficient there and nonzero limit at
infinity. The boundary asymptotic is an explicit hypothesis. -/
theorem finite_zeros_above_of_nonzero_limits
    {a c L : ℝ} {m : ℕ} {f : ℝ → ℝ} (hf : AnalyticOnNhd ℝ f (Ioi a))
    (hc : c ≠ 0) (hL : L ≠ 0)
    (hnear : Tendsto (fun r => f r / (r - a) ^ m) (𝓝[>] a) (𝓝 c))
    (hfar : Tendsto f atTop (𝓝 L)) :
    {r | a < r ∧ f r = 0}.Finite :=
  finite_zeros_above_of_eventually_ne_zero hf
    (eventually_ne_zero_right_of_normalized_limit hc hnear) (hfar.eventually_ne hL)

end InverseScattering
