module

public import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.LinearCombination

/-! Scalar identities for two real cavity modes and for a single radiating
pole. The PDE, the optical theorem and the aperture construction are inputs. -/

public section
set_option autoImplicit false

namespace InverseScattering.ResonantResponse

/-- Both mixed terms with the original solution vanish. -/
theorem energy (full cross mode rest : ℝ)
    (hfull : full = rest + 2 * cross + mode)
    (htest : cross + mode = 0) : rest = full + mode := by
  linarith only [hfull, htest]

/-- The imaginary part of the Hermitian pairing vanishes for a real
symmetric response. No assumption on its determinant is needed. -/
theorem coupling (a b c x y u v i j k l : ℝ)
    (h₁ : i = a*x + b*y) (h₂ : j = b*x + c*y)
    (h₃ : k = a*u + b*v) (h₄ : l = b*u + c*v) :
    x*k + y*l - u*i - v*j = 0 := by
  linear_combination x*h₃ + y*h₄ - u*h₁ - v*h₂

/-- At the tuned radius, s is the real part of the response, m the
imaginary part, t the squared radius, and n the radiated squared norm.
The two forcing coordinates are already scaled by the same constant. -/
theorem pole (s h m x y c d t n p q : ℝ)
    (tuned : s = h)
    (re : (s-h)*x + m*y = c) (im : (s-h)*y - m*x = d)
    (radiated : t*m = n) (first : t*c = p) (second : t*d = q) :
    n*x = -q ∧ n*y = p := by
  subst s
  constructor
  · linear_combination -t * im - x * radiated - second
  · linear_combination t * re - y * radiated + first

/-- The high mode fills an optical deficit transversally. -/
theorem transverse (base norm t budget : ℝ)
    (hn : 0 < norm) (ht : 0 < t) (match_eq : base + t^2 * norm = budget) :
    base < budget ∧ 0 < 2*t*norm := by
  constructor
  · linarith only [match_eq, mul_pos (mul_pos ht ht) hn]
  · exact mul_pos (mul_pos (by norm_num) ht) hn

end InverseScattering.ResonantResponse
