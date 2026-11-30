module

public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Algebra.Order.Archimedean.Defs

/-! # Locally uniform high-frequency estimates on a dense open set -/

public section

set_option autoImplicit false

open Set

namespace InverseScattering

variable {A S : Type*} [TopologicalSpace A]

/-- The parameters satisfying a closed estimate at every admissible sample above
the given integer frequency. The bounds can depend on the index and ray sample. -/
def frequencyTailSet (quantity : ℝ → S → A → ℝ) (admissible : ℝ → S → Prop)
    (bound : ℕ → ℝ → S → ℝ) (n : ℕ) : Set A :=
  {a | ∀ k : ℝ, (n : ℝ) ≤ k → ∀ s, admissible k s → quantity k s a ≤ bound n k s}

/-- The universal quantifiers here can range over uncountably many samples:
each fixed-sample sublevel set is closed. -/
theorem isClosed_frequencyTailSet
    (quantity : ℝ → S → A → ℝ) (admissible : ℝ → S → Prop)
    (bound : ℕ → ℝ → S → ℝ) (n : ℕ)
    (hcont : ∀ k s, Continuous (quantity k s)) :
    IsClosed (frequencyTailSet quantity admissible bound n) := by
  classical
  have heq : frequencyTailSet quantity admissible bound n =
      ⋂ (k : ℝ) (_ : (n : ℝ) ≤ k) (s : S) (_ : admissible k s),
        {a | quantity k s a ≤ bound n k s} := by
    ext a
    simp [frequencyTailSet]
  rw [heq]
  exact isClosed_iInter fun k => isClosed_iInter fun _ => isClosed_iInter fun s =>
    isClosed_iInter fun _ => isClosed_le (hcont k s) continuous_const

/-- Baire upgrades pointwise integer thresholds to neighborhood-wise thresholds
on a dense open union. The selected threshold may depend on the neighborhood. -/
theorem isOpen_dense_frequencyTailInteriors [BaireSpace A]
    (quantity : ℝ → S → A → ℝ) (admissible : ℝ → S → Prop)
    (bound : ℕ → ℝ → S → ℝ)
    (hcont : ∀ k s, Continuous (quantity k s))
    (hcover : ∀ a : A, ∃ n, a ∈ frequencyTailSet quantity admissible bound n) :
    IsOpen (⋃ n, interior (frequencyTailSet quantity admissible bound n)) ∧
      Dense (⋃ n, interior (frequencyTailSet quantity admissible bound n)) := by
  refine ⟨isOpen_iUnion fun _ => isOpen_interior, ?_⟩
  apply dense_iUnion_interior_of_closed
    (fun n => isClosed_frequencyTailSet quantity admissible bound n hcont)
  exact eq_univ_of_forall fun a => mem_iUnion.mpr (hcover a)

/-- A genuine positive pointwise margin can be rounded down while the real
frequency threshold is rounded up. The same integer indexes both. -/
theorem isOpen_dense_frequencyTailInteriors_of_positiveMargin [BaireSpace A]
    (quantity : ℝ → S → A → ℝ) (admissible : ℝ → S → Prop)
    (ceiling : ℝ → S → ℝ)
    (hcont : ∀ k s, Continuous (quantity k s))
    (hmargin : ∀ a : A, ∃ (K δ : ℝ), 0 < δ ∧
      ∀ k : ℝ, K ≤ k → ∀ s, admissible k s → quantity k s a ≤ ceiling k s - δ) :
    IsOpen (⋃ n, interior (frequencyTailSet quantity admissible
      (fun n k s => ceiling k s - 1 / ((n : ℝ) + 1)) n)) ∧
    Dense (⋃ n, interior (frequencyTailSet quantity admissible
      (fun n k s => ceiling k s - 1 / ((n : ℝ) + 1)) n)) := by
  apply isOpen_dense_frequencyTailInteriors quantity admissible _ hcont
  intro a
  obtain ⟨K, δ, hδ, htail⟩ := hmargin a
  obtain ⟨n, hn⟩ := exists_nat_ge (max K (1 / δ))
  refine ⟨n, fun k hk s hs => ?_⟩
  have hthreshold : K ≤ k := (le_max_left _ _).trans (hn.trans hk)
  have hinv : 1 / δ ≤ (n : ℝ) + 1 :=
    (le_max_right _ _).trans (hn.trans (le_add_of_nonneg_right zero_le_one))
  have hpos : 0 < (n : ℝ) + 1 := by positivity
  have hgrid : 1 / ((n : ℝ) + 1) ≤ δ :=
    (div_le_iff₀ hpos).mpr (by simpa [mul_comm] using (div_le_iff₀ hδ).mp hinv)
  exact (htail k hthreshold s hs).trans (sub_le_sub_left hgrid _)

/-- A dense open bounded-band set for each threshold can be intersected with
the corresponding tail interior while keeping the union dense and open. -/
theorem isOpen_dense_band_inter_frequencyTailInteriors [BaireSpace A]
    (quantity : ℝ → S → A → ℝ) (admissible : ℝ → S → Prop)
    (bound : ℕ → ℝ → S → ℝ) (band : ℕ → Set A)
    (hcont : ∀ k s, Continuous (quantity k s))
    (hcover : ∀ a : A, ∃ n, a ∈ frequencyTailSet quantity admissible bound n)
    (hopen : ∀ n, IsOpen (band n)) (hdense : ∀ n, Dense (band n)) :
    IsOpen (⋃ n, band n ∩ interior (frequencyTailSet quantity admissible bound n)) ∧
      Dense (⋃ n, band n ∩ interior (frequencyTailSet quantity admissible bound n)) := by
  refine ⟨isOpen_iUnion fun n => (hopen n).inter isOpen_interior, ?_⟩
  have htail := (isOpen_dense_frequencyTailInteriors quantity admissible bound hcont hcover).2
  intro a
  refine closure_minimal ?_ isClosed_closure (htail a)
  intro x hx
  obtain ⟨n, hn⟩ := mem_iUnion.mp hx
  have hlocal : interior (frequencyTailSet quantity admissible bound n) ⊆
      closure (band n ∩ interior (frequencyTailSet quantity admissible bound n)) := by
    simpa only [inter_comm] using
      (hdense n).open_subset_closure_inter
        (t := interior (frequencyTailSet quantity admissible bound n)) isOpen_interior
  have hsub : band n ∩ interior (frequencyTailSet quantity admissible bound n) ⊆
      ⋃ j, band j ∩ interior (frequencyTailSet quantity admissible bound j) :=
    subset_iUnion (fun j => band j ∩ interior (frequencyTailSet quantity admissible bound j)) n
  exact closure_mono hsub (hlocal hn)

end InverseScattering
