module

public import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-! # A radial two-jet obstruction

The outgoing argument uses the squared modulus derivative in each degree.
The last theorem starts at the bound on the whole outgoing evaluation.
No spherical expansion, trace theorem, or special-function estimate is
postulated as an axiom here.
-/

public section
set_option autoImplicit false
namespace InverseScattering

/-- If the modulus of a complex radial block is nonincreasing, two
nonnegative multipliers give a nonpositive cross term. -/
theorem radialResponse_block {a η x y u v : ℝ} (ha : 0 ≤ a) (he : 0 ≤ η)
    (h : x*u + y*v ≤ 0) :
    (a*x + η*u)^2 + (a*y + η*v)^2 ≤ a^2*(x^2+y^2) + η^2*(u^2+v^2) := by
  nlinarith only [mul_nonpos_of_nonneg_of_nonpos (mul_nonneg ha he) h]

/-- The incident contribution has a nonnegative mixed term. Multiplying
by r² keeps the completed square polynomial. -/
theorem radialResponse_incident {r η μ : ℝ} (hr : 0 ≤ r) (he : 0 ≤ η) :
    4*(r^2-1) + r^2*η^2 ≤
    r^2*((r*(1-μ^2)+η)^2 + (2*μ - η*r*(1-μ))^2) := by
  have hid : r^2*((r*(1-μ^2)+η)^2 + (2*μ - η*r*(1-μ))^2) =
      4*(r^2-1) + r^2*η^2 + (r^2*(1-μ^2)-2)^2 +
      (η*r^2*(1-μ))^2 + 2*η*r^3*(1-μ)^2 := by ring
  rw [hid]
  have hlast : 0 ≤ 2*η*r^3*(1-μ)^2 := by positivity
  linarith only [sq_nonneg (r^2*(1-μ^2)-2), sq_nonneg (η*r^2*(1-μ)), hlast]

/-- A constant, uniform lower bound after the two-jet test. -/
theorem radialResponse_lower {r η μ : ℝ} (hr : 4.48 ≤ r) (he : 0 ≤ η) :
    3.8 + η^2 ≤ (r*(1-μ^2)+η)^2 + (2*μ - η*r*(1-μ))^2 := by
  apply le_of_mul_le_mul_left _ (show 0 < r^2 by nlinarith)
  refine le_trans ?_ (radialResponse_incident (by linarith) he)
  nlinarith [sq_nonneg (r-4.48)]

/-- A common wall would cancel both components. The unscaled upper
bound is supplied by the modal estimate and its rational tail bounds. -/
theorem radialResponse_exclusion {r η μ x y D Q P : ℝ}
    (hr : 4.48 ≤ r) (he : 0 ≤ η) (hd : 0 ≤ D)
    (hd' : D ≤ 4.89) (hq : Q ≤ 37) (hp : P ≤ 40.5)
    (hout : 4.48^4 * (x^2+y^2) ≤ 2*D*(4*Q+η^2*P))
    (hx : x + (r*(1-μ^2)+η) = 0) (hy : y + (2*μ - η*r*(1-μ)) = 0) :
    False := by
  have hup : 2*D*(4*Q+η^2*P) ≤ 2*4.89*(4*37+η^2*40.5) := by
    have hleft : 4*Q+η^2*P ≤ 4*37+η^2*40.5 := by
      linarith only [hq, mul_le_mul_of_nonneg_left hp (sq_nonneg η)]
    exact (mul_le_mul_of_nonneg_left hleft (by positivity : 0 ≤ 2*D)).trans
      (mul_le_mul_of_nonneg_right (by linarith) (by positivity))
  have hlow := radialResponse_lower (μ := μ) hr he
  rw [show r*(1-μ^2)+η = -x by linarith, show 2*μ - η*r*(1-μ) = -y by linarith,
    neg_sq, neg_sq] at hlow
  nlinarith only [hout, hup, hlow, sq_nonneg η]

end InverseScattering
