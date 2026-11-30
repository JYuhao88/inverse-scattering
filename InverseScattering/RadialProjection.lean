module

public import InverseScattering.SphericalDecay
public import InverseScattering.SphericalModes
public import Mathlib.Analysis.Calculus.ContDiff.Comp
import Mathlib.Analysis.Calculus.Deriv.Comp
import Mathlib.Analysis.Calculus.Deriv.Mul

/-! # Derivatives of three-dimensional angular moments -/

public section

open MeasureTheory Set

set_option autoImplicit false

namespace InverseScattering

/-- The angular moment of a spatial field against a real test on the unit sphere. -/
@[expose] noncomputable def radialMoment (p : UnitSphere3 → ℝ) (u : Space3 → ℂ) (r : ℝ) : ℂ :=
  ∫ ω : UnitSphere3, p ω • u (r • (ω : Space3)) ∂(volume : Measure Space3).toSphere

/-- The integral of the first spatial directional derivative, in the radial
direction at each point. -/
@[expose] noncomputable def radialMomentFirst (p : UnitSphere3 → ℝ) (u : Space3 → ℂ) (r : ℝ) : ℂ :=
  ∫ ω : UnitSphere3, p ω • fderiv ℝ u (r • (ω : Space3)) (ω : Space3)
    ∂(volume : Measure Space3).toSphere

/-- The integral of the second spatial directional derivative, using the same
radial direction in both derivative slots. -/
@[expose] noncomputable def radialMomentSecond (p : UnitSphere3 → ℝ) (u : Space3 → ℂ) (r : ℝ) : ℂ :=
  ∫ ω : UnitSphere3, p ω • (fderiv ℝ (fderiv ℝ u) (r • (ω : Space3)) (ω : Space3)) (ω : Space3)
    ∂(volume : Measure Space3).toSphere

/-- Multiplication by the radius commutes with the real angular test and
with the integral. -/
theorem radius_smul_radialMoment_eq (p : UnitSphere3 → ℝ) (u : Space3 → ℂ) (r : ℝ) :
    r • radialMoment p u r =
      ∫ ω : UnitSphere3, p ω • ((r : ℂ) * u (r • (ω : Space3)))
        ∂(volume : Measure Space3).toSphere := by
  rw [radialMoment, ← integral_smul]
  refine integral_congr_ae (Filter.Eventually.of_forall fun ω => ?_)
  change r • (p ω • u (r • (ω : Space3))) = p ω • ((r : ℂ) * u (r • (ω : Space3)))
  rw [← Complex.real_smul, smul_comm r (p ω)]

private theorem continuous_radialParameter :
    Continuous (fun z : ℝ × UnitSphere3 => z.1 • (z.2 : Space3)) :=
  continuous_fst.smul (continuous_subtype_val.comp continuous_snd)

private theorem continuous_angularParameter :
    Continuous (fun z : ℝ × UnitSphere3 => (z.2 : Space3)) :=
  continuous_subtype_val.comp continuous_snd

private theorem continuousOn_radialParameter_comp {I : Set ℝ} {U : Set Space3}
    {E : Type*} [TopologicalSpace E] {u : Space3 → E}
    (hu : ContinuousOn u U)
    (hU : ∀ t ∈ I, ∀ ω : UnitSphere3, t • (ω : Space3) ∈ U) :
    ContinuousOn (fun z : ℝ × UnitSphere3 => u (z.1 • (z.2 : Space3))) (I ×ˢ Set.univ) := by
  refine hu.comp' continuous_radialParameter.continuousOn ?_
  intro z hz
  exact hU z.1 hz.1 z.2

