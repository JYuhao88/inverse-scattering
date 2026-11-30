module

public import InverseScattering.Helmholtz
import Mathlib.Analysis.Calculus.FDeriv.Equiv

/-! # Orthogonal symmetry and linear combinations of Helmholtz fields -/

public section

open Set
open scoped Laplacian

set_option autoImplicit false

namespace InverseScattering

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  [FiniteDimensional ℝ E]

omit [FiniteDimensional ℝ E] in
/-- Under an orthogonal pullback, the spatial derivative transforms both
the evaluation point and the vector at which the derivative is evaluated. -/
theorem fderiv_comp_isometry_apply {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]
    (u : E → F) (A : E ≃ₗᵢ[ℝ] E) (x n : E) :
    fderiv ℝ (u ∘ A) x n = fderiv ℝ u (A x) (A n) := by
  have h := A.toContinuousLinearEquiv.comp_right_fderiv (f := u) (x := x)
  simpa only [ContinuousLinearEquiv.coe_coe, LinearIsometryEquiv.coe_toContinuousLinearEquiv,
    ContinuousLinearMap.comp_apply] using congrArg (fun L : E →L[ℝ] F => L n) h

/-- Taking a Laplacian commutes with pulling back by a real linear isometric
equivalence. Transport the orthonormal basis used in tracing the second
Fréchet derivative. -/
theorem laplacian_comp_isometry {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]
    (u : E → F) (A : E ≃ₗᵢ[ℝ] E) (x : E) :
    Δ (u ∘ A) x = Δ u (A x) := by
  have hDeriv : iteratedFDeriv ℝ 2 (u ∘ A) x =
      (iteratedFDeriv ℝ 2 u (A x)).compContinuousLinearMap
        (fun _ => A.toContinuousLinearEquiv.toContinuousLinearMap) := by
    simpa only [preimage_univ, iteratedFDerivWithin_univ,
      LinearIsometryEquiv.coe_toContinuousLinearEquiv] using
      A.toContinuousLinearEquiv.iteratedFDerivWithin_comp_right u
        uniqueDiffOn_univ (mem_univ (A.toContinuousLinearEquiv x)) 2
  let b := stdOrthonormalBasis ℝ E
  rw [InnerProductSpace.laplacian_eq_iteratedFDeriv_orthonormalBasis (u ∘ A) b,
    InnerProductSpace.laplacian_eq_iteratedFDeriv_orthonormalBasis u (b.map A)]
  simp only [hDeriv, ContinuousMultilinearMap.compContinuousLinearMap_apply,
    OrthonormalBasis.map_apply, ContinuousLinearEquiv.coe_coe,
    LinearIsometryEquiv.coe_toContinuousLinearEquiv]
  apply Finset.sum_congr rfl
  intro i _
  congr 1
  ext j
  fin_cases j <;> rfl

/-- Pulling back a Helmholtz field by an orthogonal change of variables
preserves its wavenumber and pulls back its domain. -/
theorem SolvesHelmholtzOn.comp_isometry {k : ℝ} {u : E → ℂ} {U : Set E}
    (hu : SolvesHelmholtzOn k u U) (A : E ≃ₗᵢ[ℝ] E) :
    SolvesHelmholtzOn k (u ∘ A) (A ⁻¹' U) := by
  intro x hx
  obtain ⟨hDiff, hEq⟩ := hu (A x) hx
  have hMap : ContDiffAt ℝ 2 (A : E → E) x := A.toContinuousLinearEquiv.contDiff.contDiffAt
  refine ⟨hDiff.comp x hMap, ?_⟩
  simpa only [laplacian_comp_isometry, Function.comp_apply] using hEq

/-- Helmholtz fields at the same wavenumber are closed under addition. -/
theorem SolvesHelmholtzOn.add {k : ℝ} {u v : E → ℂ} {U : Set E}
    (hu : SolvesHelmholtzOn k u U) (hv : SolvesHelmholtzOn k v U) :
    SolvesHelmholtzOn k (u + v) U := by
  intro x hx
  obtain ⟨huDiff, huEq⟩ := hu x hx
  obtain ⟨hvDiff, hvEq⟩ := hv x hx
  refine ⟨huDiff.add hvDiff, ?_⟩
  rw [huDiff.laplacian_add hvDiff, Pi.add_apply, mul_add, add_add_add_comm, huEq, hvEq, zero_add]

/-- Multiplication by a constant complex scalar preserves the homogeneous
Helmholtz equation. -/
theorem SolvesHelmholtzOn.smul {k : ℝ} {u : E → ℂ} {U : Set E}
    (hu : SolvesHelmholtzOn k u U) (c : ℂ) :
    SolvesHelmholtzOn k (c • u) U := by
  intro x hx
  obtain ⟨huDiff, huEq⟩ := hu x hx
  refine ⟨huDiff.const_smul c, ?_⟩
  rw [InnerProductSpace.laplacian_smul c huDiff, Pi.smul_apply]
  simp only [smul_eq_mul]
  rw [mul_left_comm ((k : ℂ) ^ 2) c, ← mul_add, huEq, mul_zero]

end InverseScattering
