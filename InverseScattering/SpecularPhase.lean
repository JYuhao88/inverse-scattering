module

public import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Specular measurements and the two real phases

The geometry uses an even contact order at least two. Its slope
estimate works for every integer order at least two. The phase
calculation uses real coordinates for complex source coefficients.
The radiation calculation takes the direct-sum energy and isometry
identities as inputs. The wave packets and PDE are not formalized.
-/

public section
open scoped InnerProductSpace
set_option autoImplicit false
namespace InverseScattering

/-- Strict difference between the final tangent slope and the secant
slope for a power function on an interval starting at one. -/
theorem specular_power_secant {B : ℝ} (h : 1 < B) (n : ℕ) :
    B^(n+2) - 1 < (n+2 : ℝ) * B^(n+1) * (B-1) := by
  have hb : 0 < B := by linarith
  have he : 0 < B-1 := sub_pos.mpr h
  induction n with
  | zero =>
    norm_num
    linarith only [mul_pos he he]
  | succ n ih =>
    have ht : 0 < (n+2 : ℝ) * B^(n+1) * (B-1)^2 := by positivity
    push_cast
    rw [show n.succ+2 = (n+2)+1 by rfl, pow_succ B (n+2)]
    rw [show n.succ+1 = n+2 by rfl]
    rw [pow_succ B (n+1)] at ih ⊢
    linarith only [ht,ih]

/-- The second hit is transverse. The reflected slope there is steeper
than the tangent, with no positive curvature assumption. -/
theorem specular_second_slope {B : ℝ} {n : ℕ} (hb : 1 < B)
    (hroot : B^(n+2)-1=2*(n+2 : ℝ)*(B-1)) :
    2 < B^(n+1) ∧ B^(n+1) < 2*B^(n+1)-2 := by
  have hsec := specular_power_secant hb n
  have hpos : 0 < (n+2 : ℝ)*(B-1) := mul_pos (by positivity) (by linarith)
  have h : 2 < B^(n+1) := by
    apply lt_of_mul_lt_mul_right _ hpos.le
    linarith only [hroot,hsec]
  exact ⟨h, by linarith⟩

/-- Recover det times a complex density from two real readings
Re((a+ib)(x+iy)) and Re((c+id)(x+iy)). -/
theorem specular_phase_recovery (a b c d x y : ℝ) :
    d*(a*x-b*y)-b*(c*x-d*y)=(a*d-b*c)*x ∧
    c*(a*x-b*y)-a*(c*x-d*y)=(a*d-b*c)*y ∧
    (a*d-b*c)^2+(a*c+b*d)^2=(a^2+b^2)*(c^2+d^2) := by
  constructor
  · ring
  exact ⟨by ring, by ring⟩

/-- Eliminating the common source cost T forces alignment of cheap
phases. The proof also covers vanishing determinant. -/
theorem specular_phase_lock {δ T M N L : ℝ} (hd : 0 ≤ δ) (hu : δ ≤ 1)
    (hm : 0 ≤ M) (hn : 0 ≤ N)
    (hbeam : L ≤ T+M) (htransfer : δ*T ≤ M+N) :
    δ*L ≤ 2*(M+N) := by
  linarith only [hn,htransfer,mul_le_mul_of_nonneg_left hbeam hd,
    mul_le_mul_of_nonneg_right hu hm]

/-- Sum of the directional tests with symbols (1+t)ω_j, where t is
the cosine to the incident direction. -/
theorem radiation_two_orders {E : Type*} [NormedAddCommGroup E]
    [InnerProductSpace ℝ E] {d w : E} (hd : ‖d‖=1) (hw : ‖w‖=1)
    (t : ℝ) (ht : ⟪w,d⟫_ℝ=t) :
    ‖(1+t) • w - (2:ℝ) • d‖^2 - ‖(1-t) • w‖^2 = 4*(1-t^2) := by
  rw [norm_sub_sq_real,real_inner_smul_left,real_inner_smul_right,ht]
  simp only [norm_smul,Real.norm_eq_abs,hd,hw,mul_one,sq_abs]
  ring

/-- Quantitative noncancellation with the integrated energy identities.
X and Y are norms in a direct sum, A is the far-field norm. -/
theorem radiation_direct_sum {X Y b A a G : ℝ}
    (ha : 0 ≤ a) (hA : 0 < A) (hb : 0 ≤ b) (hX : 0 ≤ X)
    (hid : X^2-Y^2=4*b*A^2) (hsize : X+Y ≤ 6*A)
    (htri : a*(X-Y) ≤ G) :
    2/3*a*b*A ≤ G := by
  have hdiff : 0 ≤ X-Y := by
    by_contra! h
    have hl : 0 < X+Y := by linarith
    have hpos : 0 ≤ 4*b*A^2 := by positivity
    linarith only [hid,hpos,mul_neg_of_neg_of_pos h hl]
  have h : 2/3*b*A ≤ X-Y := by
    apply le_of_mul_le_mul_right _ hA
    linarith only [hid,mul_le_mul_of_nonneg_left hsize hdiff]
  linarith only [mul_le_mul_of_nonneg_left h ha,htri]

end InverseScattering
