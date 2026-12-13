module

public import Mathlib.Analysis.Complex.Order
public import Mathlib.LinearAlgebra.Matrix.PosDef
import Mathlib.Analysis.Complex.Basic
import Mathlib.Tactic.Linarith

/-! # The positive part of the Pauli lift and the two supporting faces

For the visible covariance, D stacks the three Hermitian shifts vertically,
C and B concatenate the projected derivative and the remainder horizontally.
The PDE projection supplies C D = A, and the SDP supplies the contraction.

The last two lemmas isolate the maximum and reflection steps for the Newton
polytope. They make no assumption of real frequencies. The passage from a
critical surface to a squared Laurent factor is a separate analytic argument.
-/

public section
set_option autoImplicit false
open Matrix
open scoped Matrix ComplexOrder

namespace InverseScattering

variable {m n r : Type*} [Fintype m] [Fintype r] [DecidableEq m]

/-- A projected derivative identity determines the scalar spin coefficient. -/
theorem kernel_scalar_part (A : Matrix n m ℂ) (C B : Matrix n r ℂ) (D : Matrix r m ℂ)
    (proj : C * D = A) (res : B = C - A * Dᴴ) :
    B * Cᴴ = B * Bᴴ + A * (1 - Dᴴ * D) * Aᴴ := by
  have eq : C = B + A * Dᴴ := by rw [res, sub_add_cancel]
  have eq' : B * D = A * (1 - Dᴴ * D) := by
    rw [res, Matrix.sub_mul, proj, Matrix.mul_sub, Matrix.mul_one, Matrix.mul_assoc]
  calc
    _ = B * (B + A * Dᴴ)ᴴ := congrArg (fun F => B * Fᴴ) eq
    _ = _ := by
      rw [Matrix.conjTranspose_add, Matrix.conjTranspose_mul,
        Matrix.conjTranspose_conjTranspose, Matrix.mul_add, ← Matrix.mul_assoc B D, eq']

/-- The remainder in the two-point kernel is positive even for a singular
observable covariance. No inverse of the contraction defect is required. -/
theorem kernel_scalar_pos [Fintype n] (A : Matrix n m ℂ) (C B : Matrix n r ℂ) (D : Matrix r m ℂ)
    (proj : C * D = A) (res : B = C - A * Dᴴ)
    (contract : (1 - Dᴴ * D).PosSemidef) : (B * Cᴴ).PosSemidef := by
  rw [kernel_scalar_part A C B D proj res]
  exact (Matrix.posSemidef_self_mul_conjTranspose B).add
    (contract.mul_mul_conjTranspose_same A)

/-- Real and imaginary squared lengths have a common maximizer on the
dispersion quadric. The zero frequency from the constant is allowed. -/
theorem kernel_common_peak {ι : Type*} (re2 im2 : ι → ℝ) (k : ℝ) (p : ι)
    (shell : ∀ x, re2 x = im2 x + k ^ 2 ∨ re2 x = 0)
    (hp : re2 p = im2 p + k ^ 2) (nonreal : 0 < im2 p)
    (peak : ∀ x, im2 x ≤ im2 p) : ∀ x, re2 x ≤ re2 p := by
  intro x
  rcases shell x with hx | hx
  · linarith [peak x]
  · nlinarith [sq_nonneg k]

/-- On a reflected set, a reflection-fixed maximizer of an odd weight
cannot be unique unless the set is a singleton. The weights are centered
at the common maximizing point of the two exposed faces. -/
theorem kernel_reflected_face {ι : Type*} (S : Set ι) (flip : ι → ι)
    (a b : ι → ℝ) (p : ι) (hp : p ∈ S)
    (stable : ∀ x ∈ S, flip x ∈ S)
    (odd : ∀ x ∈ S, a (flip x) = -a x)
    (fixed : ∀ x ∈ S, b (flip x) = b x)
    (peak : ∀ x ∈ S, a x ≤ a p)
    (ua : ∀ x ∈ S, a x = a p → x = p)
    (ub : ∀ x ∈ S, b x = b p → x = p) : S = {p} := by
  have hfp : flip p = p := ub _ (stable p hp) (fixed p hp)
  have hz := odd p hp
  rw [hfp] at hz
  ext x
  constructor
  · intro hx
    exact Set.mem_singleton_iff.mpr (ua x hx
      (by linarith [odd x hx, peak x hx, peak _ (stable x hx)]))
  · intro hx
    rw [Set.mem_singleton_iff] at hx
    exact hx.symm ▸ hp

end InverseScattering
