module

public import Mathlib.Topology.Baire.Lemmas

/-! # A second direction detecting countably many missed frequencies -/

public section

open Set

set_option autoImplicit false

namespace InverseScattering

/-- If the first direction misses at most countably many genuine nonmatches,
and each such nonmatch is seen on a dense open set of directions, then a dense
Gδ set of second directions detects all genuine nonmatches simultaneously.
A true match must give zero in every direction. -/
theorem dense_Gdelta_second_direction_exact_detection
    {K A S : Type*} [TopologicalSpace A] [BaireSpace A] [Zero S]
    (observed : K → A → S) (trueMatch : K → Prop) (first : A)
    (hMatch : ∀ k, trueMatch k → ∀ d, observed k d = 0)
    (hMissed : {k | observed k first = 0 ∧ ¬ trueMatch k}.Countable)
    (hAngle : ∀ k, observed k first = 0 → ¬ trueMatch k →
      IsOpen {d | observed k d ≠ 0} ∧ Dense {d | observed k d ≠ 0}) :
    Dense {d | ∀ k, trueMatch k ↔ observed k first = 0 ∧ observed k d = 0} ∧
      IsGδ {d | ∀ k, trueMatch k ↔ observed k first = 0 ∧ observed k d = 0} := by
  classical
  let Missed : Set K := {k | observed k first = 0 ∧ ¬ trueMatch k}
  let _ : Countable Missed := hMissed.to_subtype
  let good (k : Missed) : Set A := {d | observed k d ≠ 0}
  have hopen (k : Missed) : IsOpen (good k) :=
    (hAngle k k.property.1 k.property.2).1
  have hdense (k : Missed) : Dense (good k) :=
    (hAngle k k.property.1 k.property.2).2
  have heq :
      {d | ∀ k, trueMatch k ↔ observed k first = 0 ∧ observed k d = 0} =
        ⋂ k, good k := by
    ext d
    simp only [mem_ofPred_eq, mem_iInter]
    constructor
    · intro hd k hz
      exact k.property.2 ((hd k).mpr ⟨k.property.1, hz⟩)
    · intro hd k
      refine ⟨fun hm => ⟨hMatch k hm first, hMatch k hm d⟩, ?_⟩
      rintro ⟨hfirst, hsecond⟩
      by_contra hm
      exact hd ⟨k, hfirst, hm⟩ hsecond
  rw [heq]
  exact ⟨dense_iInter_of_isOpen hopen hdense, IsGδ.iInter_of_isOpen hopen⟩

end InverseScattering
