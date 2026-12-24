module

public import Mathlib.Basic.Complex.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! Algebra for the two-sphere pressure construction. The symbols S and C
represent sine and cosine of s. The second derivatives have already been
expanded using r = a - s. No PDE or aperture limit is assumed formalized. -/
public section
set_option autoImplicit false
namespace InverseScattering.SphericalAperture

theorem firstMode (a r s S C : ℝ) (ha : a ≠ 0) (hr : r ≠ 0) (hs : s = a-r) :
    let W := S-s*C
    let u := S + W/(a*r)
    let u'' := -S + ((S+s*C)/r + 2*s*S/r^2 + 2*W/r^3)/a
    u'' + (1-2/r^2)*u = 0 := by
  dsimp only
  subst s
  field_simp
  ring

theorem secondMode (a r s S C : ℝ) (ha : a ≠ 0) (hr : r ≠ 0) (hs : s = a-r) :
    let W := S-s*C
    let Z := 3*W-s^2*S
    let u := S + 3*W/(a*r) + 3*Z/(a*r)^2
    let u'' := -S + 3*((S+s*C)/r + 2*s*S/r^2 + 2*W/r^3)/a +
        3*((W+s^2*S)/r^2 + 4*s*W/r^3 + 6*Z/r^4)/a^2
    u'' + (1-6/r^2)*u = 0 := by
  dsimp only
  subst s
  field_simp
  ring

theorem realPole (u v h : ℝ) (hv : v < 0) (hh : 0 < h) :
    let t := -v/h
    0 < t ∧ t * (-h * u / v) = u ∧ t * (-h) = v := by
  dsimp only
  have hn := hv.ne
  have hp := hh.ne'
  refine ⟨div_pos (neg_pos.mpr hv) hh, ?_, ?_⟩
  · field_simp
  · field_simp

end InverseScattering.SphericalAperture
