module

public import Mathlib.Analysis.Analytic.Uniqueness
public import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Tactic.Linarith

/-! # Ordering two returning wall graphs

A local analysis of the mixed equation identifies the two graph germs at any
intersection. Here the real equatorial ordering is propagated on the common lift
and converted into an ordering of the inverse heights.
-/

public section

open Filter Set Topology

set_option autoImplicit false

namespace InverseScattering

/-- An analytic pair whose intersections are common germs keeps its strict
ordering from one point throughout the connected parameter interval. -/
theorem foldWall_lt_of_agree_near_intersections {I : Set ℝ} {inner outer : ℝ → ℝ}
    (hI : IsPreconnected I) (hi : AnalyticOnNhd ℝ inner I)
    (ho : AnalyticOnNhd ℝ outer I)
    (hMeet : ∀ t ∈ I, inner t = outer t → inner =ᶠ[𝓝 t] outer)
    {p : ℝ} (hp : p ∈ I) (hStart : inner p < outer p) :
    ∀ t ∈ I, inner t < outer t := by
  intro t ht
  by_contra! hOpp
  obtain ⟨m, hm, hEq⟩ := hI.intermediate_value₂ hp ht hi.continuousOn ho.continuousOn
    hStart.le hOpp
  exact hStart.ne (hi.eqOn_of_preconnected_of_eventuallyEq ho hI hm (hMeet m hm hEq) hp)

/-- At the same transverse radius, an ordered pair of outgoing ordinate
graphs gives the reverse ordering of the two characteristic abscissas and a
strict ordering of imaginary heights. -/
theorem foldReturning_inverse_height_lt {I : Set ℝ} {inner outer : ℝ → ℝ}
    (hInner : MonotoneOn inner I) {xᵢ xₒ T : ℝ}
    (hi : xᵢ ∈ I) (ho : xₒ ∈ I) (hAtOuter : inner xₒ < outer xₒ)
    (hTi : xᵢ + inner xᵢ = 2 * T) (hTo : xₒ + outer xₒ = 2 * T) :
    T - xᵢ < T - xₒ := by
  by_contra! h
  have hX : xᵢ ≤ xₒ := by linarith only [h]
  have hY := hInner hi ho hX
  linarith only [hX, hY, hAtOuter, hTi, hTo]

end InverseScattering
