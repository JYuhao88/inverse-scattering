module

public import InverseScattering.TwoModeStrictDual
public import InverseScattering.SphericalDecay
public import Mathlib.LinearAlgebra.Matrix.Rank
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Flux signs and the strict Hermitian dual on two modes

The matrix here is the imaginary part of a complex symmetric outer product,
with no conjugation on the second factor. Its interpretation as a corrected
moment and the spectral identification of the invariant line are inputs
to the scattering application.
-/

public section

open Matrix
open scoped InnerProductSpace

set_option autoImplicit false

namespace InverseScattering

/-- A complex characteristic direction with real and imaginary parts X and Y. -/
noncomputable def fluxDirection (X Y : Space3) (j : Fin 3) : ℂ :=
  (X j : ℂ) + Complex.I * (Y j : ℂ)

/-- A bilinear unit characteristic already implies the two real constraints. -/
theorem fluxDirection_unit_iff (X Y : Space3) :
    (∑ j, fluxDirection X Y j ^ 2) = 1 ↔
      ‖X‖ ^ 2 - ‖Y‖ ^ 2 = 1 ∧ ⟪X, Y⟫_ℝ = 0 := by
  have hr : (∑ j, fluxDirection X Y j ^ 2).re = ‖X‖ ^ 2 - ‖Y‖ ^ 2 := by
    rw [EuclideanSpace.real_norm_sq_eq, EuclideanSpace.real_norm_sq_eq]
    simp only [fluxDirection, Fin.sum_univ_three, pow_two, Complex.mul_re, Complex.mul_im, Complex.add_re,
      Complex.add_im, Complex.ofReal_re, Complex.ofReal_im, Complex.I_re, Complex.I_im]
    ring
  have hi : (∑ j, fluxDirection X Y j ^ 2).im = 2 * ⟪X, Y⟫_ℝ := by
    simp only [fluxDirection, EuclideanSpace.inner_eq_star_dotProduct,
      star_trivial, dotProduct, Fin.sum_univ_three, pow_two, Complex.mul_re, Complex.mul_im,
      Complex.add_re, Complex.add_im, Complex.ofReal_re, Complex.ofReal_im,
      Complex.I_re, Complex.I_im]
    ring
  rw [Complex.ext_iff, hr, hi, Complex.one_re, Complex.one_im]
  simp

/-- The real matrix associated to the corrected second moment. -/
noncomputable def evenFluxMatrix (c : ℂ) (X Y : Space3) : Matrix (Fin 3) (Fin 3) ℝ :=
  Matrix.of fun i j =>
    c.im * (X i * X j - Y i * Y j) + c.re * (X i * Y j + Y i * X j)

theorem evenFluxMatrix_eq_im (c : ℂ) (X Y : Space3) (i j : Fin 3) :
    evenFluxMatrix c X Y i j = (c * fluxDirection X Y i * fluxDirection X Y j).im := by
  simp only [evenFluxMatrix, of_apply, fluxDirection, Complex.mul_im, Complex.mul_re,
    Complex.add_re, Complex.add_im, Complex.ofReal_re, Complex.ofReal_im,
    Complex.I_re, Complex.I_im]
  ring

/-- The real quadratic form of an observed matrix. -/
noncomputable def fluxQuadratic (M : Matrix (Fin 3) (Fin 3) ℝ) (Z : Space3) : ℝ :=
  WithLp.ofLp Z ⬝ᵥ (M *ᵥ WithLp.ofLp Z)

@[expose] def HasOppositeFluxSigns (M : Matrix (Fin 3) (Fin 3) ℝ) : Prop :=
  ∃ P N : Space3, fluxQuadratic M P * fluxQuadratic M N < 0

