module

public import Mathlib.Basic.Real.Basic
public import Mathlib.Algebra.Module.LinearMap.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.GCongr

/-! # Mixed derivatives of the volume transform and single-wave energy

The first two lemmas handle the tensor algebra after commuting the
derivatives of the Hessian along a sphere. The other two are scalar steps
in separate physical exclusions. The hypotheses from PDEs, normal
correspondence and energy estimates are not formalized here.
-/

public section
set_option autoImplicit false

namespace InverseScattering

/-- Commutation of two tangent derivatives removes the common symmetric term. -/
theorem volume_mixed_rows (bu bv hu hv b huv : ℝ)
    (comm : 2 * bu * hv + b * huv = 2 * bv * hu + b * huv) :
    bu * hv = bv * hu := by
  linarith

/-- If p and q have a right inverse on two coordinates, the mixed relation
forces one common multiplier for both rows f and g. -/
theorem volume_common_multiplier {V : Type*} [AddCommGroup V] [Module ℝ V]
    (p q f g : V →ₗ[ℝ] ℝ) (u v : V)
    (pu : p u = 1) (qu : q u = 0) (pv : p v = 0) (qv : q v = 1)
    (mixed : ∀ x : V, p x * g x = q x * f x) :
    ∃ c : ℝ, (∀ x, f x = c * p x) ∧ (∀ x, g x = c * q x) := by
  have gu : g u = 0 := by simpa [pu, qu] using mixed u
  have fv : f v = 0 := by simpa [pv, qv] using (mixed v).symm
  have gv : g v = f u := by
    simpa [map_add, pu, pv, qu, qv, gu, fv] using mixed (u + v)
  refine ⟨f u, ?_, ?_⟩
  · intro x
    have h := mixed (x + v)
    simp only [map_add, pv, qv, fv, gv] at h
    nlinarith [mixed x]
  · intro x
    have h := mixed (x + u)
    simp only [map_add, pu, qu, gu] at h
    nlinarith [mixed x]

/-- At a radial graph the variable lower endpoint contributes a positive
mixed term. Use the full derivative of the boundary datum g.
a and b are real and imaginary parts along a unit angular coordinate,
u and v the corresponding radial derivative, and t the radius derivative. -/
theorem volume_radial_flux (a b u v t R : ℝ) (pos : 0 < R) :
    (a ^ 2 + b ^ 2 + 2 * (u * a + v * b) * t) / R - R * (u ^ 2 + v ^ 2) =
    ((a + u * t) ^ 2 + (b + v * t) ^ 2) / R -
      (R + t ^ 2 / R) * (u ^ 2 + v ^ 2) := by
  field_simp
  ring

/-- The split test on the rotated real and imaginary tuple excludes a
normalized real wave whenever it is strictly positive on that tuple. -/
theorem volume_split_exclusion (a b q θ : ℝ) (hp : 0 < θ) (hl : θ < 1)
    (bound : a ^ 2 ≤ q) (necessary : 1 ≤ a + b)
    (test : q / θ + b ^ 2 / (1 - θ) < 1) : False := by
  have hd : 0 < 1 - θ := by linarith
  have h : (a + b)^2 ≤ a^2 / θ + b^2 / (1 - θ) := by
    field_simp
    nlinarith [sq_nonneg ((1 - θ) * a - θ * b)]
  have hq : a^2 / θ ≤ q / θ := by gcongr
  nlinarith [sq_nonneg (a + b - 1)]

end InverseScattering
