module

public import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! Algebraic checks for the shell construction.
The spherical harmonic recurrence, estimates on the scaled form and
the scattering identities are inputs. -/

public section
set_option autoImplicit false
namespace InverseScattering.ShellSplitting

/-- Coefficients of the two adjacent degrees after multiplication by
the axial coordinate. The common denominators are incorporated in a,b. -/
theorem momentDrop (l m a b : ℝ) :
    (((l+1)^2-m^2)*a + (l^2-m^2)*b) -
    (((l+1)^2-l^2)*a + (l^2-l^2)*b) =
      (l-m)*(l+m)*(a+b) := by
  ring

/-- The high angular frequency from the angular energy cancels the
one from differentiating the pullback of the angular gradient. -/
theorem crossTerm (u v d : ℝ) (hu : 4*u = 3) :
    d * (-(5/4) + (u-v/2)) - v * (-(d/2)) = -(d/2) := by
  have h : u = 3/4 := by linarith
  rw [h]
  ring

/-- Uniform absorption suffices even for angular orders differing by one. -/
theorem split (c gap err val : ℝ)
    (hc : 0 < c) (hgap : 0 < gap) (herr : 2*err < c*gap)
    (hv : c*gap ≤ val + 2*err) : 0 < val := by
  have hpos := mul_pos hc hgap
  linarith

/-- An energy lower bound and a scaled forward upper bound contradict
the optical identity for small positive scales. -/
theorem optical (energy forward scale bound lower : ℝ)
    (hs : 0 < scale) (hl : lower ≤ scale^2 * energy)
    (hf : scale * forward ≤ bound)
    (hsmall : scale * bound < lower) : energy ≠ forward := by
  intro eq
  have h := mul_le_mul_of_nonneg_left hf hs.le
  rw [eq] at hl
  linarith

end InverseScattering.ShellSplitting
