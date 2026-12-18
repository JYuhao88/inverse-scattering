module

public import Mathlib.Analysis.Normed.Field.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-! # Trace and rank tests in a basis adapted to an incident axis
The last column of the triangular matrix is (a,b,-g), and the first
two diagonal entries are g/2. The normalized entries are polynomial. -/

public section
set_option autoImplicit false
namespace InverseScattering.CubicAxis

noncomputable def trTwo (g : ℝ) : ℝ := (g/2)^2 + (g/2)^2 + (-g)^2
noncomputable def trThree (g : ℝ) : ℝ := (g/2)^3 + (g/2)^3 + (-g)^3

theorem discriminant (g : ℝ) : trTwo g ^ 3 = 6 * trThree g ^ 2 := by
  unfold trTwo trThree
  ring

theorem shifted (g : ℝ) :
    trTwo g * (g/2) + trThree g = 0 ∧
    trTwo g * (-g) + trThree g = -(9/4) * g^3 := by
  unfold trTwo trThree
  constructor <;> ring

theorem nonzero (g : ℝ) (hg : g ≠ 0) :
    trTwo g * (-g) + trThree g ≠ 0 := by
  rw [(shifted g).2]
  exact mul_ne_zero (by norm_num) (pow_ne_zero 3 hg)

theorem area (x y z : ℝ) :
    trTwo (x+z) - 6 * (x*z - y^2) = (3/2)*((x-z)^2 + 4*y^2) := by
  unfold trTwo
  ring

theorem obstruction (x y z : ℝ) :
    6 * (x*z - y^2) ≤ trTwo (x+z) := by
  nlinarith only [area x y z, sq_nonneg (x-z), sq_nonneg y]

end InverseScattering.CubicAxis
