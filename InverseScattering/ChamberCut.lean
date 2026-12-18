module

public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Basic.Real.Basic
public import Mathlib.Data.Fintype.Card
import Mathlib.Data.Finset.Max

/-!
# Counting candidates and testing flows on a finite chamber graph

The root represents the unbounded chamber. A shielding indicator is a predicate,
true on the chambers hidden by one candidate. The geometric inputs are existence
of a hidden chamber and uniqueness of a candidate entering its hidden region
across any given oriented edge. The flow estimate uses only the supplied pairing.
-/

public section

set_option autoImplicit false

namespace InverseScattering.ChamberCut

open Finset

/-- A shallowest hidden vertex has a visible parent. The parent at the root
is arbitrary, and no monotonicity of the indicator on paths is assumed. -/
theorem firstShielded {V : Type*} [Fintype V]
    (root : V) (parent : V → V) (depth : V → ℕ)
    (down : ∀ v, v ≠ root → depth (parent v) < depth v)
    (hidden : V → Prop) (visible : ¬hidden root) (active : ∃ v, hidden v) :
    ∃ v, v ≠ root ∧ ¬hidden (parent v) ∧ hidden v ∧
      ∀ w, hidden w → depth v ≤ depth w := by
  classical
  let s := univ.filter hidden
  obtain ⟨w, hw⟩ := active
  have hs : s.Nonempty := ⟨w, mem_filter.mpr ⟨mem_univ _, hw⟩⟩
  obtain ⟨v, hv, hmin⟩ := s.exists_min_image depth hs
  have hh : hidden v := (mem_filter.mp hv).2
  have hne : v ≠ root := fun he => visible (he ▸ hh)
  have least (u : V) (hu : hidden u) : depth v ≤ depth u :=
    hmin u (mem_filter.mpr ⟨mem_univ _, hu⟩)
  exact ⟨v, hne, fun hp => (down v hne).not_ge (least _ hp), hh, least⟩

/-- Each candidate can be assigned a distinct nonroot chamber. Only transitions
from visible to hidden need to be unique in the direction away from the root. -/
theorem candidateBound {V J : Type*} [Fintype V] [Fintype J]
    (root : V) (parent : V → V) (depth : V → ℕ)
    (down : ∀ v, v ≠ root → depth (parent v) < depth v)
    (hidden : J → V → Prop)
    (visible : ∀ j, ¬hidden j root) (active : ∀ j, ∃ v, hidden j v)
    (uniqueEntry : ∀ v, v ≠ root → ∀ i j,
      ¬hidden i (parent v) → hidden i v →
      ¬hidden j (parent v) → hidden j v → i = j) :
    Fintype.card J ≤ Fintype.card V - 1 := by
  have pick (j : J) := firstShielded root parent depth down (hidden j) (visible j) (active j)
  let first (j : J) := Classical.choose (pick j)
  have spec (j : J) : first j ≠ root ∧ ¬hidden j (parent (first j)) ∧ hidden j (first j) :=
    ⟨(Classical.choose_spec (pick j)).1, (Classical.choose_spec (pick j)).2.1,
      (Classical.choose_spec (pick j)).2.2.1⟩
  have inj : Function.Injective first := by
    intro i j he
    have hi := spec i
    rw [he] at hi
    exact uniqueEntry _ hi.1 i j hi.2.1 hi.2.2 (spec j).2.1 (spec j).2.2
  have miss : ¬Function.Surjective first := by
    intro surj
    obtain ⟨j, hj⟩ := surj root
    exact (spec j).1 hj
  exact Nat.le_sub_one_of_lt (Fintype.card_lt_of_injective_not_surjective first inj miss)

/-- A potential with edge differences bounded by one gives a lower bound
on the total absolute flow, for either orientation of each edge. -/
theorem flowBound {V E : Type*} [Fintype E]
    (src dst : E → V) (h : V → ℝ) (flow : E → ℝ) (d : ℝ)
    (lip : ∀ e, |h (src e) - h (dst e)| ≤ 1)
    (pairing : ∑ e, flow e * (h (src e) - h (dst e)) = d) :
    d ≤ ∑ e, |flow e| := by
  calc
    d = ∑ e, flow e * (h (src e) - h (dst e)) := pairing.symm
    _ ≤ ∑ e, |flow e| := by
      apply Finset.sum_le_sum
      intro e _
      calc
        _ ≤ |flow e * (h (src e) - h (dst e))| := le_abs_self _
        _ = |flow e| * |h (src e) - h (dst e)| := abs_mul _ _
        _ ≤ |flow e| * 1 := mul_le_mul_of_nonneg_left (lip e) (abs_nonneg _)
        _ = |flow e| := mul_one _

end InverseScattering.ChamberCut
