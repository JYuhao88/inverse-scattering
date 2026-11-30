module

public import InverseScattering.NodalCandidates
public import Mathlib.MeasureTheory.Measure.Regular
import Mathlib.Analysis.Normed.Module.Connected

/-! # Persistence bounds for bounded nonzero components

A collection of connected sets that remain in the nonzero locus controls its
components when the uncovered region has smaller measure than any bounded component.
-/

public section

open Set Bornology MeasureTheory

set_option autoImplicit false

namespace InverseScattering

/-- Connected components of `U` satisfying a prescribed condition, represented
by their underlying sets. -/
abbrev SelectedComponent {X : Type*} [TopologicalSpace X]
    (U : Set X) (p : Set X → Prop) :=
  {C : Set X // (∃ x ∈ U, connectedComponentIn U x = C) ∧ p C}

/-- An uncovered-measure bound survives increasing the comparison region
by a set of sufficiently small measure. -/
theorem measure_sdiff_lt_of_measure_sdiff_add_lt {X : Type*} [MeasurableSpace X]
    (μ : Measure X) {G₀ G K : Set X} {m : ENNReal}
    (h : μ (G₀ \ K) + μ (G \ G₀) < m) :
    μ (G \ K) < m := by
  have hsub : G \ K ⊆ (G₀ \ K) ∪ (G \ G₀) := by
    rintro x ⟨hxG, hxK⟩
    by_cases hxG₀ : x ∈ G₀
    · exact Or.inl ⟨hxG₀, hxK⟩
    · exact Or.inr ⟨hxG, hxG₀⟩
  exact ((measure_mono hsub).trans (measure_union_le _ _)).trans_lt h

private theorem selectedComponent_eq_connectedComponentIn_of_mem {X : Type*}
    [TopologicalSpace X] {U : Set X} {p : Set X → Prop}
    (C : SelectedComponent U p) {x : X} (hx : x ∈ (C : Set X)) :
    (C : Set X) = connectedComponentIn U x := by
  obtain ⟨y, _, hy⟩ := C.property.1
  rw [← hy] at hx ⊢
  exact connectedComponentIn_eq hx

/-- Every selected component meets one of the connected representatives if
the total uncovered measure is smaller than its minimum measure. Distinct
components must meet distinct representatives. -/
theorem nonempty_selectedComponent_embedding_of_measure_uncovered_lt
    {X ι : Type*} [TopologicalSpace X] [MeasurableSpace X]
    (μ : Measure X) {U G T : Set X} {p : Set X → Prop} {m : ENNReal}
    (K : ι → Set X) (hconn : ∀ i, IsPreconnected (K i)) (hKU : ∀ i, K i ⊆ U)
    (hregion : ∀ C : SelectedComponent U p, (C : Set X) ⊆ G)
    (havoid : ∀ C : SelectedComponent U p, Disjoint (C : Set X) T)
    (hmin : ∀ C : SelectedComponent U p, m ≤ μ (C : Set X))
    (hsmall : μ (G \ (T ∪ ⋃ i, K i)) < m) :
    Nonempty (SelectedComponent U p ↪ ι) := by
  classical
  have hhit (C : SelectedComponent U p) : ∃ i, ((C : Set X) ∩ K i).Nonempty := by
    by_contra h
    have hsub : (C : Set X) ⊆ G \ (T ∪ ⋃ i, K i) := by
      intro x hx
      refine ⟨hregion C hx, ?_⟩
      rintro (hxT | hxK)
      · exact Set.disjoint_left.mp (havoid C) hx hxT
      · obtain ⟨i, hi⟩ := mem_iUnion.mp hxK
        exact h ⟨i, x, hx, hi⟩
    exact (not_lt_of_ge (hmin C)) ((measure_mono hsub).trans_lt hsmall)
  let label (C : SelectedComponent U p) : ι := Classical.choose (hhit C)
  have hinside (C : SelectedComponent U p) : K (label C) ⊆ (C : Set X) := by
    obtain ⟨x, hxC, hxK⟩ := Classical.choose_spec (hhit C)
    rw [selectedComponent_eq_connectedComponentIn_of_mem C hxC]
    exact (hconn _).subset_connectedComponentIn hxK (hKU _)
  refine ⟨⟨label, ?_⟩⟩
  intro C D hCD
  obtain ⟨x, hxC, hxK⟩ := Classical.choose_spec (hhit C)
  have hxD : x ∈ (D : Set X) := hinside D (hCD ▸ hxK)
  exact Subtype.ext ((selectedComponent_eq_connectedComponentIn_of_mem C hxC).trans
    (selectedComponent_eq_connectedComponentIn_of_mem D hxD).symm)

/-- The bounded components of the nonzero locus of an exterior field. -/
abbrev BoundedNonzeroComponent (Di : Set Space3) (u : Space3 → ℂ) :=
  SelectedComponent (exteriorNonzeroSet Di u) IsBounded

/-- An unbounded preconnected set in the nonzero locus is disjoint from every
bounded component of that locus. This permits including an unbounded reference
component's representative in the measure budget. -/
theorem boundedNonzeroComponent_disjoint_of_unbounded_preconnected
    {Di : Set Space3} {u : Space3 → ℂ} {T : Set Space3}
    (hconn : IsPreconnected T) (hTU : T ⊆ exteriorNonzeroSet Di u)
    (hT : ¬ IsBounded T) (C : BoundedNonzeroComponent Di u) :
    Disjoint (C : Set Space3) T := by
  refine Set.disjoint_left.mpr fun x hxC hxT => ?_
  apply hT
  refine C.property.2.subset ?_
  rw [selectedComponent_eq_connectedComponentIn_of_mem C hxC]
  exact hconn.subset_connectedComponentIn hxT hTU

/-- Persistence of finitely many connected representatives bounds the number of
bounded nonzero components in the perturbed field. The set `T` may be the
connected representative attached to the common far zone. -/
theorem boundedNonzeroComponent_count_of_persistent_representatives
    {Di : Set Space3} {u : Space3 → ℂ} {G₀ G T : Set Space3} {m : ENNReal} {n : ℕ}
    (μ : Measure Space3) (K : Fin n → Set Space3)
    (hconn : ∀ i, IsPreconnected (K i)) (hKU : ∀ i, K i ⊆ exteriorNonzeroSet Di u)
    (hTconn : IsPreconnected T) (hTU : T ⊆ exteriorNonzeroSet Di u)
    (hT : ¬ IsBounded T)
    (hregion : ∀ C : BoundedNonzeroComponent Di u, (C : Set Space3) ⊆ G)
    (hmin : ∀ C : BoundedNonzeroComponent Di u, m ≤ μ (C : Set Space3))
    (hsmall : μ (G₀ \ (T ∪ ⋃ i, K i)) + μ (G \ G₀) < m) :
    Nonempty (BoundedNonzeroComponent Di u ↪ Fin n) := by
  exact nonempty_selectedComponent_embedding_of_measure_uncovered_lt μ K hconn hKU
    hregion (boundedNonzeroComponent_disjoint_of_unbounded_preconnected hTconn hTU hT)
    hmin (measure_sdiff_lt_of_measure_sdiff_add_lt μ hsmall)


/-- A compact subset of an open path-connected region can be enlarged to a
compact connected subset of the same region, containing a chosen anchor. -/
theorem exists_compact_connected_subset_of_isPathConnected
    {U H : Set Space3} {a : Space3}
    (hU : IsOpen U) (hpath : IsPathConnected U) (hH : IsCompact H)
    (hHU : H ⊆ U) (ha : a ∈ U) :
    ∃ K : Set Space3, IsCompact K ∧ IsConnected K ∧ H ⊆ K ∧ a ∈ K ∧ K ⊆ U := by
  classical
  have hradius (x : U) : ∃ r : ℝ, 0 < r ∧ Metric.closedBall (x : Space3) r ⊆ U := by
    obtain ⟨r, hr, hsub⟩ := Metric.isOpen_iff.mp hU (x : Space3) x.property
    exact ⟨r / 2, half_pos hr, (Metric.closedBall_subset_ball (half_lt_self hr)).trans hsub⟩
  choose radius hradius hball using hradius
  let P (x : U) : Path a (x : Space3) := (hpath.joinedIn a ha (x : Space3) x.property).somePath
  let A (x : U) : Set Space3 := Metric.closedBall (x : Space3) (radius x) ∪ range (P x)
  have haA (x : U) : a ∈ A x :=
    Or.inr ⟨0, by simp⟩
  have hAcompact (x : U) : IsCompact (A x) :=
    (isCompact_closedBall _ _).union (isCompact_range (P x).continuous)
  have hAconn (x : U) : IsPreconnected (A x) :=
    IsPreconnected.union' ⟨(x : Space3), Metric.mem_closedBall_self (hradius x).le,
      ⟨1, by simp⟩⟩ Metric.isPreconnected_closedBall (isPreconnected_range (P x).continuous)
  have hAsub (x : U) : A x ⊆ U := by
    refine union_subset (hball x) ?_
    rintro _ ⟨t, rfl⟩
    exact (hpath.joinedIn a ha (x : Space3) x.property).somePath_mem t
  have hcover : H ∪ {a} ⊆ ⋃ x : U, Metric.ball (x : Space3) (radius x) := by
    intro x hx
    have hxU : x ∈ U := union_subset hHU (singleton_subset_iff.mpr ha) hx
    exact mem_iUnion.mpr ⟨⟨x, hxU⟩, Metric.mem_ball_self (hradius ⟨x, hxU⟩)⟩
  obtain ⟨s, hs⟩ := (hH.union isCompact_singleton).elim_finite_subcover
    (fun x : U => Metric.ball (x : Space3) (radius x)) (fun _ => Metric.isOpen_ball) hcover
  let K : Set Space3 := ⋃ i : s, A i
  have hHK : H ∪ {a} ⊆ K := by
    intro x hx
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (hs hx)
    exact mem_iUnion.mpr ⟨⟨i, hi⟩, Or.inl (Metric.ball_subset_closedBall hxi)⟩
  have haK : a ∈ K := hHK (Or.inr (mem_singleton a))
  refine ⟨K, isCompact_iUnion (fun i : s => hAcompact i),
    ⟨⟨a, haK⟩, isPreconnected_iUnion ⟨a, mem_iInter.mpr (fun i : s => haA i)⟩
      (fun i : s => hAconn i)⟩,
    (subset_union_left.trans hHK), haK, iUnion_subset (fun i : s => hAsub i)⟩

/-- In a finite-measure part of an open path-connected region, an anchored
connected compact subset can leave arbitrarily little measure uncovered. -/
theorem exists_compact_connected_representative_measure_sdiff_lt
    (μ : Measure Space3) [Measure.InnerRegularCompactLTTop μ]
    {U G : Set Space3} {a : Space3} {ε : ENNReal}
    (hU : IsOpen U) (hpath : IsPathConnected U) (hG : MeasurableSet G)
    (ha : a ∈ U) (hfinite : μ (G ∩ U) ≠ ⊤) (hε : ε ≠ 0) :
    ∃ K : Set Space3, IsCompact K ∧ IsConnected K ∧ a ∈ K ∧ K ⊆ U ∧
      μ ((G ∩ U) \ K) < ε := by
  obtain ⟨H, hH, hcompact, hmeasure⟩ :=
    (hG.inter hU.measurableSet).exists_isCompact_sdiff_lt hfinite hε
  obtain ⟨K, hK, hconn, hHK, haK, hKU⟩ :=
    exists_compact_connected_subset_of_isPathConnected hU hpath hcompact
      (hH.trans inter_subset_right) ha
  refine ⟨K, hK, hconn, haK, hKU, (measure_mono ?_).trans_lt hmeasure⟩
  rintro x ⟨hx, hn⟩
  exact ⟨hx, fun hxH => hn (hHK hxH)⟩

/-- A compact set on which the reference field is nonzero stays nonzero after
a sufficiently small uniform perturbation. -/
theorem exists_uniform_nonzero_error_of_isCompact
    {X : Type*} [TopologicalSpace X] {K : Set X} {u : X → ℂ}
    (hK : IsCompact K) (hu : ContinuousOn u K) (hzero : ∀ x ∈ K, u x ≠ 0) :
    ∃ ε : ℝ, 0 < ε ∧ ∀ v : X → ℂ, (∀ x ∈ K, ‖v x - u x‖ < ε) →
      ∀ x ∈ K, v x ≠ 0 := by
  obtain ⟨ε, hε, hmargin⟩ := hK.exists_forall_le' hu.norm
    (fun x hx => norm_pos_iff.mpr (hzero x hx))
  refine ⟨ε, hε, fun v hv x hx hz => ?_⟩
  have herr := hv x hx
  rw [hz, zero_sub, norm_neg] at herr
  exact (not_lt_of_ge (hmargin x hx)) herr

/-- A preconnected representative meeting a preconnected unbounded part of
the nonzero locus belongs to the unbounded part, so it misses every bounded
component. -/
theorem boundedNonzeroComponent_disjoint_of_connected_to_unbounded
    {Di : Set Space3} {u : Space3 → ℂ} {T F : Set Space3}
    (hconnT : IsPreconnected T) (hTU : T ⊆ exteriorNonzeroSet Di u)
    (hconnF : IsPreconnected F) (hFU : F ⊆ exteriorNonzeroSet Di u)
    (hF : ¬ IsBounded F) (hmeet : (T ∩ F).Nonempty)
    (C : BoundedNonzeroComponent Di u) : Disjoint (C : Set Space3) T := by
  have hunion : ¬ IsBounded (T ∪ F) := fun h => hF (h.subset subset_union_right)
  exact (boundedNonzeroComponent_disjoint_of_unbounded_preconnected
    (IsPreconnected.union' hmeet hconnT hconnF) (union_subset hTU hFU) hunion C).mono_right
    subset_union_left

/-- A finite indexing of bounded nonzero components yields the list used in
the nodal candidate reconstruction, with empty sets in any unused slots. -/
theorem exists_component_list_of_boundedNonzeroComponent_embedding
    {Di : Set Space3} {u : Space3 → ℂ} {n : ℕ}
    (e : BoundedNonzeroComponent Di u ↪ Fin n) :
    ∃ C : Fin n → Set Space3,
      ∀ x ∈ exteriorNonzeroSet Di u,
        IsBounded (connectedComponentIn (exteriorNonzeroSet Di u) x) →
          ∃ j, C j = connectedComponentIn (exteriorNonzeroSet Di u) x := by
  classical
  let C (j : Fin n) : Set Space3 :=
    if h : ∃ A, e A = j then (Classical.choose h).val else ∅
  refine ⟨C, fun x hx hbound => ?_⟩
  let A : BoundedNonzeroComponent Di u :=
    ⟨connectedComponentIn (exteriorNonzeroSet Di u) x, ⟨x, hx, rfl⟩, hbound⟩
  refine ⟨e A, ?_⟩
  have hA : ∃ B, e B = e A := ⟨A, rfl⟩
  simp only [C, dite_eq_left hA]
  exact congrArg Subtype.val (e.injective (Classical.choose_spec hA))

/-- Persistent representatives bound the number of distinct enclosing nodal
candidates through the existing reconstruction theorem. -/
theorem distinct_nodalCandidate_count_of_boundedNonzeroComponent_embedding
    {Di : Set Space3} {u : Space3 → ℂ} {n : ℕ}
    (e : BoundedNonzeroComponent Di u ↪ Fin n)
    (hDense : (closure Di)ᶜ ⊆ closure (exteriorNonzeroSet Di u)) :
    Nat.card {D : NodalCandidate Di u // (D : Set Space3) ≠ interior (closure Di)} < 2 ^ n := by
  obtain ⟨C, hC⟩ := exists_component_list_of_boundedNonzeroComponent_embedding e
  exact finite_distinct_nodalCandidates_of_component_list C hC hDense

end InverseScattering
