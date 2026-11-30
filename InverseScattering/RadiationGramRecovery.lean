module

public import Mathlib.Analysis.InnerProductSpace.Basic
public import Mathlib.LinearAlgebra.Span.Defs
import Mathlib.Analysis.InnerProductSpace.GramMatrix
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-! # Explicit recovery from two real radiation columns -/

public noncomputable section

open scoped InnerProductSpace

set_option autoImplicit false

namespace InverseScattering

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

/-- The determinant of the Gram matrix of the two radiation patterns. -/
def radiationGramDet (g₁ g₂ : E) : ℝ :=
  ‖g₁‖ ^ 2 * ‖g₂‖ ^ 2 - ⟪g₁, g₂⟫_ℝ ^ 2

/-- The inverse Gram matrix applied to the observed overlaps. -/
def radiationGramCoefficients (g₁ g₂ y : E) : ℝ × ℝ :=
  ((‖g₂‖ ^ 2 * ⟪g₁, y⟫_ℝ - ⟪g₁, g₂⟫_ℝ * ⟪g₂, y⟫_ℝ) / radiationGramDet g₁ g₂,
    (‖g₁‖ ^ 2 * ⟪g₂, y⟫_ℝ - ⟪g₁, g₂⟫_ℝ * ⟪g₁, y⟫_ℝ) / radiationGramDet g₁ g₂)

/-- The vector reconstructed from the two overlap coefficients. -/
def radiationGramFit (g₁ g₂ y : E) : E :=
  (radiationGramCoefficients g₁ g₂ y).1 • g₁ + (radiationGramCoefficients g₁ g₂ y).2 • g₂

/-- The quadratic form of the Gram adjugate at the measured overlaps. -/
def radiationGramAdjugateQuadratic (g₁ g₂ y : E) : ℝ :=
  ‖g₂‖ ^ 2 * ⟪g₁, y⟫_ℝ ^ 2 -
      2 * ⟪g₁, g₂⟫_ℝ * ⟪g₁, y⟫_ℝ * ⟪g₂, y⟫_ℝ + ‖g₁‖ ^ 2 * ⟪g₂, y⟫_ℝ ^ 2

/-- The fitted vector has the same two overlaps as the data. -/
theorem radiationGramFit_overlaps (g₁ g₂ y : E) (hdet : 0 < radiationGramDet g₁ g₂) :
    ⟪g₁, radiationGramFit g₁ g₂ y⟫_ℝ = ⟪g₁, y⟫_ℝ ∧
      ⟪g₂, radiationGramFit g₁ g₂ y⟫_ℝ = ⟪g₂, y⟫_ℝ := by
  have hd : radiationGramDet g₁ g₂ ≠ 0 := hdet.ne'
  constructor <;>
    simp only [radiationGramFit, radiationGramCoefficients, inner_add_right,
      real_inner_smul_right, real_inner_self_eq_norm_sq, real_inner_comm g₁ g₂] <;>
    field_simp [hd] <;> unfold radiationGramDet <;> ring

/-- Exact data have the unique real coefficients given by the inverse Gram
matrix, whether or not the ambient inner product space is complete. -/
theorem radiationGramCoefficients_of_eq (g₁ g₂ y : E) (hdet : 0 < radiationGramDet g₁ g₂)
    {a b : ℝ} (h : a • g₁ + b • g₂ = y) :
    radiationGramCoefficients g₁ g₂ y = (a, b) := by
  have hd : radiationGramDet g₁ g₂ ≠ 0 := hdet.ne'
  rw [← h]
  apply Prod.ext <;>
    simp only [radiationGramCoefficients, inner_add_right,
      real_inner_smul_right, real_inner_self_eq_norm_sq, real_inner_comm g₁ g₂] <;>
    field_simp [hd] <;> unfold radiationGramDet <;> ring

/-- The measured determinant deficit is exactly the Gram determinant times
the squared norm of the orthogonal reconstruction error. -/
theorem radiationGram_residual_identity (g₁ g₂ y : E) (hdet : 0 < radiationGramDet g₁ g₂) :
    radiationGramDet g₁ g₂ * ‖y - radiationGramFit g₁ g₂ y‖ ^ 2 =
      radiationGramDet g₁ g₂ * ‖y‖ ^ 2 - radiationGramAdjugateQuadratic g₁ g₂ y := by
  let z := radiationGramFit g₁ g₂ y
  let c := radiationGramCoefficients g₁ g₂ y
  let v := c.1 * ⟪g₁, y⟫_ℝ + c.2 * ⟪g₂, y⟫_ℝ
  have hz : z = c.1 • g₁ + c.2 • g₂ := rfl
  obtain ⟨h₁, h₂⟩ := radiationGramFit_overlaps g₁ g₂ y hdet
  have hc : ⟪y, z⟫_ℝ = v := by
    rw [real_inner_comm z y, hz, inner_add_left, real_inner_smul_left, real_inner_smul_left]
  have hn : ‖z‖ ^ 2 = v := by
    rw [← real_inner_self_eq_norm_sq]
    calc
      ⟪z, z⟫_ℝ = ⟪c.1 • g₁ + c.2 • g₂, z⟫_ℝ := congrArg (fun x => ⟪x, z⟫_ℝ) hz
      _ = c.1 * ⟪g₁, z⟫_ℝ + c.2 * ⟪g₂, z⟫_ℝ := by
        rw [inner_add_left, real_inner_smul_left, real_inner_smul_left]
      _ = v := by rw [show ⟪g₁, z⟫_ℝ = _ from h₁, show ⟪g₂, z⟫_ℝ = _ from h₂]
  have hv : radiationGramDet g₁ g₂ * v = radiationGramAdjugateQuadratic g₁ g₂ y := by
    have hd : radiationGramDet g₁ g₂ ≠ 0 := hdet.ne'
    dsimp [v, c, radiationGramCoefficients, radiationGramAdjugateQuadratic]
    field_simp [hd]
    ring
  change radiationGramDet g₁ g₂ * ‖y - z‖ ^ 2 = _
  rw [norm_sub_sq_real, hc, hn, ← hv]
  ring