theorem fluxQuadratic_evenFluxMatrix (c : ℂ) (X Y Z : Space3) :
    fluxQuadratic (evenFluxMatrix c X Y) Z =
      c.im * (⟪X, Z⟫_ℝ ^ 2 - ⟪Y, Z⟫_ℝ ^ 2) +
      2 * c.re * ⟪X, Z⟫_ℝ * ⟪Y, Z⟫_ℝ := by
  simp only [fluxQuadratic, evenFluxMatrix, Matrix.mulVec, of_apply,
    EuclideanSpace.inner_eq_star_dotProduct, star_trivial, dotProduct, Fin.sum_univ_three]
  ring

/-- The two prescribed tests remove the entire mixed term. -/
theorem evenFluxMatrix_directional_values (c : ℂ) {X Y : Space3}
    (hOrth : ⟪X, Y⟫_ℝ = 0) :
    fluxQuadratic (evenFluxMatrix c X Y) X = c.im * ‖X‖ ^ 4 ∧
    fluxQuadratic (evenFluxMatrix c X Y) Y = -c.im * ‖Y‖ ^ 4 := by
  have hYX : ⟪Y, X⟫_ℝ = 0 := by rw [real_inner_comm, hOrth]
  constructor <;>
    simp only [fluxQuadratic_evenFluxMatrix, hOrth, hYX, real_inner_self_eq_norm_sq] <;>
    ring

theorem evenFluxMatrix_test_product_neg {c : ℂ} {X Y : Space3}
    (hb : c.im ≠ 0) (hOrth : ⟪X, Y⟫_ℝ = 0) (hX : X ≠ 0) (hY : Y ≠ 0) :
    fluxQuadratic (evenFluxMatrix c X Y) X * fluxQuadratic (evenFluxMatrix c X Y) Y < 0 := by
  obtain ⟨hQX, hQY⟩ := evenFluxMatrix_directional_values c hOrth
  rw [hQX, hQY, neg_mul, mul_neg, mul_mul_mul_comm, ← sq, neg_lt_zero]
  exact mul_pos (sq_pos_of_ne_zero hb)
    (mul_pos (pow_pos (norm_pos_iff.mpr hX) _) (pow_pos (norm_pos_iff.mpr hY) _))

/-- The signs are opposite exactly for a non-real direction. -/
theorem evenFluxMatrix_oppositeSigns_iff {c : ℂ} {X Y : Space3}
    (hb : c.im ≠ 0) (hUnit : ‖X‖ ^ 2 - ‖Y‖ ^ 2 = 1) (hOrth : ⟪X, Y⟫_ℝ = 0) :
    HasOppositeFluxSigns (evenFluxMatrix c X Y) ↔ Y ≠ 0 := by
  constructor
  · rintro ⟨P, N, hPN⟩ rfl
    have hNN (Z : Space3) :
        fluxQuadratic (evenFluxMatrix c X 0) Z = c.im * ⟪X, Z⟫_ℝ ^ 2 := by
      simp [fluxQuadratic_evenFluxMatrix]
    rw [hNN, hNN, mul_mul_mul_comm, ← sq] at hPN
    exact (not_lt_of_ge (mul_nonneg (sq_nonneg _)
      (mul_nonneg (sq_nonneg _) (sq_nonneg _)))) hPN
  · intro hY
    have hx : X ≠ 0 := fun h => by
      rw [h, norm_zero] at hUnit
      nlinarith [sq_nonneg ‖Y‖]
    exact ⟨X, Y, evenFluxMatrix_test_product_neg hb hOrth hx hY⟩

