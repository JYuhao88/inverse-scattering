module

public import Mathlib.Basic.Complex.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Algebra at the exceptional jet ranks

The analytic hypotheses in round 228 are separate. The first lemma uses
a null vector proportional to (1,i,0) in real orthonormal coordinates.
The remaining lemmas apply to the tangent plane in the rank-four case.
-/

public section

set_option autoImplicit false

namespace InverseScattering.PhysicalJet

/-- With H symmetric, Hp = 0 and tr(H²) = 0 force tr(H) = 0. -/
theorem nullTrace (a b c d e f : ℂ)
    (h₁ : a + Complex.I * b = 0)
    (h₂ : b + Complex.I * d = 0)
    (h₃ : c + Complex.I * e = 0)
    (hs : a^2 + d^2 + f^2 + 2*(b^2 + c^2 + e^2) = 0) :
    a + d + f = 0 := by
  have hb : b = -(Complex.I * d) := eq_neg_of_add_eq_zero_left h₂
  have hc : c = -(Complex.I * e) := eq_neg_of_add_eq_zero_left h₃
  have ha : a = -d := by
    rw [hb, mul_neg, ← mul_assoc, Complex.I_mul_I, neg_one_mul, neg_neg] at h₁
    exact eq_neg_of_add_eq_zero_left h₁
  rw [ha, hb, hc, neg_sq, neg_sq, neg_sq, mul_pow, mul_pow,
    pow_two Complex.I, Complex.I_mul_I] at hs
  have hf : f^2 = 0 := by linear_combination hs
  rw [ha, neg_add_cancel, zero_add]
  rw [pow_two] at hf
  exact (mul_eq_zero.mp hf).elim id id

/-- The trace and skew part have equal squares and zero product. -/
theorem traceSkew (a b c d u v w : ℝ)
    (h₀ : u + w = -2)
    (h₁ : 2*a+d+u*a+v*b = 0)
    (h₂ : b+u*c+v*d = 0)
    (h₃ : c+v*a+w*b = 0)
    (h₄ : a+2*d+v*c+w*d = 0) :
    (a+d)^2 = (b-c)^2 ∧ 2*(a+d)*(b-c) = 0 := by
  constructor
  · linear_combination d*h₁ - b*h₂ - c*h₃ + a*h₄ - (a*d-b*c)*h₀
  · linear_combination -c*h₁ + a*h₂ - d*h₃ + b*h₄

/-- No determinant or nonzero trace assumption is needed. -/
theorem symmetricTraceFree (a b c d u v w : ℝ)
    (h₀ : u + w = -2)
    (h₁ : 2*a+d+u*a+v*b = 0)
    (h₂ : b+u*c+v*d = 0)
    (h₃ : c+v*a+w*b = 0)
    (h₄ : a+2*d+v*c+w*d = 0) :
    a+d = 0 ∧ b = c := by
  obtain ⟨hs, hp⟩ := traceSkew a b c d u v w h₀ h₁ h₂ h₃ h₄
  have h : a+d = 0 ∨ b-c = 0 := mul_eq_zero.mp (show (a+d)*(b-c) = 0 by linarith)
  rcases h with ht | ht
  · rw [ht, zero_pow (by decide : 2 ≠ 0)] at hs
    rw [pow_two] at hs
    exact ⟨ht, sub_eq_zero.mp ((mul_eq_zero.mp hs.symm).elim id id)⟩
  · rw [ht, zero_pow (by decide : 2 ≠ 0)] at hs
    rw [pow_two] at hs
    exact ⟨(mul_eq_zero.mp hs).elim id id, sub_eq_zero.mp ht⟩

end InverseScattering.PhysicalJet
