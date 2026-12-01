module

public import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # The spherical cubic wall moment -/

public noncomputable section

open MeasureTheory

set_option autoImplicit false

namespace InverseScattering

/-- Degree-three Legendre test on the polar coordinate. -/
@[expose] def cubWallLegendre (u : ℝ) : ℝ := (5 * u ^ 3 - 3 * u) / 2

/-- The order-one cross moment vanishes. -/
theorem cubWallLegendre_integral_mul_linear :
    (∫ u in (-1 : ℝ)..1, cubWallLegendre u * u) = 0 := by
  have hp (n : ℕ) : IntervalIntegrable (fun u : ℝ => u ^ n) volume (-1) 1 :=
    (continuous_id.pow n).intervalIntegrable _ _
  rw [show (fun u => cubWallLegendre u * u) =
      (fun u : ℝ => (5 / 2) * u ^ 4 - (3 / 2) * u ^ 2) by
        funext u
        unfold cubWallLegendre
        ring]
  rw [intervalIntegral.integral_sub ((hp 4).const_mul _) ((hp 2).const_mul _),
    intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul]
  norm_num [integral_pow]

/-- The degree-three cross moment survives. -/
theorem cubWallLegendre_integral_mul_cubic :
    (∫ u in (-1 : ℝ)..1, cubWallLegendre u * u ^ 3) = 4 / 35 := by
  have hp (n : ℕ) : IntervalIntegrable (fun u : ℝ => u ^ n) volume (-1) 1 :=
    (continuous_id.pow n).intervalIntegrable _ _
  rw [show (fun u => cubWallLegendre u * u ^ 3) =
      (fun u : ℝ => (5 / 2) * u ^ 6 - (3 / 2) * u ^ 4) by
        funext u
        unfold cubWallLegendre
        ring]
  rw [intervalIntegral.integral_sub ((hp 6).const_mul _) ((hp 4).const_mul _),
    intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul]
  norm_num [integral_pow]

/-- The third directional trace of a local radial Dirichlet wave, paired with
the degree-three polar test and with the spherical surface Jacobian. -/
@[expose] def cubWallSphericalPairing (k R : ℝ) : ℝ :=
  2 * Real.pi * R ^ 2 *
    ∫ u in (-1 : ℝ)..1, cubWallLegendre u *
      ((15 / R ^ 2 - k ^ 2) * u ^ 3 - (9 / R ^ 2) * u)

/-- The cubic pairing distinguishes positive radii at every nonzero frequency. -/
theorem cubWallSphericalPairing_eq (k R : ℝ) (hR : R ≠ 0) :
    cubWallSphericalPairing k R = (8 * Real.pi / 35) * (15 - k ^ 2 * R ^ 2) := by
  have hp (n : ℕ) : IntervalIntegrable (fun u : ℝ => cubWallLegendre u * u ^ n)
      volume (-1) 1 :=
    (by unfold cubWallLegendre; fun_prop : Continuous (fun u : ℝ =>
      cubWallLegendre u * u ^ n)).intervalIntegrable _ _
  unfold cubWallSphericalPairing
  rw [show (fun u => cubWallLegendre u *
      ((15 / R ^ 2 - k ^ 2) * u ^ 3 - (9 / R ^ 2) * u)) =
      (fun u => (15 / R ^ 2 - k ^ 2) * (cubWallLegendre u * u ^ 3) -
        (9 / R ^ 2) * (cubWallLegendre u * u)) by funext u; ring]
  have hlin : IntervalIntegrable (fun u : ℝ => cubWallLegendre u * u) volume (-1) 1 := by
    simpa only [pow_one] using hp 1
  rw [intervalIntegral.integral_sub ((hp 3).const_mul _) (hlin.const_mul _)]
  simp only [intervalIntegral.integral_const_mul,
    cubWallLegendre_integral_mul_linear, cubWallLegendre_integral_mul_cubic,
    mul_zero, sub_zero]
  field_simp
  ring

/-- The cubic moment strictly decreases with the radius. -/
theorem cubWallSphericalPairing_lt {k Ri Ro : ℝ} (hk : 0 < k)
    (hi : 0 < Ri) (hio : Ri < Ro) :
    cubWallSphericalPairing k Ro < cubWallSphericalPairing k Ri := by
  rw [cubWallSphericalPairing_eq _ _ (hi.trans hio).ne',
    cubWallSphericalPairing_eq _ _ hi.ne']
  apply mul_lt_mul_of_pos_left _ (div_pos (mul_pos (by norm_num) Real.pi_pos) (by norm_num))
  have hs := (sq_lt_sq₀ hi.le (hi.trans hio).le).2 hio
  exact sub_lt_sub_left (mul_lt_mul_of_pos_left hs (sq_pos_of_pos hk)) _

end InverseScattering
