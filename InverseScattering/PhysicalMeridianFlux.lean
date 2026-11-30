module

public import InverseScattering.CylindricalHelmholtz
public import InverseScattering.EquatorialFlux

/-! # Spatial Helmholtz fields as reduced meridian solutions -/

public section

open Set

set_option autoImplicit false

namespace InverseScattering

/-- The fixed signed meridian chart pulls back a classical three-dimensional
Helmholtz field invariant under axial rotations. The supplied derivatives
are the spatial directional derivatives of that field. -/
@[expose] noncomputable def ReducedMeridianField.ofAxisymmetricHelmholtz
    {s : Set (ℝ × ℝ)} {U : Set Space3} {k : ℝ} {u : Space3 → ℂ}
    (hU : IsOpen U) (hu : SolvesHelmholtzOn k u U)
    (hsym : ∀ t : ℝ, EqOn (u ∘ axialRotation t) u U)
    (hMap : MapsTo (fun p : ℝ × ℝ => meridianPoint p.1 p.2) s U) :
    ReducedMeridianField ℂ s k where
  value := meridianPullback u
  radial := meridianRadialDerivative u
  axial := meridianAxialDerivative u
  radialSecond := meridianRadialSecond u
  axialSecond := meridianAxialSecond u
  derivRadial r z hp _ :=
    hasDerivAt_meridianPullback_radial ((hu (meridianPoint r z) (hMap hp)).1.differentiableAt (by decide))
  derivRadialSecond r z hp _ := hasDerivAt_meridianRadialDerivative (hu (meridianPoint r z) (hMap hp)).1
  derivAxial r z hp _ :=
    hasDerivAt_meridianPullback_axial ((hu (meridianPoint r z) (hMap hp)).1.differentiableAt (by decide))
  derivAxialSecond r z hp _ := hasDerivAt_meridianAxialDerivative (hu (meridianPoint r z) (hMap hp)).1
  equation _ _ hp hr := cylindricalHelmholtz_at_of_axialRotation hU hu hsym hr (hMap hp)

/-- A continuous real-linear map commutes with the directional derivatives
and the real scalar coefficients in the reduced Helmholtz equation. -/
@[expose] def ReducedMeridianField.mapCLM
    {F G : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]
    [NormedAddCommGroup G] [NormedSpace ℝ G] {s : Set (ℝ × ℝ)} {k : ℝ}
    (u : ReducedMeridianField F s k) (f : F →L[ℝ] G) : ReducedMeridianField G s k where
  value r z := f (u.value r z)
  radial r z := f (u.radial r z)
  axial r z := f (u.axial r z)
  radialSecond r z := f (u.radialSecond r z)
  axialSecond r z := f (u.axialSecond r z)
  derivRadial r z hp hr := f.hasFDerivAt.comp_hasDerivAt r (u.derivRadial r z hp hr)
  derivRadialSecond r z hp hr := f.hasFDerivAt.comp_hasDerivAt r (u.derivRadialSecond r z hp hr)
  derivAxial r z hp hr := f.hasFDerivAt.comp_hasDerivAt z (u.derivAxial r z hp hr)
  derivAxialSecond r z hp hr := f.hasFDerivAt.comp_hasDerivAt z (u.derivAxialSecond r z hp hr)
  equation r z hp hr := by
    simpa only [map_add, map_smul, map_zero] using congrArg f (u.equation r z hp hr)

/-- The reduced real part uses the real parts of the actual derivatives. -/
@[expose] noncomputable def ReducedMeridianField.realPart {s : Set (ℝ × ℝ)} {k : ℝ}
    (u : ReducedMeridianField ℂ s k) : ReducedMeridianField ℝ s k :=
  u.mapCLM Complex.reCLM

/-- The reduced imaginary part uses the imaginary parts of the actual
derivatives. -/
@[expose] noncomputable def ReducedMeridianField.imagPart {s : Set (ℝ × ℝ)} {k : ℝ}
    (u : ReducedMeridianField ℂ s k) : ReducedMeridianField ℝ s k :=
  u.mapCLM Complex.imCLM

/-- The real and imaginary fields in the order used for the four
equatorial pairings. -/
@[expose] noncomputable def ReducedMeridianField.realComponents {s : Set (ℝ × ℝ)} {k : ℝ}
    (u : ReducedMeridianField ℂ s k) : Fin 2 → ReducedMeridianField ℝ s k :=
  ![u.realPart, u.imagPart]

theorem ReducedMeridianField.realComponents_value_eq_zero {s : Set (ℝ × ℝ)} {k : ℝ}
    (u : ReducedMeridianField ℂ s k) {r z : ℝ} (h : u.value r z = 0) (j : Fin 2) :
    (u.realComponents j).value r z = 0 := by
  fin_cases j <;> simp [realComponents, realPart, imagPart, mapCLM, h]

end InverseScattering
