module

public import Mathlib.Data.Finset.Sort
public import Mathlib.Topology.Baire.Lemmas
import Mathlib.Data.Fintype.Prod
import Mathlib.Topology.Closure

/-! # A common direction for ordering candidates by their supports -/

public noncomputable section

open Set

set_option autoImplicit false

namespace InverseScattering

private theorem support_injectiveDirections_eq_iInter {X ι V : Type*} (support : ι → X → V) :
    {x | Function.Injective (fun i => support i x)} =
      ⋂ p : {p : ι × ι // p.1 ≠ p.2}, {x | support p.val.1 x = support p.val.2 x}ᶜ := by
  ext x
  rw [mem_ofPred_eq, mem_iInter]
  constructor
  · intro h p hp
    exact p.property (h hp)
  · intro h i j hij
    by_contra hne
    exact h ⟨(i, j), hne⟩ hij

/-- For a finite candidate family the directions giving distinct support values
form an open dense set, in any topological space of directions. -/
theorem finite_support_distinguishing_directions_open_dense
    {X ι V : Type*} [TopologicalSpace X] [Finite ι] (support : ι → X → V)
    (hClosed : ∀ i j, i ≠ j → IsClosed {x | support i x = support j x})
    (hNowhere : ∀ i j, i ≠ j → IsNowhereDense {x | support i x = support j x}) :
    IsOpen {x | Function.Injective (fun i => support i x)} ∧
      Dense {x | Function.Injective (fun i => support i x)} := by
  let : Fintype ι := Fintype.ofFinite ι
  let T := {p : ι × ι // p.1 ≠ p.2}
  let : Finite T := Finite.of_injective (fun p : T => p.val) Subtype.val_injective
  let separates (p : T) : Set X := {x | support p.val.1 x = support p.val.2 x}ᶜ
  have ho : ∀ p, IsOpen (separates p) := fun p =>
    (hClosed p.val.1 p.val.2 p.property).isOpen_compl
  have hd : ∀ p, Dense (separates p) := fun p =>
    (isClosed_isNowhereDense_iff_compl.mp
      ⟨hClosed p.val.1 p.val.2 p.property, hNowhere p.val.1 p.val.2 p.property⟩).2
  rw [support_injectiveDirections_eq_iInter]
  change IsOpen (⋂ p, separates p) ∧ Dense (⋂ p, separates p)
  refine ⟨isOpen_iInter_of_finite ho, ?_⟩
  rw [← sInter_range]
  exact (finite_range separates).dense_sInter (forall_mem_range.mpr ho) (forall_mem_range.mpr hd)

/-- On a Baire space, one direction separates simultaneously any countable
family with closed nowhere-dense tie sets. Such directions are dense. -/
theorem countable_support_distinguishing_directions_dense
    {X ι V : Type*} [TopologicalSpace X] [BaireSpace X] [Countable ι] (support : ι → X → V)
    (hClosed : ∀ i j, i ≠ j → IsClosed {x | support i x = support j x})
    (hNowhere : ∀ i j, i ≠ j → IsNowhereDense {x | support i x = support j x}) :
    Dense {x | Function.Injective (fun i => support i x)} := by
  rw [support_injectiveDirections_eq_iInter]
  exact dense_iInter_of_isOpen
    (fun p => (hClosed p.val.1 p.val.2 p.property).isOpen_compl)
    (fun p => (isClosed_isNowhereDense_iff_compl.mp
      ⟨hClosed p.val.1 p.val.2 p.property, hNowhere p.val.1 p.val.2 p.property⟩).2)

/-- Every nonempty open set of directions contains a direction together with
an enumeration of all candidates in strictly increasing support order. -/
theorem exists_strictMono_support_ordering_in_open
    {X ι V : Type*} [TopologicalSpace X] [Fintype ι] [LinearOrder V]
    (support : ι → X → V)
    (hClosed : ∀ i j, i ≠ j → IsClosed {x | support i x = support j x})
    (hNowhere : ∀ i j, i ≠ j → IsNowhereDense {x | support i x = support j x})
    {U : Set X} (hU : IsOpen U) (hNonempty : U.Nonempty) :
    ∃ x ∈ U, ∃ enumerate : Fin (Fintype.card ι) ≃ ι,
      StrictMono (fun j => support (enumerate j) x) := by
  have hd : Dense {x | Function.Injective (fun i => support i x)} :=
    (finite_support_distinguishing_directions_open_dense support hClosed hNowhere).2
  obtain ⟨x, hx, hInj⟩ := Dense.inter_open_nonempty hd U hU hNonempty
  let : LinearOrder ι := LinearOrder.lift' (fun i => support i x) hInj
  let ordered := (Finset.univ : Finset ι).orderIsoOfFin Finset.card_univ
  let forget : ↥(Finset.univ : Finset ι) ≃ ι :=
    ⟨Subtype.val, fun i => ⟨i, Finset.mem_univ i⟩, fun _ => rfl, fun _ => rfl⟩
  refine ⟨x, hx, ordered.toEquiv.trans forget, ?_⟩
  intro i j hij
  exact ordered.strictMono hij

end InverseScattering
