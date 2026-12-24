module
public import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! A bounded test on the real projective line for the two period shears. -/
public section
set_option autoImplicit false
namespace InverseScattering.ShearGap

noncomputable def val (x y : ℝ) : ℝ := x^2 / (x^2 + y^2)

theorem gap (x y : ℝ) (h : 0 < x^2 + y^2) :
    (1 : ℝ) / 4 ≤ val (x + 2*y) y + val (x - 2*y) y -
      val x (y + 2*x) - val x (y - 2*x) := by
  have hp (a b : ℝ) (hab : 0 < a^2 + b^2) :
      0 < (a + 2*b)^2 + b^2 ∧ 0 < (a - 2*b)^2 + b^2 := by
    constructor
    · nlinarith [sq_nonneg (a + (5/2)*b), sq_nonneg (a + 2*b)]
    · nlinarith [sq_nonneg (a - (5/2)*b), sq_nonneg (a - 2*b)]
  obtain ⟨h₁,h₂⟩ := hp x y h
  obtain ⟨h₃,h₄⟩ := hp y x (by rwa [add_comm])
  rw [add_comm] at h₃ h₄
  unfold val
  rw [mul_comm 2 x] at h₃ h₄
  field_simp
  nlinarith only [sq_nonneg (16*x^2*y^2 - (5/2)*(x^2+y^2)^2),
    sq_nonneg ((x^2+y^2)^2)]

theorem absorption (m e q p a b c d : ℝ)
    (hm : m/4 ≤ a+b-c-d)
    (ha : a-p ≤ e+q) (hb : b-p ≤ e+q)
    (hc : p-c ≤ e+q) (hd : p-d ≤ e+q)
    (hq : q ≤ m/32) : m ≤ 32 * e := by
  linarith

end InverseScattering.ShearGap
