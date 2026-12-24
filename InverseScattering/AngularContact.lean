module
public import Mathlib.Basic.Real.Basic
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Linarith

/-! Round 1512. Real inequalities for the common complex divisor in round
1510. The slit transfer, the packing and the integral kernel bound come
from analysis. Here D is the angular diameter parameter. -/
public section
set_option autoImplicit false
namespace InverseScattering.AngularContact

/-- g is the old distance to the target, g' is the distance after
transfer. A point with these properties cannot minimize the cost. -/
theorem slit {g g' v w L a : ℝ} (hg : 0 < g) (ha : 0 < a)
    (hl : 4*L < a) (hd : 10*g' ≤ g) (hv : w ≤ v+L*g)
    (hmin : v+a*g ≤ w+a*g') : False := by
  nlinarith [mul_lt_mul_of_pos_right hl hg, mul_le_mul_of_nonneg_left hd ha.le]

/-- Triangle inequalities compare the two competing costs. The two
real parts must be on the same side of the center T. -/
theorem envelope {x y T a d g h u v : ℝ}
    (ha : 0 ≤ a) (hu : u ≤ d+g) (hv : v ≤ d+h)
    (hx : |x-T|+a*g ≤ |y-T|+a*u)
    (hy : |y-T|+a*h ≤ |x-T|+a*v)
    (hs : (T ≤ x ∧ T ≤ y) ∨ (x ≤ T ∧ y ≤ T)) :
    |x-y| ≤ a*d := by
  have hp := mul_le_mul_of_nonneg_left hu ha
  have hq := mul_le_mul_of_nonneg_left hv ha
  rcases hs with ⟨h₁,h₂⟩ | ⟨h₁,h₂⟩
  · rw [abs_of_nonneg (sub_nonneg.mpr h₁), abs_of_nonneg (sub_nonneg.mpr h₂)] at hx hy
    exact abs_le.mpr ⟨by linarith, by linarith⟩
  · rw [abs_of_nonpos (sub_nonpos.mpr h₁), abs_of_nonpos (sub_nonpos.mpr h₂)] at hx hy
    exact abs_le.mpr ⟨by linarith, by linarith⟩

/-- The angular gap survives both complex displacements. -/
theorem gaps {d g u v : ℝ} (h : 10*(u+v) ≤ d)
    (hmove : d ≤ 2*u+g+2*v) : 8*(u+v) ≤ g ∧ 4*d ≤ 5*g := by
  constructor <;> linarith

/-- After normalizing by the squared frequency, the cost of the
samples pays for a two-dimensional angular cover. -/
theorem budget {ι : Type*} (s : Finset ι) (l e : ι → ℝ)
    {c Q R D : ℝ} (hc : 0 ≤ c)
    (hcover : D^2 ≤ ∑ j ∈ s, l j ^ 2)
    (hlower : ∀ j ∈ s, c*R^2*l j ^ 2 ≤ e j)
    (hupper : (∑ j ∈ s, e j) ≤ Q^2) :
    c*(R*D)^2 ≤ Q^2 := by
  rw [mul_pow, ← mul_assoc]
  refine le_trans (mul_le_mul_of_nonneg_left hcover (mul_nonneg hc (sq_nonneg R))) ?_
  rw [Finset.mul_sum]
  exact (Finset.sum_le_sum hlower).trans hupper

end InverseScattering.AngularContact
