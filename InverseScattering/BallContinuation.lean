module

public import Mathlib.Topology.Connected.Basic
public import Mathlib.Topology.MetricSpace.Pseudo.Defs
import Mathlib.Tactic.Linarith

/-! # Propagating local vanishing through an open connected domain -/

public section

open Filter Set Topology

set_option autoImplicit false

namespace InverseScattering

/-- A local theorem that propagates vanishing from the center of a ball to
its whole interior propagates vanishing throughout any preconnected open
domain. The argument uses only metric balls and preconnectedness. -/
theorem eqOn_zero_of_ball_continuation
    {X Y : Type*} [PseudoMetricSpace X] [Zero Y] {U : Set X} {u : X → Y} {x₀ : X}
    (hU : IsOpen U) (hconn : IsPreconnected U) (hx₀ : x₀ ∈ U)
    (hzero : ∀ᶠ x in 𝓝 x₀, u x = 0)
    (hball : ∀ (c : X) (r : ℝ), 0 < r → Metric.ball c r ⊆ U →
      (∀ᶠ x in 𝓝 c, u x = 0) → EqOn u 0 (Metric.ball c r)) :
    EqOn u 0 U := by
  let Z : Set X := interior {x | u x = 0}
  have hZopen : IsOpen Z := isOpen_interior
  have hxZ : x₀ ∈ Z := mem_interior_iff_mem_nhds.mpr hzero
  have hZclosed : closure Z ∩ U ⊆ Z := by
    intro p hp
    obtain ⟨δ, hδ, hδU⟩ := Metric.isOpen_iff.mp hU p hp.2
    obtain ⟨q, hqZ, hpq⟩ := Metric.mem_closure_iff.mp hp.1 (δ / 4) (by linarith)
    have hsub : Metric.ball q (δ / 2) ⊆ Metric.ball p δ := by
      apply Metric.ball_subset_ball'
      rw [dist_comm q p]
      linarith
    have hqzero : ∀ᶠ x in 𝓝 q, u x = 0 := mem_interior_iff_mem_nhds.mp hqZ
    have hz : EqOn u 0 (Metric.ball q (δ / 2)) :=
      hball q (δ / 2) (by linarith) (hsub.trans hδU) hqzero
    have hpball : p ∈ Metric.ball q (δ / 2) := Metric.mem_ball.mpr (by linarith)
    exact mem_interior_iff_mem_nhds.mpr <|
      mem_of_superset (Metric.isOpen_ball.mem_nhds hpball) hz
  have hUZ : U ⊆ Z := hconn.subset_of_closure_inter_subset hZopen ⟨x₀, hx₀, hxZ⟩ hZclosed
  intro x hx
  have hxzero : x ∈ {z : X | u z = 0} := interior_subset (hUZ hx)
  simpa only [mem_ofPred_eq, Pi.zero_apply] using hxzero

end InverseScattering
