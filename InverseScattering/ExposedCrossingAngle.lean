module

public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
public import Mathlib.NumberTheory.Real.Irrational
public import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith

/-! # Angles at an exposed crossing of smooth Dirichlet walls -/

public noncomputable section

open Set

set_option autoImplicit false

namespace InverseScattering

/-- A nonzero angular harmonic of positive degree vanishing on the lines at
angles 0 and θ has a zero of sin(n θ). The physical leading harmonic and its
degree are supplied by the boundary expansion. -/
theorem crossingAngle_sine_zero {n : ℕ} {θ A B : ℝ} (h : A ≠ 0 ∨ B ≠ 0)
    (h₀ : A * Real.cos 0 + B * Real.sin 0 = 0)
    (hθ : A * Real.cos (n * θ) + B * Real.sin (n * θ) = 0) :
    Real.sin (n * θ) = 0 := by
  have hA : A = 0 := by simpa using h₀
  have hB : B ≠ 0 := h.resolve_left (not_not.mpr hA)
  rw [hA, zero_mul, zero_add] at hθ
  exact (mul_eq_zero.mp hθ).resolve_left hB

/-- The angular frequency supplies a denominator for the normalized angle. -/
theorem crossingAngle_rational_of_sine_zero {n : ℕ} (hn : 0 < n) {θ : ℝ}
    (h : Real.sin (n * θ) = 0) :
    ∃ j : ℤ, θ / Real.pi = (j : ℝ) / n := by
  obtain ⟨j, hj⟩ := Real.sin_eq_zero_iff.mp h
  exact ⟨j, (div_eq_div_iff Real.pi_ne_zero (Nat.cast_ne_zero.mpr hn.ne')).mpr
    (by simpa [mul_comm] using hj.symm)⟩

/-- Even if the degree changes along the edge, a continuous angle with a
nontrivial integral harmonic zero at each point is constant on a connected set. -/
theorem crossingAngle_constant_on_connected_edge {X : Type*} [TopologicalSpace X]
    {E : Set X} (hE : IsPreconnected E) {angle : X → ℝ} (hc : ContinuousOn angle E)
    (hmode : ∀ x ∈ E, ∃ n : ℕ, 0 < n ∧ Real.sin (n * angle x) = 0)
    {p q : X} (hp : p ∈ E) (hq : q ∈ E) : angle p = angle q := by
  let f (x : X) := angle x / Real.pi
  have hf : ContinuousOn f E := hc.div_const _
  have forbid {x y : X} (hx : x ∈ E) (hy : y ∈ E) : ¬ f x < f y := by
    intro hlt
    obtain ⟨w, hw, hxw, hwy⟩ := exists_irrational_btwn hlt
    obtain ⟨v, hv, hvw⟩ := hE.intermediate_value hx hy hf ⟨hxw.le, hwy.le⟩
    obtain ⟨n, hn, hs⟩ := hmode v hv
    obtain ⟨j, hj⟩ := crossingAngle_rational_of_sine_zero hn hs
    have hbad := (irrational_iff_ne_rational _).mp hw j (n : ℤ)
      (Int.natCast_ne_zero.mpr hn.ne')
    apply hbad
    rw [← hvw]
    simpa [f] using hj
  have heq : f p = f q := le_antisymm (le_of_not_gt (forbid hq hp)) (le_of_not_gt (forbid hp hq))
  exact (div_left_inj' Real.pi_ne_zero).mp heq

/-- A transverse family tending to a parallel-normal endpoint cannot obey
the same integral harmonic condition on the whole connected edge. -/
theorem crossingAngle_obstruction_at_tangent_limit {X : Type*} [TopologicalSpace X]
    {E : Set X} (hE : IsPreconnected E) {angle : X → ℝ} (hc : ContinuousOn angle E)
    {p q : X} (hp : p ∈ E) (hq : q ∈ closure E) (hcq : ContinuousAt angle q)
    (hsep : angle p ≠ angle q) :
    ¬ ∀ x ∈ E, ∃ n : ℕ, 0 < n ∧ Real.sin (n * angle x) = 0 := by
  intro h
  have hlim : Filter.Tendsto angle (nhdsWithin q E) (nhds (angle p)) := by
    apply tendsto_const_nhds.congr'
    filter_upwards [self_mem_nhdsWithin] with x hx
    exact crossingAngle_constant_on_connected_edge hE hc h hp hx
  have : (nhdsWithin q E).NeBot := mem_closure_iff_nhdsWithin_neBot.mp hq
  exact hsep (tendsto_nhds_unique hlim hcq.continuousWithinAt)

end InverseScattering
