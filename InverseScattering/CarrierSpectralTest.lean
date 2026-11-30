module

public import Mathlib.Basic.Real.Basic
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.Tactic.Linarith

/-! # Finite-dimensional inequalities for prescribed carrier data -/

public section

set_option autoImplicit false

namespace InverseScattering

variable {V Y E : Type*} [AddCommGroup V] [Module ℝ V]
  [AddCommGroup Y] [Module ℝ Y]

/-- The response form is strictly negative on every nonzero carrier coefficient
whose residual has no low modes, provided zero residual energy there forces
the coefficient to vanish. -/
theorem carrier_response_neg_of_lowMode_eq_zero
    (lowMode : V →ₗ[ℝ] Y) (response residualEnergy : V → ℝ)
    (hBalance : ∀ v, response v + residualEnergy v = 0)
    (hNonnegative : ∀ v, lowMode v = 0 → 0 ≤ residualEnergy v)
    (hZero : ∀ v, lowMode v = 0 → residualEnergy v = 0 → v = 0)
    {v : V} (hv : v ≠ 0) (hLow : lowMode v = 0) : response v < 0 := by
  have hPositive : 0 < residualEnergy v :=
    lt_of_le_of_ne (hNonnegative v hLow) (Ne.symm fun h => hv (hZero v hLow h))
  linarith [hBalance v]

variable [Module.Finite ℝ Y]

/-- A subspace on which the compatible response is nonnegative injects into the
strictly lower complementary spectral subspace. -/
theorem finrank_carrier_nonnegative_trial_le
    (lowMode : V →ₗ[ℝ] Y) (response residualEnergy : V → ℝ)
    (hBalance : ∀ v, response v + residualEnergy v = 0)
    (hNonnegative : ∀ v, lowMode v = 0 → 0 ≤ residualEnergy v)
    (hZero : ∀ v, lowMode v = 0 → residualEnergy v = 0 → v = 0)
    (trial : Submodule ℝ V) (hTrial : ∀ v : trial, 0 ≤ response v) :
    Module.finrank ℝ trial ≤ Module.finrank ℝ Y := by
  let projection : trial →ₗ[ℝ] Y := lowMode.comp trial.subtype
  have hInjective : Function.Injective projection := by
    apply LinearMap.ker_eq_bot.mp
    apply le_antisymm _ bot_le
    intro v hv
    have hLow : lowMode v = 0 := LinearMap.mem_ker.mp hv
    by_contra hBot
    have hNonzero : (v : V) ≠ 0 := by
      intro h
      exact hBot (by simpa using (Subtype.ext h : v = 0))
    exact (not_lt_of_ge (hTrial v))
      (carrier_response_neg_of_lowMode_eq_zero lowMode response residualEnergy
        hBalance hNonnegative hZero hNonzero hLow)
  exact projection.finrank_le_finrank_of_injective hInjective

variable [Module.Finite ℝ V] [AddCommGroup E] [Module ℝ E]

/-- Carrier dimension is bounded by compatibility rank, the low complementary
dimension, and any upper bound on the negative response index. -/
theorem finrank_le_carrier_response_budget
    (compatibility : V →ₗ[ℝ] E) (lowMode : compatibility.ker →ₗ[ℝ] Y)
    (response residualEnergy : compatibility.ker → ℝ)
    (hBalance : ∀ v, response v + residualEnergy v = 0)
    (hNonnegative : ∀ v, lowMode v = 0 → 0 ≤ residualEnergy v)
    (hZero : ∀ v, lowMode v = 0 → residualEnergy v = 0 → v = 0)
    (indexBound : ℕ)
    (hIndex : ∀ trial : Submodule ℝ compatibility.ker,
      (∀ v : trial, (v : compatibility.ker) ≠ 0 → response v < 0) →
        Module.finrank ℝ trial ≤ indexBound) :
    Module.finrank ℝ V ≤
      Module.finrank ℝ compatibility.range + Module.finrank ℝ Y + indexBound := by
  have hNegative : Module.finrank ℝ lowMode.ker ≤ indexBound := by
    apply hIndex
    intro v hv
    exact carrier_response_neg_of_lowMode_eq_zero lowMode response residualEnergy
      hBalance hNonnegative hZero hv (LinearMap.mem_ker.mp v.property)
  have hRange : Module.finrank ℝ lowMode.range ≤ Module.finrank ℝ Y :=
    Submodule.finrank_le _
  have hLow := lowMode.finrank_range_add_finrank_ker
  have hCompatible := compatibility.finrank_range_add_finrank_ker
  omega

end InverseScattering
