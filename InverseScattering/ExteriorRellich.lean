module

public import InverseScattering.BallContinuation
public import InverseScattering.Helmholtz
public import InverseScattering.HelmholtzProjection
public import InverseScattering.MonomialCalculus
public import InverseScattering.PolynomialRellich
public import InverseScattering.RadialProjection
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.LinearCombination
import Mathlib.Analysis.Normed.Module.RCLike.Real

/-! # From equal far fields to equality in the common exterior

Both the Rellich argument and continuation use the projected ODEs for
classical Euclidean Helmholtz solutions.
-/

public section

open Filter Set Topology MeasureTheory
open scoped BigOperators Laplacian

set_option autoImplicit false

namespace InverseScattering

/-- The far-field amplitude of a spatial field with uniform observation over
the unit sphere. -/
@[expose] def HasPhysicalFarField (k : ℝ) (u : Space3 → ℂ) (a : UnitSphere3 → ℂ) : Prop :=
  HasFarField (atTop ×ˢ (⊤ : Filter UnitSphere3)) Prod.fst k
    (fun p => u (p.1 • (p.2 : Space3))) (a ∘ Prod.snd)

/-- The projection of a spatial field against a coordinate monomial on the
unit sphere, multiplied by radius as in the three-dimensional radial ODE. -/
noncomputable def normalizedMonomialMoment (u : Space3 → ℂ) (d : Fin 3 →₀ ℕ)
    (r : ℝ) : ℂ :=
  ∫ ω : UnitSphere3,
    unitSpherePolynomial (MvPolynomial.monomial d 1) ω •
      ((r : ℂ) * u (r • (ω : Space3))) ∂(volume : Measure Space3).toSphere

/-- The angular coordinate monomial used to test the field at radius `r`. -/
noncomputable def monomialTest (d : Fin 3 →₀ ℕ) : UnitSphere3 → ℝ :=
  unitSpherePolynomial (MvPolynomial.monomial d 1)

theorem normalizedMonomialMoment_eq_radius_smul (u : Space3 → ℂ) (d : Fin 3 →₀ ℕ) (r : ℝ) :
    normalizedMonomialMoment u d r = r • radialMoment (monomialTest d) u r :=
  (radius_smul_radialMoment_eq (monomialTest d) u r).symm

/-- The field equation after testing by one coordinate monomial and moving
the angular Laplacian onto that monomial. The radial derivatives are written
as integrals of the Euclidean derivatives. -/
def SatisfiesMonomialProjectionIdentity (k r : ℝ) (u : Space3 → ℂ) : Prop :=
  ∀ d : Fin 3 →₀ ℕ,
    (r : ℂ) ^ 2 * radialMomentSecond (monomialTest d) u r +
      2 * (r : ℂ) * radialMomentFirst (monomialTest d) u r +
      (((k : ℂ) ^ 2 * (r : ℂ) ^ 2) - (d.degree : ℂ) * ((d.degree : ℂ) + 1)) *
        radialMoment (monomialTest d) u r +
      (∑ i ∈ Finset.univ.filter (fun i => 2 ≤ d i),
        ((d i : ℂ) * ((d i : ℂ) - 1)) * radialMoment (monomialTest (d - Finsupp.single i 2)) u r) = 0

