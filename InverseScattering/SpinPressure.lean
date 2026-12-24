module

public import Mathlib.Analysis.Complex.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

/-! Pointwise algebra for spin-1340 and slope-1340.
The differential equations and the source and boundary arguments are analytic inputs. -/

public section
set_option autoImplicit false
namespace InverseScattering.SpinPressure

/-- The radial derivatives cancel the derivative of the spherical spreading factor. -/
theorem radial (z c p m lam h j : ℂ)
    (hp : p = (1+c)*z) (hm : m*z = 1-c) :
    ((lam-h)*c*z-(j+1)*h*z+lam*z = (lam-h)*p-j*h*z) ∧
    ((lam-h)*m*z+(j+1)*h = lam-(lam-h)*c+j*h) := by
  rw [hp, mul_assoc (lam-h) m z, hm]
  constructor <;> ring

/-- The second spin component at index j+1 is the negative first component at j. -/
theorem adjacent (a b p m n N u v g : ℂ)
    (hp : N + g*v = p) (hm : m = g*u - n) :
    (m*a - N*b - g*v*b) = -(n*a + p*b - g*u*a) := by
  rw [← hp, hm]
  ring

/-- Length of the real current of two consecutive complex coefficients. -/
theorem length (a b c d : ℝ) :
    (2*(a*c+b*d))^2 + (2*(b*c-a*d))^2 + (a^2+b^2-(c^2+d^2))^2 =
    (a^2+b^2+c^2+d^2)^2 := by
  ring

/-- Cauchy inequality and the independent Lipschitz bound give dissipation. -/
theorem sign (A r x y z l m n : ℝ) (ha : 0 ≤ A) (hr : 0 ≤ r)
    (h : x^2+y^2+z^2 = r^2) (hg : l^2+m^2+n^2 ≤ A^2) :
    0 ≤ A*r + (l*x+m*y+n*z) := by
  have hh : (l*x+m*y+n*z)^2 ≤ A^2*r^2 := by
    calc
      _ ≤ (l^2+m^2+n^2)*(x^2+y^2+z^2) := by
        linarith only [sq_nonneg (l*y-m*x), sq_nonneg (l*z-n*x), sq_nonneg (m*z-n*y)]
      _ ≤ A^2*r^2 := by rw [h]; exact mul_le_mul_of_nonneg_right hg (sq_nonneg r)
  nlinarith only [hh, mul_nonneg ha hr]

/-- Interior and exterior coefficients in the radial pressure comparison. -/
theorem walls (t b g w : ℝ) (hg : 0 < g) (hw : 0 < w)
    (hs : w ≤ g) (hb : 0 ≤ 1-t+2*g*b)
    (hi : 1-t ≤ 2*g^2) (ho : t-g*b ≤ 1-g^2) :
    (1-t+2*g*b)/g ≤ 2*(g+b) ∧
    2*(g+b) ≤ 2*(1-t+2*g*b)/w := by
  constructor
  · apply (div_le_iff₀ hg).mpr
    linarith only [hi]
  · apply (le_div_iff₀ hw).mpr
    by_cases hz : 0 ≤ g+b
    · linarith only [ho, mul_le_mul_of_nonneg_left hs hz]
    · linarith only [hb, mul_nonpos_of_nonpos_of_nonneg (le_of_not_ge hz) (le_of_lt hw)]

end InverseScattering.SpinPressure
