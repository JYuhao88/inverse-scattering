module

public import Mathlib.LinearAlgebra.LinearIndependent.Basic
public import Mathlib.Algebra.Order.Archimedean.Real.Basic
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Data.Fintype.Prod
import Mathlib.Algebra.BigOperators.Pi

/-!
# Finite consequences of the zero-chamber decomposition

The PDE input is separate. One positive weight per unordered pair suffices:
the unused orientation may be assigned weight zero.
-/

public section
set_option autoImplicit false

namespace InverseScattering

open Finset

/-- A private coordinate in every active subfamily detects any nonzero relation. -/
theorem privateCell_independent {K I V : Type*} [Field K] [Fintype I]
    (b : I → V → K)
    (privateCell : ∀ s : Finset I, s.Nonempty →
      ∃ i ∈ s, ∃ v, b i v ≠ 0 ∧ ∀ j ∈ s, j ≠ i → b j v = 0) :
    LinearIndependent K b := by
  classical
  apply Fintype.linearIndependent_iff.mpr
  intro c hsum i
  by_contra hi
  let s := univ.filter (fun j => c j ≠ 0)
  obtain ⟨j, hj, v, hv, hpriv⟩ := privateCell s ⟨i, mem_filter.mpr ⟨mem_univ _, hi⟩⟩
  have hcj := (mem_filter.mp hj).2
  have h : ∑ l, c l * b l v = 0 := by
    simpa only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul, Pi.zero_apply]
      using congrFun hsum v
  have hother (l : I) (_hl : l ∈ univ) (hne : l ≠ j) : c l * b l v = 0 := by
    by_cases hl : c l = 0
    · rw [hl, zero_mul]
    · exact mul_eq_zero.mpr (.inr (hpriv l (mem_filter.mpr ⟨mem_univ _, hl⟩) hne))
  rw [Finset.sum_eq_single j hother (fun hbad => (hbad (mem_univ _)).elim)] at h
  exact mul_ne_zero hcj hv h

variable {V : Type*} [Fintype V]

/-- The first-order energy with grounded unbounded chamber. -/
noncomputable def chamberEnergy (W : V → V → ℝ) (a : V → ℝ) : ℝ :=
  ∑ p : V × V, W p.1 p.2 * (a p.1 - a p.2)^2

/-- The kernel consists precisely of potentials constant along each positive edge. -/
theorem chamberEnergy_zero_iff (W : V → V → ℝ) (hn : ∀ i j, 0 ≤ W i j) (a : V → ℝ) :
    chamberEnergy W a = 0 ↔ ∀ i j, 0 < W i j → a i = a j := by
  unfold chamberEnergy
  rw [Finset.sum_eq_zero_iff_of_nonneg (fun p _ => mul_nonneg (hn p.1 p.2) (sq_nonneg _))]
  constructor
  · intro h i j hij
    have hz : W i j * (a i - a j)^2 = 0 := h (i, j) (mem_univ _)
    have hs : (a i - a j)^2 = 0 := (mul_eq_zero.mp hz).resolve_left hij.ne'
    exact sub_eq_zero.mp (sq_eq_zero_iff.mp hs)
  · intro h p _
    rcases (hn p.1 p.2).eq_or_lt with he | hp
    · rw [← he, zero_mul]
    · rw [h _ _ hp, sub_self, zero_pow (by decide : 2 ≠ 0), mul_zero]

/-- With a grounded vertex, triviality of the kernel is equivalent to reachability.
The edge relation is undirected even for a one-sided table of weights. -/
theorem chamberEnergy_grounded_iff (W : V → V → ℝ) (hn : ∀ i j, 0 ≤ W i j) (o : V) :
    (∀ a : V → ℝ, a o = 0 → chamberEnergy W a = 0 → ∀ i, a i = 0) ↔
    ∀ i, Relation.ReflTransGen (fun i j => 0 < W i j ∨ 0 < W j i) o i := by
  classical
  let R : V → V → Prop := fun i j => 0 < W i j ∨ 0 < W j i
  constructor
  · intro h i
    let a : V → ℝ := fun j => if Relation.ReflTransGen R o j then 0 else 1
    have ha : a o = 0 := ite_eq_left Relation.ReflTransGen.refl
    have hz : chamberEnergy W a = 0 := by
      apply (chamberEnergy_zero_iff W hn a).mpr
      intro j k hjk
      have he : Relation.ReflTransGen R o j ↔ Relation.ReflTransGen R o k :=
        ⟨fun p => p.tail (.inl hjk), fun p => p.tail (.inr hjk)⟩
      simp only [a, he]
    change Relation.ReflTransGen R o i
    by_contra hi
    have hzero := h a ha hz i
    simp only [a, ite_eq_right hi, one_ne_zero] at hzero
  · intro h a ha hz i
    have hed := (chamberEnergy_zero_iff W hn a).mp hz
    have hpath := h i
    induction hpath with
    | refl => exact ha
    | tail _ edge ih =>
      rcases edge with he | he
      · exact (hed _ _ he).symm.trans ih
      · exact (hed _ _ he).trans ih

end InverseScattering
