module

public import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Phase sectors and a five-mode trace test

These are real algebra steps. The variational tests, the phase measure,
polarization, min-max and exponential bounds are proved in the research note.
-/

public section
set_option autoImplicit false

namespace InverseScattering

/-- Ground-state test on 1+t h, after normalization by the spectral gap. -/
theorem sector_moment_discriminant (δ m a : ℝ) (ha : 0 < a)
    (test : ∀ t : ℝ, 0 ≤ δ + 2*t*m + t^2*a) :
    m^2 ≤ δ*a := by
  have h := mul_nonneg (test (-m/a)) (sq_nonneg a)
  have ha0 := ne_of_gt ha
  have he : (δ + 2*(-m/a)*m + (-m/a)^2*a)*a^2 = (δ*a-m^2)*a := by
    field_simp
    ring
  rw [he] at h
  exact sub_nonneg.mp (nonneg_of_mul_nonneg_left h ha)

/-- The volume excess is controlled by the angular energy.
Here u is sqrt(delta) and z is the RMS even sector-volume fluctuation. -/
theorem sector_volume_gap (η u z : ℝ) (hu : 0 ≤ u)
    (budget : η * (231 / 5920) ≥
      (2995/10000) * (231 / 5920) -
      (76/100)*(52/1000*z + (4/1000)*(368/1000))*u +
      (54/100)*((185/1000)*z^2 - 2*(4/1000)*(368/1000)*u*z)) :
    2995/10000 - (287/10000)*u - (109/1000)*u^2 ≤ η := by
  nlinarith [sq_nonneg ((2*(54/100)*(185/1000))*z -
    ((76/100)*(52/1000) + (54/100)*(8/1000)*(368/1000))*u), sq_nonneg u]

/-- Convert the sector estimate into an affine lower bound on the gap. -/
theorem sector_affine_gap (γ u : ℝ) (hu : u^2 < 1)
    (energy : 2995/10000 - (287/10000)*u - (109/1000)*u^2 ≤ γ*(1-u^2)) :
    296/1000 + (125/1000)*u^2 ≤ γ := by
  have h : 0 < 1-u^2 := by linarith
  apply le_of_mul_le_mul_right _ h
  nlinarith [sq_nonneg (1240*u-287), sq_nonneg (u^2)]

/-- Inverse trace on the three-dimensional complement of the two exact modes.
p and q denote squared angular coefficients at frequencies one and three. -/
theorem sector_ritz_inverse (η δ p q r s : ℝ)
    (trace : 3*η*s = 3*r - 1 + 4*p - 2*q)
    (p0 : 0 ≤ p) (q3 : q ≤ 5*δ) (ground : 1-δ ≤ r) :
    2 - 13*δ ≤ 3*η*s := by
  linarith

/-- The two lower supports for the heat contributions exclude the small room. -/
theorem sector_trace_conflict (δ γ ground higher : ℝ)
    (gap : 296/1000 + (125/1000)*δ ≤ γ)
    (cap : γ < 304/1000)
    (groundBound : 2616/1000 + 1062/1000*δ ≤ ground)
    (higherBound : 84/1000 - 115/100*δ ≤ higher)
    (upper : ground + 2 + higher < 4685/1000) : False := by
  linarith

end InverseScattering
