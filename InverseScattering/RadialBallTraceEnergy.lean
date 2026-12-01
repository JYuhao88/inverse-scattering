module

public import InverseScattering.RadialCollarPoincare

/-! # Boundary trace and radial mass on a three-dimensional ball -/

public section

namespace InverseScattering

open MeasureTheory Set
open scoped Interval InnerProductSpace

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

/-- The boundary trace together with radial derivative energy controls the
ball mass on each ray, including rays through the center. -/
theorem radialBall_mass_le_trace_add_energy {s : ℝ} (hs : 0 ≤ s) {f g : ℝ → E}
    (hf : ∀ x ∈ Icc 0 s, HasDerivAt f (g x) x) (hg : ContinuousOn g (Icc 0 s)) :
    2 * (∫ x in (0 : ℝ)..s, x ^ 2 * ‖f x‖ ^ 2) ≤
      s ^ 3 * ‖f s‖ ^ 2 + s ^ 2 * (∫ x in (0 : ℝ)..s, x ^ 2 * ‖g x‖ ^ 2) := by
  have hc : ContinuousOn f (Icc 0 s) :=
    fun x hx => (hf x hx).continuousAt.continuousWithinAt
  let W := fun x : ℝ => 3 * x ^ 2 * ‖f x‖ ^ 2 + x ^ 3 * (2 * ⟪f x, g x⟫_ℝ)
  have hW : ContinuousOn W (Icc 0 s) :=
    (((continuousOn_const.mul (continuousOn_id.pow 2)).mul (hc.norm.pow 2)).add
      ((continuousOn_id.pow 3).mul (continuousOn_const.mul (hc.inner hg))))
  have hboundary : (∫ x in (0 : ℝ)..s, W x) = s ^ 3 * ‖f s‖ ^ 2 := by
    have hd (x : ℝ) (hx : x ∈ uIcc 0 s) :
        HasDerivAt (fun t => t ^ 3 * ‖f t‖ ^ 2) (W x) x := by
      rw [uIcc_of_le hs] at hx
      convert ((hasDerivAt_pow 3 x).mul (hf x hx).norm_sq) using 1
    rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hd (hW.intervalIntegrable_of_Icc hs)]
    simp
  have hmass : IntervalIntegrable (fun x => x ^ 2 * ‖f x‖ ^ 2) volume 0 s :=
    ((continuousOn_id.pow 2).mul (hc.norm.pow 2)).intervalIntegrable_of_Icc hs
  have hgrad : IntervalIntegrable (fun x => x ^ 2 * ‖g x‖ ^ 2) volume 0 s :=
    ((continuousOn_id.pow 2).mul (hg.norm.pow 2)).intervalIntegrable_of_Icc hs
  have hp (x : ℝ) (hx : x ∈ Icc 0 s) :
      2 * (x ^ 2 * ‖f x‖ ^ 2) ≤ W x + s ^ 2 * (x ^ 2 * ‖g x‖ ^ 2) := by
    have hside := mul_nonneg (sub_nonneg.mpr (pow_le_pow_left₀ hx.1 hx.2 2))
      (sq_nonneg ‖g x‖)
    have hsum := sq_nonneg ‖f x + x • g x‖
    rw [norm_add_sq_real, real_inner_smul_right, norm_smul, Real.norm_eq_abs, mul_pow,
      sq_abs] at hsum
    have hcombined := mul_nonneg (sq_nonneg x) (add_nonneg hsum hside)
    dsimp [W]
    linarith only [hcombined]
  have hi := intervalIntegral.integral_mono_on hs (hmass.const_mul 2)
    ((hW.intervalIntegrable_of_Icc hs).add (hgrad.const_mul (s ^ 2))) hp
  rwa [intervalIntegral.integral_const_mul, intervalIntegral.integral_add
    (hW.intervalIntegrable_of_Icc hs) (hgrad.const_mul _), hboundary,
    intervalIntegral.integral_const_mul] at hi

end InverseScattering
