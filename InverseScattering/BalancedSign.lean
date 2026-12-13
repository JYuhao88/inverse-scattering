module

public import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity

/-! # Local gain from a balanced real phase

The inputs are integrals and norms on a discrepancy room, normalized by the
volume of a comparison ball. The PDE estimates producing those inputs and
the scalar enclosure for the volume parameter are separate.
-/

public section
set_option autoImplicit false

namespace InverseScattering

/-- Completing the global square after the common-eigenvalue commutator.
S,W,M,H are the scattered, incident, total and derivative squared norms,
I is the incident/total pairing and Y the residual norm. -/
theorem balanced_sign_square (t q S W M H I X Y : ℝ)
    (scatter : S = M + W - 2*I)
    (residual : t^2 * Y^2 = t^2*S - 2*t*I + H)
    (cost : H ≤ q^2*X^2 + t*(M-X^2)) :
    (t-q^2)*X^2 + t^2*Y^2 ≤ t*((1+t)*S-W) := by
  linarith only [congrArg (fun z : ℝ => t*z) scatter, residual, cost]

/-- Determinant identity keeping the cost of both signs of one real
component and the smaller sign of the other. -/
theorem balanced_sign_determinant (t q X Y : ℝ) :
    t*(1+t+2*q)*((t-q^2)*X^2+t^2*Y^2) -
      (t-q^2)*((t+q)*X+t*Y)^2 =
        ((t-q^2)*X-t*(t+q)*Y)^2 := by
  ring

/-- Combine the global square with the triangle inequality on the
selected sign. No phase commutator on this sign is assumed. -/
theorem balanced_sign_gain (t q X Y P Δ : ℝ)
    (ht : 0 < t) (hq : 0 ≤ q) (ha : q^2 < t) (hp : 0 ≤ P)
    (budget : (t-q^2)*X^2 + t^2*Y^2 ≤ t*Δ)
    (localBound : t*P ≤ (t+q)*X+t*Y) :
    (t-q^2)*P^2 ≤ (1+t+2*q)*Δ := by
  have hsq := pow_le_pow_left₀ (mul_nonneg ht.le hp) localBound 2
  have h1 := mul_le_mul_of_nonneg_left hsq (sub_nonneg.mpr ha.le)
  have h2 := mul_le_mul_of_nonneg_left budget (show 0 ≤ t*(1+t+2*q) by positivity)
  have h3 := sq_nonneg ((t-q^2)*X-t*(t+q)*Y)
  rw [← balanced_sign_determinant] at h3
  apply le_of_mul_le_mul_left _ (show 0 < t^2 by positivity)
  linarith only [h1, h2, h3]

/-- The sign volume is at least one comparison ball. -/
theorem balanced_sign_mass (t q P S W : ℝ)
    (ht : 0 < t) (hq : 0 ≤ q) (ha : q^2 < t) (hp : 1 ≤ P^2)
    (gain : (t-q^2)*P^2 ≤ (1+t+2*q)*((1+t)*S-W))
    (scalar : (1+t+2*q)*((7/5)*(1+t)-W) < t-q^2) :
    7/5 < S := by
  have h := mul_le_mul_of_nonneg_left hp (sub_nonneg.mpr ha.le)
  apply lt_of_mul_lt_mul_left _ (show 0 ≤ (1+t+2*q)*(1+t) by positivity)
  linarith only [h, gain, scalar]


/-- The angular multiplier for B = x + i y. E is the excess intensity
and A = y partial_x - x partial_y kills the radial denominator. -/
theorem critical_sign_rotation (x y E : ℝ)
    (energy : 4*E = x^2+y^2-1-2*x) :
    y^2 - x*(2-x^2-y^2+x) =
      (1+x^2+y^2)/2 + (2+4*x)*E := by
  linarith only [energy, congrArg (fun z : ℝ => x*z) energy]

/-- Retain the transverse gradient contribution x a². P and N are
the averages of the positive and negative parts of E. -/
theorem critical_sign_energy (P N x a R L : ℝ)
    (hn : 0 ≤ N)
    (res : R ≤ 2*(P-N)-x*a^2)
    (young : L ≤ 13/4*R + (11/4 + 8*N)/13)
    (angular : 1/2 ≤ L + 5/4*P + 13/4*N) :
    15/52 + 13/4*x*a^2 ≤ 31/4*P := by
  linarith

/-- Eliminate the unknown norm a of the total field. Here b² is the
Bessel coefficient (1-x)/(2-x). -/
theorem critical_sign_eliminate (P x a b : ℝ) (hx : 0 < x) (hu : x < 1)
    (beta : (2-x)*b^2 = 1-x)
    (projection : 1/2-b^2+(a-b)^2 ≤ P)
    (rotation : 15/52 + 13/4*x*a^2 ≤ 31/4*P) :
    480 + 4518*x - 1547*x^2 ≤ 611*(16+13*x)*(2-x)*P := by
  have h := add_le_add rotation
    (mul_le_mul_of_nonneg_left projection (show (0:ℝ) ≤ 4 by norm_num))
  have ht : 0 < 2-x := by linarith
  have h1 := mul_le_mul_of_nonneg_left h (show 0 ≤ 52*(16+13*x)*(2-x) by positivity)
  have h2 := mul_nonneg ht.le (sq_nonneg ((16+13*x)*a-16*b))
  linarith only [h1, h2, beta]

/-- A volume minorant after removing the square root by squaring. -/
theorem critical_sign_minorant (t : ℝ) (ht : t ≤ 1) :
    27*t*(652 - 278*t)^2 < 4*1000^2 := by
  have h := mul_nonneg (sq_nonneg (3*278*t-652))
    (show 0 ≤ 4*652-3*278*t by linarith)
  linarith only [h]

/-- The remaining cubic is strictly positive on the entire parameter
range. Its product form gives the one-fifth comparison. -/
theorem critical_sign_fifth (x : ℝ) (hx : x ≤ 2/3) :
    61100*x*(16+13*x)*(2-x) <
      (187+639*x)*(480+4518*x-1547*x^2) := by
  have h := mul_nonneg (sq_nonneg x) (sub_nonneg.mpr hx)
  linarith only [h, sq_nonneg (2*1857000*x-803614), sq_nonneg x]

end InverseScattering
