module

public import Mathlib.Analysis.Analytic.IsolatedZeros
public import Mathlib.Topology.DerivedSet
public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Topology.Order.Compact
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Topology.Order.LeftRightNhds

/-! # Finiteness from compactness and local graphs in the scale variable -/

public section

open Filter Set Topology

set_option autoImplicit false

namespace InverseScattering

/-- A nonempty compact set has a point where a continuous real parameter
cannot increase within the set. -/
theorem not_nonempty_of_compact_of_parameter_increases
    {X : Type*} [TopologicalSpace X] {Z : Set X}
    (hZ : IsCompact Z) {p : X → ℝ} (hp : Continuous p)
    (hIncrease : ∀ x ∈ Z, ∃ y ∈ Z, p x < p y) : ¬ Z.Nonempty := by
  intro hNonempty
  obtain ⟨z, hz, hMax⟩ := hZ.exists_isMaxOn hNonempty hp.continuousOn
  obtain ⟨y, hy, hlt⟩ := hIncrease z hz
  exact (not_lt_of_ge (isMaxOn_iff.mp hMax y hy)) hlt

/-- A compact set is finite if each of its accumulation points admits
another accumulation point with a strictly larger continuous parameter. -/
theorem finite_of_compact_of_derivedSet_parameter_increases
    {X : Type*} [TopologicalSpace X] [T2Space X] {Z : Set X}
    (hZ : IsCompact Z) {p : X → ℝ} (hp : Continuous p)
    (hIncrease : ∀ x ∈ derivedSet Z, ∃ y ∈ derivedSet Z, p x < p y) :
    Z.Finite := by
  by_contra hInfinite
  obtain ⟨x, _, hx⟩ := Set.Infinite.exists_accPt_of_subset_isCompact hInfinite hZ Subset.rfl
  have hSub : derivedSet Z ⊆ Z := (isClosed_iff_derivedSet_subset Z).mp hZ.isClosed
  have hDerived : IsCompact (derivedSet Z) := hZ.of_isClosed_subset (isClosed_derivedSet Z) hSub
  exact not_nonempty_of_compact_of_parameter_increases hDerived hp hIncrease ⟨x, hx⟩

/-- Each point of a continuous graph over an open interval is an
accumulation point of any set containing the graph. -/
theorem scaleGraph_mem_derivedSet
    {Z : Set (ℝ × ℝ)} {a b : ℝ} {k : ℝ → ℝ}
    (hk : ContinuousOn k (Ioo a b)) (hGraph : ∀ s ∈ Ioo a b, (k s, s) ∈ Z)
    {s : ℝ} (hs : s ∈ Ioo a b) :
    (k s, s) ∈ derivedSet Z := by
  have hInterval : AccPt s (𝓟 (Ioo a b)) := by
    change NeBot (𝓝[≠] s ⊓ 𝓟 (Ioo a b))
    have hPunctured : 𝓝[>] s ≤ 𝓝[≠] s := by
      apply nhdsWithin_mono
      intro t ht
      exact show t ≠ s from ne_of_gt ht
    have hIoo : 𝓝[>] s ≤ 𝓟 (Ioo a b) :=
      le_principal_iff.mpr (nhdsWithin_le_nhds (isOpen_Ioo.mem_nhds hs))
    exact (inferInstance : NeBot (𝓝[>] s)).mono (le_inf hPunctured hIoo)
  let g : ℝ → ℝ × ℝ := fun t => (k t, t)
  have hCont : ContinuousAt g s :=
    ((hk s hs).continuousAt (isOpen_Ioo.mem_nhds hs)).prodMk continuousAt_id
  have hInj : Function.Injective g := fun _ _ h => congrArg Prod.snd h
  exact (hInterval.map hCont hInj).mono (le_principal_iff.mpr
    (mem_map.mpr (mem_principal.mpr hGraph)))

/-- A compact match set is finite if any accumulation point has a local
continuous graph parametrized by the second coordinate. -/
theorem finite_scale_matches_of_local_graph
    {Z : Set (ℝ × ℝ)} (hZ : IsCompact Z)
    (hLocal : ∀ p ∈ derivedSet Z, ∃ a b : ℝ, ∃ k : ℝ → ℝ,
      p.2 ∈ Ioo a b ∧ k p.2 = p.1 ∧ ContinuousOn k (Ioo a b) ∧
        ∀ s ∈ Ioo a b, (k s, s) ∈ Z) :
    Z.Finite := by
  refine finite_of_compact_of_derivedSet_parameter_increases hZ continuous_snd ?_
  intro p hp
  obtain ⟨a, b, k, hs, _, hk, hGraph⟩ := hLocal p hp
  obtain ⟨s, hps, hsb⟩ := exists_between hs.2
  exact ⟨(k s, s), scaleGraph_mem_derivedSet hk hGraph ⟨hs.1.trans hps, hsb⟩, hps⟩