/-- With positive Gram determinant, two-column exact agreement is equivalent
to the scalar adjugate equality. -/
theorem radiationGram_mem_span_pair_iff (g₁ g₂ y : E)
    (hdet : 0 < radiationGramDet g₁ g₂) :
    y ∈ Submodule.span ℝ ({g₁, g₂} : Set E) ↔
      radiationGramDet g₁ g₂ * ‖y‖ ^ 2 = radiationGramAdjugateQuadratic g₁ g₂ y := by
  rw [Submodule.mem_span_pair]
  have hres := radiationGram_residual_identity g₁ g₂ y hdet
  constructor
  · rintro ⟨a, b, hab⟩
    have hfit : radiationGramFit g₁ g₂ y = y := by
      rw [radiationGramFit, radiationGramCoefficients_of_eq g₁ g₂ y hdet hab]
      exact hab
    rw [hfit, sub_self, norm_zero, zero_pow (by decide : (2 : ℕ) ≠ 0), mul_zero] at hres
    exact sub_eq_zero.mp hres.symm
  · intro h
    rw [h, sub_self] at hres
    have hnorm : ‖y - radiationGramFit g₁ g₂ y‖ = 0 :=
      sq_eq_zero_iff.mp ((mul_eq_zero.mp hres).resolve_left hdet.ne')
    have hfit := sub_eq_zero.mp (norm_eq_zero.mp hnorm)
    exact ⟨(radiationGramCoefficients g₁ g₂ y).1, (radiationGramCoefficients g₁ g₂ y).2,
      hfit.symm⟩

/-- Strict positivity of the scalar deficit is exactly failure of the
two-column fit. -/
theorem radiationGram_not_mem_span_pair_iff (g₁ g₂ y : E)
    (hdet : 0 < radiationGramDet g₁ g₂) :
    y ∉ Submodule.span ℝ ({g₁, g₂} : Set E) ↔
      radiationGramAdjugateQuadratic g₁ g₂ y < radiationGramDet g₁ g₂ * ‖y‖ ^ 2 := by
  have hle : radiationGramAdjugateQuadratic g₁ g₂ y ≤ radiationGramDet g₁ g₂ * ‖y‖ ^ 2 := by
    rw [← sub_nonneg, ← radiationGram_residual_identity g₁ g₂ y hdet]
    exact mul_nonneg hdet.le (sq_nonneg _)
  have hfit := radiationGram_mem_span_pair_iff g₁ g₂ y hdet
  exact ⟨fun hn => lt_of_le_of_ne hle fun he => hn (hfit.mpr he.symm),
    fun hlt hm => (ne_of_lt hlt) (hfit.mp hm).symm⟩

/-- The inverse Gram formulas apply precisely to independent real radiation
columns. -/
theorem radiationGramDet_pos_iff_linearIndependent (g₁ g₂ : E) :
    0 < radiationGramDet g₁ g₂ ↔ LinearIndependent ℝ ![g₁, g₂] := by
  have hdet : (Matrix.gram ℝ ![g₁, g₂]).det = radiationGramDet g₁ g₂ := by
    rw [Matrix.det_fin_two]
    simp [radiationGramDet, real_inner_comm g₁ g₂, pow_two]
  have hnonneg : 0 ≤ radiationGramDet g₁ g₂ := by
    unfold radiationGramDet
    exact sub_nonneg.mpr (by
      simpa only [pow_two, real_inner_self_eq_norm_sq] using real_inner_mul_inner_self_le g₁ g₂)
  rw [← Matrix.det_gram_ne_zero_iff_linearIndependent, hdet]
  exact ⟨fun h => h.ne', fun h => lt_of_le_of_ne hnonneg h.symm⟩

/-- The signed area of two complex observations, with the convention used
by the interval certificate. -/
def twoAngleOrientation (z w : ℂ) : ℝ := (z * star w).im

/-- Unknown angle-independent complex gain preserves the sign of a
nonzero orientation whenever the gain is nonzero. -/
theorem twoAngleOrientation_mul (c z w : ℂ) :
    twoAngleOrientation (c * z) (c * w) = Complex.normSq c * twoAngleOrientation z w := by
  simp [twoAngleOrientation, Complex.mul_re, Complex.mul_im,
    Complex.normSq_apply]
  ring

/-- Opposite certified signs exclude proportional far fields using just
the two indicated observations. -/
theorem not_proportional_of_twoAngleOrientation {X : Type*} {f g : X → ℂ}
    {x y : X} (hf : 0 < twoAngleOrientation (f x) (f y))
    (hg : twoAngleOrientation (g x) (g y) < 0) : ¬ ∃ c : ℂ, ∀ u, g u = c * f u := by
  rintro ⟨c, hc⟩
  rw [hc x, hc y, twoAngleOrientation_mul] at hg
  exact hg.not_ge (mul_nonneg (Complex.normSq_nonneg _) hf.le)

end InverseScattering
