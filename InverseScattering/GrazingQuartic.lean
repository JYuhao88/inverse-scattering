module

public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Calculus.Deriv.Add
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-! # Round 1480. The quartic wall and the grazing constraint

The complex continuation, existence of the limiting branch, and
the estimate giving the grazing identity are analytic inputs. -/

public section
set_option autoImplicit false
namespace InverseScattering.GrazingQuartic

theorem symbol (u w : ℂ) :
    (2 * (u - w^2/2) + w^2)^2 + 4 * w^4 = 4*u^2 + 4*w^4 := by ring

theorem chart (s w t M ε : ℂ) :
    (2 * (s - w^2/2) + w^2)^2 + 4*w^4
       - (2 * (s - w^2/2) + w^2)*t^2 - M*w*t^3
       + ε*(1 + (s - w^2/2)*t^2/2)*t^2 =
    4*s^2 + 4*w^4 + (ε-2*s)*t^2 - M*w*t^3 + ε/2*(s-w^2/2)*t^4 := by ring

theorem obstruction (s c d : ℂ) (h : s*s + (c*c)*(c*c) = 0)
    (hp : 1*s+s*1+((d*c+c*d)*(c*c)+(c*c)*(d*c+c*d)) = 0)
    (hg : c*d = 1) : s = 0 := by
  have e : s + 2*c*c = 0 := by
    linear_combination hp / 2 - 2*c^2*hg
  have e2 : s*s = 0 := by
    linear_combination 4/5*h + (s-2*c*c)/5*e
  exact (mul_eq_zero.mp e2).elim id id

open Filter Topology in
theorem noGerm (s : ℂ) (hs : s ≠ 0) (c : ℂ → ℂ) (d : ℂ)
    (hd : HasDerivAt c d s) (hg : c s*d = 1)
    (hw : ∀ᶠ z in 𝓝 s, z*z + (c z*c z)*(c z*c z) = 0) : False := by
  have hi : HasDerivAt (fun z : ℂ => z) 1 s := hasDerivAt_id s
  have h2 := hd.mul hd
  have h0 : HasDerivAt (fun z => z*z + (c z*c z)*(c z*c z)) 0 s :=
    (hasDerivAt_const s (0 : ℂ)).congr_of_eventuallyEq hw
  exact hs (obstruction s (c s) d hw.self_of_nhds
    (((hi.mul hi).add (h2.mul h2)).unique h0) hg)

end InverseScattering.GrazingQuartic