/-- A local frequency graph decreasing with scale supplies a larger-scale
accumulation point of no higher frequency. -/
theorem exists_derivedSet_larger_of_descending_graph
    {Z : Set (ℝ × ℝ)} {a b : ℝ} {k : ℝ → ℝ} {s : ℝ}
    (hs : s ∈ Ioo a b) (hk : ContinuousOn k (Ioo a b))
    (hAnti : AntitoneOn k (Ioo a b)) (hGraph : ∀ t ∈ Ioo a b, (k t, t) ∈ Z) :
    ∃ r ∈ derivedSet Z, s < r.2 ∧ r.1 ≤ k s := by
  obtain ⟨t, hst, htb⟩ := exists_between hs.2
  have ht : t ∈ Ioo a b := ⟨hs.1.trans hst, htb⟩
  exact ⟨(k t, t), scaleGraph_mem_derivedSet hk hGraph ht, hst, hAnti hs ht hst.le⟩

/-- Only a closed lower-frequency, larger-scale portion of the derived set
needs to be compact if local matches can move to larger scales without
increasing frequency. -/
theorem not_mem_derivedSet_of_compact_favorable_quadrant
    {Z : Set (ℝ × ℝ)} {p : ℝ × ℝ}
    (hCompact : IsCompact (derivedSet Z ∩ {q | p.2 ≤ q.2 ∧ q.1 ≤ p.1}))
    (hLocal : ∀ q ∈ derivedSet Z, p.2 ≤ q.2 → q.1 ≤ p.1 →
      ∃ r ∈ derivedSet Z, q.2 < r.2 ∧ r.1 ≤ q.1) :
    p ∉ derivedSet Z := by
  intro hp
  have hIncrease (q : ℝ × ℝ)
      (hq : q ∈ derivedSet Z ∩ {r | p.2 ≤ r.2 ∧ r.1 ≤ p.1}) :
      ∃ r ∈ derivedSet Z ∩ {r | p.2 ≤ r.2 ∧ r.1 ≤ p.1}, q.2 < r.2 := by
    obtain ⟨r, hr, hs, hk⟩ := hLocal q hq.1 hq.2.1 hq.2.2
    exact ⟨r, ⟨hr, hq.2.1.trans hs.le, hk.trans hq.2.2⟩, hs⟩
  exact not_nonempty_of_compact_of_parameter_increases hCompact continuous_snd hIncrease
    ⟨p, hp, le_rfl, le_rfl⟩

/-- A local graph through an accumulation point needs only to contain the
nearby common zeros. Each analytic observation then vanishes on the entire
graph interval by the one-variable identity theorem. -/
theorem scaleGraph_subset_common_zeros_of_mem_derivedSet
    {ι : Type*} (obs : ι → ℝ × ℝ → ℝ) (U : Set (ℝ × ℝ))
    {p : ℝ × ℝ} {a b : ℝ} {k : ℝ → ℝ}
    (hp : p ∈ derivedSet {q ∈ U | ∀ i, obs i q = 0})
    (hs : p.2 ∈ Ioo a b) (hAt : k p.2 = p.1)
    (hIn : ∀ s ∈ Ioo a b, (k s, s) ∈ U)
    (hAnalytic : ∀ i, AnalyticOnNhd ℝ (fun s => obs i (k s, s)) (Ioo a b))
    (hGraph : ∀ᶠ q in 𝓝 p, (∀ i, obs i q = 0) → q.1 = k q.2) :
    ∀ s ∈ Ioo a b, (k s, s) ∈ {q ∈ U | ∀ i, obs i q = 0} := by
  intro s hsb
  refine ⟨hIn s hsb, ?_⟩
  intro i
  have hNear := (accPt_iff_frequently.mp (mem_derivedSet.mp hp)).and_eventually hGraph
  have hTendsto : Tendsto Prod.snd (𝓝 p) (𝓝 p.2) := continuous_snd.continuousAt
  have hSnd : ∃ᶠ t in 𝓝 p.2, t ≠ p.2 ∧ obs i (k t, t) = 0 := by
    apply hTendsto.frequently
    refine hNear.mono fun q hq => ?_
    have hFirst := hq.2 hq.1.2.2
    have hNe : q.2 ≠ p.2 := by
      intro hEq
      apply hq.1.1
      exact Prod.ext (hFirst.trans ((congrArg k hEq).trans hAt)) hEq
    have hPair : (k q.2, q.2) = q := Prod.ext hFirst.symm rfl
    exact ⟨hNe, (congrArg (obs i) hPair).trans (hq.1.2.2 i)⟩
  have hAcc : AccPt p.2 (𝓟 {t | obs i (k t, t) = 0}) :=
    accPt_iff_frequently.mpr hSnd
  have hIdentity := (hAnalytic i).eqOn_zero_of_preconnected_of_frequently_eq_zero
    isPreconnected_Ioo hs (accPt_iff_frequently_nhdsNE.mp hAcc)
  exact hIdentity hsb

