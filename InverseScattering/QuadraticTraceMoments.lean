module

public import Mathlib.Analysis.Normed.Operator.Basic
public import Mathlib.Analysis.Real.Sqrt
public import Mathlib.Data.Matrix.Block
public import Mathlib.LinearAlgebra.Matrix.Notation
public import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
public import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Ring

/-! # Quadratic moments of two real normal traces in each mirror parity -/

public section

open Matrix MeasureTheory
open scoped BigOperators Matrix

set_option autoImplicit false

namespace InverseScattering

/-- The coordinates of the symmetric square in a Frobenius-orthonormal basis. -/
noncomputable def quadraticTraceRow (x y : ℝ) : Fin 3 → ℝ := ![x ^ 2, √2 * x * y, y ^ 2]

/-- The squared difference of two normalized symmetric rows is bounded by
the product of the squared sum and difference of the input vectors.
The subtracted square gives the exact slack in this estimate. -/
theorem quadraticTraceRow_difference_identity (x y u v : ℝ) :
    (x ^ 2 - u ^ 2) ^ 2 + (√2 * x * y - √2 * u * v) ^ 2 + (y ^ 2 - v ^ 2) ^ 2 =
      ((x - u) ^ 2 + (y - v) ^ 2) * ((x + u) ^ 2 + (y + v) ^ 2) -
        2 * (x * v - y * u) ^ 2 := by
  have hs : (√2 : ℝ) ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  ring_nf
  rw [hs]
  ring

theorem quadraticTraceRow_difference_le (x y u v : ℝ) :
    (x ^ 2 - u ^ 2) ^ 2 + (√2 * x * y - √2 * u * v) ^ 2 + (y ^ 2 - v ^ 2) ^ 2 ≤
      ((x - u) ^ 2 + (y - v) ^ 2) * ((x + u) ^ 2 + (y + v) ^ 2) := by
  rw [quadraticTraceRow_difference_identity]
  exact sub_le_self _ (by positivity)

/-- The right action on a quadratic row when the two trace functions are recombined.
The four coefficients may define a singular transformation. -/
noncomputable def quadraticTraceChange (a b c d : ℝ) : Matrix (Fin 3) (Fin 3) ℝ :=
  !![a ^ 2, √2 * a * c, c ^ 2;
     √2 * a * b, a * d + b * c, √2 * c * d;
     b ^ 2, √2 * b * d, d ^ 2]

theorem quadraticTraceRow_change (x y a b c d : ℝ) :
    quadraticTraceRow (a * x + b * y) (c * x + d * y) =
      quadraticTraceRow x y ᵥ* quadraticTraceChange a b c d := by
  have hs : Real.sqrt 2 * Real.sqrt 2 = 2 := Real.mul_self_sqrt (by norm_num)
  ext i
  fin_cases i <;> simp [quadraticTraceRow, quadraticTraceChange, vecMul, dotProduct,
    Fin.sum_univ_succ] <;> ring_nf at hs ⊢ <;> simp_all <;> ring

/-- Joining the two separate parity changes never mixes quadratic moments across parities. -/
theorem quadraticTraceRow_parity_change {I J : Type*} [Fintype I] [Fintype J]
    (u : I → ℝ) (v : J → ℝ) (A : Matrix I I ℝ) (B : Matrix J J ℝ) :
    Sum.elim (u ᵥ* A) (v ᵥ* B) =
      (Sum.elim u v) ᵥ* Matrix.fromBlocks A 0 0 B := by
  ext k
  cases k <;> simp [vecMul, dotProduct, Fintype.sum_sum_type]

/-- The same change of coordinates acts on integrated wall measurements. -/
theorem quadraticTrace_moment_factor {X I J : Type*} [MeasurableSpace X] [Fintype I]
    (μ : Measure X) (w : J → X → ℝ) (q : X → I → ℝ) (C : Matrix I I ℝ)
    (hi : ∀ j i, Integrable (fun x => w j x * q x i) μ) :
    Matrix.of (fun j i => ∫ x, w j x * (q x ᵥ* C) i ∂μ) =
      Matrix.of (fun j i => ∫ x, w j x * q x i ∂μ) * C := by
  classical
  ext j i
  simp only [of_apply, Matrix.mul_apply, vecMul, dotProduct, Finset.mul_sum, ← mul_assoc]
  rw [integral_finsetSum]
  · exact Finset.sum_congr rfl fun l _ => integral_mul_const _ _
  · exact fun l _ => (hi j l).mul_const _

/-- Even rank-deficient changes of basis preserve a singular matrix of measured moments. -/
theorem quadraticTrace_det_zero_of_factor {I : Type*} [Fintype I] [DecidableEq I]
    (M C : Matrix I I ℝ) (h : M.det = 0) : (M * C).det = 0 := by
  rw [Matrix.det_mul, h, zero_mul]

/-- A vector in the kernel of the fitted moment map witnesses a norm gap from
any map having a uniform lower bound. -/
theorem quadraticTrace_le_opNorm_difference {E F : Type*}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F] [NormedSpace ℝ F]
    (A B : E →L[ℝ] F) {s : ℝ} (hA : ∀ x, s * ‖x‖ ≤ ‖A x‖)
    (hB : ∃ x ≠ 0, B x = 0) : s ≤ ‖A - B‖ := by
  obtain ⟨x, hx, hBx⟩ := hB
  apply le_of_mul_le_mul_right (a := ‖x‖) _ (norm_pos_iff.mpr hx)
  calc
    s * ‖x‖ ≤ ‖A x‖ := hA x
    _ = ‖(A - B) x‖ := by simp [hBx]
    _ ≤ ‖A - B‖ * ‖x‖ := (A - B).le_opNorm _

/-- Real operator form of the near-singular trace distance test. The maps
in this statement act on the left singular vector (the matrix transposes).
The wall integral estimate and the coefficient norm bound are explicit inputs. -/
theorem quadraticTrace_distance_of_left_witness {E F : Type*}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F] [NormedSpace ℝ F]
    (A B : E →L[ℝ] F) (C : F →L[ℝ] F) {s b W G δ : ℝ}
    (hW : 0 < W) (hG : 0 < G) (hδ : 0 ≤ δ)
    (hA : ∀ x, s * ‖x‖ ≤ ‖A x‖) (hB : ∃ x, ‖x‖ = 1 ∧ ‖B x‖ ≤ b)
    (hC : ‖C‖ ≤ G ^ 2) (hError : ‖A - C.comp B‖ ≤ 2 * W * G * δ) :
    max 0 (s - G ^ 2 * b) / (2 * W * G) ≤ δ := by
  obtain ⟨x, hx, hBx⟩ := hB
  have herr : ‖(A - C.comp B) x‖ ≤ 2 * W * G * δ := by
    simpa [hx] using ((A - C.comp B).le_opNorm x).trans
      (mul_le_mul_of_nonneg_right hError (norm_nonneg x))
  have hcx : ‖C (B x)‖ ≤ G ^ 2 * b :=
    (C.le_opNorm _).trans (mul_le_mul hC hBx (norm_nonneg _) (sq_nonneg _))
  have hsum : s ≤ 2 * W * G * δ + G ^ 2 * b := calc
    s ≤ ‖A x‖ := by simpa [hx] using hA x
    _ = ‖(A - C.comp B) x + C (B x)‖ := by simp
    _ ≤ _ := (norm_add_le _ _).trans (add_le_add herr hcx)
  apply (div_le_iff₀ (by positivity : 0 < 2 * W * G)).mpr
  exact max_le (by positivity) (by linarith)

end InverseScattering
