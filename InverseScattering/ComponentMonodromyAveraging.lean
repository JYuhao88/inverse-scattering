module

public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Algebra.Group.Units.Equiv

/-! # Averaging the returned layer identities over a finite sign group -/

public section

open scoped BigOperators Classical

set_option autoImplicit false

namespace InverseScattering

variable {G ι : Type*} [Group G] [Fintype G] [Fintype ι]

/-- Translation by an element on which a character is nontrivial forces its
finite sum to vanish. The group need not be abelian. -/
theorem monodromyCharacter_sum_eq_zero (χ : G →* ℂ) (hχ : χ ≠ 1) :
    ∑ g : G, χ g = 0 := by
  obtain ⟨a, ha⟩ : ∃ a : G, χ a ≠ 1 := by
    by_contra! h
    apply hχ
    ext a
    exact h a
  have hsum : χ a * (∑ g : G, χ g) = ∑ g : G, χ g := by
    rw [Finset.mul_sum]
    simp_rw [← map_mul]
    exact Equiv.sum_comp (Equiv.mulLeft a) χ
  apply (mul_eq_zero.mp ?_).resolve_left (sub_ne_zero.mpr ha)
  rw [sub_mul, one_mul, hsum, sub_self]

private theorem monodromyCharacter_sum_mul
    (ψ χ : G →* ℂ) (hψ : ∀ g, ψ g * ψ g = 1) :
    ∑ g : G, ψ g * χ g = if χ = ψ then (Fintype.card G : ℂ) else 0 := by
  by_cases h : χ = ψ
  · simp [h, hψ]
  · rw [ite_eq_right h]
    have hproduct : ψ * χ ≠ 1 := by
      intro heq
      apply h
      ext g
      have hg : ψ g * χ g = 1 := DFunLike.congr_fun heq g
      calc
        χ g = (ψ g * ψ g) * χ g := by rw [hψ, one_mul]
        _ = ψ g := by rw [mul_assoc, hg, mul_one]
    simpa only [MonoidHom.mul_apply] using
      monodromyCharacter_sum_eq_zero (ψ * χ) hproduct

/-- If each source is flipped by some group element, averaging the returned
identities cancels every sign-dependent term. -/
theorem eq_of_monodromyCharacter_coverage (χ : ι → G →* ℂ) (C : ι → ℂ)
    {incident invariantPart : ℂ} (hχ : ∀ j, χ j ≠ 1)
    (hreturn : ∀ g : G, incident = invariantPart + ∑ j, χ j g * C j) :
    incident = invariantPart := by
  have hcard : (Fintype.card G : ℂ) ≠ 0 := Nat.cast_ne_zero.mpr Fintype.card_ne_zero
  apply mul_left_cancel₀ hcard
  calc
    (Fintype.card G : ℂ) * incident = ∑ _g : G, incident := by simp
    _ = ∑ g : G, (invariantPart + ∑ j, χ j g * C j) :=
      Finset.sum_congr rfl (fun g _ => hreturn g)
    _ = (Fintype.card G : ℂ) * invariantPart := by
      rw [Finset.sum_add_distrib, Finset.sum_comm]
      simp_rw [← Finset.sum_mul, monodromyCharacter_sum_eq_zero _ (hχ _), zero_mul]
      simp

/-- Weighting by a nontrivial sign character extracts exactly the source
components on which the group acts by that same character. -/
theorem sum_eq_zero_of_monodromyCharacter_class (χ : ι → G →* ℂ) (C : ι → ℂ)
    {ψ : G →* ℂ} (hψ : ψ ≠ 1) (hsign : ∀ g, ψ g * ψ g = 1)
    {incident invariantPart : ℂ}
    (hreturn : ∀ g : G, incident = invariantPart + ∑ j, χ j g * C j) :
    ∑ j ∈ Finset.univ.filter (fun j => χ j = ψ), C j = 0 := by
  have hcard : (Fintype.card G : ℂ) ≠ 0 := Nat.cast_ne_zero.mpr Fintype.card_ne_zero
  have hweighted : ∑ g : G, ψ g * incident = 0 := by
    rw [← Finset.sum_mul, monodromyCharacter_sum_eq_zero ψ hψ, zero_mul]
  apply mul_left_cancel₀ hcard
  calc
    (Fintype.card G : ℂ) * (∑ j ∈ Finset.univ.filter (fun j => χ j = ψ), C j) =
        ∑ j, (∑ g : G, ψ g * χ j g) * C j := by
      simp_rw [monodromyCharacter_sum_mul ψ _ hsign]
      rw [Finset.sum_filter, Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro j _
      by_cases hj : χ j = ψ <;> simp [hj]
    _ = ∑ g : G, ψ g * (invariantPart + ∑ j, χ j g * C j) := by
      simp_rw [Finset.sum_mul, mul_add, Finset.mul_sum, ← mul_assoc,
        Finset.sum_add_distrib]
      rw [← Finset.sum_mul, monodromyCharacter_sum_eq_zero ψ hψ, zero_mul, zero_add,
        Finset.sum_comm]
    _ = 0 := by simpa only [← hreturn] using hweighted
    _ = (Fintype.card G : ℂ) * 0 := (mul_zero _).symm

end InverseScattering
