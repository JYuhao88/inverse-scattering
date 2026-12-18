module

public import Mathlib.Analysis.Normed.Field.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! Polynomial identities for the degree seven contact example.
X, Y and Z stand for the squares of the three spatial coordinates.
The differentiated coefficients are supplied explicitly. -/

public section
set_option autoImplicit false
namespace InverseScattering.ContactHarmonics

noncomputable def q (X Y Z : ℝ) : ℝ := Z - 4/3*X - 5/3*Y

def quartic (X Y Z : ℝ) : ℝ :=
  -64*X^2 + 35*Y^2 - 9*Z^2 - 40*X*Y + 312*X*Z - 150*Y*Z

def quadratic (X Y Z : ℝ) : ℝ := -96*X + 42*Y + 18*Z

noncomputable def drift (X Y Z a b c : ℝ) : ℝ := 2*(Z*c - 4/3*X*a - 5/3*Y*b)

def laplace (X Y Z a b c aa bb cc : ℝ) : ℝ :=
  2*a+2*b+6*c+4*(X*aa+Y*bb+Z*cc)

theorem vertex :
    quartic 0 0 1 + quadratic 0 0 1 - 9 = 0 := by
  unfold quartic quadratic
  ring

theorem harmonic_factor (X Y Z : ℝ) :
    let a := -128*X - 40*Y + 312*Z - 96
    let b := 70*Y - 40*X - 150*Z + 42
    let c := -18*Z + 312*X - 150*Y + 18
    (q X Y Z - 1) * laplace X Y Z a b c (-128) 70 (-18)
      + 4*drift X Y Z a b c = 0 := by
  dsimp only [q, laplace, drift]
  ring

theorem determinant (x : ℝ) :
    (693 - 551*x)*(693 - 551*(3-x)) - (65*x)*(65*(3-x))
    = -665280 + 299376*x*(3-x) := by ring

theorem roots (x : ℝ) (h : -665280 + 299376*x*(3-x) = 0) :
    x = 4/3 ∨ x = 5/3 := by
  have he : (x - 4/3)*(x - 5/3) = 0 := by linarith only [h]
  rcases mul_eq_zero.mp he with h1 | h2
  · exact Or.inl (sub_eq_zero.mp h1)
  · exact Or.inr (sub_eq_zero.mp h2)

theorem angular_numerator (m : ℝ) (hm : 9 ≤ m) :
    (m-7)*(m-2) - (m+7)*(m+2) < 0 := by linarith only [hm]

end InverseScattering.ContactHarmonics

