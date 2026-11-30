module

public import InverseScattering.AngularLaplacian
public import InverseScattering.Helmholtz
public import InverseScattering.RadialDilation
public import InverseScattering.RadialProjection
public import InverseScattering.SphereSymmetry
import Mathlib.Tactic.Module

/-! # The angular projection of the Euclidean Helmholtz equation -/

public section

open Set MeasureTheory
open scoped Laplacian

set_option autoImplicit false

namespace InverseScattering

variable {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]

/-- The spherical Laplacian on the unit sphere through an ambient extension. -/
@[expose] noncomputable def angularLaplacian3 (f : Space3 → F) (x : Space3) : F :=
  angularDerivative 0 1 (angularDerivative 0 1 f) x +
    angularDerivative 0 2 (angularDerivative 0 2 f) x +
    angularDerivative 1 2 (angularDerivative 1 2 f) x

omit [NormedSpace ℝ F] in
private theorem continuousSphere {f : Space3 → F}
    (hf : ∀ x ∈ (UnitSphere3 : Set Space3), ContinuousAt f x) :
    Continuous (fun ω : UnitSphere3 => f ω) :=
  continuous_iff_continuousAt.mpr fun ω => (hf ω ω.property).comp continuous_subtype_val.continuousAt

private theorem continuousAngularTwice {f : Space3 → F}
    (hf : ∀ x ∈ (UnitSphere3 : Set Space3), ContDiffAt ℝ 2 f x) (i j : Fin 3) :
    Continuous (fun ω : UnitSphere3 => angularDerivative i j (angularDerivative i j f) ω) := by
  apply continuousSphere
  intro x hx
  have h := (angularDirectionalDerivative_contDiffAt (planeGenerator i j)
    (hf x hx)).continuousAt_fderiv (by decide)
  exact h.clm_apply (planeGenerator i j).continuous.continuousAt

omit [NormedSpace ℝ F] in
private theorem integrableSphere {f : UnitSphere3 → F} [SecondCountableTopologyEither UnitSphere3 F]
    (hf : Continuous f) : Integrable f (volume : Measure Space3).toSphere :=
  hf.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)

/-- Angular integration by parts transfers the angular Laplacian to the
real test function. -/
theorem integral_smul_angularLaplacian3 {p : Space3 → ℝ} {f : Space3 → ℂ}
    (hp : ∀ x ∈ (UnitSphere3 : Set Space3), ContDiffAt ℝ 2 p x)
    (hf : ∀ x ∈ (UnitSphere3 : Set Space3), ContDiffAt ℝ 2 f x) :
    (∫ ω : UnitSphere3, p ω • angularLaplacian3 f ω ∂(volume : Measure Space3).toSphere) =
      ∫ ω : UnitSphere3, angularLaplacian3 p ω • f ω ∂(volume : Measure Space3).toSphere := by
  let a (i j : Fin 3) (ω : UnitSphere3) := p ω • angularDerivative i j (angularDerivative i j f) ω
  let b (i j : Fin 3) (ω : UnitSphere3) := angularDerivative i j (angularDerivative i j p) ω • f ω
  have ha (i j : Fin 3) : Integrable (a i j) (volume : Measure Space3).toSphere :=
    integrableSphere ((continuousSphere (fun x hx => (hp x hx).continuousAt)).smul
      (continuousAngularTwice hf i j))
  have hb (i j : Fin 3) : Integrable (b i j) (volume : Measure Space3).toSphere :=
    integrableSphere ((continuousAngularTwice hp i j).smul
      (continuousSphere (fun x hx => (hf x hx).continuousAt)))
  have hab (i j : Fin 3) :
      (∫ ω, a i j ω ∂(volume : Measure Space3).toSphere) =
        ∫ ω, b i j ω ∂(volume : Measure Space3).toSphere :=
    integral_angularDirectionalDerivative_sq_smul (planeGenerator i j)
      (planeGenerator_mem_skewAdjoint i j) hp hf
  simp only [angularLaplacian3, smul_add, add_smul]
  change (∫ ω, (a 0 1 + a 0 2 + a 1 2) ω ∂(volume : Measure Space3).toSphere) =
    ∫ ω, (b 0 1 + b 0 2 + b 1 2) ω ∂(volume : Measure Space3).toSphere
  rw [integral_add' ((ha 0 1).add (ha 0 2)) (ha 1 2), integral_add' (ha 0 1) (ha 0 2),
    integral_add' ((hb 0 1).add (hb 0 2)) (hb 1 2), integral_add' (hb 0 1) (hb 0 2),
    hab 0 1, hab 0 2, hab 1 2]

