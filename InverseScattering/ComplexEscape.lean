module

public import Mathlib.Analysis.Complex.Trigonometric
public import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Basic.Complex.BigOperators
import Mathlib.Tactic.Ring

/-! # Complex outgoing kernel estimates for a continuation tube -/

public section

open scoped BigOperators

set_option autoImplicit false

namespace InverseScattering

/-- The holomorphic squared distance from the real source y to x + i v. -/
@[expose] def complexSquaredDistance
    {n : Type*} [Fintype n] (x v y : EuclideanSpace ℝ n) : ℂ :=
  ∑ j, (((x - y) j : ℝ) + (v j : ℝ) * Complex.I) ^ 2

theorem complexSquaredDistance_re
    {n : Type*} [Fintype n] (x v y : EuclideanSpace ℝ n) :
    (complexSquaredDistance x v y).re = ‖x - y‖ ^ 2 - ‖v‖ ^ 2 := by
  rw [complexSquaredDistance, Complex.re_sum, EuclideanSpace.real_norm_sq_eq,
    EuclideanSpace.real_norm_sq_eq, ← Finset.sum_sub_distrib]
  apply Finset.sum_congr rfl
  intro j _
  simp only [pow_two, Complex.mul_re, Complex.mul_im, Complex.add_re, Complex.add_im,
    Complex.ofReal_re, Complex.ofReal_im, Complex.I_re, Complex.I_im,
    mul_zero, sub_zero, mul_one, zero_add, add_zero]

theorem complexSquaredDistance_im
    {n : Type*} [Fintype n] (x v y : EuclideanSpace ℝ n) :
    (complexSquaredDistance x v y).im = 2 * ∑ j, (x - y) j * v j := by
  rw [complexSquaredDistance, Complex.im_sum, Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro j _
  simp only [pow_two, Complex.mul_im, Complex.add_re, Complex.add_im, Complex.mul_re,
    Complex.ofReal_re, Complex.ofReal_im, Complex.I_re, Complex.I_im,
    mul_zero, sub_zero, mul_one, zero_add, add_zero]
  ring

/-- A point in the continuation tube has squared distance in the open
right half-plane for every real source. -/
theorem complexSquaredDistance_re_pos_of_tube
    {n : Type*} [Fintype n] {x v y : EuclideanSpace ℝ n} (hTube : ‖v‖ < ‖x - y‖) :
    0 < (complexSquaredDistance x v y).re := by
  rw [complexSquaredDistance_re]
  exact sub_pos.mpr ((sq_lt_sq₀ (norm_nonneg _) (norm_nonneg _)).mpr hTube)

private theorem real_le_re_complexRoot
    {q w : ℂ} {L : ℝ} (hL : 0 < L) (hSq : w ^ 2 = q) (hw : 0 ≤ w.re)
    (hRe : L ^ 2 ≤ q.re) : L ≤ w.re := by
  have hReSq : q.re = w.re ^ 2 - w.im ^ 2 := by
    rw [← hSq, pow_two, Complex.mul_re, ← pow_two, ← pow_two]
  exact (sq_le_sq₀ hL.le hw).mp (hRe.trans (by rw [hReSq]; exact sub_le_self _ (sq_nonneg _)))

private theorem im_complexRoot_sq {q w : ℂ} (hSq : w ^ 2 = q) :
    q.im = 2 * w.re * w.im := by
  rw [← hSq, pow_two, Complex.mul_im]
  ring

/-- If the squared distance has real part at least L² and imaginary part
at most 2 L M in magnitude, any square root with nonnegative real part has
real part at least L and imaginary part bounded by M in magnitude. -/
theorem complexRootBounds_of_squaredDistance
    {q w : ℂ} {L M : ℝ}
    (hL : 0 < L) (hSq : w ^ 2 = q) (hw : 0 ≤ w.re)
    (hRe : L ^ 2 ≤ q.re) (hIm : |q.im| ≤ 2 * L * M) :
    L ≤ w.re ∧ |w.im| ≤ M := by
  have hReal := real_le_re_complexRoot hL hSq hw hRe
  have hImProd := im_complexRoot_sq hSq
  have him : 2 * L * |w.im| ≤ 2 * L * M := calc
    _ ≤ 2 * w.re * |w.im| := by gcongr
    _ = |q.im| := by
      rw [hImProd, abs_mul, abs_of_nonneg (mul_nonneg (le_of_lt two_pos) hw)]
    _ ≤ _ := hIm
  exact ⟨hReal, le_of_mul_le_mul_left him (mul_pos two_pos hL)⟩

/-- Kernel bound for a positive wavenumber and the root with nonnegative
real part. The factor 1/(4π) of the three-dimensional fundamental solution
can be applied afterward. -/
theorem norm_complexOutgoingKernel_le_of_squaredDistance
    {q w : ℂ} {L M k : ℝ} (hk : 0 ≤ k)
    (hL : 0 < L) (hSq : w ^ 2 = q) (hw : 0 ≤ w.re)
    (hRe : L ^ 2 ≤ q.re) (hIm : |q.im| ≤ 2 * L * M) :
    ‖Complex.exp ((k : ℂ) * w * Complex.I) / w‖ ≤ Real.exp (k * M) / L := by
  obtain ⟨hReal, hImag⟩ := complexRootBounds_of_squaredDistance hL hSq hw hRe hIm
  have hNorm : L ≤ ‖w‖ := (hReal.trans (le_abs_self _)).trans (Complex.abs_re_le_norm w)
  have hExp : Real.exp (-((k : ℂ) * w).im) ≤ Real.exp (k * M) := by
    apply Real.exp_le_exp.mpr
    rw [Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im, zero_mul, add_zero, ← mul_neg]
    exact mul_le_mul_of_nonneg_left ((neg_le_abs _).trans hImag) hk
  rw [norm_div, Complex.norm_exp_mul_I]
  exact (div_le_div_of_nonneg_right hExp (norm_nonneg w)).trans
    (div_le_div_of_nonneg_left (Real.exp_pos _).le hL hNorm)

/-- On a tail where the squared distance has nonnegative imaginary part, the
outgoing exponential has norm at most one. -/
theorem norm_complexOutgoingKernel_le_of_im_nonneg
    {q w : ℂ} {L k : ℝ} (hk : 0 ≤ k)
    (hL : 0 < L) (hSq : w ^ 2 = q) (hw : 0 ≤ w.re)
    (hRe : L ^ 2 ≤ q.re) (hIm : 0 ≤ q.im) :
    ‖Complex.exp ((k : ℂ) * w * Complex.I) / w‖ ≤ 1 / L := by
  have hReal := real_le_re_complexRoot hL hSq hw hRe
  have hImProd := im_complexRoot_sq hSq
  have hImag : 0 ≤ w.im := by
    rw [hImProd] at hIm
    exact nonneg_of_mul_nonneg_right hIm (mul_pos two_pos (hL.trans_le hReal))
  have hNorm : L ≤ ‖w‖ := (hReal.trans (le_abs_self _)).trans (Complex.abs_re_le_norm w)
  have hExp : Real.exp (-((k : ℂ) * w).im) ≤ 1 := by
    rw [Real.exp_le_one_iff, Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im,
      zero_mul, add_zero]
    exact neg_nonpos.mpr (mul_nonneg hk hImag)
  rw [norm_div, Complex.norm_exp_mul_I]
  exact (div_le_div_of_nonneg_right hExp (norm_nonneg w)).trans
    (div_le_div_of_nonneg_left zero_le_one hL hNorm)

end InverseScattering
