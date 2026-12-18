module

public import Mathlib.Analysis.Normed.Field.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! Algebra for the weighted plane trace and the plane-wave section estimate. -/

public section
set_option autoImplicit false
namespace InverseScattering.PlaneSection

/-- Divergence of the single-source tangent vector plus the derivative of its amplitude.
The symbol z stands for i k r and b for r/r_y. -/
theorem tangent_source {K : Type*} [CommRing K] (z b c : K) :
    b-1+(z-b)*(1-c) = z-1-(z-b)*c := by ring

/-- n and d are unit vectors. The plane normal is the third axis. -/
theorem tangential_phase (x y u v h m : ℝ)
    (hn : x^2 + y^2 + h^2 = 1) (hd : u^2 + v^2 + m^2 = 1) :
    m^2 = h^2 + (x-u)*(x+u) + (y-v)*(y+v) := by
  linarith only [hn, hd]

/-- The angular part left by moving a sphere's centre.
Here q is the kernel parameter and z is the pair variable. -/
theorem moving_term {K : Type*} [CommRing K] (q z : K) :
    (1-q)*(1+z)-2*(1-q*z) = -(1+q)*(1-z) := by ring

/-- x is the square root of the section area times the absolute incidence cosine
or its square. The bound used here does not divide by the field norm y. -/
theorem section_bound (x y : ℝ) (hy : 0 ≤ y)
    (h : x^2 ≤ 10*x*y+6*y^2) : x^2 ≤ 121*y^2 := by
  by_cases hx : x ≤ 11*y
  · linarith only [h, mul_le_mul_of_nonneg_right hx hy, sq_nonneg y]
  · have hpos : 0 < x-11*y := by linarith only [hx]
    have hpos' : 0 < x+y := by linarith only [hpos, hy]
    linarith only [h, mul_pos hpos hpos', sq_nonneg y]

/-- Passing a plane through a ball within eight reference radii of its centre. -/
theorem ball (r b m h : ℝ) (hr : 0 ≤ r) (hb : 0 ≤ b)
    (hu : r ≤ 2*b) (hm : m ≤ 12*b^2)
    (ha : h^2 ≤ 64*r^2+121*m) : h^2 ≤ (42*b)^2 := by
  have hsq := mul_nonneg (sub_nonneg.mpr hu) (show 0 ≤ 2*b+r by linarith)
  linarith only [ha, hm, hsq, sq_nonneg b]

/-- Cleared numerator of the reflected-direction multiplier on a plane. -/
theorem reflection (h u z : ℝ) :
    h*(1-u^2-z) + u*(z-(1-h^2)) = (h-u)*(1+h*u-z) ∧
    h*(1+u^2)-u*z+u*(2-(1+h*u-z)) = h+u := by
  constructor <;> ring

end InverseScattering.PlaneSection
