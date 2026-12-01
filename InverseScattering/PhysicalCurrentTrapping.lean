module

public import Mathlib.MeasureTheory.Measure.Continuity
public import Mathlib.Topology.DenseEmbedding

/-! # Finite words in the flow of a physical current

The current flows themselves enter as measurable maps, with a generator for each
tested time and current. The geometric chamber argument supplies preservation under
each generator. The results below certify a finite-volume test from that input.
-/

public section

open Set MeasureTheory
open scoped ENNReal

set_option autoImplicit false

namespace InverseScattering

variable {X ι : Type*}

/-- A word of flow maps, with the leftmost map applied last. -/
def currentFlowWord (flow : ι → X → X) : List ι → X → X
  | [] => id
  | i :: word => flow i ∘ currentFlowWord flow word

/-- Staying in the search window after every finite word, including the empty word. -/
def currentFlowSurvivor (flow : ι → X → X) (K : Set X) : Set X :=
  ⋂ word : List ι, currentFlowWord flow word ⁻¹' K

/-- Staying in the search window after each of the first `n` tested words. -/
def currentFlowPrefixSurvivor (flow : ι → X → X) (words : ℕ → List ι)
    (K : Set X) (n : ℕ) : Set X :=
  K ∩ ⋂ j : Fin n, currentFlowWord flow (words j) ⁻¹' K

/-- If each generator preserves a chamber, so does each finite composition. -/
theorem mapsTo_currentFlowWord {flow : ι → X → X} {W : Set X}
    (hflow : ∀ i, MapsTo (flow i) W W) (word : List ι) :
    MapsTo (currentFlowWord flow word) W W := by
  induction word with
  | nil => exact mapsTo_id W
  | cons i word ih => exact (hflow i).comp ih

/-- An invariant chamber lying in the search window survives every flow word. -/
theorem subset_currentFlowSurvivor {flow : ι → X → X} {W K : Set X}
    (hWK : W ⊆ K) (hflow : ∀ i, MapsTo (flow i) W W) :
    W ⊆ currentFlowSurvivor flow K := by
  intro x hx
  exact mem_iInter.mpr fun word => hWK (mapsTo_currentFlowWord hflow word hx)

theorem currentFlowSurvivor_subset (flow : ι → X → X) (K : Set X) :
    currentFlowSurvivor flow K ⊆ K := fun _ hx => mem_iInter.mp hx []

/-- The full survivor is itself preserved by each generator. -/
theorem mapsTo_currentFlowSurvivor (flow : ι → X → X) (K : Set X) (i : ι) :
    MapsTo (flow i) (currentFlowSurvivor flow K) (currentFlowSurvivor flow K) := by
  have hlast (word : List ι) (x : X) :
      currentFlowWord flow (word ++ [i]) x = currentFlowWord flow word (flow i x) := by
    induction word with
    | nil => rfl
    | cons j word ih => exact congrArg (flow j) ih
  intro x hx
  apply mem_iInter.mpr
  intro word
  have htest : currentFlowWord flow (word ++ [i]) x ∈ K := mem_iInter.mp hx (word ++ [i])
  rw [hlast] at htest
  exact htest

/-- Sampling a dense set of generator parameters gives the same survivor on a closed window.
For a continuous flow this permits testing only rational times. -/
theorem currentFlowSurvivor_comp_eq_of_denseRange {J : Type*} [TopologicalSpace X]
    [TopologicalSpace J] {sample : ι → J} (hdense : DenseRange sample)
    {flow : J → X → X} (hspace : ∀ j, Continuous (flow j))
    (hparam : ∀ x, Continuous (fun j => flow j x)) {K : Set X} (hK : IsClosed K) :
    currentFlowSurvivor (flow ∘ sample) K = currentFlowSurvivor flow K := by
  apply Subset.antisymm
  · apply subset_currentFlowSurvivor (currentFlowSurvivor_subset _ _)
    have hclosed : IsClosed (currentFlowSurvivor (flow ∘ sample) K) :=
      isClosed_iInter fun word => hK.preimage (by
        induction word with
        | nil => exact continuous_id
        | cons i word ih => exact (hspace (sample i)).comp ih)
    intro j x hx
    exact hdense.induction_on j (hclosed.preimage (hparam x))
      (fun i => mapsTo_currentFlowSurvivor (flow ∘ sample) K i hx)
  · exact subset_currentFlowSurvivor (currentFlowSurvivor_subset _ _)
      (fun i => mapsTo_currentFlowSurvivor flow K (sample i))