/-- The angular Laplacian of a coordinate monomial couples the field moment
only to moments of that monomial and of monomials two degrees lower. -/
theorem monomialProjectionIdentity_of_helmholtz {k r : ℝ} {u : Space3 → ℂ}
    (hPDE : ∀ ω : UnitSphere3, ContDiffAt ℝ 2 u (r • (ω : Space3)) ∧
        Δ u (r • (ω : Space3)) + (k : ℂ) ^ 2 * u (r • (ω : Space3)) = 0) :
    SatisfiesMonomialProjectionIdentity k r u := by
  intro d
  let p : Space3 → ℝ := ambientPolynomial (MvPolynomial.monomial d 1)
  let s : Finset (Fin 3) := Finset.univ.filter (fun i => 2 ≤ d i)
  let c (i : Fin 3) : ℝ := (d i : ℝ) * ((d i : ℝ) - 1)
  let q : ℝ := (d.degree : ℝ) * ((d.degree : ℝ) + 1)
  have hp (x : Space3) : ContDiffAt ℝ 2 p x :=
    (contDiff_ambientPolynomial _).contDiffAt.of_le (by decide)
  have hm (e : Fin 3 →₀ ℕ) (ω : UnitSphere3) :
      ambientPolynomial (MvPolynomial.monomial e 1) (ω : Space3) = monomialTest e ω := by
    simp only [monomialTest, unitSpherePolynomial_apply, ambientPolynomial]
  have hPoint (ω : UnitSphere3) : angularLaplacian3 p ω =
      (∑ i ∈ s, c i * monomialTest (d - Finsupp.single i 2) ω) - q * monomialTest d ω := by
    simpa only [angularLaplacian3, p, hm, s, c, q] using
      angular_laplacian_ambientMonomial d (ω : Space3)
        (by simpa only [one_smul] using norm_radialPoint 1 zero_le_one ω)
  have hSlice : Continuous (fun ω : UnitSphere3 => u (r • (ω : Space3))) :=
    continuous_iff_continuousAt.mpr fun ω =>
      (hPDE ω).1.continuousAt.comp (f := fun ω : UnitSphere3 => r • (ω : Space3))
        (continuous_radialPoint r).continuousAt
  let a (e : Fin 3 →₀ ℕ) (ω : UnitSphere3) : ℂ := monomialTest e ω • u (r • (ω : Space3))
  have ha (e : Fin 3 →₀ ℕ) : Integrable (a e) (volume : Measure Space3).toSphere := by
    have hc : Continuous (a e) :=
      (unitSpherePolynomial (MvPolynomial.monomial e 1)).continuous.smul hSlice
    exact hc.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  let b (i : Fin 3) : UnitSphere3 → ℂ := c i • a (d - Finsupp.single i 2)
  have hb (i : Fin 3) : Integrable (b i) (volume : Measure Space3).toSphere := (ha _).smul (c i)
  have hIntegral : radialMoment (fun ω => angularLaplacian3 p ω) u r =
      (∑ i ∈ s, c i • radialMoment (monomialTest (d - Finsupp.single i 2)) u r) -
        q • radialMoment (monomialTest d) u r := by
    unfold radialMoment
    have hEq (ω : UnitSphere3) :
        angularLaplacian3 p ω • u (r • (ω : Space3)) =
          (∑ i ∈ s, b i) ω - (q • a d) ω := by
      simp only [hPoint, sub_smul, Finset.sum_smul, mul_smul, Finset.sum_apply, b, a, Pi.smul_apply]
    rw [integral_congr_ae (Eventually.of_forall hEq)]
    simp only [Finset.sum_apply, Pi.smul_apply]
    have hq : Integrable (fun ω => q • a d ω) (volume : Measure Space3).toSphere := (ha d).smul q
    rw [integral_sub (integrable_finsetSum s fun i _ => hb i) hq,
      integral_finsetSum s (fun i _ => hb i)]
    simp only [b, a, Pi.smul_apply, integral_smul]
  have hProjected := helmholtz_radialMoment_eq hPDE (p := p) (fun x _ => hp x)
  have hpRestrict : (fun ω : UnitSphere3 => p ω) = monomialTest d := funext (hm d)
  rw [hpRestrict, hIntegral] at hProjected
  simp only [s, c, q, Complex.real_smul, Complex.ofReal_mul, Complex.ofReal_pow,
    Complex.ofReal_sub, Complex.ofReal_add, Complex.ofReal_natCast, Complex.ofReal_ofNat,
    Complex.ofReal_one] at hProjected
  linear_combination hProjected

