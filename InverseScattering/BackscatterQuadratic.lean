module

public import Mathlib.Analysis.SpecialFunctions.Pow.Complex
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! A regular nonzero isotropic vector for the two real control directions.
The sign of the imaginary part comes from the outgoing flux. -/

public section
set_option autoImplicit false
namespace InverseScattering.BackscatterQuadratic

/-- Strict negativity on real controls makes the complex determinant nonzero. -/
theorem discriminant {a b c : ℂ}
    (neg : ∀ x y : ℝ, x ≠ 0 ∨ y ≠ 0 →
      a.im * x^2 + 2 * b.im * x * y + c.im * y^2 < 0) :
    a ≠ 0 ∧ b^2 - a*c ≠ 0 := by
  have ha : a.im < 0 := by simpa using neg 1 0 (Or.inl one_ne_zero)
  have ha' : a ≠ 0 := by
    intro he
    simp [he] at ha
  have det : 0 < a.im * c.im - b.im^2 := by
    by_contra! h
    have hc := neg (-b.im) a.im (Or.inr ha.ne)
    have hp := mul_nonneg_of_nonpos_of_nonpos ha.le h
    linarith
  refine ⟨ha', ?_⟩
  intro eq
  have hr := congrArg Complex.re eq
  have hi := congrArg Complex.im eq
  simp only [pow_two, Complex.sub_re, Complex.sub_im, Complex.mul_re, Complex.mul_im,
    Complex.zero_re, Complex.zero_im] at hr hi
  have ht : (a.re^2 + a.im^2) * (a.im * c.im - b.im^2) +
      (a.re * b.im - a.im * b.re)^2 = 0 := by
    linear_combination a.im^2 * hr - a.re * a.im * hi
  have hpos : 0 < a.re^2 + a.im^2 :=
    add_pos_of_nonneg_of_pos (sq_nonneg _) (sq_pos_of_ne_zero ha.ne)
  exact (add_pos_of_pos_of_nonneg (mul_pos hpos det) (sq_nonneg _)).ne' ht

/-- The last expression is the coefficient of the first variation in x.
Its nonzero value gives both real rows of the complex backscatter datum. -/
theorem regularZero {a b c : ℂ}
    (neg : ∀ x y : ℝ, x ≠ 0 ∨ y ≠ 0 →
      a.im * x^2 + 2 * b.im * x * y + c.im * y^2 < 0) :
    ∃ x y : ℂ, y ≠ 0 ∧ a*x^2 + 2*b*x*y + c*y^2 = 0 ∧ 2*a*x + 2*b*y ≠ 0 := by
  obtain ⟨ha, hd⟩ := discriminant neg
  let s : ℂ := (b^2 - a*c) ^ (((2 : ℕ) : ℂ)⁻¹)
  have hs : s^2 = b^2 - a*c := Complex.cpow_nat_inv_pow _ (by decide)
  have hn : s ≠ 0 := by
    intro h
    exact hd (by rw [← hs, h]; ring)
  refine ⟨s-b, a, ha, ?_, ?_⟩
  · linear_combination a * hs
  · rw [show 2*a*(s-b) + 2*b*a = 2*a*s by ring]
    exact mul_ne_zero (mul_ne_zero two_ne_zero ha) hn

end InverseScattering.BackscatterQuadratic

