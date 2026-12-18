module

public import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # The phase on a sound-soft sphere

The hypothesis on x is the centered second moment bound with its
denominators cleared. The moment formulas and the cotangent comparison
are analytic inputs. -/

public section
set_option autoImplicit false
namespace InverseScattering.PressureCone

theorem variance (w x : ℝ) (hw : 0 ≤ w) (h : w < 25/16)
    (hx : x^2 ≤ 27 - 8*w^2 - 2*w^3) :
    x < (21 - 3*w^2)/4 := by
  have hw2 : w^2 < (25/16 : ℝ)^2 := by nlinarith
  have hs : 0 < (21 - 3*w^2)/4 := by linarith
  have hr : 0 < 9 + 2*w^2 + 32*w^3 + 9*w^4 := by positivity
  have ht : x^2 < ((21 - 3*w^2)/4)^2 := by linarith
  by_contra! hg
  nlinarith

/-- The incoming phase multiplied by the radius obeys a strict bound. -/
theorem phase (w x y : ℝ) (hw : 0 ≤ w) (h : w < 25/16)
    (hx : x^2 ≤ 27 - 8*w^2 - 2*w^3)
    (hy : y*(w^2 + 3*w + 9) = -w*(w+8) + (w+1)*x) :
    y < 3/5 - w/2 ∧ y < 3/4 - 7*w/12 := by
  have hu := mul_lt_mul_of_pos_left (variance w x hw h hx)
    (show 0 < w+1 by positivity)
  have hd : 0 < w^2 + 3*w + 9 := by positivity
  have hr : 0 < 3/20 + w/20 + 17*w^2/20 + w^3/4 := by positivity
  have ha : y < 3/5 - w/2 := by
    apply lt_of_mul_lt_mul_right _ hd.le
    linarith
  exact ⟨ha, by linarith⟩

end InverseScattering.PressureCone
