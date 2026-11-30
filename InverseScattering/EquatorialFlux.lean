module

public import InverseScattering.MeridianFlux
public import InverseScattering.MeridionalCurrent
import Mathlib.Analysis.Calculus.Deriv.Prod
import Mathlib.Analysis.Normed.Operator.BoundedLinearMaps

/-! # Equatorial pairings from the weighted meridional current -/

public section

open Set Filter Topology
open scoped ComplexConjugate

set_option autoImplicit false

namespace InverseScattering

/-- Restrict a Fréchet derivative to the horizontal coordinate line. -/
theorem deriv_meridian_radial {f : ℝ × ℝ → ℝ} {df : ℝ × ℝ →L[ℝ] ℝ} {r z : ℝ}
    (h : HasFDerivAt f df (r, z)) :
    deriv (fun t => f (t, z)) r = df (1, 0) :=
  (h.comp_hasDerivAt r ((hasDerivAt_id' r).prodMk (hasDerivAt_const r z))).deriv

/-- Restrict a Fréchet derivative to the vertical coordinate line. -/
theorem deriv_meridian_axial {f : ℝ × ℝ → ℝ} {df : ℝ × ℝ →L[ℝ] ℝ} {r z : ℝ}
    (h : HasFDerivAt f df (r, z)) :
    deriv (fun t => f (r, t)) z = df (0, 1) :=
  (h.comp_hasDerivAt z ((hasDerivAt_const z r).prodMk (hasDerivAt_id' z))).deriv

/-- An open signed meridian contains positive radii arbitrarily close to each
of its axis points. A continuous divergence that vanishes at positive radii
therefore vanishes on the nonnegative part of the meridian. -/
theorem zeroOn_nonnegative_meridian_of_zeroOn_positive {s : Set (ℝ × ℝ)} (hs : IsOpen s)
    {f : ℝ × ℝ → ℝ} (hf : ContinuousOn f s)
    (hpos : ∀ p ∈ s, 0 < p.1 → f p = 0) :
    ∀ p ∈ s, 0 ≤ p.1 → f p = 0 := by
  rintro ⟨r, z⟩ hp hnonneg
  rcases eq_or_lt_of_le hnonneg with hr | hr
  · change 0 = r at hr
    subst r
    have hcurve : Continuous (fun t : ℝ => (t, z)) := continuous_id.prodMk continuous_const
    have hlim : Tendsto (fun t : ℝ => (t, z)) (𝓝[>] (0 : ℝ)) (𝓝 (0, z)) :=
      (hcurve.continuousAt (x := 0)).tendsto.mono_left nhdsWithin_le_nhds
    have hmem : ∀ᶠ t in 𝓝[>] (0 : ℝ), (t, z) ∈ s := hlim.eventually (hs.eventually_mem hp)
    have hWithin : Tendsto (fun t : ℝ => (t, z)) (𝓝[>] (0 : ℝ)) (𝓝[s] (0, z)) :=
      tendsto_nhdsWithin_iff.mpr ⟨hlim, hmem⟩
    have hzero : (fun t : ℝ => f (t, z)) =ᶠ[𝓝[>] (0 : ℝ)] fun _ => 0 := by
      have hgt : ∀ᶠ t : ℝ in 𝓝[>] (0 : ℝ), 0 < t := self_mem_nhdsWithin
      filter_upwards [hmem, hgt] with t ht ht'
      exact hpos (t, z) ht ht'
    exact tendsto_nhds_unique ((hf (0, z) hp).tendsto.comp hWithin)
      (tendsto_const_nhds.congr' hzero.symm)
  · exact hpos (r, z) hp hr

/-- Explicit radial and axial derivatives of a solution to the reduced
Helmholtz equation, on the positive side of a signed open meridian. -/
structure ReducedMeridianField (F : Type*) [NormedAddCommGroup F] [NormedSpace ℝ F]
    (s : Set (ℝ × ℝ)) (k : ℝ) where
  value : ℝ → ℝ → F
  radial : ℝ → ℝ → F
  axial : ℝ → ℝ → F
  radialSecond : ℝ → ℝ → F
  axialSecond : ℝ → ℝ → F
  derivRadial : ∀ (r z : ℝ), (r, z) ∈ s → 0 < r →
    HasDerivAt (fun t => value t z) (radial r z) r
  derivRadialSecond : ∀ (r z : ℝ), (r, z) ∈ s → 0 < r →
    HasDerivAt (fun t => radial t z) (radialSecond r z) r
  derivAxial : ∀ (r z : ℝ), (r, z) ∈ s → 0 < r →
    HasDerivAt (value r) (axial r z) z
  derivAxialSecond : ∀ (r z : ℝ), (r, z) ∈ s → 0 < r →
    HasDerivAt (axial r) (axialSecond r z) z
  equation : ∀ (r z : ℝ), (r, z) ∈ s → 0 < r →
    r • (radialSecond r z + axialSecond r z + k ^ 2 • value r z) + radial r z = 0

/-- Combine the derivatives of the real and imaginary scalar components. -/
theorem hasDerivAt_complexMk {f g : ℝ → ℝ} {df dg x : ℝ}
    (hf : HasDerivAt f df x) (hg : HasDerivAt g dg x) :
    HasDerivAt (fun t => Complex.mk (f t) (g t)) (Complex.mk df dg) x := by
  let C : (ℝ × ℝ) →L[ℝ] ℂ := Complex.equivRealProdCLM.symm
  have hC (a b : ℝ) : C (a, b) = Complex.mk a b := by
    change Complex.equivRealProdCLM.symm (a, b) = Complex.mk a b
    rw [Complex.equivRealProdCLM_symm_apply]
    apply Complex.ext <;> simp [Complex.mul_re, Complex.mul_im]
  simpa only [Function.comp_def, hC] using C.hasFDerivAt.comp_hasDerivAt x (hf.prodMk hg)

/-- Each real even–odd component pair supplies its own complex solution. -/
@[expose] def ReducedMeridianField.complexPair {s : Set (ℝ × ℝ)} {k : ℝ}
    (E O : ReducedMeridianField ℝ s k) : ReducedMeridianField ℂ s k where
  value r z := ⟨E.value r z, O.value r z⟩
  radial r z := ⟨E.radial r z, O.radial r z⟩
  axial r z := ⟨E.axial r z, O.axial r z⟩
  radialSecond r z := ⟨E.radialSecond r z, O.radialSecond r z⟩
  axialSecond r z := ⟨E.axialSecond r z, O.axialSecond r z⟩
  derivRadial r z hp hr := hasDerivAt_complexMk (E.derivRadial r z hp hr) (O.derivRadial r z hp hr)
  derivRadialSecond r z hp hr :=
    hasDerivAt_complexMk (E.derivRadialSecond r z hp hr) (O.derivRadialSecond r z hp hr)
  derivAxial r z hp hr := hasDerivAt_complexMk (E.derivAxial r z hp hr) (O.derivAxial r z hp hr)
  derivAxialSecond r z hp hr :=
    hasDerivAt_complexMk (E.derivAxialSecond r z hp hr) (O.derivAxialSecond r z hp hr)
  equation r z hp hr := by
    apply Complex.ext
    · simpa only [Complex.add_re, Complex.smul_re, Complex.zero_re, smul_eq_mul] using E.equation r z hp hr
    · simpa only [Complex.add_im, Complex.smul_im, Complex.zero_im, smul_eq_mul] using O.equation r z hp hr

/-- The radial component of the radius-weighted current. -/
@[expose] def ReducedMeridianField.weightedRadial {s : Set (ℝ × ℝ)} {k : ℝ}
    (u : ReducedMeridianField ℂ s k) (p : ℝ × ℝ) : ℝ :=
  p.1 * meridionalCurrentComponent (u.value p.1 p.2) (u.radial p.1 p.2)

/-- The axial component of the radius-weighted current. -/
@[expose] def ReducedMeridianField.weightedAxial {s : Set (ℝ × ℝ)} {k : ℝ}
    (u : ReducedMeridianField ℂ s k) (p : ℝ × ℝ) : ℝ :=
  p.1 * meridionalCurrentComponent (u.value p.1 p.2) (u.axial p.1 p.2)

/-- Regularity of the two weighted current components. Boundary jets may be
checked with `zero_boundary_jet_of_normal_gradients`. The continuity required
at the axis is continuity of the actual current derivatives on the signed
open set. -/
structure WeightedMeridianCurrentDerivatives {s : Set (ℝ × ℝ)} {k : ℝ}
    (u : ReducedMeridianField ℂ s k) where
  dA : ℝ × ℝ → (ℝ × ℝ →L[ℝ] ℝ)
  dB : ℝ × ℝ → (ℝ × ℝ →L[ℝ] ℝ)
  hasA : ∀ p ∈ s, HasFDerivAt u.weightedRadial (dA p) p
  hasB : ∀ p ∈ s, HasFDerivAt u.weightedAxial (dB p) p
  contA : ContinuousOn dA s
  contB : ContinuousOn dB s
  jetA : ∀ p ∈ frontier s, u.weightedRadial p = 0 ∧
    HasFDerivWithinAt u.weightedRadial (0 : ℝ × ℝ →L[ℝ] ℝ) s p
  jetB : ∀ p ∈ frontier s, u.weightedAxial p = 0 ∧
    HasFDerivWithinAt u.weightedAxial (0 : ℝ × ℝ →L[ℝ] ℝ) s p

/-- Integrate the weighted current on any nonnegative-radius horizontal cut
of a signed, bounded-above meridian. The reduced PDE is used only for positive
radius, with the axis value of the divergence following by continuity. -/
theorem integral_weightedMeridianCurrent_eq_zero {s : Set (ℝ × ℝ)} (hs : IsOpen s)
    {k L T z : ℝ} (hL : 0 ≤ L) (hz : z ≤ T)
    (hBound : ∀ p ∈ s, p.1 < L ∧ p.2 < T)
    {u : ReducedMeridianField ℂ s k} (J : WeightedMeridianCurrentDerivatives u) :
    (∫ r in 0..L, s.indicator u.weightedAxial (r, z)) = 0 := by
  have hcont : ContinuousOn (fun p => J.dA p (1, 0) + J.dB p (0, 1)) s :=
    (J.contA.clm_apply continuous_const.continuousOn).add (J.contB.clm_apply continuous_const.continuousOn)
  have hDiv : ∀ p ∈ s, 0 < p.1 → J.dA p (1, 0) + J.dB p (0, 1) = 0 := by
    rintro ⟨r, z'⟩ hp hr
    have h := meridionalCurrent_weighted_divergence_zero (u.derivRadial r z' hp hr)
      (u.derivRadialSecond r z' hp hr) (u.derivAxial r z' hp hr)
      (u.derivAxialSecond r z' hp hr) (u.equation r z' hp hr)
    change deriv (fun t => u.weightedRadial (t, z')) r +
      deriv (fun t => u.weightedAxial (r, t)) z' = 0 at h
    simpa only [deriv_meridian_radial (J.hasA (r, z') hp), deriv_meridian_axial (J.hasB (r, z') hp)] using h
  exact integral_axial_flux_eq_zero hs hL hz hBound J.hasA J.hasB J.jetA J.jetB
    (zeroOn_nonnegative_meridian_of_zeroOn_positive hs hcont hDiv)
    (fun t => by simp only [ReducedMeridianField.weightedRadial, zero_mul])

/-- For one complex physical combination `E+iO`, the equatorial current is
the real part of the complex pairing. The trace identities express odd
value zero and the even component's zero axial derivative. -/
theorem integral_complex_equatorial_pairing_eq_zero {s : Set (ℝ × ℝ)} (hs : IsOpen s)
    {k L T : ℝ} (hL : 0 ≤ L) (hT : 0 ≤ T) (hBound : ∀ p ∈ s, p.1 < L ∧ p.2 < T)
    {u : ReducedMeridianField ℂ s k} (J : WeightedMeridianCurrentDerivatives u)
    {E Oz : ℝ → ℂ}
    (hE : ∀ r : ℝ, (r, 0) ∈ s → u.value r 0 = E r)
    (hO : ∀ r : ℝ, (r, 0) ∈ s → u.axial r 0 = Complex.I * Oz r) :
    (∫ r in 0..L, s.indicator (fun p => p.1 * (conj (E p.1) * Oz p.1).re) (r, 0)) = 0 := by
  have h := integral_weightedMeridianCurrent_eq_zero hs hL hT hBound J
  have hIntegrand (r : ℝ) :
      s.indicator u.weightedAxial (r, 0) =
        s.indicator (fun p => p.1 * (conj (E p.1) * Oz p.1).re) (r, 0) := by
    by_cases hr : (r, 0) ∈ s
    · simp only [indicator_of_mem hr, ReducedMeridianField.weightedAxial, hE r hr, hO r hr,
        meridionalCurrentComponent_I_mul_right]
    · simp only [indicator_of_notMem hr]
  simpa only [hIntegrand] using h

/-- For a pair of real reduced solutions, zero odd standing field at the
equator gives the scalar equatorial pairing. Apply this to each of the
two real components of each parity to obtain four identities. -/
theorem integral_real_equatorial_pairing_eq_zero {s : Set (ℝ × ℝ)} (hs : IsOpen s)
    {k L T : ℝ} (hL : 0 ≤ L) (hT : 0 ≤ T) (hBound : ∀ p ∈ s, p.1 < L ∧ p.2 < T)
    (E O : ReducedMeridianField ℝ s k)
    (J : WeightedMeridianCurrentDerivatives (E.complexPair O))
    (hOdd : ∀ r : ℝ, (r, 0) ∈ s → O.value r 0 = 0) :
    (∫ r in 0..L, s.indicator (fun p => p.1 * E.value p.1 0 * O.axial p.1 0) (r, 0)) = 0 := by
  have h := integral_weightedMeridianCurrent_eq_zero hs hL hT hBound J
  have hIntegrand (r : ℝ) :
      s.indicator (E.complexPair O).weightedAxial (r, 0) =
        s.indicator (fun p => p.1 * E.value p.1 0 * O.axial p.1 0) (r, 0) := by
    by_cases hr : (r, 0) ∈ s
    · simp only [indicator_of_mem hr, ReducedMeridianField.weightedAxial, ReducedMeridianField.complexPair,
        hOdd r hr, meridionalCurrentComponent_mk, zero_mul, sub_zero, mul_assoc]
    · simp only [indicator_of_notMem hr]
  simpa only [hIntegrand] using h

/-- Apply the scalar identity independently to all four real even–odd
component pairs. Each pair uses its own complex current. -/
theorem integral_four_real_equatorial_pairings_eq_zero {s : Set (ℝ × ℝ)} (hs : IsOpen s)
    {k L T : ℝ} (hL : 0 ≤ L) (hT : 0 ≤ T) (hBound : ∀ p ∈ s, p.1 < L ∧ p.2 < T)
    (E O : Fin 2 → ReducedMeridianField ℝ s k)
    (J : ∀ i j, WeightedMeridianCurrentDerivatives ((E i).complexPair (O j)))
    (hOdd : ∀ (j : Fin 2) (r : ℝ), (r, 0) ∈ s → (O j).value r 0 = 0) :
    ∀ i j, (∫ r in 0..L, s.indicator (fun p => p.1 * (E i).value p.1 0 * (O j).axial p.1 0)
      (r, 0)) = 0 :=
  fun i j => integral_real_equatorial_pairing_eq_zero hs hL hT hBound (E i) (O j) (J i j) (hOdd j)

end InverseScattering
