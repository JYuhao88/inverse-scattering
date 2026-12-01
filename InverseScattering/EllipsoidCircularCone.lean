module

public import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Constant-angle coefficient obstruction on a circular cone -/

public section

set_option autoImplicit false

namespace InverseScattering

/-- The three coefficient identities for a nonconstant angular coordinate on
the circular cone force the determinant of the positive transverse block to
be nonpositive. Here `bSq` represents the squared norm of the coupling row. -/
theorem circularCone_det_nonpos_of_coefficients
    {g C t a c bSq L W : ℝ} (hg : 0 < g) (hC : 0 < C) (hCmax : C ≤ 1)
    (ht : t ≠ 0) (hL : L = 1 + a * t) (hW : W = 1 - g * t * c)
    (hQuadratic : (1 - g) ^ 2 = C * (1 + g))
    (hLinear : (g * L + W) * (1 - g) = C * (1 + g) * (W - g * L))
    (hConstant : (g * L + W) ^ 2 =
      C * (1 + g) * (g * L ^ 2 + W ^ 2 + (g * t) ^ 2 * bSq)) :
    a * c - bSq ≤ 0 := by
  have hg₁ : 1 - g ≠ 0 := by
    intro h
    have hzero : C * (1 + g) = 0 := by simpa [h] using hQuadratic.symm
    exact (mul_pos hC (by linarith : 0 < 1 + g)).ne' hzero
  have hg₃ : g ≤ 3 := by
    have hBound := (le_of_eq hQuadratic).trans
      (mul_le_mul_of_nonneg_right hCmax (by linarith : 0 ≤ 1 + g))
    by_contra! h
    nlinarith only [hBound, mul_pos hg (sub_pos.mpr h)]
  have hLinear' : g * L + W = (1 - g) * (W - g * L) := by
    apply mul_left_cancel₀ hg₁
    calc
      (1 - g) * (g * L + W) = C * (1 + g) * (W - g * L) := by
        rw [mul_comm (1 - g), hLinear]
      _ = (1 - g) * ((1 - g) * (W - g * L)) := by rw [← hQuadratic]; ring
  have hW' : W = (g - 2) * L := by
    apply mul_left_cancel₀ hg.ne'
    nlinarith only [hLinear']
  have hHead : (g * L + W) ^ 2 = (1 - g) ^ 2 * (4 * L ^ 2) := by
    rw [hW']
    ring
  have hTail : (g * t) ^ 2 * bSq = g * (3 - g) * L ^ 2 := by
    have h := hConstant
    rw [hHead, ← hQuadratic] at h
    have hCancel := mul_left_cancel₀ (pow_ne_zero 2 hg₁) h
    rw [hW'] at hCancel
    nlinarith only [hCancel]
  have hTail' : g * t ^ 2 * bSq = (3 - g) * L ^ 2 := by
    apply mul_left_cancel₀ hg.ne'
    calc
      g * (g * t ^ 2 * bSq) = (g * t) ^ 2 * bSq := by ring
      _ = g * (3 - g) * L ^ 2 := hTail
      _ = _ := by ring
  have hProduct : g * t ^ 2 * (a * c) = -(L - 1) * (W - 1) := by
    rw [hL, hW]
    ring
  have hDet : g * t ^ 2 * (a * c - bSq) = -L ^ 2 + (g - 1) * L - 1 := by
    rw [mul_sub, hProduct, hTail', hW']
    ring
  have hAbs : |g - 1| ≤ 2 := abs_le.mpr ⟨by linarith, by linarith⟩
  have hMixed : (g - 1) * L ≤ 2 * |L| := by
    calc
      _ ≤ |(g - 1) * L| := le_abs_self _
      _ = |g - 1| * |L| := abs_mul _ _
      _ ≤ _ := mul_le_mul_of_nonneg_right hAbs (abs_nonneg _)
  have hNonpos : -L ^ 2 + (g - 1) * L - 1 ≤ 0 := by
    nlinarith only [hMixed, sq_nonneg (|L| - 1), sq_abs L]
  have hFactor : 0 < g * t ^ 2 := mul_pos hg (sq_pos_of_ne_zero ht)
  by_contra! hPositive
  exact (not_lt_of_ge (hDet ▸ hNonpos)) (mul_pos hFactor hPositive)

/-- The matched circular-cone coefficient identities contradict positive
definiteness of the corresponding two-dimensional block. -/
theorem circularCone_positive_block_impossible
    {g C t a c bSq L W : ℝ} (hg : 0 < g) (hC : 0 < C) (hCmax : C ≤ 1)
    (ht : t ≠ 0) (hL : L = 1 + a * t) (hW : W = 1 - g * t * c)
    (hQuadratic : (1 - g) ^ 2 = C * (1 + g))
    (hLinear : (g * L + W) * (1 - g) = C * (1 + g) * (W - g * L))
    (hConstant : (g * L + W) ^ 2 =
      C * (1 + g) * (g * L ^ 2 + W ^ 2 + (g * t) ^ 2 * bSq))
    (hPositiveBlock : 0 < a * c - bSq) : False :=
  (not_lt_of_ge (circularCone_det_nonpos_of_coefficients hg hC hCmax ht hL hW
    hQuadratic hLinear hConstant)) hPositiveBlock

/-- Testing the normalized angular identity on any nondegenerate symmetric
interval is enough. At a nonzero coupling, its angular coordinate realizes
such an interval. -/
theorem circularCone_positive_block_impossible_of_angles
    {g C t a c bSq L W η : ℝ} (hg : 0 < g) (hC : 0 < C) (hCmax : C ≤ 1)
    (ht : t ≠ 0) (hL : L = 1 + a * t) (hW : W = 1 - g * t * c)
    (hη : 0 < η)
    (hAngle : ∀ u : ℝ, |u| ≤ η →
      (g * L + W + (1 - g) * u) ^ 2 =
        C * (1 + g) * (g * L ^ 2 + W ^ 2 + (g * t) ^ 2 * bSq +
          2 * (W - g * L) * u + u ^ 2))
    (hPositiveBlock : 0 < a * c - bSq) : False := by
  let p₀ := (g * L + W) ^ 2 - C * (1 + g) * (g * L ^ 2 + W ^ 2 + (g * t) ^ 2 * bSq)
  let p₁ := (g * L + W) * (1 - g) - C * (1 + g) * (W - g * L)
  let p₂ := (1 - g) ^ 2 - C * (1 + g)
  have hPoly (u : ℝ) (hu : |u| ≤ η) : p₀ + 2 * p₁ * u + p₂ * u ^ 2 = 0 := by
    calc
      _ = (g * L + W + (1 - g) * u) ^ 2 -
          C * (1 + g) * (g * L ^ 2 + W ^ 2 + (g * t) ^ 2 * bSq +
            2 * (W - g * L) * u + u ^ 2) := by dsimp [p₀, p₁, p₂]; ring
      _ = 0 := sub_eq_zero.mpr (hAngle u hu)
  have hZero : p₀ = 0 := by simpa using hPoly 0 (by simpa using hη.le)
  have hPos := hPoly η (abs_of_pos hη).le
  have hNeg := hPoly (-η) (by rw [abs_neg, abs_of_pos hη])
  have hFirst : p₁ = 0 := by
    have h : p₁ * η = 0 := by nlinarith only [hPos, hNeg]
    exact (mul_eq_zero.mp h).resolve_right hη.ne'
  have hSecond : p₂ = 0 := by
    have h : p₂ * η ^ 2 = 0 := by simpa [hZero, hFirst] using hPos
    exact (mul_eq_zero.mp h).resolve_right (pow_ne_zero 2 hη.ne')
  exact circularCone_positive_block_impossible hg hC hCmax ht hL hW
    (sub_eq_zero.mp hSecond) (sub_eq_zero.mp hFirst) (sub_eq_zero.mp hZero) hPositiveBlock

end InverseScattering
