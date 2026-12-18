module

public import Mathlib.Analysis.Normed.Field.Basic
import Mathlib.Tactic.Ring

/-! Algebra for the two resonant angular frequencies on a curved crossing.
The tube coordinates and the periodic ODE argument are supplied on paper. -/

public section
set_option autoImplicit false
namespace InverseScattering.TwistedRim

theorem radial_denominators (n : ℝ) :
    (n+3)^2 - (n+1)^2 = 4*(n+2) ∧ (n+3)^2 - (n-1)^2 = 8*(n+1) := by
  constructor <;> ring

/-- Imaginary parts of the two Fourier coefficients after applying J and its
conjugate, with the zeroth order geometric term represented by q. -/
theorem projection (n a h b c w v t u z q d A X Y : ℝ) :
    2*(n+1)*(a*(Y-n^2*t^2*A) - h*n*(2*t*X+u*A) + b*X - c*n*t*A + q*A +
      n*(2*w*X-2*v*n*t*A+(z-t*v)*A)) +
    (n+2)*(-a*(Y-n^2*t^2*A) - h*n*(2*t*X+u*A) - b*X - c*n*t*A - q*A) -
      8*n*(n+1)*(n+2)*d*A =
    n*(a*Y + (b-2*(3*n+4)*t*h+4*(n+1)*w)*X +
      (q-n^2*t^2*a-(3*n+4)*(u*h+t*c)+2*(n+1)*(z-(1+2*n)*t*v)-
        8*(n+1)*(n+2)*d)*A) := by ring

theorem drift (n da h t w : ℝ) :
    da-t*h+2*w-2*(3*n+4)*t*h+4*(n+1)*w =
    da + 2*(2*n+3)*(w-3*t*h/2) := by ring

theorem symmetric_part (n a h dh t dt w' v q d : ℝ) :
    q-n^2*t^2*a-(3*n+4)*(dt*h+t*(dh+t*a+2*v))+
    2*(n+1)*(w'-(1+2*n)*t*v)-8*(n+1)*(n+2)*d-
      (2*n+3)*(w'-3*(dt*h+t*dh)/2) =
    q+(dt*h+t*dh)/2-w'-2*t^2*a-2*t*v -
      (n+1)*(n+2)*(8*d+t^2*a+4*t*v) := by ring

theorem first_threshold (n : ℝ) :
    (n+1)*(n+2)-20 = (n-3)*(n+6) := by ring

theorem tuned_residual (n r q : ℝ) :
    (2*n+3)*r+q-(n+1)*(n+2)*((9*r+q)/20) =
    -(n-3)*((9*n+14)*r+(n+6)*q)/20 := by ring

end InverseScattering.TwistedRim
