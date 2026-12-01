module

public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Basic.Real.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Piecewise
import Mathlib.Algebra.BigOperators.Group.Finset.Sigma

/-! # Flux through a finite nodal-domain cut -/

public section

open scoped BigOperators

set_option autoImplicit false

namespace InverseScattering

variable {V E : Type*} [DecidableEq V] [Fintype E]

/-- Summing conservation over a set of chambers cancels every interior
interface. Only the signed cut flux and the sum of boundary loads remain. -/
theorem meridian_cut_flux_eq_boundary_load
    (A : Finset V) (source target : E → V) (flux : E → ℝ) (load : V → ℝ)
    (h : ∀ x ∈ A, (∑ e, ((if source e = x then flux e else 0) -
      (if target e = x then flux e else 0))) = load x) :
    (∑ e, ((if source e ∈ A then flux e else 0) -
      (if target e ∈ A then flux e else 0))) = ∑ x ∈ A, load x := by
  calc
    _ = ∑ e, ∑ x ∈ A, ((if source e = x then flux e else 0) -
          (if target e = x then flux e else 0)) := by
      apply Finset.sum_congr rfl
      intro e _
      rw [Finset.sum_sub_distrib]
      simp
    _ = ∑ x ∈ A, ∑ e, ((if source e = x then flux e else 0) -
          (if target e = x then flux e else 0)) := Finset.sum_comm
    _ = ∑ x ∈ A, load x := Finset.sum_congr rfl h

/-- A sole edge leaving a chamber cut carries exactly its net boundary load.
For homogeneous chamber conservation every such bridge has zero flux. -/
theorem meridian_bridge_flux_eq_boundary_load [DecidableEq E]
    (A : Finset V) (source target : E → V) (flux : E → ℝ) (load : V → ℝ) (e₀ : E)
    (h : ∀ x ∈ A, (∑ e, ((if source e = x then flux e else 0) -
      (if target e = x then flux e else 0))) = load x)
    (hs : source e₀ ∈ A) (ht : target e₀ ∉ A)
    (hbridge : ∀ e ≠ e₀, source e ∈ A ↔ target e ∈ A) :
    flux e₀ = ∑ x ∈ A, load x := by
  have hcut := meridian_cut_flux_eq_boundary_load A source target flux load h
  rw [Finset.sum_eq_single e₀] at hcut
  · simpa [hs, ht] using hcut
  · intro e _ hne
    by_cases hm : source e ∈ A
    · simp [hm, (hbridge e hne).mp hm]
    · have hmt : target e ∉ A := fun hmem => hm ((hbridge e hne).mpr hmem)
      simp [hm, hmt]
  · simp

end InverseScattering
