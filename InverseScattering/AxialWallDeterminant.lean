module

public import Mathlib.Algebra.Polynomial.Eval.Coeff
public import Mathlib.Basic.Real.Basic
public import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-! # Fourth normal coefficient of a meridional wall determinant

The wall Taylor jets are supplied as coefficients. The analytic expansion
from the meridional Helmholtz equation and nonvanishing of the normal-trace
Wronskian are separate steps.
-/

public noncomputable section

open Polynomial
open scoped Polynomial

set_option autoImplicit false

namespace InverseScattering

/-- The determinant of the three indicated vectors as columns. -/
@[expose] def axialWallDet {R : Type*} [CommRing R] (a b c : Fin 3 → R) : R :=
  Matrix.det !![a 0, b 0, c 0; a 1, b 1, c 1; a 2, b 2, c 2]

private theorem axialWallDet_normal_factor {R : Type*} [CommRing R] (t a : R)
    (g ds b r dsRest dtRest : Fin 3 → R) :
    axialWallDet
      (fun i => t * g i + a * t ^ 2 * g i + t ^ 3 * b i + t ^ 4 * r i)
      (fun i => t * ds i + t ^ 2 * dsRest i)
      (fun i => g i + 2 * a * t * g i + 3 * t ^ 2 * b i + t ^ 3 * dtRest i) =
    t ^ 4 * axialWallDet
      (fun i => 2 * a ^ 2 * g i - 2 * b i +
        t * (r i - dtRest i + 3 * a * b i) + a * t ^ 2 * dtRest i)
      (fun i => ds i + t * dsRest i)
      (fun i => g i + 2 * a * t * g i + 3 * t ^ 2 * b i + t ^ 3 * dtRest i) := by
  simp [axialWallDet, Matrix.det_fin_three]
  ring

/-- The determinant of normal wall jets for the columns (F,F_s,F_t).
The quadratic coefficient of (F) is a scalar multiple of its linear
coefficient. The listed polynomial remainders are arbitrary. -/
@[expose] def axialWallJetPolynomial (a : ℝ) (g ds b : Fin 3 → ℝ)
    (r dsRest dtRest : Fin 3 → ℝ[X]) : ℝ[X] :=
  axialWallDet
    (fun i => X * C (g i) + C a * X ^ 2 * C (g i) + X ^ 3 * C (b i) + X ^ 4 * r i)
    (fun i => X * C (ds i) + X ^ 2 * dsRest i)
    (fun i => C (g i) + 2 * C a * X * C (g i) + 3 * X ^ 2 * C (b i) + X ^ 3 * dtRest i)

/-- All coefficients below order four cancel, and the fourth is twice
the determinant of the linear trace, its tangential derivative, and the
cubic coefficient. -/
theorem axialWallJetPolynomial_low_coeffs (a : ℝ) (g ds b : Fin 3 → ℝ)
    (r dsRest dtRest : Fin 3 → ℝ[X]) :
    (∀ n < 4, (axialWallJetPolynomial a g ds b r dsRest dtRest).coeff n = 0) ∧
      (axialWallJetPolynomial a g ds b r dsRest dtRest).coeff 4 =
        2 * axialWallDet g ds b := by
  rw [axialWallJetPolynomial,
    axialWallDet_normal_factor (R := ℝ[X]) X (C a)
      (fun i => C (g i)) (fun i => C (ds i)) (fun i => C (b i)) r dsRest dtRest]
  constructor
  · intro n hn
    rw [coeff_X_pow_mul', ite_eq_right (Nat.not_le_of_lt hn)]
  · rw [coeff_X_pow_mul', ite_eq_left (le_refl 4), Nat.sub_self, coeff_zero_eq_eval_zero]
    simp [axialWallDet, Matrix.det_fin_three]
    ring

/-- With the Helmholtz cubic trace relation, the fourth coefficient is
minus one third of the normal-trace Wronskian, for columns in the
orientation (F,F_s,F_t). -/
theorem axialWallJetPolynomial_coeff_four (a a₀ a₁ : ℝ) (g ds dds : Fin 3 → ℝ)
    (r dsRest dtRest : Fin 3 → ℝ[X]) :
    (axialWallJetPolynomial a g ds
      (fun i => -dds i / 6 + a₀ * g i + a₁ * ds i) r dsRest dtRest).coeff 4 =
      -(axialWallDet g ds dds) / 3 := by
  rw [(axialWallJetPolynomial_low_coeffs a g ds _ r dsRest dtRest).2]
  simp [axialWallDet, Matrix.det_fin_three]
  ring

end InverseScattering
