module

public import Mathlib.Analysis.Normed.Field.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Paired real pressure measurements

The same two coefficients occur at both ports. Eliminate the possibly
arbitrarily small second coefficient without inverting the phase map.
The choice of a pair, pressure continuity and sublevel bounds remain
analytic hypotheses.
-/

public section

set_option autoImplicit false

namespace InverseScattering

/-- On a two-dimensional real plane, common-line errors control the
first coefficient times the determinant, with no condition on the second. -/
theorem paired_pressure_eliminate (p q r s u v : ℝ) (hq : |q| ≤ 1) (hs : |s| ≤ 1) :
    |u| * |p * s - q * r| ≤ |u * p + v * q| + |u * r + v * s| := by
  rw [← abs_mul, show u * (p * s - q * r) =
      (u * p + v * q) * s - (u * r + v * s) * q by ring]
  apply (abs_sub _ _).trans
  rw [abs_mul, abs_mul]
  exact add_le_add (mul_le_of_le_one_right (abs_nonneg _) hs)
    (mul_le_of_le_one_right (abs_nonneg _) hq)

/-- Moving the second observation to the first projected point costs
only the pressure variation, independently of the smaller phase gain. -/
theorem paired_pressure_variation (r s u v U V : ℝ) (hr : |r| ≤ 1) (hs : |s| ≤ 1) :
    |u * r + v * s| ≤ |U * r + V * s| + (|u - U| + |v - V|) := by
  calc
    _ = |U * r + V * s + ((u - U) * r + (v - V) * s)| := by congr 1; ring
    _ ≤ _ := (abs_add_le _ _).trans (add_le_add le_rfl
      ((abs_add_le _ _).trans (add_le_add
        (by rw [abs_mul]; exact mul_le_of_le_one_right (abs_nonneg _) hr)
        (by rw [abs_mul]; exact mul_le_of_le_one_right (abs_nonneg _) hs))))

/-- A robust pointwise lower bound before integration against a coupling. -/
theorem paired_pressure_gap {p q r s u v U V β η ε : ℝ}
    (hq : |q| ≤ 1) (hr : |r| ≤ 1) (hs : |s| ≤ 1)
    (hβ : 0 ≤ β) (hdir : β ≤ |u|) (hdet : η ≤ |p * s - q * r|)
    (hmove : |u - U| + |v - V| ≤ ε) :
    β * η - ε ≤ |u * p + v * q| + |U * r + V * s| := by
  have ha := paired_pressure_eliminate p q r s u v hq hs
  have hb := paired_pressure_variation r s u v U V hr hs
  have hc := mul_le_mul_of_nonneg_left hdet hβ
  have hd := mul_le_mul_of_nonneg_right hdir (abs_nonneg (p * s - q * r))
  linarith only [ha, hb, hc, hd, hmove]

end InverseScattering