/-- In the real unit case the matrix has exactly rank one for either sign
of the nonzero imaginary weight. -/
theorem evenFluxMatrix_rank_one_of_real {c : ℂ} {X : Space3}
    (hb : c.im ≠ 0) (hUnit : ‖X‖ ^ 2 = 1) :
    (evenFluxMatrix c X 0).rank = 1 := by
  have hM : evenFluxMatrix c X 0 =
      vecMulVec (fun i => c.im * X i) (WithLp.ofLp X) := by
    ext i j
    simp [evenFluxMatrix, vecMulVec_apply, mul_assoc]
  have hUpper : (evenFluxMatrix c X 0).rank ≤ 1 := by
    rw [hM]
    exact rank_vecMulVec_le _ _
  have hPos : 0 < (evenFluxMatrix c X 0).rank := by
    rw [Matrix.rank]
    refine Module.finrank_pos_iff_exists_ne_zero.mpr ?_
    let z := evenFluxMatrix c X 0 *ᵥ WithLp.ofLp X
    refine ⟨⟨z, WithLp.ofLp X, rfl⟩, ?_⟩
    intro hz
    have hz' : z = 0 := congrArg Subtype.val hz
    have hq : fluxQuadratic (evenFluxMatrix c X 0) X = 0 := by
      change WithLp.ofLp X ⬝ᵥ z = 0
      rw [hz', dotProduct_zero]
    rw [(evenFluxMatrix_directional_values c (show ⟪X, (0 : Space3)⟫_ℝ = 0 by simp)).1,
      show ‖X‖ ^ 4 = 1 by rw [show 4 = 2 * 2 from rfl, pow_mul, hUnit, one_pow], mul_one] at hq
    exact hb hq
  omega

private theorem abs_le_abs_sub_of_nonpos_product {p q : ℝ} (hpq : p * q ≤ 0) :
    |p| ≤ |p - q| := by
  apply (sq_le_sq₀ (abs_nonneg _) (abs_nonneg _)).mp
  rw [sq_abs, sq_abs]
  nlinarith [sq_nonneg q]

/-- Every comparison matrix whose quadratic form has no opposite signs
has a relative residual of at least |Im c| ‖Y‖² on X or Y. This avoids
division by a possibly small direction norm. -/
theorem evenFluxMatrix_residual_of_no_oppositeSigns {c : ℂ} {X Y : Space3}
    (hb : c.im ≠ 0) (hUnit : ‖X‖ ^ 2 - ‖Y‖ ^ 2 = 1) (hOrth : ⟪X, Y⟫_ℝ = 0)
    (hY : Y ≠ 0) {N : Matrix (Fin 3) (Fin 3) ℝ} (hN : ¬ HasOppositeFluxSigns N) :
    ∃ Z : Space3, (Z = X ∨ Z = Y) ∧ Z ≠ 0 ∧
      |c.im| * ‖Y‖ ^ 2 * ‖Z‖ ^ 2 ≤ |fluxQuadratic (evenFluxMatrix c X Y - N) Z| := by
  let M := evenFluxMatrix c X Y
  have hX : X ≠ 0 := fun h => by
    rw [h, norm_zero] at hUnit
    nlinarith [sq_nonneg ‖Y‖]
  obtain ⟨hQX, hQY⟩ := evenFluxMatrix_directional_values c hOrth
  have hNeg := evenFluxMatrix_test_product_neg hb hOrth hX hY
  have hSub (Z : Space3) :
      fluxQuadratic (M - N) Z = fluxQuadratic M Z - fluxQuadratic N Z := by
    simp only [fluxQuadratic, sub_mulVec, dotProduct_sub]
  by_cases h : fluxQuadratic M X * fluxQuadratic N X ≤ 0
  · refine ⟨X, Or.inl rfl, hX, ?_⟩
    rw [show fluxQuadratic (evenFluxMatrix c X Y - N) X = _ from hSub X]
    refine le_trans ?_ (abs_le_abs_sub_of_nonpos_product h)
    unfold M
    rw [hQX, abs_mul, abs_of_nonneg (by positivity : 0 ≤ ‖X‖ ^ 4)]
    calc
      _ ≤ |c.im| * ‖X‖ ^ 2 * ‖X‖ ^ 2 :=
        mul_le_mul_of_nonneg_right
          (mul_le_mul_of_nonneg_left (by linarith) (abs_nonneg _)) (sq_nonneg _)
      _ = _ := by ring
  · have h' : fluxQuadratic M Y * fluxQuadratic N Y ≤ 0 := by
      by_contra! h'
      have hp := mul_pos (lt_of_not_ge h) h'
      rw [mul_mul_mul_comm] at hp
      have hNN : 0 ≤ fluxQuadratic N X * fluxQuadratic N Y :=
        le_of_not_gt (fun hlt => hN ⟨X, Y, hlt⟩)
      exact (mul_nonpos_of_nonpos_of_nonneg hNeg.le hNN).not_gt hp
    refine ⟨Y, Or.inr rfl, hY, ?_⟩
    rw [show fluxQuadratic (evenFluxMatrix c X Y - N) Y = _ from hSub Y]
    refine le_trans ?_ (abs_le_abs_sub_of_nonpos_product h')
    unfold M
    rw [hQY, abs_mul, abs_neg, abs_of_nonneg (by positivity : 0 ≤ ‖Y‖ ^ 4)]
    exact le_of_eq (by ring)

theorem re_ik_fluxDirection (k : ℝ) (X Y : Space3) (j : Fin 3) :
    (Complex.I * k * fluxDirection X Y j).re = -k * Y j := by
  simp [fluxDirection, Complex.mul_re, Complex.mul_im]

/-- This is the first positive coefficient of the explicit two-mode dual. -/
theorem sum_sq_re_ik_fluxDirection (k : ℝ) (X Y : Space3) :
    (∑ j, (Complex.I * k * fluxDirection X Y j).re ^ 2) = k ^ 2 * ‖Y‖ ^ 2 := by
  simp only [re_ik_fluxDirection, mul_pow, neg_sq, EuclideanSpace.real_norm_sq_eq,
    Finset.mul_sum]

theorem evenFluxMatrix_oppositeSigns_iff_spectral {c : ℂ} {X Y : Space3} {k : ℝ}
    (hk : k ≠ 0) (hb : c.im ≠ 0) (hUnit : ‖X‖ ^ 2 - ‖Y‖ ^ 2 = 1)
    (hOrth : ⟪X, Y⟫_ℝ = 0) :
    HasOppositeFluxSigns (evenFluxMatrix c X Y) ↔
      ∃ j, (Complex.I * k * fluxDirection X Y j).re ≠ 0 := by
  rw [evenFluxMatrix_oppositeSigns_iff hb hUnit hOrth]
  constructor
  · intro hY
    by_contra! h
    apply hY
    ext j
    have hj := h j
    rw [re_ik_fluxDirection] at hj
    exact (mul_eq_zero.mp hj).resolve_left (neg_ne_zero.mpr hk)
  · rintro ⟨j, hj⟩ rfl
    rw [re_ik_fluxDirection] at hj
    simp at hj

/-- With the stated spectral identification, opposite flux signs are
equivalent to strict dual feasibility. The physical moment formula is
not inferred from the linear-algebra hypotheses. -/
theorem strictHermitianDual_iff_oppositeFluxSigns_of_core_line
    {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]
    {D : Fin 3 → Module.End ℂ H} {u v : H} {c : ℂ} {X Y : Space3} {k : ℝ}
    (hu : ⟪u, u⟫_ℂ = 1) (hv : ⟪v, v⟫_ℂ = 1) (huv : ⟪u, v⟫_ℂ = 0)
    (hCore : differentialCore D (Submodule.span ℂ ({u, v} : Set H)) = ℂ ∙ u)
    (hSpec : ∀ j, ⟪u, D j u⟫_ℂ = Complex.I * k * fluxDirection X Y j)
    (hk : k ≠ 0) (hb : c.im ≠ 0) (hUnit : ‖X‖ ^ 2 - ‖Y‖ ^ 2 = 1)
    (hOrth : ⟪X, Y⟫_ℝ = 0) :
    HasStrictHermitianDual D (Submodule.span ℂ ({u, v} : Set H)) ↔
      HasOppositeFluxSigns (evenFluxMatrix c X Y) := by
  rw [strictHermitianDual_span_pair_iff_of_core_line hu hv huv hCore,
    evenFluxMatrix_oppositeSigns_iff_spectral hk hb hUnit hOrth]
  simp only [hSpec]

end InverseScattering
