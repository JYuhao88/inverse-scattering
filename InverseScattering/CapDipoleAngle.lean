module

public import Mathlib.Analysis.InnerProductSpace.Projection.Submodule
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Energy lower bound from the angle of a restricted spectral subspace -/

public section

open scoped InnerProductSpace

set_option autoImplicit false

namespace InverseScattering

/-- An angle constraint forces a definite fraction of a unit trial into
the spectral complement. -/
theorem capDipoleAngle_energy_ge
    {p q beta low next energy : ℝ}
    (hmass : p ^ 2 + q ^ 2 = 1) (hp : 0 ≤ p) (hbeta : 0 ≤ beta)
    (hangle : beta * p ≤ q) (hgap : low ≤ next)
    (henergy : low * p ^ 2 + next * q ^ 2 ≤ energy) :
    low + (next - low) * (beta ^ 2 / (1 + beta ^ 2)) ≤ energy := by
  have hsquare := pow_le_pow_left₀ (mul_nonneg hbeta hp) hangle 2
  have hmassLower : beta ^ 2 / (1 + beta ^ 2) ≤ q ^ 2 := by
    apply (div_le_iff₀ (by positivity : 0 < 1 + beta ^ 2)).2
    calc
      beta ^ 2 = beta ^ 2 * (p ^ 2 + q ^ 2) := by rw [hmass, mul_one]
      _ = (beta * p) ^ 2 + beta ^ 2 * q ^ 2 := by ring
      _ ≤ q ^ 2 + beta ^ 2 * q ^ 2 := add_le_add hsquare le_rfl
      _ = q ^ 2 * (1 + beta ^ 2) := by ring
  calc
    _ ≤ low + (next - low) * q ^ 2 :=
      add_le_add le_rfl (mul_le_mul_of_nonneg_left hmassLower (sub_nonneg.mpr hgap))
    _ = low * (p ^ 2 + q ^ 2) + (next - low) * q ^ 2 := by rw [hmass, mul_one]
    _ = low * p ^ 2 + next * q ^ 2 := by ring
    _ ≤ energy := henergy

/-- A contracting restriction cannot increase the distance from the
low-frequency projection to the prescribed local solution space. -/
theorem capDipoleAngle_infDist_le
    {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [NormedAddCommGroup F] [NormedSpace ℝ F]
    (R : E →L[ℝ] F) (hR : ‖R‖ ≤ 1) (S : Submodule ℝ F)
    {v p : E} (hv : R v ∈ S) :
    Metric.infDist (R p) (S : Set F) ≤ ‖v - p‖ := by
  calc
    _ ≤ dist (R p) (R v) := Metric.infDist_le_dist_of_mem hv
    _ = ‖R (p - v)‖ := by rw [dist_eq_norm, map_sub]
    _ ≤ ‖R‖ * ‖p - v‖ := R.le_opNorm (p - v)
    _ ≤ 1 * ‖p - v‖ := mul_le_mul_of_nonneg_right hR (norm_nonneg _)
    _ = ‖v - p‖ := by rw [one_mul, norm_sub_rev]

/-- Spectral separation for a unit trial whose restriction is a local
solution. The lower angle bound is needed only on the projected subspace. -/
theorem capDipoleAngle_energy_ge_of_restriction
    {E F : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    [NormedAddCommGroup F] [NormedSpace ℝ F]
    (D : Submodule ℝ E) [D.HasOrthogonalProjection]
    (R : E →L[ℝ] F) (hR : ‖R‖ ≤ 1) (S : Submodule ℝ F)
    {v : E} (hunit : ‖v‖ = 1) (hv : R v ∈ S)
    {beta low next energy : ℝ} (hbeta : 0 ≤ beta) (hgap : low ≤ next)
    (hangle : ∀ p ∈ D, beta * ‖p‖ ≤ Metric.infDist (R p) (S : Set F))
    (henergy : low * ‖D.starProjection v‖ ^ 2 +
          next * ‖v - D.starProjection v‖ ^ 2 ≤ energy) :
    low + (next - low) * (beta ^ 2 / (1 + beta ^ 2)) ≤ energy := by
  let p := D.starProjection v
  have hp : p ∈ D := D.starProjection_apply_mem v
  have horth : ⟪v - p, p⟫_ℝ = 0 := D.starProjection_inner_eq_zero v p hp
  have hmass := norm_add_sq_eq_norm_sq_add_norm_sq_of_inner_eq_zero (v - p) p horth
  rw [sub_add_cancel, hunit] at hmass
  have hsplit : ‖p‖ ^ 2 + ‖v - p‖ ^ 2 = 1 := by
    simpa only [pow_two, one_mul, add_comm] using hmass.symm
  exact capDipoleAngle_energy_ge hsplit (norm_nonneg _) hbeta
    ((hangle p hp).trans (capDipoleAngle_infDist_le R hR S hv)) hgap henergy

end InverseScattering
