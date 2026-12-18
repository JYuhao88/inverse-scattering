module

public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic

/-! # Relations among limiting square-root signs
The analytic input transfers identities supported away from the contact set
from the limit jets to the initial germs. The base coefficients are absorbed
in the columns. This file proves the finite linear algebra after that input.
-/

public section
set_option autoImplicit false

namespace InverseScattering.ContactSignTransfer

variable {ι σ α β : Type*} [Fintype ι] [Fintype σ]

/-- A normalized representation of the incident term by independent cells.
Here T is the set of touched cells, J indexes jets via α and G indexes
the original evaluations via β. -/
structure Data (T : Set ι) (J : ι → α → ℂ) (G : ι → β → ℂ)
    (a : α → ℂ) (b : β → ℂ) : Prop where
  touched : T.Nonempty
  independent : ∀ x : ι → ℂ, (∀ y, ∑ i, x i * G i y = 0) → ∀ i, x i = 0
  original : ∀ y, ∑ i, G i y = b y
  transfer : ∀ (x : ι → ℂ) (r : ℂ), (∀ i ∈ T, x i = 0) →
    (∀ y, ∑ i, x i * J i y = r * a y) → ∀ y, ∑ i, x i * G i y = r * b y

variable {T : Set ι} {J : ι → α → ℂ} {G : ι → β → ℂ}
  {a : α → ℂ} {b : β → ℂ}

theorem vanish (d : Data T J G a b) (x : ι → ℂ) (r : ℂ)
    (hx : ∀ i ∈ T, x i = 0) (hj : ∀ y, ∑ i, x i * J i y = r * a y) :
    r = 0 ∧ ∀ i, x i = 0 := by
  have hg := d.transfer x r hx hj
  have he : ∀ i, x i - r = 0 := by
    apply d.independent (fun i => x i - r)
    intro y
    simp only [sub_mul, Finset.sum_sub_distrib, ← Finset.mul_sum, hg y, d.original y, sub_self]
  obtain ⟨j, hjt⟩ := d.touched
  have hr : r = 0 := (sub_eq_zero.mp (he j)).symm.trans (hx j hjt)
  exact ⟨hr, fun i => (sub_eq_zero.mp (he i)).trans hr⟩

/-- Any relation on the touched coordinates also annihilates the constant
coordinate and holds on every cell, including the untouched cells. -/
theorem weighted (d : Data T J G a b) (s : σ → ι → ℂ) (u : σ → ℂ)
    (hs : ∀ j y, ∑ i, s j i * J i y = a y)
    (hu : ∀ i ∈ T, ∑ j, u j * s j i = 0) :
    (∑ j, u j) = 0 ∧ ∀ i, ∑ j, u j * s j i = 0 := by
  apply vanish d (fun i => ∑ j, u j * s j i) (∑ j, u j) hu
  intro y
  simp only [Finset.sum_mul, mul_assoc]
  rw [Finset.sum_comm]
  simp_rw [← Finset.mul_sum, hs]

/-- The signs on the touched cells determine the whole lift. -/
theorem agree (d : Data T J G a b) (s t : ι → ℂ)
    (hs : ∀ y, ∑ i, s i * J i y = a y)
    (ht : ∀ y, ∑ i, t i * J i y = a y)
    (h : ∀ i ∈ T, s i = t i) : s = t := by
  have hv := vanish d (fun i => s i - t i) 0
    (fun i hi => sub_eq_zero.mpr (h i hi)) (by
      intro y
      simp only [sub_mul, Finset.sum_sub_distrib, hs y, ht y, sub_self, zero_mul])
  exact funext fun i => sub_eq_zero.mp (hv.2 i)

end InverseScattering.ContactSignTransfer
