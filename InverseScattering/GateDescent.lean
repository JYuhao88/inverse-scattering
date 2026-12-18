module

public import Mathlib.Topology.ContinuousOn
public import Mathlib.Topology.Separation.Hausdorff
public import Mathlib.Order.Filter.AtTopBot.CountablyGenerated
public import Mathlib.Order.Filter.Finite
public import Mathlib.Data.Set.Finite.Lemmas

/-! # Two sequences of gates on a candidate wall

Only continuity of the normal within the closed wall is used. Its target may
be a unit sphere, or any Hausdorff space. Which open gates reach which chambers
and which transitions decrease volume are separate geometric inputs.
-/

public section

open Set Filter Topology

set_option autoImplicit false

namespace InverseScattering.GateDescent

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] [T2Space Y]
variable {B : Set X} {ν : X → Y} {p : X}

/-- Arbitrarily late contact fixes the limiting normal, even if the wall contains
no complete tail of the sequence. -/
theorem normal_of_frequent_contact {x : ℕ → X} {v : ℕ → Y} {w : Y}
    (hB : IsClosed B) (hν : ContinuousOn ν B)
    (hx : Tendsto x atTop (𝓝 p)) (hv : Tendsto v atTop (𝓝 w))
    (hmatch : ∀ n, x n ∈ B → v n = ν (x n))
    (hcontact : ∃ᶠ n in atTop, x n ∈ B) : w = ν p := by
  have hp := hB.mem_of_frequently_of_tendsto hcontact hx
  obtain ⟨j, hj, hwall⟩ := exists_seq_forall_of_frequently hcontact
  have ht : Tendsto (x ∘ j) atTop (𝓝[B] p) :=
    tendsto_nhdsWithin_iff.mpr ⟨hx.comp hj, Eventually.of_forall hwall⟩
  exact tendsto_nhds_unique_of_forall (hv.comp hj) ((hν p hp).tendsto.comp ht)
    (fun n => hmatch (j n) (hwall n))

variable {x : Bool → ℕ → X} {v : Bool → ℕ → Y} {w : Bool → Y}

/-- Distinct limiting normals force one fixed branch to miss the wall eventually. -/
theorem eventually_open_branch
    (hB : IsClosed B) (hν : ContinuousOn ν B)
    (hx : ∀ i, Tendsto (x i) atTop (𝓝 p)) (hv : ∀ i, Tendsto (v i) atTop (𝓝 (w i)))
    (hmatch : ∀ i n, x i n ∈ B → v i n = ν (x i n))
    (hne : w false ≠ w true) :
    ∃ i, ∀ᶠ n in atTop, x i n ∉ B := by
  by_cases h : ∃ᶠ n in atTop, x false n ∈ B
  · refine ⟨true, not_frequently.mp fun h' => hne ?_⟩
    exact (normal_of_frequent_contact hB hν (hx false) (hv false) (hmatch false) h).trans
      (normal_of_frequent_contact hB hν (hx true) (hv true) (hmatch true) h').symm
  · exact ⟨false, not_frequently.mp h⟩

variable {C : Type*} [Finite C]

/-- With finitely many chambers, every sufficiently late hit is in a chamber
hit arbitrarily late. Multiple hits at the same index are allowed. -/
theorem eventually_only_recurrent (hit : ℕ → C → Prop) :
    ∀ᶠ n in atTop, ∀ c, hit n c → ∀ N, ∃ k ≥ N, hit k c := by
  apply eventually_all.mpr
  intro c
  by_cases h : ∃ᶠ k in atTop, hit k c
  · exact Eventually.of_forall fun _ _ => frequently_atTop.mp h
  · exact (not_frequently.mp h).mono fun _ hn hc => (hn hc).elim

/-- A finite chamber cover of a tail contains a recurrent chamber. -/
theorem recurrent_chamber {hit : ℕ → C → Prop}
    (hcover : ∀ᶠ n in atTop, ∃ c, hit n c) :
    ∃ c, ∀ N, ∃ k ≥ N, hit k c := by
  obtain ⟨c, hc⟩ := frequently_exists.mp hcover.frequently
  exact ⟨c, frequently_atTop.mp hc⟩

/-- The same open branch has a recurrent chamber and is eventually covered
entirely by its recurrent chambers. -/
theorem open_branch_recurrence {hit : Bool → ℕ → C → Prop}
    (hB : IsClosed B) (hν : ContinuousOn ν B)
    (hx : ∀ i, Tendsto (x i) atTop (𝓝 p)) (hv : ∀ i, Tendsto (v i) atTop (𝓝 (w i)))
    (hmatch : ∀ i n, x i n ∈ B → v i n = ν (x i n))
    (hne : w false ≠ w true)
    (hcover : ∀ i, ∀ᶠ n in atTop, x i n ∉ B → ∃ c, hit i n c) :
    ∃ i, (∃ c, ∀ N, ∃ k ≥ N, hit i k c) ∧
      ∀ᶠ n in atTop, x i n ∉ B ∧ (∃ c, hit i n c) ∧
        ∀ c, hit i n c → ∀ N, ∃ k ≥ N, hit i k c := by
  obtain ⟨i, hi⟩ := eventually_open_branch hB hν hx hv hmatch hne
  have hc : ∀ᶠ n in atTop, ∃ c, hit i n c :=
    (hi.and (hcover i)).mono fun _ h => h.2 h.1
  exact ⟨i, recurrent_chamber hc, hi.and (hc.and (eventually_only_recurrent (hit i)))⟩

/-- A strictly decreasing volume cannot traverse a finite family forever.
Finiteness is essential when volumes are real numbers. -/
theorem no_infinite_descent {V : Type*} [LinearOrder V] (vol : C → V)
    (chain : ℕ → C) : ¬ ∀ n, vol (chain (n + 1)) < vol (chain n) := by
  obtain ⟨c, ⟨n, rfl⟩, hmin⟩ :=
    Set.exists_min_image (Set.range chain) vol (Set.toFinite _) (Set.range_nonempty chain)
  exact fun h => (not_lt_of_ge (hmin _ (Set.mem_range_self (n + 1)))) (h n)

end InverseScattering.GateDescent
