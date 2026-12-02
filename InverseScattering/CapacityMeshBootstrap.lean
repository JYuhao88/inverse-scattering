module

public import Mathlib.Analysis.Real.Sqrt
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # The scalar absorption estimate for a capacitary collar mesh -/

public section

set_option autoImplicit false

namespace InverseScattering

/-- Absorbing the collar mass term leaves a linear bound in the mesh width. -/
theorem capacityMesh_energy_le {ρ G A B : ℝ}
    (hρ : 0 ≤ ρ) (hG : 0 ≤ G) (hB : 0 ≤ B) (hsmall : A * ρ ^ 2 ≤ 1 / 2)
    (henergy : G ≤ A * ρ ^ 2 * G + B * Real.sqrt (ρ * G)) :
    G ≤ 4 * B ^ 2 * ρ := by
  have hmass := mul_le_mul_of_nonneg_right hsmall hG
  have hhalf : G / 2 ≤ B * Real.sqrt (ρ * G) := by linarith
  have hsquare : (G / 2) ^ 2 ≤ (B * Real.sqrt (ρ * G)) ^ 2 := by
    have hsum : 0 ≤ B * Real.sqrt (ρ * G) + G / 2 := by positivity
    nlinarith [mul_nonneg (sub_nonneg.mpr hhalf) hsum]
  rw [mul_pow, Real.sq_sqrt (mul_nonneg hρ hG)] at hsquare
  rcases eq_or_lt_of_le hG with hzero | hpos
  · rw [← hzero]
    positivity
  · by_contra! hbad
    nlinarith [mul_pos (sub_pos.mpr hbad) hpos]

/-- The same absorption and a squared trace estimate give a linear bound
for the trace norm itself. -/
theorem capacityMesh_trace_le {ρ G A B D m : ℝ}
    (hρ : 0 ≤ ρ) (hG : 0 ≤ G) (hB : 0 ≤ B) (hD : 0 ≤ D)
    (hsmall : A * ρ ^ 2 ≤ 1 / 2)
    (henergy : G ≤ A * ρ ^ 2 * G + B * Real.sqrt (ρ * G))
    (htrace : m ^ 2 ≤ D * ρ * G) :
    m ≤ 2 * B * Real.sqrt D * ρ := by
  have hbound : m ^ 2 ≤ (2 * B * Real.sqrt D * ρ) ^ 2 := calc
    m ^ 2 ≤ D * ρ * G := htrace
    _ ≤ D * ρ * (4 * B ^ 2 * ρ) := mul_le_mul_of_nonneg_left
      (capacityMesh_energy_le hρ hG hB hsmall henergy) (mul_nonneg hD hρ)
    _ = (2 * B * Real.sqrt D * ρ) ^ 2 := by
      rw [mul_pow, mul_pow, mul_pow, Real.sq_sqrt hD]
      ring
  have hnonneg : 0 ≤ 2 * B * Real.sqrt D * ρ := by positivity
  by_contra! hbad
  have hsum : 0 < m + 2 * B * Real.sqrt D * ρ := by linarith
  nlinarith [mul_pos (sub_pos.mpr hbad) hsum]

end InverseScattering
