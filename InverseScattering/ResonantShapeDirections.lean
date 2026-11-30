module

public import InverseScattering.PointEvaluationMatrix
public import Mathlib.LinearAlgebra.FiniteDimensional.Basic
public import Mathlib.LinearAlgebra.Complex.Module
import Mathlib.LinearAlgebra.Dimension.Finite
import Mathlib.RingTheory.Finiteness.Finsupp

/-! # Independent data directions under finite-dimensional shape constraints -/

public section

open Cardinal

set_option autoImplicit false

namespace InverseScattering

variable {K V W D : Type*} [Field K]
  [AddCommGroup V] [Module K V] [AddCommGroup W] [Module K W]
  [AddCommGroup D] [Module K D]

/-- A finite-dimensional constraint target leaves an infinite-dimensional
kernel in an infinite-dimensional velocity space. -/
theorem resonantShape_kernel_not_finite [Module.Finite K W]
    (C : V →ₗ[K] W) (hV : ¬ Module.Finite K V) :
    ¬ Module.Finite K C.ker := by
  intro hKer
  let _ : Module.Finite K C.ker := hKer
  let _ : Module.Finite K (V ⧸ C.ker) := Module.Finite.equiv C.quotKerEquivRange.symm
  exact hV (Module.Finite.of_submodule_quotient C.ker)

/-- Every finite number of independent data directions can be realized by
speeds satisfying the homogeneous linearized resonance constraints.
Injectivity is required only among the constraint-preserving speeds. -/
theorem exists_resonantShape_independent_data [Module.Finite K W]
    (C : V →ₗ[K] W) (M : V →ₗ[K] D) (hV : ¬ Module.Finite K V)
    (hM : Set.InjOn M (C.ker : Set V)) (N : ℕ) :
    ∃ v : Fin N → V, (∀ i, C (v i) = 0) ∧
      LinearIndependent K (fun i => M (v i)) := by
  have hRank : ℵ₀ ≤ Module.rank K C.ker :=
    le_of_not_gt fun h => resonantShape_kernel_not_finite C hV
      (Module.rank_lt_aleph0_iff.mp h)
  have hN : (N : Cardinal) ≤ Module.rank K C.ker :=
    Cardinal.natCast_lt_aleph0.le.trans hRank
  obtain ⟨v, hv⟩ := exists_linearIndependent_of_le_rank hN
  let M₀ := M.comp C.ker.subtype
  have hM₀ : Function.Injective M₀ := by
    intro x y hxy
    exact Subtype.ext (hM x.property y.property hxy)
  exact ⟨fun i => (v i : V), fun i => (v i).property,
    hv.map' M₀ (LinearMap.ker_eq_bot.mpr hM₀)⟩

/-- If the restricted function-valued data still determine every
constraint-preserving speed, finitely many distinct points of the aperture
detect any prescribed number of independent directions. -/
theorem exists_resonantShape_sample_matrix [Module.Finite K W]
    {X : Type*} (A : Set X) (C : V →ₗ[K] W) (M : V →ₗ[K] (X → K))
    (hV : ¬ Module.Finite K V)
    (hM : Set.InjOn (fun v (x : A) => M v x) (C.ker : Set V)) (N : ℕ) :
    ∃ v : Fin N → V, (∀ i, C (v i) = 0) ∧ ∃ x : Fin N ↪ A,
      (Matrix.of (fun i j => M (v j) (x i)) : Matrix (Fin N) (Fin N) K).det ≠ 0 := by
  let M_A : V →ₗ[K] (A → K) := (LinearMap.funLeft K K Subtype.val).comp M
  obtain ⟨v, hv, hInd⟩ := exists_resonantShape_independent_data C M_A hV hM N
  obtain ⟨x, hx⟩ := (linearIndependent_iff_exists_det_pointEvaluation_ne_zero
    (fun i : Fin N => M_A (v i))).mp hInd
  exact ⟨v, hv, x, hx⟩


/-- The same aperture statement for real-linear complex data. Each sample
chooses a point and either its real or its imaginary component. -/
theorem exists_resonantShape_complex_sample_matrix
    {X V W : Type*} [AddCommGroup V] [Module ℝ V]
    [AddCommGroup W] [Module ℝ W] [Module.Finite ℝ W]
    (A : Set X) (C : V →ₗ[ℝ] W) (M : V →ₗ[ℝ] (X → ℂ))
    (hV : ¬ Module.Finite ℝ V)
    (hM : Set.InjOn (fun v (x : A) => M v x) (C.ker : Set V)) (N : ℕ) :
    ∃ v : Fin N → V, (∀ i, C (v i) = 0) ∧ ∃ x : Fin N ↪ A × Bool,
      (Matrix.of (fun i j =>
        if (x i).2 then (M (v j) (x i).1).im else (M (v j) (x i).1).re) :
          Matrix (Fin N) (Fin N) ℝ).det ≠ 0 := by
  let M_A : V →ₗ[ℝ] (A × Bool → ℝ) :=
    LinearMap.pi fun p : A × Bool =>
      ((if p.2 then Complex.imLm else Complex.reLm).comp
        (LinearMap.proj p.1.val)).comp M
  have hMA : Set.InjOn M_A (C.ker : Set V) := by
    intro v hv w hw he
    apply hM hv hw
    funext x
    apply Complex.ext
    · simpa [M_A] using congrFun he (x, false)
    · simpa [M_A] using congrFun he (x, true)
  obtain ⟨v, hv, hInd⟩ := exists_resonantShape_independent_data C M_A hV hMA N
  obtain ⟨x, hx⟩ := (linearIndependent_iff_exists_det_pointEvaluation_ne_zero
    (fun i : Fin N => M_A (v i))).mp hInd
  refine ⟨v, hv, x, ?_⟩
  convert hx using 1
  congr 1
  ext i j
  cases h : (x i).2 <;> simp [M_A, h]

end InverseScattering
