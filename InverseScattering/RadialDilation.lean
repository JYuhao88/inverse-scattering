module

public import Mathlib.Analysis.InnerProductSpace.Laplacian
import Mathlib.Analysis.Calculus.FDeriv.Add
import Mathlib.Analysis.Calculus.FDeriv.Equiv

/-! # Derivatives and the Laplacian under dilation and translation -/

public section

open scoped ContDiff Laplacian

set_option autoImplicit false

namespace InverseScattering

variable {E F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]

section NormedSpace

variable [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- A local (C^n) field remains (C^n) under dilation of its argument. -/
theorem contDiffAt_radialDilation {n : ℕ∞ω} {u : E → F} {r : ℝ} {x : E}
    (hu : ContDiffAt ℝ n u (r • x)) :
    ContDiffAt ℝ n (fun z : E => u (r • z)) x := by
  have hg : ContDiff ℝ n (fun z : E => r • z) := contDiff_const.smul contDiff_id
  simpa only [Function.comp_def] using hu.comp x hg.contDiffAt

/-- Translating the spatial origin preserves local smoothness. -/
theorem contDiffAt_translate {n : ℕ∞ω} {u : E → F} {c x : E}
    (hu : ContDiffAt ℝ n u (c + x)) :
    ContDiffAt ℝ n (fun z : E => u (c + z)) x := by
  have hg : ContDiff ℝ n (fun z : E => c + z) := contDiff_const.add contDiff_id
  simpa only [Function.comp_def] using hu.comp x hg.contDiffAt

private theorem fderiv_radialDilation_map (u : E → F) (r : ℝ) :
    fderiv ℝ (fun z : E => u (r • z)) = r • fun x => fderiv ℝ u (r • x) :=
  funext fun _ => fderiv_comp_smul r

/-- A first spatial derivative picks up one power of the dilation factor. -/
theorem fderiv_radialDilation (u : E → F) (r : ℝ) (x a : E) :
    fderiv ℝ (fun z : E => u (r • z)) x a = r • fderiv ℝ u (r • x) a := by
  simp only [fderiv_radialDilation_map, Pi.smul_apply, smul_apply]

/-- A second spatial derivative picks up two powers of the dilation factor. -/
theorem fderiv_fderiv_radialDilation (u : E → F) (r : ℝ) (x a b : E) :
    fderiv ℝ (fderiv ℝ (fun z : E => u (r • z))) x a b =
      r ^ 2 • fderiv ℝ (fderiv ℝ u) (r • x) a b := by
  rw [fderiv_radialDilation_map u r,
    fderiv_const_smul_field (𝕜 := ℝ) (f := fun x : E => fderiv ℝ u (r • x)) r]
  simp only [Pi.smul_apply, fderiv_comp_smul, smul_apply, smul_smul, pow_two]

end NormedSpace

/-- The Laplacian scales quadratically under dilation of the spatial variable. -/
theorem laplacian_radialDilation [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    [FiniteDimensional ℝ E] (u : E → F) (r : ℝ) (x : E) :
    Δ (fun z : E => u (r • z)) x = r ^ 2 • Δ u (r • x) := by
  simp only [InnerProductSpace.laplacian_eq_iteratedFDeriv_stdOrthonormalBasis,
    iteratedFDeriv_two_apply, fderiv_fderiv_radialDilation, Finset.smul_sum]

/-- The Laplacian commutes with any translation of the spatial variable. -/
theorem laplacian_translate [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    [FiniteDimensional ℝ E] (u : E → F) (c x : E) :
    Δ (fun z : E => u (c + z)) x = Δ u (c + x) := by
  simp only [InnerProductSpace.laplacian_eq_iteratedFDeriv_stdOrthonormalBasis,
    iteratedFDeriv_comp_add_left]

end InverseScattering
