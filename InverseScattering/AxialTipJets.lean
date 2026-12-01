module

public import InverseScattering.PoleHelmholtz
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Complex.Trigonometric
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-! # Axial tip reconstruction and half-plane counting estimates -/

public section

set_option autoImplicit false

namespace InverseScattering

open PowerSeries
open scoped PowerSeries

/-- At an odd axial order, only two bivariate Taylor indices survive at the
first possible power after substitution of a horizontal tip graph. -/
theorem axialTip_odd_weight_pivots (r n j : ℕ) (h : 2 * r + 1 ≤ 2 * n + j) :
    r + 1 ≤ n + j ∧
      (n + j = r + 1 ↔ (n = r ∧ j = 1) ∨ (n = r + 1 ∧ j = 0)) := by
  omega

/-- At an even axial order the first term is independent of the graph. -/
theorem axialTip_even_weight_pivot (r n j : ℕ) (h : 2 * r ≤ 2 * n + j) :
    r ≤ n + j ∧ (n + j = r ↔ n = r ∧ j = 0) := by
  omega

private theorem axialTip_coeff_one_subst {p H : PowerSeries ℝ} (hH : H.constantCoeff = 0) :
    coeff 1 (p.subst H) = coeff 1 H * coeff 1 p := by
  have h := congrArg constantCoeff (derivative_subst (f := p)
    (HasSubst.of_constantCoeff_zero' hH))
  have hd : constantCoeff ((d⁄dX p).subst H) = constantCoeff (d⁄dX p) := by
    rw [constantCoeff_eq, constantCoeff_subst_of_constantCoeff_zero hH,
      Algebra.algebraMap_self_apply]
  rw [map_mul, hd] at h
  simp only [← coeff_zero_eq_constantCoeff_apply, coeff_derivative,
    Nat.cast_zero, zero_add, mul_one] at h
  exact h.trans (mul_comm _ _)

/-- The lower terms of the iterated axial operator use only derivatives
whose indices differ from the leading index by at least two. -/
private theorem axialTip_coeff_iterate {k : ℝ} {f : PowerSeries ℝ} (a n : ℕ)
    (hf : ∀ i, i + 1 < n + 2 * a → coeff i f = 0) :
    coeff n ((poleAxialHelmholtz k)^[a] f) = coeff n ((d⁄dX)^[2 * a] f) := by
  induction a generalizing n with
  | zero => simp
  | succ a ih =>
    have h2 : 2 * (a + 1) = 2 + 2 * a := by omega
    rw [Function.iterate_succ_apply', poleAxialHelmholtz, map_add, coeff_smul, h2,
      Function.iterate_add_apply]
    have hd (g : PowerSeries ℝ) : (d⁄dX)^[2] g = (d⁄dX) ((d⁄dX) g) := by rfl
    rw [hd]
    simp only [coeff_derivative]
    rw [ih (n + 1 + 1) (fun i hi => hf i (by omega)),
      ih n (fun i hi => hf i (by omega)), coeff_iterate_derivative f (2 * a) n,
      hf _ (by omega)]
    simp

/-- The first potentially nonzero boundary coefficient at an odd axial
order. The radial recurrence makes this coefficient affine in the tip slope. -/
theorem axialTip_coeff_boundary_odd {k : ℝ} {f H : PowerSeries ℝ} {r : ℕ}
    (hH : H.constantCoeff = 0) (hf : ∀ i < 2 * r + 1, coeff i f = 0) :
    coeff (r + 1) (poleBoundaryTruncation k f H (r + 1)) =
      poleRadialWeight r * (coeff 1 H *
        (((2 * r + 1).factorial : ℝ) * coeff (2 * r + 1) f)) +
      poleRadialWeight (r + 1) *
        (((2 * (r + 1)).factorial : ℝ) * coeff (2 * (r + 1)) f) := by
  rw [poleBoundaryTruncation, map_sum, Finset.sum_range_succ, Finset.sum_range_succ]
  have hlower : (∑ a ∈ Finset.range r,
      coeff (r + 1) (X ^ a * (poleRadialWeight a • ((poleAxialHelmholtz k)^[a] f).subst H))) =
      0 := by
    apply Finset.sum_eq_zero
    intro a ha
    have ha' := Finset.mem_range.mp ha
    rw [coeff_X_pow_mul', ite_eq_left (show a ≤ r + 1 by omega), coeff_smul]
    have ho : (↑(2 * r + 1 - 2 * a) : ℕ∞) ≤ ((poleAxialHelmholtz k)^[a] f).order := by
      apply nat_le_order_iff.mpr
      intro n hn
      rw [coeff_poleAxialHelmholtz_iterate a n (fun i hi => hf i (by omega)),
        coeff_iterate_derivative f (2 * a) n, hf _ (by omega), mul_zero]
    have hj : (↑(r + 1 - a) : ℕ∞) < (↑(2 * r + 1 - 2 * a) : ℕ∞) := by
      exact_mod_cast (show r + 1 - a < 2 * r + 1 - 2 * a by omega)
    rw [coeff_of_lt_order _ (hj.trans_le (ho.trans (le_order_subst_left' hH))), smul_zero]
  rw [hlower, zero_add, coeff_X_pow_mul', ite_eq_left (Nat.le_succ r),
    show r + 1 - r = 1 by omega, coeff_smul, axialTip_coeff_one_subst hH,
    coeff_poleAxialHelmholtz_iterate r 1 (fun i hi => hf i (by omega)),
    coeff_iterate_derivative, coeff_X_pow_mul', ite_eq_left le_rfl, Nat.sub_self, coeff_smul,
    coeff_zero_eq_constantCoeff_apply, constantCoeff_eq,
    constantCoeff_subst_of_constantCoeff_zero hH, Algebra.algebraMap_self_apply,
    ← coeff_zero_eq_constantCoeff_apply,
    axialTip_coeff_iterate (r + 1) 0 (fun i hi => hf i (by omega)),
    coeff_iterate_derivative]
  have hfact : (2 : ℕ).ascFactorial (2 * r) = (2 * r + 1).factorial := by
    simpa [Nat.add_comm] using Nat.factorial_mul_ascFactorial 1 (2 * r)
  simp [hfact, Nat.add_comm]

/-- If the axial complex displacement and the chosen root have nonnegative
real Hermitian pairing, the root is within the real transverse radius. -/
theorem axialTip_norm_root_sub_le {w r : ℂ} {ρ : ℝ} (hρ : 0 ≤ ρ)
    (hroot : r ^ 2 = w ^ 2 + (ρ : ℂ) ^ 2)
    (hside : 0 ≤ r.re * w.re + r.im * w.im) :
    ‖r - w‖ ≤ ρ := by
  have hcompare : ‖r - w‖ ≤ ‖r + w‖ := by
    apply (sq_le_sq₀ (norm_nonneg _) (norm_nonneg _)).mp
    simp only [Complex.sq_norm, Complex.normSq_apply, Complex.sub_re, Complex.sub_im,
      Complex.add_re, Complex.add_im]
    nlinarith only [hside]
  have hprod : (r - w) * (r + w) = (ρ : ℂ) ^ 2 := by
    linear_combination hroot
  have hn : ‖r - w‖ * ‖r + w‖ = ρ ^ 2 := by
    simpa only [norm_mul, norm_pow, Complex.norm_real, Real.norm_of_nonneg hρ]
      using congrArg norm hprod
  apply (sq_le_sq₀ (norm_nonneg _) hρ).mp
  calc
    ‖r - w‖ ^ 2 = ‖r - w‖ * ‖r - w‖ := pow_two _
    _ ≤ ‖r - w‖ * ‖r + w‖ := mul_le_mul_of_nonneg_left hcompare (norm_nonneg _)
    _ = ρ ^ 2 := hn

/-- The axial Green kernel has no small denominator on a right half-plane. -/
theorem axialTip_re_le_norm_root {w r : ℂ} {ρ : ℝ} (hw : 0 ≤ w.re)
    (hroot : r ^ 2 = w ^ 2 + (ρ : ℂ) ^ 2) : w.re ≤ ‖r‖ := by
  have hfact : (w - (ρ : ℂ) * Complex.I) * (w + (ρ : ℂ) * Complex.I) = r ^ 2 := by
    calc
      _ = w ^ 2 - (ρ : ℂ) ^ 2 * (Complex.I * Complex.I) := by ring
      _ = _ := by rw [Complex.I_mul_I, mul_neg_one, sub_neg_eq_add, hroot]
  have hminus : w.re ≤ ‖w - (ρ : ℂ) * Complex.I‖ := by
    simpa using Complex.re_le_norm (w - (ρ : ℂ) * Complex.I)
  have hplus : w.re ≤ ‖w + (ρ : ℂ) * Complex.I‖ := by
    simpa using Complex.re_le_norm (w + (ρ : ℂ) * Complex.I)
  apply (sq_le_sq₀ hw (norm_nonneg _)).mp
  calc
    w.re ^ 2 = w.re * w.re := pow_two _
    _ ≤ ‖w - (ρ : ℂ) * Complex.I‖ * ‖w + (ρ : ℂ) * Complex.I‖ :=
      mul_le_mul hminus hplus hw (norm_nonneg _)
    _ = ‖r‖ ^ 2 := by simpa only [norm_mul, norm_pow] using congrArg norm hfact

/-- On the positive-real-part square-root branch, the physical demodulated
axial kernel is uniformly bounded over the entire half-plane. -/
theorem axialTip_normalized_kernel_norm_le {w r : ℂ} {ρ k : ℝ}
    (hρ : 0 ≤ ρ) (hw : 0 < w.re) (hr : 0 < r.re)
    (hroot : r ^ 2 = w ^ 2 + (ρ : ℂ) ^ 2) :
    ‖Complex.exp (((k : ℂ) * (r - w)) * Complex.I) / r‖ ≤
      Real.exp (|k| * ρ) / w.re := by
  have him := congrArg Complex.im hroot
  simp only [pow_two, Complex.add_im, Complex.mul_im, Complex.ofReal_im, zero_mul,
    mul_zero, add_zero] at him
  have hsame : 0 ≤ r.im * w.im := by
    apply nonneg_of_mul_nonneg_left _ hr
    have hidentity : r.re * (r.im * w.im) = w.re * w.im ^ 2 := by
      linear_combination (w.im / 2) * him
    rw [mul_comm, hidentity]
    exact mul_nonneg hw.le (sq_nonneg _)
  have hgap := axialTip_norm_root_sub_le hρ hroot
    (add_nonneg (mul_nonneg hr.le hw.le) hsame)
  have himGap := (Complex.abs_im_le_norm (r - w)).trans hgap
  have hden := axialTip_re_le_norm_root hw.le hroot
  rw [norm_div, Complex.norm_exp_mul_I]
  simp only [Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im, zero_mul, add_zero]
  apply div_le_div₀ (Real.exp_pos _).le _ hw hden
  apply Real.exp_le_exp.mpr
  calc
    -(k * (r - w).im) ≤ |k * (r - w).im| := neg_le_abs _
    _ = |k| * |(r - w).im| := abs_mul _ _
    _ ≤ |k| * ρ := mul_le_mul_of_nonneg_left himGap (abs_nonneg k)

/-- Real candidate tip locations map into a uniform compact disk under the
half-plane map taking the far axial observation to zero. -/
theorem axialTip_halfPlane_node_bound {a δ L t : ℝ} (hδ : 0 < δ)
    (ht : a + δ ≤ t) (htL : t ≤ L) :
    |(t - L) / (t + L - 2 * (a + δ / 2))| ≤
      (L - a - δ) / (L - a) := by
  have hL : 0 < L - a := by linarith
  have hD : 0 < t + L - 2 * (a + δ / 2) := by linarith
  rw [abs_div, abs_of_nonpos (sub_nonpos.mpr htL), abs_of_pos hD]
  apply (div_le_div_iff₀ hD hL).2
  have hC : 0 ≤ L - a - δ := by linarith
  nlinarith only [mul_nonneg (show 0 ≤ t - (a + δ) by linarith)
    (show 0 ≤ (L - a) + (L - a - δ) by linarith)]

end InverseScattering