/-- A compact common zero set is finite when its accumulation points admit
local analytic implicit graphs over the second coordinate. -/
theorem finite_common_scale_zeros_of_local_analytic_graph
    {ι : Type*} (obs : ι → ℝ × ℝ → ℝ) (U : Set (ℝ × ℝ))
    (hCompact : IsCompact {p ∈ U | ∀ i, obs i p = 0})
    (hLocal : ∀ p ∈ derivedSet {q ∈ U | ∀ i, obs i q = 0},
      ∃ a b : ℝ, ∃ k : ℝ → ℝ,
        p.2 ∈ Ioo a b ∧ k p.2 = p.1 ∧ ContinuousOn k (Ioo a b) ∧
        (∀ s ∈ Ioo a b, (k s, s) ∈ U) ∧
        (∀ i, AnalyticOnNhd ℝ (fun s => obs i (k s, s)) (Ioo a b)) ∧
        (∀ᶠ q in 𝓝 p, (∀ i, obs i q = 0) → q.1 = k q.2)) :
    {p ∈ U | ∀ i, obs i p = 0}.Finite := by
  refine finite_scale_matches_of_local_graph hCompact ?_
  intro p hp
  obtain ⟨a, b, k, hs, hAt, hk, hIn, hAnalytic, hGraph⟩ := hLocal p hp
  exact ⟨a, b, k, hs, hAt, hk,
    scaleGraph_subset_common_zeros_of_mem_derivedSet obs U hp hs hAt hIn hAnalytic hGraph⟩

/-- A compact lower-frequency and larger-scale portion of the derived set
already rules out accumulation at its base point, provided the local analytic
implicit graphs there have nonincreasing frequency. -/
theorem not_mem_derivedSet_common_scale_zeros_of_descending_graphs
    {ι : Type*} (obs : ι → ℝ × ℝ → ℝ) (U : Set (ℝ × ℝ)) (p : ℝ × ℝ)
    (hCompact : IsCompact (derivedSet {q ∈ U | ∀ i, obs i q = 0} ∩
      {q | p.2 ≤ q.2 ∧ q.1 ≤ p.1}))
    (hLocal : ∀ q ∈ derivedSet {r ∈ U | ∀ i, obs i r = 0}, p.2 ≤ q.2 → q.1 ≤ p.1 →
      ∃ a b : ℝ, ∃ k : ℝ → ℝ,
        q.2 ∈ Ioo a b ∧ k q.2 = q.1 ∧ ContinuousOn k (Ioo a b) ∧
        AntitoneOn k (Ioo a b) ∧ (∀ s ∈ Ioo a b, (k s, s) ∈ U) ∧
        (∀ i, AnalyticOnNhd ℝ (fun s => obs i (k s, s)) (Ioo a b)) ∧
        (∀ᶠ r in 𝓝 q, (∀ i, obs i r = 0) → r.1 = k r.2)) :
    p ∉ derivedSet {q ∈ U | ∀ i, obs i q = 0} := by
  refine not_mem_derivedSet_of_compact_favorable_quadrant hCompact ?_
  intro q hq hs hk
  obtain ⟨a, b, k, hqScale, hAt, hCont, hAnti, hIn, hAnalytic, hGraph⟩ := hLocal q hq hs hk
  have hMatch := scaleGraph_subset_common_zeros_of_mem_derivedSet
    obs U hq hqScale hAt hIn hAnalytic hGraph
  simpa only [hAt] using exists_derivedSet_larger_of_descending_graph hqScale hCont hAnti hMatch

