module

public import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-! # Exterior phase energy and the capacity defect

Only the variational scalar inequalities, one-dimensional profile after
the radial differential identities, and the Newtonian matrix contractions
are formalized. Sobolev compactness and the PDE inputs are separate.
-/

public section
set_option autoImplicit false

namespace InverseScattering

/-- Uniform estimate for variations that vanish on the conductor.
The gradient norm squared of each variation is bounded by B > 0. -/
theorem phase_capacity_variation (δ L B : ℝ) (hb : 0 < B)
    (test : ∀ t : ℝ, 0 ≤ δ + 2*t*L + t^2*B) :
    L^2 ≤ δ*B := by
  have h := mul_nonneg (test (-L/B)) (sq_nonneg B)
  have hn := ne_of_gt hb
  have he : (δ+2*(-L/B)*L+(-L/B)^2*B)*B^2 = (δ*B-L^2)*B := by
    field_simp
    ring
  rw [he] at h
  exact sub_nonneg.mp (nonneg_of_mul_nonneg_left h hb)

/-- On a positive ray, r f is nondecreasing and constant after f
drops below one. One nonsaturated value determines the entire profile. -/
theorem phase_capacity_ray (f : ℝ → ℝ)
    (cap : ∀ r : ℝ, 0 < r → f r ≤ 1)
    (growth : ∀ r s : ℝ, 0 < r → r ≤ s → r*f r ≤ s*f s)
    (tail : ∀ r s : ℝ, 0 < r → r ≤ s → f r < 1 → r*f r = s*f s)
    (t : ℝ) (ht : 0 < t) (hv : f t < 1) :
    ∀ r : ℝ, 0 < r → f r = min 1 (t*f t / r) := by
  intro r hr
  by_cases h : f r < 1
  · have eq : r*f r = t*f t := by
      rcases le_total r t with hrt | htr
      · exact tail r t hr hrt h
      · exact (tail t r ht htr hv).symm
    have eq' : f r = t*f t / r := (eq_div_iff hr.ne').mpr (by linarith)
    rw [← eq', min_eq_right h.le]
  · have eq : f r = 1 := le_antisymm (cap r hr) (le_of_not_gt h)
    have hrt : r ≤ t := by
      by_contra hn
      have htr := lt_of_not_ge hn
      have he := tail t r ht htr.le hv
      rw [eq] at he
      linarith [mul_lt_mul_of_pos_left hv ht]
    have he := growth r t hr hrt
    have hle : 1 ≤ t*f t / r := (le_div_iff₀ hr).mpr (by rw [eq] at he; linarith)
    rw [eq, min_eq_left hle]

/-- At trace -1 the squared Hessian norm in the conductor is at least
one third. The off-diagonal squares are omitted here. -/
theorem phase_capacity_trace (a b c : ℝ) (h : a+b+c = -1) :
    1/3 ≤ a^2+b^2+c^2 := by
  nlinarith [sq_nonneg (a-b), sq_nonneg (a-c), sq_nonneg (b-c),
    congrArg (fun x : ℝ => x^2) h]

/-- Squared Frobenius norm of 2((g·w)I-g wᵀ)-r Hess(φ)
on the harmonic side. The Hessian is symmetric and trace free. -/
theorem phase_capacity_contraction (x y z u v w a b c e f r : ℝ) :
    let s := x*u+y*v+z*w
    (2*(s-x*u)-r*a)^2 + (-2*x*v-r*c)^2 + (-2*x*w-r*e)^2 +
    (-2*y*u-r*c)^2 + (2*(s-y*v)-r*b)^2 + (-2*y*w-r*f)^2 +
    (-2*z*u-r*e)^2 + (-2*z*v-r*f)^2 + (2*(s-z*w)+r*(a+b))^2 =
    4*((x^2+y^2+z^2)*(u^2+v^2+w^2)+s^2) +
    r^2*(a^2+b^2+(a+b)^2+2*(c^2+e^2+f^2)) +
    4*r*(u*(a*x+c*y+e*z)+v*(c*x+b*y+f*z)+w*(e*x+f*y-(a+b)*z)) := by
  dsimp
  ring

/-- Remove the unknown modulus energy X. Here t = sqrt(c) R and V
is the volume of the filled set. -/
theorem phase_capacity_area (V E X t : ℝ) (hv : 0 < V) (ht : 0 < t)
    (hx : 0 ≤ X)
    (defect : 16/9*V^2 ≤ (E-X)*(t^2*X+4*V/3)) :
    8/3*t*V-4/3*V ≤ t^2*E := by
  have hpos : 0 < t^2*X+4*V/3 := by positivity
  apply le_of_mul_le_mul_right _ hpos
  linarith only [mul_le_mul_of_nonneg_left defect (sq_nonneg t),
    sq_nonneg (t^2*X+4*V/3-4/3*t*V)]

/-- Average volume cost for three gauges making a common angle
with the incident d. I is the real plane-wave pairing. -/
theorem phase_capacity_room (M V I S : ℝ) (h : S = M+V-2*I) :
    2*M + 2*(2/3)*(V-2*I) = 2/3*M + 4/3*S := by
  linarith

end InverseScattering
