module

public import Mathlib.Analysis.Real.Sqrt
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity

/-! # Scalar bounds for the spectral width test

Here e denotes the square root of the coefficient bound. The derivative
estimates and their spectral-geometric interpretations are separate inputs. -/

public section
set_option autoImplicit false
namespace InverseScattering

/-- The unrounded coefficient is 2153/2304, strictly above 0.934. -/
theorem contact_width_bound {e R W : ℝ}
    (he : 0 ≤ e) (hemax : e ≤ 1/32) (hR : 3/2 * e ≤ R) (hp : 0 < R)
    (hW : W ≤ e^2 * (4 * R^2 + 2 * R + 2)) :
    W ≤ 2153/2304 * R^2 ∧ W < 0.935 * R^2 := by
  have h : e ≤ 2/3 * R := by linarith
  have h1 : e^2 ≤ (1/32 : ℝ) * (1/32) := by
    rw [sq]; exact mul_le_mul hemax hemax he (by norm_num)
  have h2 : e^2 ≤ 1/32 * (2/3 * R) := by
    rw [sq]; exact mul_le_mul hemax h he (by norm_num)
  have h3 : e^2 ≤ (2/3 * R) * (2/3 * R) := by
    rw [sq]; exact mul_le_mul h h he (by positivity)
  have hw : W ≤ 2153/2304 * R^2 := by
    linarith only [hW, mul_le_mul_of_nonneg_right h1 (sq_nonneg R),
      mul_le_mul_of_nonneg_right h2 hp.le, h3]
  exact ⟨hw, by linarith only [hw, sq_pos_of_pos hp]⟩

/-- The corrected upper bound still leaves strictly positive margin. -/
theorem contact_width_margin {e R W g u δ : ℝ}
    (he : 0 ≤ e) (hemax : e ≤ 1/32) (hR : 3/2 * e ≤ R) (hp : 0 < R)
    (hW : W ≤ e^2 * (4 * R^2 + 2 * R + 2)) (hw : 0 ≤ W)
    (hg : 0.984 * R ≤ g) (hu : 0 ≤ u) (hu' : u ≤ 0.012 * R) (hd : δ ≤ 1.007) :
    δ * W < g^2 - u^2 := by
  have h1 := (contact_width_bound he hemax hR hp hW).2
  have h2 := mul_le_mul hg hg (by positivity) (le_trans (by positivity) hg)
  have h3 := mul_le_mul hu' hu' hu (by positivity)
  linarith only [mul_le_mul_of_nonneg_right hd hw, h1, h2, h3, sq_pos_of_pos hp]

/-- Comparing the maximum with a point outside the enlarged radius. -/
theorem contact_width_core {e r R : ℝ}
    (he : 0 < e) (hemax : e ≤ 1/32) (hr : 0 ≤ r) (hr' : r ≤ 3/2 * e)
    (h : 0.996 * R^2 - e^2 * R ≤ 1.004 * r^2 + e^2 * r) :
    R < 25/16 * e := by
  by_contra! hR
  have h1 := mul_le_mul hr' hr' hr (by positivity)
  have h2 := mul_le_mul_of_nonneg_right hemax he.le
  have h3 := mul_le_mul h2 hr' hr (by positivity)
  have h4 := mul_le_mul_of_nonneg_right h2 (le_trans (by positivity) hR)
  have h5 : 0 ≤ 0.996 * (R + 25/16 * e) - 1/32 * e := by linarith
  linarith only [h, h1, h3, h4, mul_nonneg (sub_nonneg.mpr hR) h5, sq_pos_of_pos he]

end InverseScattering