/-- Testing the three-dimensional Euclidean Helmholtz equation against a
smooth angular test gives the radial derivatives and the angular Laplacian
of that test. -/
theorem helmholtz_radialMoment_eq {k r : ℝ} {u : Space3 → ℂ} {p : Space3 → ℝ}
    (hPDE : ∀ ω : UnitSphere3, ContDiffAt ℝ 2 u (r • (ω : Space3)) ∧
        Δ u (r • (ω : Space3)) + (k : ℂ) ^ 2 * u (r • (ω : Space3)) = 0)
    (hp : ∀ x ∈ (UnitSphere3 : Set Space3), ContDiffAt ℝ 2 p x) :
    r ^ 2 • radialMomentSecond (fun ω => p ω) u r +
      (2 * r) • radialMomentFirst (fun ω => p ω) u r +
      (k ^ 2 * r ^ 2) • radialMoment (fun ω => p ω) u r +
      radialMoment (fun ω => angularLaplacian3 p ω) u r = 0 := by
  let f : Space3 → ℂ := fun x => u (r • x)
  have hf (x : Space3) (hx : x ∈ (UnitSphere3 : Set Space3)) : ContDiffAt ℝ 2 f x :=
    contDiffAt_radialDilation (hPDE ⟨x, hx⟩).1
  have hA := integral_smul_angularLaplacian3 hp hf
  let H (ω : UnitSphere3) : ℂ :=
    p ω • fderiv ℝ (fderiv ℝ u) (r • (ω : Space3)) (ω : Space3) (ω : Space3)
  let D (ω : UnitSphere3) : ℂ := p ω • fderiv ℝ u (r • (ω : Space3)) (ω : Space3)
  let V (ω : UnitSphere3) : ℂ := p ω • u (r • (ω : Space3))
  have hC (ω : UnitSphere3) : p ω • angularLaplacian3 f ω =
      -(r ^ 2 • H ω + (2 * r) • D ω + (k ^ 2 * r ^ 2) • V ω) := by
    have hn : ‖(ω : Space3)‖ = 1 := by
      simpa only [one_smul] using norm_radialPoint 1 zero_le_one ω
    have ho : Δ u (r • (ω : Space3)) = -(k ^ 2 • u (r • (ω : Space3))) := by
      apply eq_neg_of_add_eq_zero_left
      simpa only [Complex.real_smul, Complex.ofReal_pow] using (hPDE ω).2
    rw [angularLaplacian3, angular_laplacian_eq (hf ω ω.property), hn, one_pow, one_smul]
    change p ω • (Δ (fun x => u (r • x)) (ω : Space3) - _ - _) = _
    rw [laplacian_radialDilation, fderiv_fderiv_radialDilation, fderiv_radialDilation, ho]
    dsimp only [H, D, V]
    module
  have hpc : Continuous (fun ω : UnitSphere3 => p ω) :=
    continuousSphere (fun x hx => (hp x hx).continuousAt)
  have huc : Continuous (fun ω : UnitSphere3 => u (r • (ω : Space3))) :=
    continuous_iff_continuousAt.mpr fun ω =>
      (hPDE ω).1.continuousAt.comp (f := fun ω : UnitSphere3 => r • (ω : Space3))
        (continuous_radialPoint r).continuousAt
  have hd (ω : UnitSphere3) : ContDiffAt ℝ 1 (fderiv ℝ u) (r • (ω : Space3)) :=
    (hPDE ω).1.fderiv_right (by decide)
  have hdc : Continuous (fun ω : UnitSphere3 => fderiv ℝ u (r • (ω : Space3))) :=
    continuous_iff_continuousAt.mpr fun ω =>
      (hd ω).continuousAt.comp (f := fun ω : UnitSphere3 => r • (ω : Space3))
        (continuous_radialPoint r).continuousAt
  have hhc : Continuous (fun ω : UnitSphere3 => fderiv ℝ (fderiv ℝ u) (r • (ω : Space3))) :=
    continuous_iff_continuousAt.mpr fun ω =>
      ((hd ω).continuousAt_fderiv (by decide)).comp
        (f := fun ω : UnitSphere3 => r • (ω : Space3)) (continuous_radialPoint r).continuousAt
  have hH : Integrable H (volume : Measure Space3).toSphere :=
    integrableSphere (hpc.smul ((hhc.clm_apply continuous_subtype_val).clm_apply continuous_subtype_val))
  have hD : Integrable D (volume : Measure Space3).toSphere :=
    integrableSphere (hpc.smul (hdc.clm_apply continuous_subtype_val))
  have hV : Integrable V (volume : Measure Space3).toSphere := integrableSphere (hpc.smul huc)
  rw [integral_congr_ae (Filter.Eventually.of_forall hC), integral_neg] at hA
  change -(∫ ω, (r ^ 2 • H + (2 * r) • D + (k ^ 2 * r ^ 2) • V) ω
    ∂(volume : Measure Space3).toSphere) = _ at hA
  rw [integral_add' ((hH.smul (r ^ 2)).add (hD.smul (2 * r))) (hV.smul (k ^ 2 * r ^ 2)),
    integral_add' (hH.smul (r ^ 2)) (hD.smul (2 * r))] at hA
  simp only [Pi.smul_apply, integral_smul] at hA
  unfold radialMoment radialMomentFirst radialMomentSecond
  rw [← hA]
  exact add_neg_cancel _

end InverseScattering