private theorem hasDerivAt_along_ray {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    {u : Space3 → E} {v : Space3} {r : ℝ}
    (hu : DifferentiableAt ℝ u (r • v)) :
    HasDerivAt (fun t : ℝ => u (t • v)) (fderiv ℝ u (r • v) v) r := by
  have h := hu.hasFDerivAt.comp_hasDerivAt r ((hasDerivAt_id' r).smul_const v)
  simpa only [Function.comp_def, one_smul] using h

private theorem hasDerivAt_weightedAngularIntegral {I : Set ℝ} (hI : IsOpen I)
    {r : ℝ} (hr : r ∈ I) {p : UnitSphere3 → ℝ} (hp : Continuous p)
    {f df : ℝ → UnitSphere3 → ℂ}
    (hf : ContinuousOn (Function.uncurry f) (I ×ˢ Set.univ))
    (hdf : ContinuousOn (Function.uncurry df) (I ×ˢ Set.univ))
    (hd : ∀ t ∈ I, ∀ ω : UnitSphere3, HasDerivAt (fun s => f s ω) (df t ω) t) :
    HasDerivAt (fun r => ∫ ω, p ω • f r ω ∂(volume : Measure Space3).toSphere)
      (∫ ω, p ω • df r ω ∂(volume : Measure Space3).toSphere) r := by
  have hp' : Continuous (fun z : ℝ × UnitSphere3 => p z.2) := hp.comp continuous_snd
  refine hasDerivAt_integral_of_compact_parameter _
    (f := fun t ω => p ω • f t ω) (df := fun t ω => p ω • df t ω)
    hI hr ?_ (hp'.continuousOn.smul hdf) ?_
  · intro t ht
    exact hp.smul (hf.comp_continuous (continuous_const.prodMk continuous_id)
      (fun _ => ⟨ht, trivial⟩))
  · intro t ht ω
    exact (hd t ht ω).fun_const_smul (p ω)

/-- A real angular test can be integrated before taking the first radial
derivative, whenever the field is (C^1) near all sampled spatial points. -/
theorem hasDerivAt_radialMoment {I : Set ℝ} (hI : IsOpen I) {r : ℝ} (hr : r ∈ I)
    {p : UnitSphere3 → ℝ} (hp : Continuous p) {u : Space3 → ℂ}
    (hu : ∀ t ∈ I, ∀ ω : UnitSphere3, ContDiffAt ℝ 1 u (t • (ω : Space3))) :
    HasDerivAt (radialMoment p u) (radialMomentFirst p u r) r := by
  let U : Set Space3 := {x | ContDiffAt ℝ 1 u x}
  have hU : ∀ t ∈ I, ∀ ω : UnitSphere3, t • (ω : Space3) ∈ U := hu
  have h0 : ContinuousOn u U := fun x hx =>
    (show ContDiffAt ℝ 1 u x from hx).continuousAt.continuousWithinAt
  have h1 : ContinuousOn (fderiv ℝ u) U := fun x hx =>
    ((show ContDiffAt ℝ 1 u x from hx).fderiv_right (m := 0) (by decide))
      |>.continuousAt.continuousWithinAt
  refine hasDerivAt_weightedAngularIntegral hI hr hp
    (f := fun t ω => u (t • (ω : Space3)))
    (df := fun t ω => fderiv ℝ u (t • (ω : Space3)) (ω : Space3))
    (continuousOn_radialParameter_comp h0 hU)
    ((continuousOn_radialParameter_comp h1 hU).clm_apply
      continuous_angularParameter.continuousOn) ?_
  exact fun t ht ω => hasDerivAt_along_ray (hu t ht ω).differentiableAt_one

/-- Ambient (C^2) regularity makes the first radial moment derivative
differentiable. The derivative is the integrated repeated radial derivative. -/
theorem hasDerivAt_radialMomentFirst {I : Set ℝ} (hI : IsOpen I) {r : ℝ} (hr : r ∈ I)
    {p : UnitSphere3 → ℝ} (hp : Continuous p) {u : Space3 → ℂ}
    (hu : ∀ t ∈ I, ∀ ω : UnitSphere3, ContDiffAt ℝ 2 u (t • (ω : Space3))) :
    HasDerivAt (radialMomentFirst p u) (radialMomentSecond p u r) r := by
  let U : Set Space3 := {x | ContDiffAt ℝ 2 u x}
  have hU : ∀ t ∈ I, ∀ ω : UnitSphere3, t • (ω : Space3) ∈ U := hu
  have h1 (x : Space3) (hx : x ∈ U) : ContDiffAt ℝ 1 (fderiv ℝ u) x :=
    (show ContDiffAt ℝ 2 u x from hx).fderiv_right (by decide)
  have h1c : ContinuousOn (fderiv ℝ u) U := fun x hx =>
    (h1 x hx).continuousAt.continuousWithinAt
  have h2c : ContinuousOn (fderiv ℝ (fderiv ℝ u)) U := fun x hx =>
    ((h1 x hx).fderiv_right (m := 0) (by decide)).continuousAt.continuousWithinAt
  have hω := continuous_angularParameter.continuousOn (s := I ×ˢ Set.univ)
  refine hasDerivAt_weightedAngularIntegral hI hr hp
    (f := fun t ω => fderiv ℝ u (t • (ω : Space3)) (ω : Space3))
    (df := fun t ω => (fderiv ℝ (fderiv ℝ u) (t • (ω : Space3)) (ω : Space3)) (ω : Space3))
    ((continuousOn_radialParameter_comp h1c hU).clm_apply hω)
    (((continuousOn_radialParameter_comp h2c hU).clm_apply hω).clm_apply hω) ?_
  intro t ht ω
  have hRay := hasDerivAt_along_ray (h1 (t • (ω : Space3)) (hU t ht ω)).differentiableAt_one
  have h := hRay.clm_apply (hasDerivAt_const t (ω : Space3))
  simpa only [map_zero, add_zero] using h

/-- The derivative of the three-dimensional normalized angular moment
(r M(r)). -/
theorem hasDerivAt_radius_smul_radialMoment {I : Set ℝ} (hI : IsOpen I)
    {r : ℝ} (hr : r ∈ I) {p : UnitSphere3 → ℝ} (hp : Continuous p) {u : Space3 → ℂ}
    (hu : ∀ t ∈ I, ∀ ω : UnitSphere3, ContDiffAt ℝ 1 u (t • (ω : Space3))) :
    HasDerivAt (fun t => t • radialMoment p u t)
      (radialMoment p u r + r • radialMomentFirst p u r) r := by
  simpa only [id_eq, one_smul, add_comm] using
    (hasDerivAt_id' r).fun_smul (hasDerivAt_radialMoment hI hr hp hu)

/-- The derivative of (M(r)+r M'(r)), the first derivative of the normalized
angular moment. -/
theorem hasDerivAt_radialMoment_add_radius_smul_first {I : Set ℝ} (hI : IsOpen I)
    {r : ℝ} (hr : r ∈ I) {p : UnitSphere3 → ℝ} (hp : Continuous p) {u : Space3 → ℂ}
    (hu : ∀ t ∈ I, ∀ ω : UnitSphere3, ContDiffAt ℝ 2 u (t • (ω : Space3))) :
    HasDerivAt (fun t => radialMoment p u t + t • radialMomentFirst p u t)
      ((2 : ℝ) • radialMomentFirst p u r + r • radialMomentSecond p u r) r := by
  have h := hasDerivAt_radialMoment hI hr hp (fun t ht ω => (hu t ht ω).of_le (by decide))
  have h' := hasDerivAt_radialMomentFirst hI hr hp hu
  simpa only [id_eq, one_smul, two_smul, add_assoc, add_comm, add_left_comm]
    using h.fun_add ((hasDerivAt_id' r).fun_smul h')

end InverseScattering
