module

public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.InnerProductSpace.Laplacian
import Mathlib.Tactic.Ring

/-! # Classical Helmholtz solutions -/

public section

open Set
open scoped Laplacian

set_option autoImplicit false

namespace InverseScattering

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  [FiniteDimensional ℝ E]

/-- The classical homogeneous Helmholtz equation on an open region. -/
@[expose] def SolvesHelmholtzOn (k : ℝ) (u : E → ℂ) (U : Set E) : Prop :=
  ∀ x ∈ U, ContDiffAt ℝ 2 u x ∧ Δ u x + (k : ℂ) ^ 2 * u x = 0

theorem SolvesHelmholtzOn.mono {k : ℝ} {u : E → ℂ} {U V : Set E}
    (hu : SolvesHelmholtzOn k u U) (hVU : V ⊆ U) :
    SolvesHelmholtzOn k u V :=
  fun x hx => hu x (hVU hx)

theorem SolvesHelmholtzOn.continuousOn {k : ℝ} {u : E → ℂ} {U : Set E}
    (hu : SolvesHelmholtzOn k u U) : ContinuousOn u U :=
  fun x hx => (hu x hx).1.continuousAt.continuousWithinAt

/-- The equation on an open region only depends on the field there. -/
theorem SolvesHelmholtzOn.congr_of_eqOn {k : ℝ} {u v : E → ℂ} {U : Set E}
    (hu : SolvesHelmholtzOn k u U) (hU : IsOpen U) (he : EqOn v u U) :
    SolvesHelmholtzOn k v U := by
  intro x hx
  have hNear : v =ᶠ[nhds x] u := (hU.eventually_mem hx).mono fun _ hy => he hy
  obtain ⟨hDiff, hPDE⟩ := hu x hx
  exact ⟨hDiff.congr_of_eventuallyEq hNear, by
    rwa [(InnerProductSpace.laplacian_congr_nhds hNear).eq_of_nhds, hNear.eq_of_nhds]⟩

/-- Equal wavenumbers allow subtraction of two homogeneous solutions. -/
theorem SolvesHelmholtzOn.sub {k : ℝ} {u v : E → ℂ} {U : Set E}
    (hu : SolvesHelmholtzOn k u U) (hv : SolvesHelmholtzOn k v U) :
    SolvesHelmholtzOn k (u - v) U := by
  intro x hx
  obtain ⟨huDiff, huEq⟩ := hu x hx
  obtain ⟨hvDiff, hvEq⟩ := hv x hx
  refine ⟨huDiff.sub hvDiff, ?_⟩
  rw [huDiff.laplacian_sub hvDiff]
  simp only [Pi.sub_apply, mul_sub]
  calc
    Δ u x - Δ v x + ((k : ℂ) ^ 2 * u x - (k : ℂ) ^ 2 * v x) =
        (Δ u x + (k : ℂ) ^ 2 * u x) - (Δ v x + (k : ℂ) ^ 2 * v x) := by ring
    _ = 0 := by rw [huEq, hvEq, sub_self]

end InverseScattering
