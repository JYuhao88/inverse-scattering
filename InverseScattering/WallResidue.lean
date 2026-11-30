module

public import Mathlib.Analysis.Complex.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Algebraic corner and real-part tests for wall residues -/

public section

open Set

set_option autoImplicit false

namespace InverseScattering

private theorem complex_im_eq_zero_of_sq_eq_nonneg_real {z : ℂ} {t : ℝ}
    (ht : 0 ≤ t) (hz : z ^ 2 = (t : ℂ)) : z.im = 0 := by
  have hv := congrArg Complex.im hz
  simp only [pow_two, Complex.mul_im, Complex.ofReal_im] at hv
  have hProd : z.re * z.im = 0 := by linarith only [hv]
  rcases mul_eq_zero.mp hProd with hre | him
  · have hu := congrArg Complex.re hz
    simp only [pow_two, Complex.mul_re, Complex.ofReal_re, hre, zero_mul, zero_sub] at hu
    nlinarith [sq_nonneg z.im]
  · exact him

/-- At a nonparallel regular corner, a real normalized angle invariant in
the interval `[0, 1]` forces the corner quotient to be real. The apparent
endpoint one is excluded by distinct slopes. -/
theorem wallResidue_im_eq_zero_of_real_angle_invariant
    {p q : ℂ} (hpq : p ≠ q) (hA : (1 + p ^ 2) * (1 + q ^ 2) ≠ 0)
    (hReal : (((1 + p * q) ^ 2) / ((1 + p ^ 2) * (1 + q ^ 2))).im = 0)
    (hInterval : (((1 + p * q) ^ 2) / ((1 + p ^ 2) * (1 + q ^ 2))).re ∈ Icc (0 : ℝ) 1) :
    (((1 + p * q) / (q - p))).im = 0 := by
  let A : ℂ := (1 + p ^ 2) * (1 + q ^ 2)
  let J : ℂ := (1 + p * q) ^ 2 / A
  let W : ℂ := (1 + p * q) / (q - p)
  have hAn : A ≠ 0 := hA
  have hd : q - p ≠ 0 := sub_ne_zero.mpr hpq.symm
  have hComp : 1 - J = (q - p) ^ 2 / A := by
    dsimp only [J]
    field_simp [hAn]
    dsimp only [A]
    ring
  have hCompNe : 1 - J ≠ 0 := by
    rw [hComp]
    exact div_ne_zero (pow_ne_zero _ hd) hAn
  have hRelation : W ^ 2 = J / (1 - J) := by
    rw [hComp]
    dsimp only [W, J]
    field_simp [hAn, hd]
  have hJ : J = (J.re : ℂ) := by
    apply Complex.ext
    · exact (Complex.ofReal_re J.re).symm
    · simpa only [Complex.ofReal_im] using hReal
  have hJNe : J.re ≠ 1 := by
    intro he
    exact hCompNe (by rw [hJ, he, Complex.ofReal_one, sub_self])
  have hJlt : J.re < 1 := lt_of_le_of_ne hInterval.2 hJNe
  have hWeight : W ^ 2 = ((J.re / (1 - J.re) : ℝ) : ℂ) := by
    rw [hRelation]
    conv_lhs => rw [hJ]
    simp only [Complex.ofReal_div, Complex.ofReal_sub, Complex.ofReal_one]
  exact complex_im_eq_zero_of_sq_eq_nonneg_real (div_nonneg hInterval.1 (sub_nonneg.mpr hJlt.le))
    hWeight

/-- A positive real segment contribution dominates the real part of any
complex arc contribution whose norm is strictly smaller. -/
theorem wallContour_re_pos_of_segment_dominates {segment : ℝ} {arc : ℂ}
    (h : ‖arc‖ < segment) : 0 < ((segment : ℂ) + arc).re := by
  have hArc : -‖arc‖ ≤ arc.re := by
    linarith [neg_abs_le arc.re, Complex.abs_re_le_norm arc]
  simp only [Complex.add_re, Complex.ofReal_re]
  linarith

end InverseScattering
