module

public import Mathlib.Analysis.Normed.Field.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! Finite steps in the transverse pressure identities. -/

public section
set_option autoImplicit false
namespace InverseScattering.CapPressure

/-- Chain rule terms evaluated on a zero graph. The variable b is the
squared slope of the graph and q is the vertical derivative. -/
theorem graph_terms {K : Type*} [CommRing K] (b q : K) :
    q - 2 * (-q * b) - q * b = q * (1 + b) := by ring

/-- Here z represents i times the longitudinal frequency. -/
theorem second_derivative {K : Type*} [CommRing K] (w h f z : K) :
    w - 2*z*h + z^2*f = (w - z^2*f) - 2*z*(h - z*f) := by ring

/-- Energy difference on one real transverse mode, before division
by the positive shifted eigenvalue. -/
theorem real_mode (f h a l k : ℝ) :
    h^2 + a^2*f^2 - (l+a^2-k^2)*f^2 = h^2 + (k^2-l)*f^2 := by ring

/-- Real and imaginary parts are f,g and h,j. The oriented flux is f*j-g*h.
The scalar l represents the shifted eigenvalue. -/
theorem complex_mode (f g h j a l : ℝ) :
    (l*f+2*a*(j-a*f))^2 + (l*g-2*a*(h+a*g))^2 =
    l^2*(f^2+g^2) + 4*a*l*(f*j-g*h) +
      4*a^2*((h+a*g)^2+(j-a*f)^2-l*(f^2+g^2)) := by ring

/-- In the real exponential version e is the exponential weight
and w is the field value. -/
theorem exponential_flux (e w h t : ℝ) :
    2*e^2*w*(h-t*w) = (2*t*e^2*w^2+2*e^2*w*h) - 4*t*e^2*w^2 := by ring

/-- A two-column example with a positive unweighted and a negative
weighted difference. The variables x,y are squared coefficients. -/
theorem two_columns (x y : ℝ) (hy : 0 ≤ y) (hn : 0 < x+y) :
    0 < 2*x+5*y-(x+4*y) ∧
    2*x/5+5*y/8-(x/2+4*y/5) < 0 := by
  constructor <;> linarith only [hy, hn]

end InverseScattering.CapPressure