/-- At an isolated full match, the scalar observation providing the implicit
graph and one additional observation isolate the match. The additional
observation on the graph factors by a strictly positive power of the scale
displacement times an analytic factor nonzero at the base scale. -/
theorem exists_two_observations_isolating_common_scale_zero
    {ι : Type*} (obs : ι → ℝ × ℝ → ℝ) (U : Set (ℝ × ℝ))
    {p : ℝ × ℝ} {a b : ℝ} {k : ℝ → ℝ} (j : ι)
    (hp : p ∈ {q ∈ U | ∀ i, obs i q = 0})
    (hIsolated : p ∉ derivedSet {q ∈ U | ∀ i, obs i q = 0})
    (hs : p.2 ∈ Ioo a b) (hAt : k p.2 = p.1) (hk : ContinuousOn k (Ioo a b))
    (hIn : ∀ s ∈ Ioo a b, (k s, s) ∈ U)
    (hAnalytic : ∀ i, AnalyticOnNhd ℝ (fun s => obs i (k s, s)) (Ioo a b))
    (hIFT : ∀ᶠ q in 𝓝 p, obs j q = 0 ↔ q.1 = k q.2) :
    ∃ i : ι, i ≠ j ∧ ∃ (n : ℕ) (g : ℝ → ℝ), 0 < n ∧
      AnalyticAt ℝ g p.2 ∧ g p.2 ≠ 0 ∧
      (∀ᶠ s in 𝓝 p.2, obs i (k s, s) = (s - p.2) ^ n * g s) ∧
      (∀ᶠ q in 𝓝 p, (obs j q = 0 ∧ obs i q = 0) ↔ q = p) := by
  have hExists : ∃ i, ¬∀ᶠ s in 𝓝 p.2, obs i (k s, s) = 0 := by
    by_contra hNone
    apply hIsolated
    have hGraph : ∀ s ∈ Ioo a b, (k s, s) ∈ {q ∈ U | ∀ i, obs i q = 0} := by
      intro s hsb
      refine ⟨hIn s hsb, fun i => ?_⟩
      have hZero : ∀ᶠ s in 𝓝 p.2, obs i (k s, s) = 0 := by
        by_contra hNonzero
        exact hNone ⟨i, hNonzero⟩
      exact (hAnalytic i).eqOn_zero_of_preconnected_of_eventuallyEq_zero
        isPreconnected_Ioo hs hZero hsb
    rw [← show (k p.2, p.2) = p from Prod.ext hAt rfl]
    exact scaleGraph_mem_derivedSet hk hGraph hs
  obtain ⟨i, hi⟩ := hExists
  have hGraphTendsto : Tendsto (fun s => (k s, s)) (𝓝 p.2) (𝓝 p) := by
    have hCont := ((hk p.2 hs).continuousAt (isOpen_Ioo.mem_nhds hs)).prodMk continuousAt_id
    simpa only [hAt, id_eq, Prod.mk.eta] using hCont.tendsto
  have hjZero : ∀ᶠ s in 𝓝 p.2, obs j (k s, s) = 0 :=
    (hGraphTendsto.eventually hIFT).mono (fun _ h => h.mpr rfl)
  have hij : i ≠ j := by
    rintro rfl
    exact hi hjZero
  obtain ⟨n, g, hg, hg₀, hFactor⟩ :=
    ((hAnalytic i) p.2 hs).exists_eventuallyEq_pow_smul_nonzero_iff.mpr hi
  have hn : 0 < n := by
    by_contra hn
    have hn₀ : n = 0 := Nat.eq_zero_of_not_pos hn
    have hZero : obs i (k p.2, p.2) = 0 := by
      simpa only [hAt, Prod.mk.eta] using hp.2 i
    have hAtZero := (show (fun s => obs i (k s, s)) =ᶠ[𝓝 p.2]
      (fun s => (s - p.2) ^ n • g s) from hFactor).eq_of_nhds
    exact hg₀ (by simpa [hZero, hn₀] using hAtZero.symm)
  have hNoOther : ∀ᶠ s in 𝓝 p.2, s ≠ p.2 → obs i (k s, s) ≠ 0 := by
    filter_upwards [hFactor, hg.continuousAt.eventually_ne hg₀] with s hEq hNe hsNe
    rw [hEq, smul_eq_mul]
    exact mul_ne_zero (pow_ne_zero _ (sub_ne_zero.mpr hsNe)) hNe
  have hScaleTendsto : Tendsto Prod.snd (𝓝 p) (𝓝 p.2) := continuous_snd.continuousAt
  refine ⟨i, hij, n, g, hn, hg, hg₀, ?_, ?_⟩
  · simpa only [smul_eq_mul] using hFactor
  filter_upwards [hIFT, hScaleTendsto.eventually hNoOther] with q hq hNoOther
  constructor
  · rintro ⟨hj, hqi⟩
    have hq₁ := hq.mp hj
    have hPair : (k q.2, q.2) = q := Prod.ext hq₁.symm rfl
    have hq₂ : q.2 = p.2 := by
      by_contra hNe
      exact hNoOther hNe ((congrArg (obs i) hPair).trans hqi)
    exact Prod.ext (hq₁.trans ((congrArg k hq₂).trans hAt)) hq₂
  · rintro rfl
    exact ⟨hp.2 j, hp.2 i⟩

end InverseScattering
