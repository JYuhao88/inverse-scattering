module

public import Mathlib.Analysis.Real.Pi.Bounds
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Local volume and relative phase sector estimates

The geometric, weak PDE and integral estimates are hypotheses here. We check the
scalar steps of the two tests, including the small margin in the ball estimate. -/

public section
open Real
set_option autoImplicit false

namespace InverseScattering.ChamberSector

/-- Radius two in three dimensions. The volume estimate retains a strict margin. -/
theorem layerVolume {b m E D : ℝ}
    (hb : 0 < b) (hb' : b ≤ 1 / 2) (hm : 0 ≤ m)
    (hE : E ≤ 44 * π * b)
    (hCS : D ^ 2 ≤ m * E)
    (hP : b * (32 * π / 3 - m) ≤ 4 * D) :
    b / 2 < m := by
  by_contra! h
  have hq : 352 * π < (32 * π / 3 - 1 / 4) ^ 2 := by
    nlinarith only [Real.pi_gt_d4, sq_nonneg (π - 3.1415)]
  have hl : b * (32 * π / 3 - 1 / 4) ≤ 4 * D := by
    apply le_trans _ hP
    exact mul_le_mul_of_nonneg_left (by linarith only [h, hb']) hb.le
  have hp : 0 < b * (32 * π / 3 - 1 / 4) :=
    mul_pos hb (by linarith only [Real.pi_gt_three])
  have hu := (hCS.trans (mul_le_mul_of_nonneg_left hE hm)).trans
    (mul_le_mul_of_nonneg_right h (show 0 ≤ 44 * π * b by positivity))
  have hl' := mul_self_le_mul_self hp.le hl
  nlinarith only [hu, hl', mul_lt_mul_of_pos_left hq (pow_pos hb 2)]

/-- Scalar part of the relative-phase identity. The angular averages are
taken against the signed transport measure, not against the mass measure. -/
theorem energySplit (a c qsq drift : ℝ) :
    a * qsq - c * (qsq + 2 * drift) =
      (a - c) * (qsq + drift) - (a + c) * drift := by
  ring

/-- After dividing by the squared wave number, T is the phase energy,
N the sector mass, and Y the weighted directional term. -/
theorem sectorMass {T N Y G μ : ℝ} (hT : 0 < T) (hN : 0 ≤ N)
    (hG : 0 ≤ G) (hμ : 0 < μ) (hY : μ * T ≤ Y)
    (hCS : Y ^ 2 ≤ N * (G * T + Y)) :
    μ ^ 2 * T / (G + μ) ≤ N := by
  have hp := lt_of_lt_of_le (mul_pos hμ hT) hY
  have aux : μ * (G * T + Y) ≤ (G + μ) * Y := by
    nlinarith only [mul_le_mul_of_nonneg_left hY hG]
  have step : μ * Y ≤ N * (G + μ) := by
    apply le_of_mul_le_mul_right _ hp
    nlinarith only [mul_le_mul_of_nonneg_left aux hN,
      mul_le_mul_of_nonneg_left hCS hμ.le]
  apply (div_le_iff₀ (by positivity : 0 < G + μ)).mpr
  nlinarith only [step, mul_le_mul_of_nonneg_left hY hμ.le]

/-- The enlarged sector forces a strictly superunit scattered amplitude
away from the low-amplitude set. Here x is the rotated real projection. -/
theorem superunit {R ε x : ℝ} (he : 0 < ε)
    (hx : x ≤ ε * R) (hR : 3 * ε < R) :
    1 + 3 * ε ^ 2 < 1 + R ^ 2 - 2 * x := by
  nlinarith only [hx, mul_pos (sub_pos.mpr hR)
    (show 0 < R + ε by linarith only [hR, he])]

end InverseScattering.ChamberSector
