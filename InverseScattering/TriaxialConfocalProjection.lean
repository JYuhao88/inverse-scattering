module

public import Mathlib.LinearAlgebra.Matrix.Trace
public import Mathlib.Basic.Complex.Basic
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic.Abel
import Mathlib.Tactic.NormNum

/-! # Tangent projection algebra for the confocal angular operators -/

public section

open Matrix

namespace InverseScattering

variable {n R : Type*} [Fintype n] [CommRing R]

/-- Projection onto the orthogonal complement of a vector of bilinear norm one. -/
def confocalTangentProjection (ω v : n → R) : n → R :=
  v - (ω ⬝ᵥ v) • ω

theorem confocalTangentProjection_smul (ω v : n → R) (c : R) :
    confocalTangentProjection ω (c • v) = c • confocalTangentProjection ω v := by
  unfold confocalTangentProjection
  rw [dotProduct_smul, smul_sub, smul_smul, smul_eq_mul]

/-- For a unit vector, the projected vector is tangent to the unit quadric. -/
theorem dotProduct_confocalTangentProjection (ω v : n → R) (hω : ω ⬝ᵥ ω = 1) :
    ω ⬝ᵥ confocalTangentProjection ω v = 0 := by
  rw [confocalTangentProjection, dotProduct_sub, dotProduct_smul, hω,
    smul_eq_mul, mul_one, sub_self]

theorem confocalTangentProjection_sub (ω v w : n → R) :
    confocalTangentProjection ω (v - w) =
      confocalTangentProjection ω v - confocalTangentProjection ω w := by
  unfold confocalTangentProjection
  rw [dotProduct_sub, sub_smul]
  abel

/-- Ambient representative of the two-dimensional tangent adjugate
\((\operatorname{tr} A_T)I-A_T\) on projected tangent inputs. -/
def confocalTangentAdjugate (A : Matrix n n R) (ω v : n → R) : n → R :=
  (A.trace - ω ⬝ᵥ (A *ᵥ ω)) • v - confocalTangentProjection ω (A *ᵥ v)

/-- The component of the confocal commutator computation on the projected
vector \(P_\omega A\omega\). In dimension three this is the true tangent
adjugate. The polynomial identity also holds for the displayed operator in
any finite dimension. -/
theorem confocalTangentAdjugate_project_mulVec (A : Matrix n n R) (ω : n → R) :
    confocalTangentAdjugate A ω (confocalTangentProjection ω (A *ᵥ ω)) =
      A.trace • confocalTangentProjection ω (A *ᵥ ω) -
        confocalTangentProjection ω ((A * A) *ᵥ ω) := by
  have hmatrix :
      A *ᵥ confocalTangentProjection ω (A *ᵥ ω) =
        (A * A) *ᵥ ω - (ω ⬝ᵥ (A *ᵥ ω)) • (A *ᵥ ω) := by
    unfold confocalTangentProjection
    rw [mulVec_sub, mulVec_smul, mulVec_mulVec]
  rw [confocalTangentAdjugate, hmatrix, confocalTangentProjection_sub,
    confocalTangentProjection_smul, sub_smul]
  abel

/-- The affine benchmark has a genuine pole in its first confocal height
variation. These bilinear coordinates lie on the complex unit quadric, the
normal-speed denominator vanishes, and its numerator is nonzero. -/
theorem affineTriaxialHeight_pole :
    ∃ ω : Fin 3 → ℂ, ω ⬝ᵥ ω = 1 ∧
      ω 0 ^ 2 / 9 + ω 1 ^ 2 / 4 + ω 2 ^ 2 = 0 ∧
      ω 0 ^ 2 * ω 1 ^ 2 ≠ 0 := by
  let s : ℂ := (Real.sqrt 5 : ℝ)
  have hs : s ^ 2 = 5 := by
    dsimp only [s]
    exact_mod_cast Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 5)
  have h₀ : (3 / s) ^ 2 = (9 / 5 : ℂ) := by
    rw [div_pow, hs]
    norm_num
  have h₁ : (2 * Complex.I / s) ^ 2 = (-4 / 5 : ℂ) := by
    rw [div_pow, mul_pow, Complex.I_sq, hs]
    norm_num
  refine ⟨![3 / s, 2 * Complex.I / s, 0], ?_, ?_, ?_⟩
  · simp only [dotProduct, Fin.sum_univ_three, Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.cons_val_two]
    simp only [← pow_two, h₀, h₁]
    norm_num
  · simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      h₀, h₁]
    norm_num
  · simp only [Matrix.cons_val_zero, Matrix.cons_val_one, h₀, h₁]
    norm_num

end InverseScattering
