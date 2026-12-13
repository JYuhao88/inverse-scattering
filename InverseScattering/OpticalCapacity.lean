module

public import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Optical cancellation and radial tests

These are exact scalar parts of the proof. The charge, the optical
identity, the two averaging operators, and the interpolation error
bounds for the radial kernels are separate analytic inputs.
-/

public section

set_option autoImplicit false

namespace InverseScattering

/-- c = u + i v is the unit phase of the charge relative to the incident
wave, b = x + i y is its angular average. After averaging, the term
m*x - (x^2+y^2) has nonnegative mean by weighted Cauchy. -/
theorem optical_center_identity (u v x y m : ℝ) (hc : u^2 + v^2 = 1) :
    m^2*(1+v) - 2*m*(u*y+v*x) =
      2*(x-m/2-m*v/2)^2 + 2*(y-m*u/2)^2 + 2*(m*x-(x^2+y^2)) := by
  calc
    _ = m^2*(1+v) - 2*m*(u*y+v*x) + m^2/2*(u^2 + v^2 - 1) := by
      rw [hc]; ring
    _ = _ := by ring

/-- The averaged identity consumes exactly the radiated part of the
square. Here s is reciprocal charge mass, t is squared angular norm,
h is the mixed term, D is the remaining sum of squares. -/
theorem optical_radiation_cancel (s t m h D : ℝ) (hm : 0 < m)
    (hs : 0 ≤ s) (hD : 0 ≤ D)
    (hid : m^2*(s-t) - 2*m*s*h = s*D) :
    m*t + 2*s*h ≤ m*s := by
  apply le_of_mul_le_mul_left _ hm
  nlinarith only [hid, mul_nonneg hs hD]

/-- Normalized single-body upper bound, after inserting the rational
kernel estimates and the lower bound 3.958 on the scaled source mass. -/
theorem optical_capacity_single (c e : ℝ) (hc : 0 < c)
    (ha : e^2 ≤ 1.61*(1.61/3.958^2+0.667/3.958))
    (h : 1 ≤ c*(1.047+e)) : 117/200 < c := by
  have he : e < 0.662 := by nlinarith
  have hb := mul_lt_mul_of_pos_left he hc
  linarith

/-- A pointwise Kato estimate controls the extra fields inside all
bounded components at once. -/
theorem optical_pocket_max (M e : ℝ)
    (ha : e^2 ≤ 1.687*0.648*0.253)
    (h : (2-0.05-0.57^2/2)*M ≤ 1.040+2.687*0.253+e) :
    M < 1.27 ∧ 0.253+0.637+M*0.57^2/2 < 1.1 := by
  have he : e < 0.527 := by nlinarith
  constructor <;> linarith

/-- Cauchy is applied only on the complement of the bounded components.
The mass δ removed there pays for the positive error on the other side. -/
theorem optical_capacity_pockets (c e δ : ℝ) (hc : 0 < c)
    (hd : δ ≤ 0.05)
    (ha : e^2 ≤ (1.687-δ)*(1.687*0.253^2+0.648*0.253))
    (h : 1 ≤ c*(1.040+e+1.1*δ)) : 17/30 < c := by
  have he : e+1.1*δ < 0.724 := by
    nlinarith only [ha, hd, sq_nonneg (e-0.668)]
  have hb := mul_lt_mul_of_pos_left he hc
  linarith

end InverseScattering
