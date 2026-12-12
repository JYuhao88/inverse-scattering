module

public import Mathlib.Analysis.Real.Sqrt
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Joint value and tangential derivative bounds at scaled radius 112/25

The estimates here start at the weighted Bessel inequality and the two
bounds on the center of the coefficient ellipsoid. The spherical expansion
and the estimates for all degrees are separate inputs.
-/

public section
set_option autoImplicit false
namespace InverseScattering

/-- The derivative of the remainder consumes part of the same budget
as its value. The loss in the bound for the value is retained. -/
theorem nineFifths_joint {z w : ℝ} (hw : 0 ≤ w)
    (h : z^2 / 2.63 + w^2 / 5.1 ≤ 3) :
    w < 3.95 ∧ z ≤ 2.81 - 0.09*w^2 := by
  have h' : 510*z^2 + 263*w^2 ≤ 4023.9 := by
    have eq : 510*z^2 + 263*w^2 = (z^2 / 2.63 + w^2 / 5.1) * 1341.3 := by
      norm_num
      ring
    rw [eq]
    nlinarith only [mul_le_mul_of_nonneg_right h (show 0 ≤ (1341.3 : ℝ) by norm_num)]
  constructor
  · by_contra! hlow
    nlinarith only [h', sq_nonneg z, mul_le_mul hlow hlow (by norm_num) hw]
  · nlinarith only [h', sq_nonneg (z-2.81), sq_nonneg w]

/-- A small jet forces one of two polar caps, with a bound on the
scaled angular deviation. -/
theorem nineFifths_caps {r u μ w : ℝ} (hr : 4.48 ≤ r)
    (hu : 0 ≤ u) (hunit : u^2 + μ^2 = 1)
    (hw : w < 3.95) (hd : (r^2-5.2)*u - 0.05 ≤ w) :
    (μ < -0.96 ∨ 0.96 < μ) ∧ u < 0.27 ∧ r*u < 1.21 := by
  have ht : (r^2-5.2)*u < 4 := by linarith
  have ha : 14.87 ≤ r^2-5.2 := by nlinarith
  have hb : 3.31*r ≤ r^2-5.2 := by nlinarith [sq_nonneg (r-4.48)]
  have hsmall : u < 0.27 := by
    nlinarith only [ht, mul_le_mul_of_nonneg_right ha hu]
  refine ⟨?_, hsmall, ?_⟩
  · by_contra! hn
    nlinarith only [hunit, mul_nonneg (sub_nonneg.mpr hn.1) (sub_nonneg.mpr hn.2),
      hsmall, hu]
  · nlinarith only [ht, mul_le_mul_of_nonneg_right hb hu]

/-- On the forward cap the angular phase loss of the incident term
is quadratic in the angular sine. -/
theorem nineFifths_phase {r u μ δ : ℝ} (hr : 4.48 ≤ r)
    (hu : 0 ≤ u) (hunit : u^2 + μ^2 = 1) (hmu : 0.96 < μ)
    (hs : u < 0.27) (hb : r*u < 1.21) (he : δ = r*(1-μ)) :
    0 ≤ δ ∧ δ ≤ 0.17 ∧ (0.6+0.4*δ)*r*δ ≤ 0.35*r^2*u^2 := by
  have hpos : 0 ≤ r := by linarith
  have hle : μ ≤ 1 := by nlinarith [sq_nonneg u]
  have hdel : 0 ≤ δ := he.symm ▸ mul_nonneg hpos (sub_nonneg.mpr hle)
  have hid : δ*(1+μ) = r*u*u := by
    rw [he]
    linear_combination -r * hunit
  have hbound : δ ≤ 0.17 := by
    nlinarith only [mul_le_mul_of_nonneg_right hb.le hu, hid,
      mul_le_mul_of_nonneg_left hmu.le hdel, hs]
  have hcost : 0.6+0.4*δ ≤ 0.35*(1+μ) := by linarith
  refine ⟨hdel, hbound, ?_⟩
  calc
    _ ≤ 0.35*(1+μ)*r*δ := mul_le_mul_of_nonneg_right
      (mul_le_mul_of_nonneg_right hcost hpos) hdel
    _ = 0.35*r*(δ*(1+μ)) := by ring
    _ = _ := by rw [hid]; ring

/-- No point can simultaneously pass the joint budget, first derivative
constraint and both directional value tests at the radial extremum. -/
theorem nineFifths_exclusion {r u μ δ w z : ℝ}
    (hr : 4.48 ≤ r) (hu : 0 ≤ u) (hunit : u^2 + μ^2 = 1)
    (he : δ = r*(1-μ)) (hw : 0 ≤ w)
    (h : z^2 / 2.63 + w^2 / 5.1 ≤ 3)
    (hd : (r^2-5.2)*u - 0.05 ≤ w)
    (back : μ < -0.96 → r ≤ 1.57+z+0.05)
    (front : 0.96 < μ → 0.8*r - (0.6+0.4*δ)*r*δ - 0.56-z ≤ 0.05) :
    False := by
  obtain ⟨hw', hz⟩ := nineFifths_joint hw h
  obtain ⟨hcap, hs, hb⟩ := nineFifths_caps hr hu hunit hw' hd
  rcases hcap with hneg | hpos
  · nlinarith only [back hneg, hr, hz, sq_nonneg w]
  obtain ⟨_, _, hcost⟩ := nineFifths_phase hr hu hunit hpos hs hb he
  have hR : 0 ≤ r^2-5.2 := by nlinarith
  have hs' : ((r^2-5.2)*u)^2 ≤ (w+0.05)^2 :=
    pow_le_pow_left₀ (mul_nonneg hR hu) (by linarith) 2
  have hcomp : 0.35*r^2 ≤ 0.045*(r^2-5.2)^2 := by
    nlinarith only [sq_nonneg (r^2-20), show 20 ≤ r^2 by nlinarith]
  nlinarith only [front hpos, hcost, hr, hz, hs', sq_nonneg (w-0.05),
    mul_le_mul_of_nonneg_right hcomp (sq_nonneg u)]

end InverseScattering
