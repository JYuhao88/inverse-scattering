module

public import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Linarith

/-! # Scalar estimates for opposite sectors, round 1474

The eigenfunctions, phase projections, Faber--Krahn, rearrangement,
calculus and integration, and the interval evaluation of the ball
spectrum are external. Decimal constants below are rationals.
-/

public section
set_option autoImplicit false
namespace InverseScattering.ChamberSectors

theorem variance :
    (3 / (8 * (15 / 14)) - (7 / 15)^2 -
      ((15 / 29) * (1 - (22 / 7)^2 / 1350))^2 / 2 : ℚ) < 0.00041 := by
  norm_num

theorem budget :
    (0.3024 * ((15 / 14)^2 - 1) / (2 * (15 / 14)) : ℚ) = 0.02088 := by
  norm_num

theorem derivative_squared :
    ((3 * 0.02088 / 2)^2 * (1 / 2)^3 * 1.056 /
      (0.528 + 0.02088)^5 : ℚ) > 0.0509^2 := by
  norm_num

theorem curvature_squared :
    ((3 * 0.02088 / 2)^2 * (167 / 392) /
      (167 / 392 + 0.02088)^7 : ℚ) < 0.343^2 := by
  norm_num

theorem central_squared :
    (((7 / 15) / (7 / 15 + 0.02088))^3 : ℚ) > 0.93645^2 := by
  norm_num

/-- Small imbalance costs little on average. A larger imbalance
forces the heavier sector to take up the missing volume. -/
theorem imbalance {s F ρ : ℝ} (weighted : s + 0.003 * ρ ≥ F)
    (heavy : 0.056 ≤ ρ → s + 0.003 ≥ F + 0.056 * 0.0509) :
    s ≥ F - 0.000168 := by
  rcases le_total ρ 0.056 with hl | hr
  · linarith only [weighted, hl]
  · linarith only [heavy hr]

theorem averaged {v V c : ℝ} (hv : v ≤ 2.006)
    (hvar : V ≤ 0.00041) (hc : 0.93645 ≤ c)
    (hs : v / (2 * (15 / 14)) ≥ c - 0.343 * V - 0.000168) : False := by
  rw [show v / (2 * (15 / 14)) = (7 / 15)*v by ring] at hs
  linarith only [hv, hvar, hc, hs]

end InverseScattering.ChamberSectors
