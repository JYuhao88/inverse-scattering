module

public import Mathlib.LinearAlgebra.Quotient.Basic

/-! # The residual test after normalizing an atomic coefficient -/

public section

set_option autoImplicit false

namespace InverseScattering

variable {𝕜 V H : Type*} [Ring 𝕜]
  [AddCommGroup V] [Module 𝕜 V] [AddCommGroup H] [Module 𝕜 H]

/-- Changing the reference vector without changing its atomic coefficient
changes its residual by the residual of a vector with zero atomic coefficient. -/
theorem residual_sub_mem_map_ker_of_atomic_eq
    (atomic : V →ₗ[𝕜] 𝕜) (residual : V →ₗ[𝕜] H) {v v₀ : V}
    (h : atomic v = atomic v₀) :
    residual v - residual v₀ ∈ atomic.ker.map residual := by
  rw [← map_sub]
  exact Submodule.mem_map_of_mem (by simp [LinearMap.mem_ker, h])

/-- A normalized vector can have zero residual precisely when a correction
with zero atomic coefficient cancels the residual of the reference vector. -/
theorem exists_normalized_atomic_residual_zero_iff
    (atomic : V →ₗ[𝕜] 𝕜) (residual : V →ₗ[𝕜] H) {v₀ : V}
    (h₀ : atomic v₀ = 1) :
    (∃ v : V, atomic v = 1 ∧ residual v = 0) ↔
      -residual v₀ ∈ atomic.ker.map residual := by
  constructor
  · rintro ⟨v, hAtomic, hResidual⟩
    simpa [hResidual] using
      residual_sub_mem_map_ker_of_atomic_eq atomic residual (hAtomic.trans h₀.symm)
  · intro h
    obtain ⟨w, hw, hCorrection⟩ := Submodule.mem_map.mp h
    exact ⟨v₀ + w, by simp [h₀, LinearMap.mem_ker.mp hw], by simp [hCorrection]⟩

/-- The quotient residual is independent of the choice of vector with a
prescribed atomic coefficient. -/
theorem residual_quotient_eq_of_atomic_eq
    (atomic : V →ₗ[𝕜] 𝕜) (residual : V →ₗ[𝕜] H) {v v₀ : V}
    (h : atomic v = atomic v₀) :
    (atomic.ker.map residual).mkQ (residual v) =
      (atomic.ker.map residual).mkQ (residual v₀) := by
  apply sub_eq_zero.mp
  rw [← map_sub, ← LinearMap.mem_ker, Submodule.ker_mkQ]
  exact residual_sub_mem_map_ker_of_atomic_eq atomic residual h

end InverseScattering
