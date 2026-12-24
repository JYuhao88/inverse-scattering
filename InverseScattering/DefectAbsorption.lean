module

public import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! Scalar step after the two-wall Green identity of round 1461.
The tests, PDE identities and their uniform constants remain analytic inputs. -/

public section
set_option autoImplicit false

namespace InverseScattering.DefectAbsorption

/-- The real part of the outgoing cross term uses only the difference
of the two single-obstacle amplitudes. Here (x,y), (a,b), (c,d) denote
the common, first and second complex amplitudes at one observation angle. -/
theorem outgoing (x y a b c d : ℝ) :
    (x - c) * (y - b) - (y - d) * (x - a) =
    (a - c) * (y - b) - (b - d) * (x - a) := by
  ring

/-- Normalise by m+D. Write s=m/(m+D), t=T/(m+D), r=m/(m+T).
Only values of the weak modulus on the small interval [0,h] enter. -/
theorem absorb {s t r C h : ℝ} {w : ℝ → ℝ}
    (hs : 0 ≤ s) (ht : 0 ≤ t) (hr : 0 ≤ r) (hc : 0 ≤ C)
    (hh : 0 ≤ h) (hsq : s ≤ h ^ 2)
    (hrel : r * (s + t) = s)
    (hw : 0 ≤ w r) (hmono : r ≤ h → w r ≤ w h)
    (hsmall : 8 * C * (w h) ^ 2 ≤ 1)
    (he : t ^ 2 ≤ C * ((s + t) ^ 2 * (w r) ^ 2 + (s + t) * w r))
    (hle : h ≤ 1) :
    t ≤ h ∨ t ≤ 4 * C * w h := by
  by_cases hth : t ≤ h
  · exact Or.inl hth
  right
  have hlt : h < t := lt_of_not_ge hth
  have htp : 0 < t := lt_of_le_of_lt hh hlt
  have hst : s ≤ t := by nlinarith only [hsq, hlt, hh, hle]
  have hrh : r ≤ h := by
    apply le_of_mul_le_mul_right _ (show 0 < s + t by positivity)
    rw [hrel]
    nlinarith only [hsq, mul_le_mul_of_nonneg_left hlt.le hh, mul_nonneg hh hs]
  have hwle := hmono hrh
  have hlin : (s + t) * w r ≤ (2 * t) * w h :=
    mul_le_mul (by linarith only [hst]) hwle hw (by positivity)
  have hquad : ((s + t) * w r) ^ 2 ≤ ((2 * t) * w h) ^ 2 :=
    pow_le_pow_left₀ (by positivity) hlin 2
  have hupper := mul_le_mul_of_nonneg_left (add_le_add hquad hlin) hc
  have hcut := mul_le_mul_of_nonneg_right hsmall (sq_nonneg t)
  apply le_of_mul_le_mul_right _ htp
  linarith only [he, hupper, hcut]

end InverseScattering.DefectAbsorption
