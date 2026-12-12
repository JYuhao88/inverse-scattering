module

public import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Two real polarizations of a single incident wave

The beam inputs are the two complex test values after taking out the
leading phase. The chamber proof assumes the determinant estimate and
the weak directional pairing. All measures and PDE inputs are external.
-/

public section
set_option autoImplicit false
namespace InverseScattering

/-- Real and imaginary coordinates of a z + conj(a) w. This gives the
reverse triangle inequality here without choosing a polarization. -/
theorem aperture_polarization {a b x y u v R S : ℝ}
    (hab : a^2+b^2=1) (hR : R^2=x^2+y^2) (hS : S^2=u^2+v^2)
    (hR0 : 0 ≤ R) (hS0 : 0 ≤ S) :
    (R-S)^2 ≤ (a*x-b*y+a*u+b*v)^2 + (a*y+b*x+a*v-b*u)^2 := by
  let p := a*x-b*y
  let q := a*y+b*x
  let m := a*u+b*v
  let n := a*v-b*u
  have h₁ : p^2+q^2=R^2 := by
    dsimp [p,q]
    linarith only [hR,congrArg (fun t : ℝ => t*(x^2+y^2)) hab]
  have h₂ : m^2+n^2=S^2 := by
    dsimp [m,n]
    linarith only [hS,congrArg (fun t : ℝ => t*(u^2+v^2)) hab]
  have h₃ : -(R*S) ≤ p*m+q*n := by
    by_contra! hl
    have hs : (R*S)^2 < (-(p*m+q*n))^2 :=
      pow_lt_pow_left₀ (by linarith only [hl]) (mul_nonneg hR0 hS0) (by decide)
    have hid : (p*m+q*n)^2+(p*n-q*m)^2=(R*S)^2 := by
      rw [mul_pow, ← h₁, ← h₂]
      ring
    linarith only [hs,hid,sq_nonneg (p*n-q*m)]
  dsimp [p,q,m,n] at h₁ h₂ h₃
  linarith only [h₁,h₂,h₃]

/-- No one-dimensional range can approximate an orthonormal pair with
squared errors summing to less than one. The range vector is normalized. -/
theorem aperture_rank_obstruction {a b : ℝ}
    (hbessel : a^2+b^2 ≤ 1) (c d : ℝ) :
    1 ≤ (1-2*a*c+c^2)+(1-2*b*d+d^2) := by
  linarith only [hbessel,sq_nonneg (a-c),sq_nonneg (b-d)]

/-- The large root of the determinant constraint bounds the directional
fraction of the energy of each nodal sign. -/
theorem chamber_directional_cap {t x : ℝ} (ht : 1/3 ≤ t) (hx : x ≤ 1)
    (hdet : t*(1-t)^2 ≤ x*(1-x)^2) : x ≤ t := by
  by_contra! h
  have hpos : 0 < 1-t := by linarith
  have hdiff : 0 < x-t := sub_pos.mpr h
  have h₁ : 0 < t*(x-t) := mul_pos (by linarith) hdiff
  have h₂ := mul_nonneg (show 0 ≤ 3*t-1 by linarith) (sub_nonneg.mpr hx)
  have h₃ := mul_nonneg hdiff.le (sub_nonneg.mpr hx)
  have hbr : 0 < (1-x)*(3*t-1)+(x-t)*t+(x-t)*(1-x) := by linarith
  linarith only [hdet,mul_pos hdiff hbr]

/-- D is the squared directional norm after dividing the derivative by k,
C the cross pairing, B the perpendicular scattered energy. -/
theorem chamber_phase_positive {t U D C B : ℝ}
    (ht : 0 < t) (hdir : D < t*U) (hsquare : 0 ≤ t^2*B-2*t*C+D) :
    0 < U-2*C+t*B := by
  apply pos_of_mul_pos_right _ ht.le
  linarith only [hdir,hsquare]

/-- Homogeneous positive certificate with s=1-t, valid on the whole
unit interval except the upper endpoint where the claim is immediate. -/
theorem chamber_cost_polynomial {t : ℝ} (ht : 0 ≤ t) (hu : t < 1) :
    27*t*(1-t)^2*(11*t+3)^2 < 256 := by
  let s := 1-t
  have hs : 0 < s := sub_pos.mpr hu
  have hid : 36*(256-27*t*(1-t)^2*(11*t+3)^2) =
      (6*t-7*s)^2*(188*s^3+1080*s^2*t+1870*s*t^2+256*t^3) +
      4*s^5+204*t*s^4+2834*t^2*s^3+7304*t^3*s^2+264*t^4*s := by
    dsimp [s]
    ring
  have hp : 0 < 36*(256-27*t*(1-t)^2*(11*t+3)^2) := by
    rw [hid]
    positivity
  linarith

theorem chamber_scattered_mass {t W m : ℝ} (ht : 1/3 < t) (hu : t < 1)
    (hw : 1 < W) (hroot : 27*t*(1-t)^2*(W-1)^2=4)
    (htrace : W < (1+t)*m) : 11/8 < m := by
  have ht0 : 0 < t := by linarith
  have hp := chamber_cost_polynomial ht0.le hu
  by_contra! hm
  have hlt : 8*(W-1) < 11*t+3 := by
    linarith only [htrace,mul_le_mul_of_nonneg_left hm (show 0 ≤ 1+t by positivity)]
  have hsq : (8*(W-1))^2 < (11*t+3)^2 :=
    pow_lt_pow_left₀ hlt (by linarith) (by decide)
  have hmul := mul_le_mul_of_nonneg_left hsq.le (show 0 ≤ 27*t*(1-t)^2 by positivity)
  linarith only [hmul,hp,hroot]

end InverseScattering
