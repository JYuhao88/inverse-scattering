module

public import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Analysis.Calculus.Deriv.Add
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-! # The exact normal curvature potential in a three-dimensional tube -/

public noncomputable section

open Filter Set Topology

set_option autoImplicit false

namespace InverseScattering

/-- Normal Jacobian for the two principal curvatures at one wall point. -/
@[expose] def tubeNormalJacobian (a b t : ℝ) : ℝ := (1 + t * a) * (1 + t * b)

private def tubeNormalJacobianSlope (a b t : ℝ) : ℝ := a + b + 2 * a * b * t

private theorem hasDerivAt_tubeNormalJacobian (a b t : ℝ) :
    HasDerivAt (tubeNormalJacobian a b) (tubeNormalJacobianSlope a b t) t := by
  have ha : HasDerivAt (fun x : ℝ => 1 + x * a) a t := by
    simpa only [one_mul] using HasDerivAt.const_add 1 ((hasDerivAt_id' t).mul_const a)
  have hb : HasDerivAt (fun x : ℝ => 1 + x * b) b t := by
    simpa only [one_mul] using HasDerivAt.const_add 1 ((hasDerivAt_id' t).mul_const b)
  apply (ha.fun_mul hb).congr_deriv
  unfold tubeNormalJacobianSlope
  ring

private theorem hasDerivAt_tubeNormalJacobianSlope (a b t : ℝ) :
    HasDerivAt (tubeNormalJacobianSlope a b) (2 * a * b) t := by
  change HasDerivAt (fun x : ℝ => a + b + 2 * a * b * x) (2 * a * b) t
  simpa only [mul_one] using
    HasDerivAt.const_add (a + b) ((hasDerivAt_id' t).const_mul (2 * a * b))

private theorem tubeNormalJacobian_discriminant (a b t : ℝ) :
    4 * a * b * tubeNormalJacobian a b t - tubeNormalJacobianSlope a b t ^ 2 = -(a - b) ^ 2 := by
  unfold tubeNormalJacobian tubeNormalJacobianSlope
  ring

private def tubeNormalSqrtSlope (a b t : ℝ) : ℝ :=
  tubeNormalJacobianSlope a b t / (2 * Real.sqrt (tubeNormalJacobian a b t))

private theorem hasDerivAt_tubeNormalSqrt {a b t : ℝ} (hJ : 0 < tubeNormalJacobian a b t) :
    HasDerivAt (fun x => Real.sqrt (tubeNormalJacobian a b x)) (tubeNormalSqrtSlope a b t) t := by
  apply ((hasDerivAt_tubeNormalJacobian a b t).sqrt hJ.ne').congr_deriv
  unfold tubeNormalSqrtSlope
  rfl

private theorem hasDerivAt_tubeNormalSqrtSlope {a b t : ℝ}
    (hJ : 0 < tubeNormalJacobian a b t) :
    HasDerivAt (tubeNormalSqrtSlope a b)
      (-(a - b) ^ 2 / (4 * Real.sqrt (tubeNormalJacobian a b t) ^ 3)) t := by
  let r := Real.sqrt (tubeNormalJacobian a b t)
  let d := tubeNormalJacobianSlope a b t
  have hr : r ≠ 0 := (Real.sqrt_pos.mpr hJ).ne'
  have hsq : r ^ 2 = tubeNormalJacobian a b t := Real.sq_sqrt hJ.le
  apply ((hasDerivAt_tubeNormalJacobianSlope a b t).fun_div
    ((hasDerivAt_tubeNormalSqrt hJ).const_mul 2) (mul_ne_zero two_ne_zero hr)).congr_deriv
  change (2 * a * b * (2 * r) - d * (2 * (d / (2 * r)))) / (2 * r) ^ 2 =
    -(a - b) ^ 2 / (4 * r ^ 3)
  calc
    _ = (4 * a * b * r ^ 2 - d ^ 2) / (4 * r ^ 3) := by
      field_simp [hr]
      ring
    _ = _ := by rw [hsq, show d = tubeNormalJacobianSlope a b t from rfl,
      tubeNormalJacobian_discriminant]

/-- The normal curvature potential obtained by conjugating by the square
root of the normal Jacobian is the negative squared curvature difference. -/
theorem tubeNormalSqrt_second_deriv_div {a b t : ℝ} (hJ : 0 < tubeNormalJacobian a b t) :
    deriv (deriv (fun x => Real.sqrt (tubeNormalJacobian a b x))) t /
        Real.sqrt (tubeNormalJacobian a b t) =
      -(a - b) ^ 2 / (4 * tubeNormalJacobian a b t ^ 2) := by
  have hContinuous : Continuous (tubeNormalJacobian a b) := by
    unfold tubeNormalJacobian
    fun_prop
  have hEventually : ∀ᶠ x in 𝓝 t, 0 < tubeNormalJacobian a b x :=
    (hContinuous.continuousAt.eventually (Ioi_mem_nhds hJ))
  have hd : HasDerivAt (deriv (fun x => Real.sqrt (tubeNormalJacobian a b x)))
      (-(a - b) ^ 2 / (4 * Real.sqrt (tubeNormalJacobian a b t) ^ 3)) t := by
    apply (hasDerivAt_tubeNormalSqrtSlope hJ).congr_of_eventuallyEq
    filter_upwards [hEventually] with x hx
    exact (hasDerivAt_tubeNormalSqrt hx).deriv
  rw [hd.deriv]
  let r := Real.sqrt (tubeNormalJacobian a b t)
  have hr : r ≠ 0 := (Real.sqrt_pos.mpr hJ).ne'
  have hsq : r ^ 2 = tubeNormalJacobian a b t := Real.sq_sqrt hJ.le
  change (-(a - b) ^ 2 / (4 * r ^ 3)) / r =
    -(a - b) ^ 2 / (4 * tubeNormalJacobian a b t ^ 2)
  rw [← hsq]
  field_simp [hr]

end InverseScattering
