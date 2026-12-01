module

public import Mathlib.Analysis.Calculus.Deriv.Pow
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.ArctanDeriv
public import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Analysis.Real.Pi.Bounds
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.FunProp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # The degree-three reduced outgoing phase on a spherical annulus -/

public section

set_option autoImplicit false

namespace InverseScattering

open MeasureTheory Set

/-- The phase derivative of the reduced outgoing spherical Hankel mode of degree three. -/
@[expose] noncomputable def thirdAnnularPhaseRate (x : ℝ) : ℝ :=
  x ^ 6 / (x ^ 6 + 6 * x ^ 4 + 45 * x ^ 2 + 225)

/-- An unwrapped phase on the branch with positive imaginary polynomial component. -/
@[expose] noncomputable def thirdAnnularPhasePrimitive (x : ℝ) : ℝ :=
  x + Real.pi / 2 - Real.arctan ((x ^ 3 - 15 * x) / (6 * x ^ 2 - 15))

/-- The polynomial multiplying the reduced outgoing exponential has positive
imaginary part on the interval used in the endpoint calculation. -/
theorem thirdAnnularPhasePolynomial_im_pos {x : ℝ} (hx : 7 / 3 ≤ x) :
    0 < 6 / x - 15 / x ^ 3 := by
  have hx₀ : 0 < x := by linarith
  have hden : 0 < 6 * x ^ 2 - 15 := by
    nlinarith [sq_nonneg (x - 7 / 3)]
  have heq : 6 / x - 15 / x ^ 3 = (6 * x ^ 2 - 15) / x ^ 3 := by
    field_simp
  rw [heq]
  exact div_pos hden (pow_pos hx₀ _)

private theorem continuous_thirdAnnularPhaseRate : Continuous thirdAnnularPhaseRate := by
  unfold thirdAnnularPhaseRate
  refine (continuous_id.pow 6).div (by fun_prop) (fun x ↦ ?_)
  positivity

theorem hasDerivAt_thirdAnnularPhasePrimitive {x : ℝ} (hx : 0 < 6 * x ^ 2 - 15) :
    HasDerivAt thirdAnnularPhasePrimitive (thirdAnnularPhaseRate x) x := by
  have hnum := ((hasDerivAt_id x).pow 3).fun_sub ((hasDerivAt_id x).const_mul 15)
  have hden := (((hasDerivAt_id x).pow 2).const_mul 6).sub_const 15
  have hquot := hnum.fun_div hden hx.ne'
  have h := ((hasDerivAt_id x).add_const (Real.pi / 2)).fun_sub hquot.arctan
  simp only [id_eq, Pi.pow_apply, Nat.reduceSub, Nat.cast_ofNat, pow_one, mul_one] at h
  unfold thirdAnnularPhasePrimitive
  apply h.congr_deriv
  unfold thirdAnnularPhaseRate
  have cancel (u v w : ℝ) (hv : 0 < v) :
      1 / (1 + (u / v) ^ 2) * (w / v ^ 2) = w / (v ^ 2 + u ^ 2) := by
    rw [div_pow, one_add_div (pow_ne_zero 2 hv.ne')]
    have hsum : v ^ 2 + u ^ 2 ≠ 0 := by positivity
    field_simp [hv.ne', hsum]
  rw [cancel _ _ _ hx]
  have hsum : (6 * x ^ 2 - 15) ^ 2 + (x ^ 3 - 15 * x) ^ 2 =
      x ^ 6 + 6 * x ^ 4 + 45 * x ^ 2 + 225 := by ring
  rw [hsum]
  field_simp [show x ^ 6 + 6 * x ^ 4 + 45 * x ^ 2 + 225 ≠ 0 by positivity]
  ring

theorem integral_thirdAnnularPhaseRate_eq {a b : ℝ} (ha : 7 / 3 ≤ a) (hab : a ≤ b) :
    (∫ x in a..b, thirdAnnularPhaseRate x) =
      thirdAnnularPhasePrimitive b - thirdAnnularPhasePrimitive a := by
  refine intervalIntegral.integral_eq_sub_of_hasDerivAt (fun x hx ↦ ?_)
    (continuous_thirdAnnularPhaseRate.intervalIntegrable a b)
  rw [uIcc_of_le hab] at hx
  apply hasDerivAt_thirdAnnularPhasePrimitive
  have := ha.trans hx.1
  nlinarith [sq_nonneg (x - 7 / 3)]

theorem thirdAnnularPhaseRate_monoOn : MonotoneOn thirdAnnularPhaseRate (Ici 0) := by
  intro x hx y _ hxy
  have hx₀ : 0 ≤ x := hx
  have h₂ := pow_le_pow_left₀ hx₀ hxy 2
  have h₄ := pow_le_pow_left₀ hx₀ hxy 4
  have h₆ := pow_le_pow_left₀ hx₀ hxy 6
  unfold thirdAnnularPhaseRate
  apply (div_le_div_iff₀ (by positivity) (by positivity)).2
  have hdiff : 0 ≤ 6 * x ^ 4 * y ^ 4 * (y ^ 2 - x ^ 2) +
      45 * x ^ 2 * y ^ 2 * (y ^ 4 - x ^ 4) + 225 * (y ^ 6 - x ^ 6) :=
    add_nonneg
      (add_nonneg (mul_nonneg (by positivity) (sub_nonneg.mpr h₂))
        (mul_nonneg (by positivity) (sub_nonneg.mpr h₄)))
      (mul_nonneg (by norm_num) (sub_nonneg.mpr h₆))
  nlinarith only [hdiff]

/-- The phase swing at outer dimensionless radius seven is smaller than one
Dirichlet phase period when the radius ratio is one third. -/
theorem thirdAnnularPhase_one_third_at_seven :
    (∫ x in (7 : ℝ) / 3..7, thirdAnnularPhaseRate x) < Real.pi := by
  rw [integral_thirdAnnularPhaseRate_eq (by norm_num) (by norm_num)]
  unfold thirdAnnularPhasePrimitive
  rw [show ((7 : ℝ) ^ 3 - 15 * 7) / (6 * 7 ^ 2 - 15) = 238 / 279 by norm_num,
    show (((7 : ℝ) / 3) ^ 3 - 15 * (7 / 3)) / (6 * (7 / 3) ^ 2 - 15) =
      -(602 / 477) by norm_num, Real.arctan_neg]
  have ha := Real.arctan_inv_of_pos (x := (477 : ℝ) / 602) (by norm_num)
  have hb := Real.arctan_inv_of_pos (x := (279 : ℝ) / 238) (by norm_num)
  rw [show ((477 : ℝ) / 602)⁻¹ = 602 / 477 by norm_num] at ha
  rw [show ((279 : ℝ) / 238)⁻¹ = 238 / 279 by norm_num] at hb
  have hsum := Real.arctan_add_arctan_lt_pi_div_two
    (x := (477 : ℝ) / 602) (y := (279 : ℝ) / 238) (by norm_num)
  linarith [Real.pi_gt_d2]

end InverseScattering
