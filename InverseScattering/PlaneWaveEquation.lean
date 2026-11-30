module

public import InverseScattering.PlaneWaveExterior
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Tactic.Ring

/-! # The physical plane wave solves the Euclidean Helmholtz equation -/

public section

open Set
open scoped InnerProductSpace Laplacian

set_option autoImplicit false

namespace InverseScattering

/-- The Euclidean Laplacian of the exponential plane wave has eigenvalue
`-k²` for a unit incidence direction, on any region. -/
theorem solvesHelmholtzOn_planeWave (k : ℝ) (d : UnitSphere3) (U : Set Space3) :
    SolvesHelmholtzOn k (planeWave k d) U := by
  let L : Space3 →L[ℝ] ℂ :=
    ((k : ℂ) * Complex.I) • (Complex.ofRealCLM.comp (innerSL ℝ (d : Space3)))
  have hL (v : Space3) : L v = ((k : ℂ) * Complex.I) * (⟪(d : Space3), v⟫_ℝ : ℝ) := by
    simp [L, innerSL_apply_apply]
  have hform : planeWave k d = fun x => Complex.exp (L x) := by
    ext x : 1
    rw [planeWave, hL, Complex.ofReal_mul]
    ring_nf
  have hD (x : Space3) : HasFDerivAt (planeWave k d) (planeWave k d x • L) x := by
    rw [hform]
    exact L.hasFDerivAt.cexp
  have hD2 (x v : Space3) : fderiv ℝ (fderiv ℝ (planeWave k d)) x v v =
      planeWave k d x * L v * L v := by
    rw [funext (fun y => (hD y).fderiv), ((hD x).smul_const L).fderiv]
    simp [ContinuousLinearMap.smulRight_apply]
  intro x _
  refine ⟨?_, ?_⟩
  · rw [hform]
    fun_prop
  · let b := EuclideanSpace.basisFun (Fin 3) ℝ
    have hd : ‖(d : Space3)‖ = 1 := by
      simpa only [Metric.mem_sphere, dist_zero_right] using d.property
    have hParseval : ∑ i, ⟪(d : Space3), b i⟫_ℝ ^ 2 = 1 := by
      simpa [Real.norm_eq_abs, sq_abs, hd] using b.sum_sq_norm_inner_left (d : Space3)
    have hc : ∑ i, (⟪(d : Space3), b i⟫_ℝ : ℂ) ^ 2 = 1 := by exact_mod_cast hParseval
    rw [InnerProductSpace.laplacian_eq_iteratedFDeriv_orthonormalBasis _ b]
    simp only [iteratedFDeriv_two_apply, Matrix.cons_val_zero, Matrix.cons_val_one, hD2, hL]
    have hTerm (z : ℂ) : planeWave k d x * ((k * Complex.I) * z) * ((k * Complex.I) * z) =
        (-(k : ℂ)^2 * planeWave k d x) * z^2 := by
      linear_combination (planeWave k d x * k^2 * z^2) * Complex.I_sq
    simp_rw [hTerm]
    rw [← Finset.mul_sum, hc]
    ring

end InverseScattering
