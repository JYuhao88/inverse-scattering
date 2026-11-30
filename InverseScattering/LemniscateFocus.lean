module

public import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-! # Geometry of an explicit nested pair for the lemniscate focus test -/

public noncomputable section

set_option autoImplicit false

namespace InverseScattering

/-- The squared cylindrical radius of the closed inner meridian at height `z`. -/
@[expose] def lemniscateInnerRadiusSq (z : ℝ) : ℝ := (1 - z ^ 2) * (81 / 100 + 4 * z ^ 2)

/-- The closed inner meridian in the variable `ζ = z + i t`. -/
@[expose] def lemniscateInnerProjection : Set ℂ :=
  {ζ | ζ.im ^ 2 ≤ lemniscateInnerRadiusSq ζ.re}

/-- The defining squared-radius equation for the inner meridian wall. -/
@[expose] def lemniscateInnerWall : Set ℂ :=
  {ζ | ζ.im ^ 2 = lemniscateInnerRadiusSq ζ.re}

/-- The outer meridian wall at level three, and its open sublevel. -/
@[expose] def lemniscateOuterWall : Set ℂ := {ζ | ‖ζ ^ 2 + 1‖ = 3}

@[expose] def lemniscateOuterProjection : Set ℂ := {ζ | ‖ζ ^ 2 + 1‖ < 3}

theorem norm_sq_lemniscate_polynomial (ζ : ℂ) :
    ‖ζ ^ 2 + 1‖ ^ 2 =
      (ζ.re ^ 2 + 1) ^ 2 + 2 * (ζ.re ^ 2 - 1) * ζ.im ^ 2 + ζ.im ^ 4 := by
  rw [Complex.sq_norm, Complex.normSq_apply]
  simp only [pow_two, Complex.add_re, Complex.add_im, Complex.mul_re, Complex.mul_im,
    Complex.one_re, Complex.one_im, add_zero]
  ring

theorem lemniscate_inner_radiusSq_lt (z : ℝ) :
    lemniscateInnerRadiusSq z < 145 / 100 := by
  unfold lemniscateInnerRadiusSq
  nlinarith only [sq_nonneg (2 * z ^ 2 - 319 / 400)]

theorem sq_re_le_one_of_mem_lemniscateInnerProjection {ζ : ℂ}
    (h : ζ ∈ lemniscateInnerProjection) : ζ.re ^ 2 ≤ 1 := by
  change ζ.im ^ 2 ≤ (1 - ζ.re ^ 2) * (81 / 100 + 4 * ζ.re ^ 2) at h
  have hn : 0 ≤ (1 - ζ.re ^ 2) * (81 / 100 + 4 * ζ.re ^ 2) := (sq_nonneg _).trans h
  have hp : 0 < 81 / 100 + 4 * ζ.re ^ 2 := by positivity
  linarith only [nonneg_of_mul_nonneg_left hn hp]

/-- The upper bound has a positive margin relative to the outer level. -/
theorem norm_sq_lemniscate_polynomial_le_of_mem_inner {ζ : ℂ}
    (h : ζ ∈ lemniscateInnerProjection) : ‖ζ ^ 2 + 1‖ ^ 2 ≤ 4 + (145 / 100 : ℝ) ^ 2 := by
  have hz := sq_re_le_one_of_mem_lemniscateInnerProjection h
  have hy : ζ.im ^ 2 ≤ 145 / 100 := h.trans (lemniscate_inner_radiusSq_lt ζ.re).le
  have hb : (ζ.re ^ 2 + 1) ^ 2 ≤ (2 : ℝ) ^ 2 :=
    (sq_le_sq₀ (by positivity) (by norm_num)).2 (by linarith only [hz])
  have hq : (ζ.im ^ 2) ^ 2 ≤ (145 / 100 : ℝ) ^ 2 :=
    (sq_le_sq₀ (sq_nonneg _) (by norm_num)).2 hy
  have hm : 2 * (ζ.re ^ 2 - 1) * ζ.im ^ 2 ≤ 0 :=
    mul_nonpos_of_nonpos_of_nonneg (by linarith only [hz]) (sq_nonneg _)
  rw [norm_sq_lemniscate_polynomial]
  nlinarith only [hb, hq, hm]

