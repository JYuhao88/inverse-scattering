module

public import InverseScattering.ShapeMoment
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Testing a wall transport equation on a supporting cap
The cap identity comes from surface integration by parts. Its sign and
the passage from the weighted integral to a whole cap use no division
by the normal trace.
-/

public section
open MeasureTheory
set_option autoImplicit false
namespace InverseScattering

/-- Here a = λ - ν·Hν, e and u are the two normal components, and
b is the normal component of (H - λ)u. The last term removes the drift. -/
theorem cap_drift_cancel (a b e u t χ χ' : ℝ) :
    χ * ((b + a * u) + t * (a * e)) + χ' * (a * e) - χ * b =
    a * (χ * (u + t * e) + χ' * e) := by ring

/-- The cutoff and its derivative are both nonnegative. -/
theorem cap_bracket_strict (r e u t χ χ' : ℝ) (hr : 0 ≤ r)
    (he : 1 / 2 < e) (hu : -r ≤ u) (ht : 2 * r < t)
    (hχ : 0 < χ) (hχ' : 0 ≤ χ') :
    0 < χ * (u + t * e) + χ' * e := by
  have ht' : 0 < t := by linarith
  have h : 0 < u + t * e := by linarith [mul_lt_mul_of_pos_left he ht']
  exact add_pos_of_pos_of_nonneg (mul_pos hχ h) (mul_nonneg hχ' (by linarith))

/-- For a continuous full-support measure weight, a zero integral forces
the eigenvalue gap to vanish wherever the cutoff bracket is positive. -/
theorem cap_gap_vanish
    {X : Type*} [TopologicalSpace X] [MeasurableSpace X]
    (μ : Measure X) [Measure.IsOpenPosMeasure μ]
    (gap weight : X → ℝ) (q : X → ℂ)
    (hg : Continuous gap) (hw : Continuous weight) (hq : Continuous q)
    (hgn : ∀ x, 0 ≤ gap x) (hwn : ∀ x, 0 ≤ weight x)
    (hd : Dense {x | q x ≠ 0})
    (hi : Integrable (fun x => gap x * weight x * ‖q x‖ ^ 2) μ)
    (hz : (∫ x, gap x * weight x * ‖q x‖ ^ 2 ∂μ) = 0)
    (x : X) (hx : 0 < weight x) : gap x = 0 := by
  by_contra h
  have hp : 0 < gap x := lt_of_le_of_ne (hgn x) (Ne.symm h)
  have ho : IsOpen {y | 0 < gap y * weight y} :=
    isOpen_lt continuous_const (hg.mul hw)
  obtain ⟨y, hy, hqy⟩ := hd.inter_open_nonempty _ ho ⟨x, mul_pos hp hx⟩
  have hp' := weighted_normalTrace_integral_pos μ (hg.mul hw) hq hi
    (fun z => mul_nonneg (hgn z) (hwn z)) (x₀ := y) hy hqy
  exact hp'.ne' hz

end InverseScattering