theorem currentFlowSurvivor_subset_prefix (flow : ι → X → X) (words : ℕ → List ι)
    (K : Set X) (n : ℕ) : currentFlowSurvivor flow K ⊆
      currentFlowPrefixSurvivor flow words K n := by
  intro x hx
  exact ⟨mem_iInter.mp hx [], mem_iInter.mpr fun j => mem_iInter.mp hx (words j)⟩

theorem antitone_currentFlowPrefixSurvivor (flow : ι → X → X) (words : ℕ → List ι)
    (K : Set X) : Antitone (currentFlowPrefixSurvivor flow words K) := by
  intro n m hnm x hx
  exact ⟨hx.1, mem_iInter.mpr fun j => mem_iInter.mp hx.2 ⟨j, j.isLt.trans_le hnm⟩⟩

theorem iInter_currentFlowPrefixSurvivor (flow : ι → X → X) (words : ℕ → List ι)
    (hwords : Function.Surjective words) (K : Set X) :
    (⋂ n, currentFlowPrefixSurvivor flow words K n) = currentFlowSurvivor flow K := by
  apply Subset.antisymm
  · intro x hx
    apply mem_iInter.mpr
    intro word
    obtain ⟨j, rfl⟩ := hwords word
    exact mem_iInter.mp (mem_iInter.mp hx (j + 1)).2 ⟨j, Nat.lt_succ_self j⟩
  · exact subset_iInter fun n => currentFlowSurvivor_subset_prefix flow words K n

/-- Measurable generators and a finite window give continuity of volume from above. -/
theorem measure_currentFlowSurvivor_eq_iInf [MeasurableSpace X] (μ : Measure X)
    {flow : ι → X → X} (hflow : ∀ i, Measurable (flow i))
    (words : ℕ → List ι) (hwords : Function.Surjective words)
    {K : Set X} (hK : MeasurableSet K) (hfinite : μ K ≠ ∞) :
    μ (currentFlowSurvivor flow K) = ⨅ n, μ (currentFlowPrefixSurvivor flow words K n) := by
  have hm (word : List ι) : Measurable (currentFlowWord flow word) := by
    induction word with
    | nil => exact measurable_id
    | cons i word ih => exact (hflow i).comp ih
  rw [← iInter_currentFlowPrefixSurvivor flow words hwords K]
  apply (antitone_currentFlowPrefixSurvivor flow words K).measure_iInter
  · intro n
    exact (hK.inter (MeasurableSet.iInter fun j : Fin n => hm (words j) hK)).nullMeasurableSet
  · exact ⟨0, ne_top_of_le_ne_top hfinite (measure_mono inter_subset_left)⟩

/-- A strict limiting bound is witnessed by finitely many flow-word tests. -/
theorem exists_currentFlowPrefixSurvivor_measure_lt [MeasurableSpace X] (μ : Measure X)
    {flow : ι → X → X} (hflow : ∀ i, Measurable (flow i))
    (words : ℕ → List ι) (hwords : Function.Surjective words)
    {K : Set X} (hK : MeasurableSet K) (hfinite : μ K ≠ ∞) {bound : ℝ≥0∞}
    (hbound : μ (currentFlowSurvivor flow K) < bound) :
    ∃ n, μ (currentFlowPrefixSurvivor flow words K n) < bound := by
  rw [measure_currentFlowSurvivor_eq_iInf μ hflow words hwords hK hfinite] at hbound
  exact iInf_lt_iff.mp hbound

/-- A finite strict test excludes any invariant chamber whose volume reaches the threshold. -/
theorem measure_lt_of_currentFlowPrefixSurvivor [MeasurableSpace X] (μ : Measure X)
    {flow : ι → X → X} {W K : Set X} (hWK : W ⊆ K) (hflow : ∀ i, MapsTo (flow i) W W)
    {words : ℕ → List ι} {n : ℕ} {bound : ℝ≥0∞}
    (hbound : μ (currentFlowPrefixSurvivor flow words K n) < bound) : μ W < bound :=
  (measure_mono ((subset_currentFlowSurvivor hWK hflow).trans
    (currentFlowSurvivor_subset_prefix flow words K n))).trans_lt hbound

end InverseScattering