theorem lemniscate_inner_strict_enclosure : lemniscateInnerProjection ⊆ lemniscateOuterProjection := by
  intro ζ h
  change ‖ζ ^ 2 + 1‖ < 3
  by_contra! hn
  have hs := (sq_le_sq₀ (by norm_num : 0 ≤ (3 : ℝ)) (norm_nonneg _)).2 hn
  norm_num at hs
  nlinarith only [norm_sq_lemniscate_polynomial_le_of_mem_inner h, hs]

theorem lemniscate_inner_equator : lemniscateInnerRadiusSq 0 = (9 / 10 : ℝ) ^ 2 := by
  norm_num [lemniscateInnerRadiusSq]

theorem lemniscate_missed_foci :
    Complex.I ∈ lemniscateOuterProjection ∧ -Complex.I ∈ lemniscateOuterProjection ∧
      Complex.I ∉ lemniscateInnerProjection ∧ -Complex.I ∉ lemniscateInnerProjection := by
  norm_num [lemniscateOuterProjection, lemniscateInnerProjection, lemniscateInnerRadiusSq,
    Complex.I_sq, even_two.neg_pow]

/-- The inner waist misses the foci although a section away from its equator
extends past transverse radius one. -/
theorem lemniscate_inner_section_beyond_focus_radius :
    1 < lemniscateInnerRadiusSq (1 / 2) := by
  norm_num [lemniscateInnerRadiusSq]

/-- A circle cannot contain the endpoints of two perpendicular diameters
about the origin whose lengths differ. -/
private theorem impossible_circle_of_two_unequal_symmetric_pairs {A B : ℝ}
    (hne : A ^ 2 ≠ B ^ 2) (c : ℂ) (R : ℝ)
    (hxPlus : ‖(A : ℂ) - c‖ = R) (hxMinus : ‖(-(A : ℂ)) - c‖ = R)
    (hyPlus : ‖Complex.I * (B : ℂ) - c‖ = R)
    (hyMinus : ‖-(Complex.I * (B : ℂ)) - c‖ = R) : False := by
  have hxPlusSq := congrArg (fun r : ℝ => r ^ 2) hxPlus
  have hxMinusSq := congrArg (fun r : ℝ => r ^ 2) hxMinus
  have hyPlusSq := congrArg (fun r : ℝ => r ^ 2) hyPlus
  have hyMinusSq := congrArg (fun r : ℝ => r ^ 2) hyMinus
  simp only [Complex.sq_norm, Complex.normSq_apply, Complex.sub_re, Complex.sub_im,
    Complex.neg_re, Complex.neg_im, Complex.ofReal_re, Complex.ofReal_im, Complex.mul_re,
    Complex.mul_im, Complex.I_re, Complex.I_im, zero_mul, one_mul, mul_zero, sub_zero,
    zero_sub, zero_add, neg_zero] at hxPlusSq hxMinusSq hyPlusSq hyMinusSq
  exact hne (by nlinarith only [hxPlusSq, hxMinusSq, hyPlusSq, hyMinusSq])

theorem lemniscate_inner_wall_noncircular :
    ¬ ∃ c : ℂ, ∃ R : ℝ, ∀ ζ ∈ lemniscateInnerWall, ‖ζ - c‖ = R := by
  rintro ⟨c, R, h⟩
  apply impossible_circle_of_two_unequal_symmetric_pairs (A := 1) (B := 9 / 10)
    (by norm_num) c R <;> apply h <;>
    norm_num [lemniscateInnerWall, lemniscateInnerRadiusSq, Complex.mul_re, Complex.mul_im]

theorem lemniscate_outer_wall_noncircular :
    ¬ ∃ c : ℂ, ∃ R : ℝ, ∀ ζ ∈ lemniscateOuterWall, ‖ζ - c‖ = R := by
  rintro ⟨c, R, h⟩
  have htwo : (Real.sqrt 2) ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  apply impossible_circle_of_two_unequal_symmetric_pairs (A := Real.sqrt 2) (B := 2)
    (by rw [htwo]; norm_num) c R <;> apply h <;>
    simp only [lemniscateOuterWall, Set.mem_ofPred_eq, even_two.neg_pow,
      mul_pow, Complex.I_sq, ← Complex.ofReal_pow, htwo] <;> norm_num

end InverseScattering
