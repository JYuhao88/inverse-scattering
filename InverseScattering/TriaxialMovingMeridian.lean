module

public import InverseScattering.SpheroidalMeridian
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Bilinear phase coordinates for moving ellipsoidal meridians -/

public section

open scoped BigOperators
set_option autoImplicit false

namespace InverseScattering

/-- The holomorphic continuation of the Euclidean dot product has no conjugation. -/
@[expose] def meridianBilinearDot {ι : Type*} [Fintype ι] (x y : ι → ℂ) : ℂ :=
  ∑ i, x i * y i

private theorem exists_positive_weight {ι : Type*} [Fintype ι]
    (w : ι → ℝ) (hwSum : ∑ i, w i = 1) : ∃ i, 0 < w i := by
  classical
  by_contra! h
  have hs : (∑ i, w i) ≤ (∑ _i : ι, (0 : ℝ)) :=
    Finset.sum_le_sum fun i _ => h i
  rw [hwSum, Finset.sum_const_zero] at hs
  exact (not_le_of_gt zero_lt_one) hs

/-- The inverse square of the second axis is a weighted reciprocal sum.
Its imaginary part has a strict sign if the common shift is nonreal. -/
theorem movingMeridian_stieltjes_im {ι : Type*} [Fintype ι]
    (z : ℂ) (w β : ι → ℝ) :
    (∑ i, (w i : ℂ) / (z + (β i : ℂ))).im =
      -z.im * ∑ i, w i / Complex.normSq (z + (β i : ℂ)) := by
  rw [Complex.im_sum, Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro i _
  simp only [Complex.div_im, Complex.ofReal_im, Complex.ofReal_re, Complex.add_im,
    add_zero, zero_mul, zero_div, zero_sub]
  ring

/-- No zero can occur for such a sum off the real axis when the nonnegative
weights have total one. -/
theorem movingMeridian_stieltjes_ne_zero_of_im_ne_zero {ι : Type*} [Fintype ι]
    {z : ℂ} (hz : z.im ≠ 0) (w β : ι → ℝ)
    (hw : ∀ i, 0 ≤ w i) (hwSum : ∑ i, w i = 1) :
    (∑ i, (w i : ℂ) / (z + (β i : ℂ))) ≠ 0 := by
  classical
  have hNZ (i : ι) : z + (β i : ℂ) ≠ 0 := by
    intro he
    apply hz
    simpa using congrArg Complex.im he
  obtain ⟨i, hi⟩ := exists_positive_weight w hwSum
  have hPos : 0 < ∑ j, w j / Complex.normSq (z + (β j : ℂ)) := by
    apply Finset.sum_pos' (fun j _ => div_nonneg (hw j) (Complex.normSq_nonneg _))
    exact ⟨i, Finset.mem_univ i, div_pos hi (Complex.normSq_pos.mpr (hNZ i))⟩
  intro he
  have him := congrArg Complex.im he
  rw [movingMeridian_stieltjes_im, Complex.zero_im] at him
  exact (mul_ne_zero (neg_ne_zero.mpr hz) hPos.ne') him

/-- The remaining real shifts give a nonzero reciprocal sum whenever all
denominators lie strictly on the same side of zero. -/
theorem movingMeridian_stieltjes_ne_zero_of_same_sign {ι : Type*} [Fintype ι]
    (z : ℝ) (w β : ι → ℝ) (hw : ∀ i, 0 ≤ w i) (hwSum : ∑ i, w i = 1)
    (hSign : (∀ i, 0 < z + β i) ∨ (∀ i, z + β i < 0)) :
    (∑ i, (w i : ℂ) / ((z : ℂ) + (β i : ℂ))) ≠ 0 := by
  classical
  obtain ⟨i, hi⟩ := exists_positive_weight w hwSum
  have hSum : (∑ j, w j / (z + β j)) ≠ 0 := by
    rcases hSign with hPos | hNeg
    · apply ne_of_gt
      apply Finset.sum_pos' (fun j _ => div_nonneg (hw j) (hPos j).le)
      exact ⟨i, Finset.mem_univ i, div_pos hi (hPos i)⟩
    · apply ne_of_lt
      apply Finset.sum_neg' (fun j _ => div_nonpos_of_nonneg_of_nonpos (hw j) (hNeg j).le)
      exact ⟨i, Finset.mem_univ i, div_neg_of_pos_of_neg hi (hNeg i)⟩
  exact_mod_cast hSum

private theorem sum_div_complex {ι : Type*} [Fintype ι] (f : ι → ℂ) (c : ℂ) :
    (∑ i, f i) / c = ∑ i, f i / c := by
  simp only [div_eq_mul_inv, Finset.sum_mul]

/-- The square-root scalings produce bilinearly orthonormal angular axes,
and only the first axis carries incident phase after multiplication by the
ellipsoid radii. The statements hold for complex branches of the roots. -/
theorem movingMeridian_axis_identities {ι : Type*} [Fintype ι]
    (M d e : ι → ℂ) (χ ζ : ℂ) (hM : ∀ i, M i ≠ 0)
    (hχ : χ ≠ 0) (hζ : ζ ≠ 0) (hde : meridianBilinearDot d e = 0)
    (hχSq : χ ^ 2 = ∑ i, (M i * d i) ^ 2)
    (hζSq : ζ ^ 2 = ∑ i, (e i / M i) ^ 2) :
    let n := fun i => M i * d i / χ
    let m := fun i => e i / M i / ζ
    meridianBilinearDot n n = 1 ∧ meridianBilinearDot m m = 1 ∧
      meridianBilinearDot n m = 0 ∧
      meridianBilinearDot d (fun i => M i * n i) = χ ∧
      meridianBilinearDot d (fun i => M i * m i) = 0 := by
  dsimp only
  unfold meridianBilinearDot at hde ⊢
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · calc
      _ = ∑ i, (M i * d i) ^ 2 / χ ^ 2 := by
        apply Finset.sum_congr rfl
        intro i _
        rw [← pow_two, div_pow]
      _ = _ := by rw [← sum_div_complex, ← hχSq, div_self (pow_ne_zero 2 hχ)]
  · calc
      _ = ∑ i, (e i / M i) ^ 2 / ζ ^ 2 := by
        apply Finset.sum_congr rfl
        intro i _
        rw [← pow_two, div_pow]
      _ = _ := by rw [← sum_div_complex, ← hζSq, div_self (pow_ne_zero 2 hζ)]
  · calc
      _ = ∑ i, (d i * e i) / (χ * ζ) := by
        apply Finset.sum_congr rfl
        intro i _
        field_simp [hM i]
      _ = _ := by rw [← sum_div_complex, hde, zero_div]
  · calc
      _ = ∑ i, (M i * d i) ^ 2 / χ := by
        apply Finset.sum_congr rfl
        intro i _
        ring
      _ = _ := by rw [← sum_div_complex, ← hχSq, sq, mul_div_cancel_right₀ _ hχ]
  · calc
      _ = ∑ i, (d i * e i) / ζ := by
        apply Finset.sum_congr rfl
        intro i _
        field_simp [hM i]
      _ = _ := by rw [← sum_div_complex, hde, zero_div]

/-- The Laurent meridian direction is on the complex unit quadric, and its
incident phase on the scaled ellipsoid is exactly the longitudinal cosine. -/
theorem movingMeridian_laurent_phase {ι : Type*} [Fintype ι]
    (M d n m : ι → ℂ) {χ τ : ℂ} (hτ : τ ≠ 0)
    (hn : meridianBilinearDot n n = 1) (hm : meridianBilinearDot m m = 1)
    (hnm : meridianBilinearDot n m = 0)
    (hLong : meridianBilinearDot d (fun i => M i * n i) = χ)
    (hTrans : meridianBilinearDot d (fun i => M i * m i) = 0) :
    let c := (τ + τ⁻¹) / 2
    let s := (τ - τ⁻¹) / (2 * Complex.I)
    let ω := fun i => c * n i + s * m i
    meridianBilinearDot ω ω = 1 ∧
      meridianBilinearDot d (fun i => M i * ω i) = χ * c := by
  dsimp only
  let c := (τ + τ⁻¹) / 2
  let s := (τ - τ⁻¹) / (2 * Complex.I)
  change meridianBilinearDot (fun i => c * n i + s * m i)
      (fun i => c * n i + s * m i) = 1 ∧
    meridianBilinearDot d (fun i => M i * (c * n i + s * m i)) = χ * c
  have hcs : c ^ 2 + s ^ 2 = 1 := by
    dsimp [c, s]
    field_simp [Complex.I_ne_zero, hτ]
    rw [Complex.I_sq]
    ring
  unfold meridianBilinearDot at hn hm hnm hLong hTrans ⊢
  constructor
  · calc
      _ = ∑ i, (c ^ 2 * (n i * n i) + s ^ 2 * (m i * m i) + (2 * c * s) * (n i * m i)) := by
        apply Finset.sum_congr rfl
        intro i _
        ring
      _ = 1 := by simp only [Finset.sum_add_distrib, ← Finset.mul_sum, hn, hm, hnm,
        mul_one, mul_zero, add_zero, hcs]
  · calc
      _ = ∑ i, (c * (d i * (M i * n i)) + s * (d i * (M i * m i))) := by
        apply Finset.sum_congr rfl
        intro i _
        ring
      _ = χ * c := by
        dsimp only at hLong hTrans
        rw [Finset.sum_add_distrib, ← Finset.mul_sum, ← Finset.mul_sum, hLong, hTrans,
          mul_zero, add_zero, mul_comm c χ]

/-- The phase-deficit projection bounds both Laurent coordinates. A positive
lower bound for the longitudinal scale on a compact radial set therefore
gives compact parameter fibers away from zero. -/
theorem movingMeridian_parameter_bound {χ r w τ : ℂ} (hχ : χ ≠ 0)
    (hw : w = r - χ * ((τ + τ⁻¹) / 2)) :
    max ‖τ‖ ‖τ⁻¹‖ ≤ 2 * (‖r‖ + ‖w‖) / ‖χ‖ + 1 := by
  have hLaurent : (1 : ℂ) * τ + 1 * τ⁻¹ = 2 * (r - w) / χ := by
    rw [hw]
    field_simp
    ring
  have h := max_norm_meridian_laurent one_ne_zero one_ne_zero hLaurent
  simp only [norm_one, div_one, max_self] at h
  refine h.trans (add_le_add ?_ le_rfl)
  rw [norm_div, norm_mul, show ‖(2 : ℂ)‖ = 2 by norm_num]
  exact div_le_div_of_nonneg_right
    (mul_le_mul_of_nonneg_left (norm_sub_le r w) (by positivity)) (norm_nonneg χ)

end InverseScattering
