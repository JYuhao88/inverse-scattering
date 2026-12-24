module
public import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! Round 1499. Algebra for the weighted nodal measure and the flat blow-up.
The ordered magnitudes of the pressure traces are x^4 and y^4.
The existence and homogeneity of tangent fields are analytic inputs. -/

public section
set_option autoImplicit false
namespace InverseScattering.JumpLoss

theorem holder {x y : ℝ} (hy : 0 ≤ y) (h : y ≤ x) :
    (x^3 - y^3)^4 ≤ (x^4 - y^4)^3 := by
  have hx := hy.trans h
  have hn := sub_nonneg.mpr (pow_le_pow_left₀ hy h 3)
  have hh : x * (x^3 - y^3) ≤ x^4 - y^4 := by
    nlinarith [mul_nonneg (sub_nonneg.mpr h) (pow_nonneg hy 3)]
  calc
    _ = (x^3 - y^3) * (x^3 - y^3)^3 := by ring
    _ ≤ x^3 * (x^3 - y^3)^3 :=
      mul_le_mul_of_nonneg_right (sub_le_self _ (pow_nonneg hy 3)) (pow_nonneg hn 3)
    _ = (x * (x^3 - y^3))^3 := by ring
    _ ≤ _ := pow_le_pow_left₀ (mul_nonneg hx hn) hh 3

/-- The wall contribution to the upper bound, with denominator cleared.
m is the square root of the bound on the geometric mean of the slopes.
p is the cost at exponent 3/2. -/
theorem loss {x y m p : ℝ} (hy : 0 ≤ y) (h : y ≤ x)
    (hm : x*y ≤ m) (hp : 0 ≤ p) (he : p^2 = (x^4-y^4)^3) :
    2*(x^4+y^4)*(x^6+y^6-p) ≤
    m*(2*(x^4+y^4)^2 - (x^4-y^4)^2) := by
  have hx := hy.trans h
  have hm0 := (mul_nonneg hx hy).trans hm
  have hcost : (x^3-y^3)^2 ≤ p := by
    have hh := holder hy h
    by_contra! hbad
    nlinarith [mul_pos (sub_pos.mpr hbad)
      (show 0 < (x^3-y^3)^2 + p from add_pos_of_pos_of_nonneg (hp.trans_lt hbad) hp)]
  have hw : x^6+y^6-p ≤ 2*x^2*y^2*m := by
    nlinarith [mul_nonneg (sub_nonneg.mpr hm)
      (show 0 ≤ x^2*y^2 by positivity)]
  apply (mul_le_mul_of_nonneg_left hw
    (show 0 ≤ 2*(x^4+y^4) by positivity)).trans
  nlinarith [mul_nonneg hm0 (sq_nonneg ((x^2-y^2)^2))]

/-- A positive fraction of lost first moments is impossible on a plane. -/
theorem flat {x y t : ℝ} (hx : 0 < x) (hy : 0 < y)
    (ht : 0 ≤ t) (h : x^6 + y^6 ≤ x*y*(x^4+y^4)*(1-t^2/2)) :
    t = 0 := by
  have hb : x*y*(x^4+y^4) ≤ x^6+y^6 := by
    nlinarith [mul_nonneg (sq_nonneg (x-y))
      (show 0 ≤ x^4+x^3*y+x^2*y^2+x*y^3+y^4 by positivity)]
  by_contra hne
  have htp := lt_of_le_of_ne ht (Ne.symm hne)
  nlinarith [show 0 < x*y*(x^4+y^4)*t^2 by positivity]

end InverseScattering.JumpLoss
