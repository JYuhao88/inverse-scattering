module

public import Mathlib.Analysis.InnerProductSpace.Basic
public import Mathlib.Analysis.Normed.Operator.LinearIsometry
public import Mathlib.Analysis.Real.Sqrt
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # A chamber moment bound from a restricted adjoint identity

The observation map sends the chamber modes into a real inner product space.
Only the pairings of the reconstruction with the embedded modes are needed.
The analytic estimates giving the observation floor and the strict kernel
bound are hypotheses. No completeness or finite dimension of the ambient
space or the observation space is needed.
-/

public section
set_option autoImplicit false
open scoped InnerProductSpace

namespace InverseScattering.ChamberMoments

variable {E H L : Type*}
    [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    [NormedAddCommGroup H] [InnerProductSpace ℝ H]
    [NormedAddCommGroup L] [InnerProductSpace ℝ L]

/-- The reconstruction has the same squared lower bound on observed modes.
Its component orthogonal to the embedded space is unrestricted. -/
theorem imageLower (I : E →ₗᵢ[ℝ] H) (A : H →ₗ[ℝ] L) (R : L → H)
    {γ : ℝ} (hγ : 0 < γ)
    (hA : ∀ v : E, γ * ‖v‖ ^ 2 ≤ ‖A (I v)‖ ^ 2)
    (hR : ∀ x v, ⟪R x, I v⟫_ℝ = ⟪x, A (I v)⟫_ℝ) (v : E) :
    γ * ‖A (I v)‖ ^ 2 ≤ ‖R (A (I v))‖ ^ 2 := by
  let x := A (I v)
  change γ * ‖x‖ ^ 2 ≤ ‖R x‖ ^ 2
  by_cases hx : x = 0
  · rw [hx, norm_zero, zero_pow (by decide : 2 ≠ 0), mul_zero]
    exact sq_nonneg _
  have hpair : ⟪R x, I v⟫_ℝ = ‖x‖ ^ 2 := by
    rw [hR]
    exact real_inner_self_eq_norm_sq x
  have cs := real_inner_mul_inner_self_le (R x) (I v)
  rw [hpair, real_inner_self_eq_norm_sq, real_inner_self_eq_norm_sq, I.norm_map] at cs
  apply le_of_mul_le_mul_right _ (pow_pos (norm_pos_iff.mpr hx) 2)
  calc
    γ * ‖x‖ ^ 2 * ‖x‖ ^ 2 = γ * (‖x‖ ^ 2 * ‖x‖ ^ 2) := mul_assoc _ _ _
    _ ≤ γ * (‖R x‖ ^ 2 * ‖v‖ ^ 2) := mul_le_mul_of_nonneg_left cs hγ.le
    _ = ‖R x‖ ^ 2 * (γ * ‖v‖ ^ 2) := by ring
    _ ≤ ‖R x‖ ^ 2 * ‖x‖ ^ 2 := mul_le_mul_of_nonneg_left (hA v) (sq_nonneg _)

variable {F : Type*} [AddCommGroup F] [Module ℝ F] [Module.Finite ℝ F]

omit [InnerProductSpace ℝ H] in
/-- A strict deficit on the kernel forces the tested observations to be
injective. The input and output bounds may use different constants. -/
theorem rankOfImageLower (T : E →ₗ[ℝ] L) (B : L →ₗ[ℝ] F) (R : L → H)
    {γ β : ℝ} (hγ : 0 < γ)
    (hT : ∀ v : E, γ * ‖v‖ ^ 2 ≤ ‖T v‖ ^ 2)
    (hR : ∀ v : E, β * ‖T v‖ ^ 2 ≤ ‖R (T v)‖ ^ 2)
    (hker : ∀ x ∈ LinearMap.ker B, x ≠ 0 → ‖R x‖ ^ 2 < β * ‖x‖ ^ 2) :
    Module.finrank ℝ E ≤ Module.finrank ℝ F := by
  apply (B.comp T).finrank_le_finrank_of_injective
  apply (injective_iff_map_eq_zero _).mpr
  intro v hv
  by_contra h
  have hpos := (mul_pos hγ (pow_pos (norm_pos_iff.mpr h) 2)).trans_le (hT v)
  have hne : T v ≠ 0 := by
    intro hz
    rw [hz, norm_zero, zero_pow (by decide : 2 ≠ 0)] at hpos
    exact (lt_irrefl _) hpos
  exact (hker (T v) (LinearMap.mem_ker.mpr hv) hne).not_ge (hR v)

/-- The number of independent real chamber modes cannot exceed the
dimension of the data space. -/
theorem rankBound (I : E →ₗᵢ[ℝ] H) (A : H →ₗ[ℝ] L) (R : L → H)
    (B : L →ₗ[ℝ] F) {γ : ℝ} (hγ : 0 < γ)
    (hA : ∀ v : E, γ * ‖v‖ ^ 2 ≤ ‖A (I v)‖ ^ 2)
    (hR : ∀ x v, ⟪R x, I v⟫_ℝ = ⟪x, A (I v)⟫_ℝ)
    (hker : ∀ x ∈ LinearMap.ker B, x ≠ 0 → ‖R x‖ ^ 2 < γ * ‖x‖ ^ 2) :
    Module.finrank ℝ E ≤ Module.finrank ℝ F :=
  rankOfImageLower (A.comp I.toLinearMap) B R hγ hA (imageLower I A R hγ hA hR) hker

/-- It suffices to check the kernel deficit for an approximate reconstruction
at the reduced threshold. Its norm error is needed only on observed modes. -/
theorem rankPerturbed (I : E →ₗᵢ[ℝ] H) (A : H →ₗ[ℝ] L) (R S : L → H)
    (B : L →ₗ[ℝ] F) {γ ε : ℝ} (hγ : 0 < γ) (hε : ε < Real.sqrt γ)
    (hA : ∀ v : E, γ * ‖v‖ ^ 2 ≤ ‖A (I v)‖ ^ 2)
    (hR : ∀ x v, ⟪R x, I v⟫_ℝ = ⟪x, A (I v)⟫_ℝ)
    (herr : ∀ v : E, ‖R (A (I v)) - S (A (I v))‖ ≤ ε * ‖A (I v)‖)
    (hker : ∀ x ∈ LinearMap.ker B, x ≠ 0 →
      ‖S x‖ ^ 2 < (Real.sqrt γ - ε) ^ 2 * ‖x‖ ^ 2) :
    Module.finrank ℝ E ≤ Module.finrank ℝ F := by
  refine rankOfImageLower (A.comp I.toLinearMap) B S hγ hA ?_ hker
  intro v
  let x := A (I v)
  have hlow : Real.sqrt γ * ‖x‖ ≤ ‖R x‖ := by
    apply (sq_le_sq₀ (mul_nonneg (Real.sqrt_nonneg _) (norm_nonneg _)) (norm_nonneg _)).mp
    rw [mul_pow, Real.sq_sqrt hγ.le]
    exact imageLower I A R hγ hA hR v
  have htri : ‖R x‖ ≤ ‖R x - S x‖ + ‖S x‖ := by
    simpa only [sub_add_cancel] using norm_add_le (R x - S x) (S x)
  have he : ‖R x - S x‖ ≤ ε * ‖x‖ := herr v
  change (Real.sqrt γ - ε) ^ 2 * ‖x‖ ^ 2 ≤ ‖S x‖ ^ 2
  rw [← mul_pow]
  apply (sq_le_sq₀ (mul_nonneg (sub_nonneg.mpr hε.le) (norm_nonneg _)) (norm_nonneg _)).mpr
  linarith only [hlow, htri, he]

end InverseScattering.ChamberMoments