/-- For a classical solution, differentiation under the integral and the
angular projection identity give the normalized radial moment system. -/
theorem polynomialMomentODE_of_monomialProjectionIdentity
    {k : ℝ} {I : Set ℝ} {u : Space3 → ℂ} (hI : IsOpen I) (hPos : I ⊆ Ioi 0)
    (hC : ∀ t ∈ I, ∀ ω : UnitSphere3, ContDiffAt ℝ 2 u (t • (ω : Space3)))
    (hProjection : ∀ r ∈ I, SatisfiesMonomialProjectionIdentity k r u) :
    ∃ dv, SatisfiesPolynomialMomentODEOn k I (normalizedMonomialMoment u) dv := by
  refine ⟨fun d r => radialMoment (monomialTest d) u r +
      r • radialMomentFirst (monomialTest d) u r, ?_⟩
  unfold SatisfiesPolynomialMomentODEOn
  intro d r hr
  have hp : Continuous (monomialTest d) := (unitSpherePolynomial (MvPolynomial.monomial d 1)).continuous
  have hfirst := hasDerivAt_radius_smul_radialMoment hI hr hp
    (fun t ht ω => (hC t ht ω).of_le (by decide))
  have hsecond := hasDerivAt_radialMoment_add_radius_smul_first hI hr hp hC
  refine ⟨?_, hsecond.congr_deriv ?_⟩
  · rw [funext (normalizedMonomialMoment_eq_radius_smul u d)]
    exact hfirst
  have hr0 : (r : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr (mem_Ioi.mp (hPos hr)).ne'
  simp only [normalizedMonomialMoment_eq_radius_smul, Complex.real_smul, Complex.ofReal_ofNat,
    Complex.ofReal_sub, Complex.ofReal_pow, Complex.ofReal_div, Complex.ofReal_mul,
    Complex.ofReal_add, Complex.ofReal_natCast, Complex.ofReal_one]
  have hsum :
      (∑ i ∈ Finset.univ.filter (fun i => 2 ≤ d i),
        ((d i : ℂ) * ((d i : ℂ) - 1)) *
          ((r : ℂ) * radialMoment (monomialTest (d - Finsupp.single i 2)) u r)) =
      (r : ℂ) * (∑ i ∈ Finset.univ.filter (fun i => 2 ≤ d i),
        ((d i : ℂ) * ((d i : ℂ) - 1)) * radialMoment (monomialTest (d - Finsupp.single i 2)) u r) := by
    rw [Finset.mul_sum]
    exact Finset.sum_congr rfl fun _ _ => by ring
  rw [hsum]
  field_simp [hr0]
  linear_combination hProjection r hr d

/-- The Helmholtz equation on the sampled points of an open interval of
positive radii yields the normalized monomial-moment equations. -/
theorem polynomialMomentODE_of_helmholtz
    {k : ℝ} {I : Set ℝ} {u : Space3 → ℂ} (hI : IsOpen I) (hPos : I ⊆ Ioi 0)
    (hPDE : ∀ r ∈ I, ∀ ω : UnitSphere3, ContDiffAt ℝ 2 u (r • (ω : Space3)) ∧
      Δ u (r • (ω : Space3)) + (k : ℂ) ^ 2 * u (r • (ω : Space3)) = 0) :
    ∃ dv, SatisfiesPolynomialMomentODEOn k I (normalizedMonomialMoment u) dv :=
  polynomialMomentODE_of_monomialProjectionIdentity hI hPos
    (fun r hr ω => (hPDE r hr ω).1)
    (fun r hr => monomialProjectionIdentity_of_helmholtz (hPDE r hr))

private theorem eq_zero_of_normalizedMonomialMoments {u : Space3 → ℂ} {x : Space3}
    (hr : 0 < ‖x‖)
    (hSlice : Continuous (fun ω : UnitSphere3 => u (‖x‖ • (ω : Space3))))
    (hZero : ∀ d, normalizedMonomialMoment u d ‖x‖ = 0) : u x = 0 := by
  let ω : UnitSphere3 := ⟨‖x‖⁻¹ • x, by
    rw [Metric.mem_sphere, dist_zero_right, norm_smul_of_nonneg (inv_nonneg.mpr hr.le),
      inv_mul_cancel₀ hr.ne']⟩
  have hf := eq_zero_of_unitSphere_monomial_moments (volume : Measure Space3).toSphere
    (continuous_const.mul hSlice :
      Continuous (fun ω : UnitSphere3 => (‖x‖ : ℂ) * u (‖x‖ • (ω : Space3)))) hZero
  have hxPolar : ‖x‖ • (ω : Space3) = x := by
    change ‖x‖ • ‖x‖⁻¹ • x = x
    rw [smul_smul, mul_inv_cancel₀ hr.ne', one_smul]
  have hmul : (‖x‖ : ℂ) * u x = 0 := by
    have h := congrFun hf ω
    change (‖x‖ : ℂ) * u (‖x‖ • (ω : Space3)) = 0 at h
    rwa [hxPolar] at h
  exact (mul_eq_zero.mp hmul).resolve_left (Complex.ofReal_ne_zero.mpr hr.ne')

/-- Rellich's conclusion outside a ball once the Euclidean field is shown to
satisfy the projected ODE for its normalized monomial moments. -/
theorem eqOn_zero_of_surfaceDecay_of_polynomialMomentODE
    {k R : ℝ} {u : Space3 → ℂ} {dv : (Fin 3 →₀ ℕ) → ℝ → ℂ}
    (hk : 0 < k) (hR : 0 ≤ R) (hm : Measurable u)
    (hu : ContinuousOn u {x | R < ‖x‖})
    (hODE : SatisfiesPolynomialMomentODE k R (normalizedMonomialMoment u) dv)
    (hDecay : Tendsto (fun r => ∫ x, ‖u x‖ ^ 2 ∂sphereAreaMeasure r) atTop (𝓝 0)) :
    EqOn u 0 {x | R < ‖x‖} := by
  have hSlice (r : ℝ) (hr : R < r) :
      Continuous (fun ω : UnitSphere3 => u (r • (ω : Space3))) := by
    refine hu.comp_continuous (continuous_radialPoint r) ?_
    intro ω
    simpa only [mem_ofPred_eq, norm_radialPoint r (hR.trans hr.le) ω] using hr
  have hlim (d : Fin 3 →₀ ℕ) : Tendsto (normalizedMonomialMoment u d) atTop (𝓝 0) := by
    exact sphericalProjection_tendsto_zero_of_sphereIntegral hm
      (unitSpherePolynomial (MvPolynomial.monomial d 1)).continuous
      ((eventually_gt_atTop R).mono fun r hr => hSlice r hr) hDecay
  have hZero := polynomialMoments_eq_zero_of_tendsto_zero hk hR hODE hlim
  intro x hx
  exact eq_zero_of_normalizedMonomialMoments (hR.trans_lt hx) (hSlice ‖x‖ hx)
    (fun d => hZero d ‖x‖ hx)

/-- Rellich's lemma on the exterior of a ball in three dimensions. -/
theorem eqOn_zero_of_surfaceDecay_of_helmholtz {k R : ℝ} {u : Space3 → ℂ}
    (hk : 0 < k) (hR : 0 ≤ R) (hm : Measurable u)
    (hu : SolvesHelmholtzOn k u {x | R < ‖x‖})
    (hDecay : Tendsto (fun r => ∫ x, ‖u x‖ ^ 2 ∂sphereAreaMeasure r) atTop (𝓝 0)) :
    EqOn u 0 {x | R < ‖x‖} := by
  have hPDE := hu
  unfold SolvesHelmholtzOn at hPDE
  have hSample (r : ℝ) (hr : r ∈ Ioi R) (ω : UnitSphere3) :
      r • (ω : Space3) ∈ {x | R < ‖x‖} := by
    have hrr : R < r := mem_Ioi.mp hr
    rw [mem_ofPred_eq, norm_radialPoint r (hR.trans hrr.le) ω]
    exact hrr
  obtain ⟨dw, hODE⟩ := polynomialMomentODE_of_helmholtz (I := Ioi R) isOpen_Ioi
    (fun _ hr => hR.trans_lt (mem_Ioi.mp hr))
    (fun r hr ω => hPDE _ (hSample r hr ω))
  exact eqOn_zero_of_surfaceDecay_of_polynomialMomentODE hk hR hm hu.continuousOn hODE hDecay

private theorem eqOn_zero_of_helmholtz_ball_origin {k T : ℝ} {u : Space3 → ℂ}
    (hk : 0 < k) (hT : 0 < T) (hu : SolvesHelmholtzOn k u (Metric.ball 0 T))
    (hNear : ∀ᶠ x in 𝓝 (0 : Space3), u x = 0) : EqOn u 0 (Metric.ball 0 T) := by
  obtain ⟨δ, hδ, hSmall⟩ := Metric.mem_nhds_iff.mp hNear
  let ρ : ℝ := min δ T / 2
  have hρ : 0 < ρ := half_pos (lt_min hδ hT)
  have hρδ : ρ < δ := (half_lt_self (lt_min hδ hT)).trans_le (min_le_left _ _)
  have hρT : ρ < T := (half_lt_self (lt_min hδ hT)).trans_le (min_le_right _ _)
  have hSample (r : ℝ) (hr : r ∈ Ioo 0 T) (ω : UnitSphere3) :
      r • (ω : Space3) ∈ Metric.ball (0 : Space3) T := by
    simp only [Metric.mem_ball, dist_zero_right, norm_radialPoint r hr.1.le ω]
    exact hr.2
  have hPDE := hu
  unfold SolvesHelmholtzOn at hPDE
  obtain ⟨dv, hODE⟩ := polynomialMomentODE_of_helmholtz (I := Ioo 0 T) isOpen_Ioo
    (fun _ hr => (mem_Ioo.mp hr).1)
    (fun r hr ω => hPDE _ (hSample r hr ω))
  unfold SatisfiesPolynomialMomentODEOn at hODE
  have hMomSmall (d : Fin 3 →₀ ℕ) (r : ℝ) (hr : r ∈ Ioo 0 δ) :
      normalizedMonomialMoment u d r = 0 := by
    unfold normalizedMonomialMoment
    have hz (ω : UnitSphere3) : u (r • (ω : Space3)) = 0 :=
      hSmall (by simpa only [Metric.mem_ball, dist_zero_right, norm_radialPoint r hr.1.le ω]
        using hr.2)
    simp only [hz, mul_zero, smul_zero, integral_zero]
  have hDeriv0 (d : Fin 3 →₀ ℕ) : dv d ρ = 0 := by
    have he : normalizedMonomialMoment u d =ᶠ[𝓝 ρ] fun _ => 0 :=
      (isOpen_Ioo.eventually_mem ⟨hρ, hρδ⟩).mono fun r hr => hMomSmall d r hr
    exact (hODE d ρ ⟨hρ, hρT⟩).1.unique ((hasDerivAt_const ρ (0 : ℂ)).congr_of_eventuallyEq he)
  have hZero := polynomialMoments_eq_zero_of_initial_data (r₁ := T) hk hρ
    (fun d r hr => hODE d r ⟨hρ.trans_le hr.1, hr.2⟩)
    (fun d => hMomSmall d ρ ⟨hρ, hρδ⟩) hDeriv0
  intro x hx
  have hxT : ‖x‖ < T := by simpa only [Metric.mem_ball, dist_zero_right] using hx
  by_cases hsmall : ‖x‖ < ρ
  · exact hSmall (by simpa only [Metric.mem_ball, dist_zero_right] using hsmall.trans hρδ)
  · have hxρ := le_of_not_gt hsmall
    have hxPos := hρ.trans_le hxρ
    have hc := hu.continuousOn.comp_continuous (continuous_radialPoint ‖x‖)
      (fun ω => hSample ‖x‖ ⟨hxPos, hxT⟩ ω)
    exact eq_zero_of_normalizedMonomialMoments hxPos hc (fun d => hZero d ‖x‖ ⟨hxρ, hxT⟩)

/-- A classical Helmholtz solution vanishing near a point of a connected
open region vanishes throughout it. Local balls use the same moment system
as the exterior argument, with zero initial data at a positive radius. -/
theorem eqOn_zero_of_helmholtz_of_eventuallyEq_zero {k : ℝ} {U : Set Space3}
    {u : Space3 → ℂ} {x₀ : Space3} (hk : 0 < k) (hOpen : IsOpen U) (hU : IsPreconnected U)
    (hu : SolvesHelmholtzOn k u U) (hx₀ : x₀ ∈ U) (hzero : ∀ᶠ x in 𝓝 x₀, u x = 0) :
    EqOn u 0 U := by
  apply eqOn_zero_of_ball_continuation hOpen hU hx₀ hzero
  intro c T hT hBall hNear
  have hEq := hu
  unfold SolvesHelmholtzOn at hEq
  have hTranslated : SolvesHelmholtzOn k (fun x => u (c + x)) (Metric.ball 0 T) := by
    unfold SolvesHelmholtzOn
    intro y hy
    have hy' : c + y ∈ Metric.ball c T := by
      simpa only [Metric.mem_ball, dist_eq_norm, add_sub_cancel_left, sub_zero] using hy
    obtain ⟨hC, hPDE⟩ := hEq _ (hBall hy')
    exact ⟨contDiffAt_translate hC, by rwa [laplacian_translate]⟩
  have hMap : Tendsto (fun x : Space3 => c + x) (𝓝 0) (𝓝 c) := by
    have hc : Continuous (fun x : Space3 => c + x) := continuous_const.add continuous_id
    simpa only [add_zero] using (hc.continuousAt (x := 0)).tendsto
  have hLocal := eqOn_zero_of_helmholtz_ball_origin hk hT hTranslated (hMap.eventually hNear)
  intro x hx
  have hx' : x - c ∈ Metric.ball (0 : Space3) T := by
    simpa only [Metric.mem_ball, dist_zero_right, dist_eq_norm, sub_zero] using hx
  have h := hLocal hx'
  change u (c + (x - c)) = 0 at h
  simpa only [add_comm c, sub_add_cancel, Pi.zero_apply] using h

private theorem eqOn_of_same_physicalFarField_of_measurable
    {k R : ℝ} {u v : Space3 → ℂ} {a : UnitSphere3 → ℂ} {U : Set Space3}
    (hk : 0 < k) (hR : 0 ≤ R) (hOpen : IsOpen U) (hU : IsPreconnected U)
    (hExterior : {x | R < ‖x‖} ⊆ U)
    (hu : SolvesHelmholtzOn k u U) (hv : SolvesHelmholtzOn k v U)
    (hum : Measurable u) (hvm : Measurable v)
    (huf : HasPhysicalFarField k u a) (hvf : HasPhysicalFarField k v a) :
    EqOn u v U := by
  have hDifference := (hu.sub hv).mono hExterior
  have hDecay := sphereIntegral_tendsto_zero_of_same_farField hum hvm huf hvf
  have hzero := eqOn_zero_of_surfaceDecay_of_helmholtz hk hR (hum.sub hvm) hDifference hDecay
  obtain ⟨x₀, hx₀⟩ := exists_norm_eq Space3 (c := R + 1) (add_nonneg hR zero_le_one)
  have hx₀out : x₀ ∈ {x : Space3 | R < ‖x‖} := by
    simp only [mem_ofPred_eq, hx₀, lt_add_one]
  have hOutOpen : IsOpen {x : Space3 | R < ‖x‖} := isOpen_lt continuous_const continuous_norm
  have hx₀near : ∀ᶠ x in 𝓝 x₀, (u - v) x = 0 := (hOutOpen.eventually_mem hx₀out).mono
    (fun _ hx => hzero hx)
  have hAll := eqOn_zero_of_helmholtz_of_eventuallyEq_zero hk hOpen hU (hu.sub hv)
    (hExterior hx₀out) hx₀near
  intro x hx
  exact sub_eq_zero.mp (hAll hx)

/-- Equal physical far fields imply equality on the connected common exterior
for classical Helmholtz solutions. The fields may be arbitrary on the
complement of the exterior. -/
theorem eqOn_of_same_physicalFarField
    {k R : ℝ} {u v : Space3 → ℂ} {a : UnitSphere3 → ℂ} {U : Set Space3}
    (hk : 0 < k) (hR : 0 ≤ R) (hOpen : IsOpen U) (hU : IsPreconnected U)
    (hExterior : {x | R < ‖x‖} ⊆ U)
    (hu : SolvesHelmholtzOn k u U) (hv : SolvesHelmholtzOn k v U)
    (huf : HasPhysicalFarField k u a) (hvf : HasPhysicalFarField k v a) :
    EqOn u v U := by
  classical
  have hExtend (w : Space3 → ℂ) (hw : SolvesHelmholtzOn k w U)
      (hFar : HasPhysicalFarField k w a) :
      SolvesHelmholtzOn k (U.piecewise w 0) U ∧
        Measurable (U.piecewise w 0) ∧ HasPhysicalFarField k (U.piecewise w 0) a := by
    refine ⟨?_, hw.continuousOn.measurable_piecewise continuous_const.continuousOn
      hOpen.measurableSet, ?_⟩
    · unfold SolvesHelmholtzOn at hw ⊢
      intro x hx
      have he : U.piecewise w 0 =ᶠ[𝓝 x] w :=
        (hOpen.eventually_mem hx).mono fun _ hy => piecewise_eq_of_mem U w 0 hy
      obtain ⟨hDiff, hPDE⟩ := hw x hx
      refine ⟨hDiff.congr_of_eventuallyEq he, ?_⟩
      rw [(InnerProductSpace.laplacian_congr_nhds he).eq_of_nhds, he.eq_of_nhds]
      exact hPDE
    · unfold HasPhysicalFarField at hFar ⊢
      apply hFar.congr_field
      have hrad : ∀ᶠ p : ℝ × UnitSphere3 in atTop ×ˢ (⊤ : Filter UnitSphere3), R < p.1 :=
        tendsto_fst.eventually (eventually_gt_atTop R)
      filter_upwards [hrad] with p hp
      have hmem : p.1 • (p.2 : Space3) ∈ U :=
        hExterior (by simpa only [mem_ofPred_eq, norm_radialPoint p.1 (hR.trans hp.le) p.2]
          using hp)
      exact (piecewise_eq_of_mem U w 0 hmem).symm
  obtain ⟨hu', hum, huf'⟩ := hExtend u hu huf
  obtain ⟨hv', hvm, hvf'⟩ := hExtend v hv hvf
  have hEq := eqOn_of_same_physicalFarField_of_measurable hk hR hOpen hU hExterior
    hu' hv' hum hvm huf' hvf'
  intro x hx
  simpa only [piecewise_eq_of_mem U u 0 hx, piecewise_eq_of_mem U v 0 hx] using hEq hx

end InverseScattering
