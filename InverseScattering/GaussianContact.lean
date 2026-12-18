module

public import Mathlib.Analysis.Complex.Trigonometric
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Gaussian contacts of real Dirichlet eigenfunctions

The PDE, area formula and the determinant bound by the cube of the
arithmetic mean are analytic inputs. Here we check the cancellation
of the gradient in that bound and the two mass losses.
-/

public section
set_option autoImplicit false
namespace InverseScattering.GaussianContact

/-- The contact distortion cancels the gradient in the Gaussian weight.
The parameter a can also include a negative angular energy correction. -/
theorem distortion (a s J : ℝ) (hm : 0 ≤ 1 + (a + s) / 3)
    (hd : J ≤ (1 + (a + s) / 3) ^ 3) :
    Real.exp (-s) * J ≤ Real.exp a := by
  have ht : 1 + (a + s) / 3 ≤ Real.exp ((a + s) / 3) := by
    linarith only [Real.add_one_le_exp ((a + s) / 3)]
  have hc := hd.trans (pow_le_pow_left₀ hm ht 3)
  refine (mul_le_mul_of_nonneg_left hc (Real.exp_pos (-s)).le).trans_eq ?_
  rw [pow_succ, pow_two, ← Real.exp_add, ← Real.exp_add, ← Real.exp_add]
  congr 1
  ring

/-- T is the total squared mass and G is the mass on the contact set. -/
theorem contactLoss (T G t : ℝ) (hT : 0 ≤ T) (h : T ≤ Real.exp t * G) :
    T - G ≤ t * T := by
  have h₁ := mul_le_mul_of_nonneg_left h (Real.exp_pos (-t)).le
  rw [← mul_assoc, ← Real.exp_add, neg_add_cancel, Real.exp_zero, one_mul] at h₁
  linarith only [h₁, mul_le_mul_of_nonneg_right (Real.add_one_le_exp (-t)) hT]

/-- Discarding large logarithmic gradients costs a second mass term. -/
theorem goodMass (T G D L : ℝ) (hL : 0 < L)
    (hc : T - G ≤ (1 / L) * T) (he : L * D ≤ T) :
    T - (G - D) ≤ (2 / L) * T := by
  have hd := (le_div_iff₀ hL).mpr (show D * L ≤ T by linarith)
  rw [div_mul_eq_mul_div] at hc ⊢
  rw [one_mul] at hc
  rw [mul_div_assoc]
  linarith only [hc, hd]

end InverseScattering.GaussianContact
