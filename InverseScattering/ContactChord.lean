module

public import Mathlib.Analysis.Complex.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Contacts forced by projecting a complex curve along a real ray

The input is the compact closure K of a positive ray section A. Openness
in the real ray parameter follows separately from the complex open mapping
theorem on an irreducible curve. The characteristic-circle distance bound
and the scattering continuation are not formalized here. -/

public section
set_option autoImplicit false
open Set

namespace InverseScattering.ContactChord

/-- A positive parameter maximum on the compact closure cannot be safe.
Here A includes all safe points of K. Its parameter image is open in ℝ
because the parameter has been restricted to an open interval. -/
theorem contact {E : Type*} [TopologicalSpace E] {A K : Set E} {p : E → ℝ}
    (hk : IsCompact K) (hsub : A ⊆ K) (hp : ContinuousOn p K)
    (ho : IsOpen (p '' A)) {z : E} (hz : z ∈ A) (hpos : 0 < p z) :
    ∃ w ∈ K, w ∉ A ∧ 0 < p w ∧ ∀ y ∈ K, p y ≤ p w := by
  obtain ⟨w, hw, hm⟩ := hk.exists_isMaxOn ⟨z, hsub hz⟩ hp
  refine ⟨w, hw, ?_, lt_of_lt_of_le hpos (hm (hsub hz)), fun _ hy => hm hy⟩
  intro ha
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp ho (p w) ⟨w, ha, rfl⟩
  have hi : p w + ε / 2 ∈ Metric.ball (p w) ε := by
    rw [Metric.mem_ball, Real.dist_eq, add_sub_cancel_left, abs_of_pos (half_pos hε)]
    exact half_lt_self hε
  obtain ⟨y, hy, he⟩ := hball hi
  have hle : p y ≤ p w := hm (hsub hy)
  linarith

/-- On the prescribed quadratic path the squared distance to the real
line point x + u n has both desired roots, including the case α = 0. -/
theorem factor (α t u : ℂ) :
    -α * t^2 - 2 * u * ((α - 1) * t / 2) + u^2 = (u + t) * (u - α * t) := by
  ring

/-- The interior anchor excludes the far endpoint of the ray interval. -/
theorem endpoint {r ℓ α t : ℝ} (hr : 0 < r) (ht : t ≤ ℓ)
    (h : r^2 ≤ (ℓ - t) * (ℓ + α * t)) : t < ℓ := by
  apply lt_of_le_of_ne ht
  intro he
  rw [he, sub_self, zero_mul] at h
  exact (not_lt_of_ge h) (sq_pos_of_pos hr)

/-- If D is the distance from the anchor to the centre in the circle
plane, the radial clearance controls the radius ρ of the contact. -/
theorem radius {D ρ r ℓ α t : ℝ} (hr : 0 < r) (hρ : 0 ≤ ρ) (h : ρ + r ≤ D)
    (hq : D^2 - ρ^2 = (ℓ - t) * (ℓ + α * t)) :
    2 * r * ρ + r^2 ≤ (ℓ - t) * (ℓ + α * t) := by
  have hp : 0 ≤ (D - (ρ + r)) * (D + (ρ + r)) :=
    mul_nonneg (sub_nonneg.mpr h) (by linarith)
  nlinarith

end InverseScattering.ContactChord
