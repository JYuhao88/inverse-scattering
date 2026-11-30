module

public import InverseScattering.HelmholtzProjection
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.InnerProductSpace.Calculus
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Tactic.LinearCombination

/-! # The spherical mean of a classical three-dimensional Helmholtz solution -/

public noncomputable section

open MeasureTheory Set
open scoped Laplacian RealInnerProductSpace

set_option autoImplicit false

namespace InverseScattering

/-- The order-zero angular average, without dividing by sphere area. -/
@[expose] def helmholtzSphericalMoment (u : Space3 → ℂ) (r : ℝ) : ℂ :=
  radialMoment (fun _ => 1) u r

private theorem helmholtzSphericalMoment_zero (u : Space3 → ℂ) :
    helmholtzSphericalMoment u 0 = ((volume : Measure Space3).toSphere.real univ) • u 0 := by
  simp [helmholtzSphericalMoment, radialMoment]

/-- The normalized zeroth spherical moment solves the constant-coefficient
one-dimensional oscillator at every positive radius contained in the ball.
The two derivative functions also exist at radius zero by integration. -/
theorem hasDerivAt_helmholtzSphericalMoment_oscillator
    {k R : ℝ} {u : Space3 → ℂ} (hu : SolvesHelmholtzOn k u (Metric.ball 0 R)) :
    ∃ v : ℝ → ℂ, v 0 = helmholtzSphericalMoment u 0 ∧
      (∀ r ∈ Ioo (-R) R, HasDerivAt (fun t => t • helmholtzSphericalMoment u t) (v r) r) ∧
      (∀ r ∈ Ioo (-R) R, DifferentiableAt ℝ v r) ∧
      (∀ r ∈ Ioo 0 R,
        HasDerivAt v (-(k ^ 2 • (r • helmholtzSphericalMoment u r))) r) := by
  let v (r : ℝ) := helmholtzSphericalMoment u r +
    r • radialMomentFirst (fun _ => 1) u r
  have hP (r : ℝ) (hr : r ∈ Ioo (-R) R) (ω : UnitSphere3) :
      r • (ω : Space3) ∈ Metric.ball (0 : Space3) R := by
    have hn : ‖(ω : Space3)‖ = 1 := by
      simpa only [Metric.mem_sphere, dist_zero_right] using ω.property
    rw [Metric.mem_ball, dist_zero_right, norm_smul, hn, mul_one, Real.norm_eq_abs, abs_lt]
    exact hr
  have hC (r : ℝ) (hr : r ∈ Ioo (-R) R) (ω : UnitSphere3) :
      ContDiffAt ℝ 2 u (r • (ω : Space3)) := (hu _ (hP r hr ω)).1
  have hv (r : ℝ) (hr : r ∈ Ioo (-R) R) :
      HasDerivAt v ((2 : ℝ) • radialMomentFirst (fun _ => 1) u r +
         r • radialMomentSecond (fun _ => 1) u r) r :=
    hasDerivAt_radialMoment_add_radius_smul_first isOpen_Ioo hr continuous_const hC
  refine ⟨v, by simp [v], fun r hr => ?_, fun r hr => (hv r hr).differentiableAt, ?_⟩
  · exact hasDerivAt_radius_smul_radialMoment isOpen_Ioo hr continuous_const
      (fun t ht ω => (hC t ht ω).of_le (by decide))
  · intro r hr
    have hr' : r ∈ Ioo (-R) R := ⟨(neg_lt_zero.mpr (hr.1.trans hr.2)).trans hr.1, hr.2⟩
    have har : angularLaplacian3 (fun _ : Space3 => (1 : ℝ)) = 0 := by
      have hConst (i j : Fin 3) : angularDerivative i j (fun _ : Space3 => (1 : ℝ)) = 0 := by
        funext x
        simp [angularDerivative]
      funext x
      simp [angularLaplacian3, hConst, angularDerivative]
    have h := helmholtz_radialMoment_eq (p := fun _ : Space3 => (1 : ℝ))
      (fun ω => hu _ (hP r hr' ω)) (fun _ _ => contDiffAt_const)
    rw [har] at h
    have hZero : radialMoment (fun _ : UnitSphere3 => (0 : ℝ)) u r = 0 := by
      simp [radialMoment]
    change r ^ 2 • radialMomentSecond (fun _ => 1) u r +
        (2 * r) • radialMomentFirst (fun _ => 1) u r +
        (k ^ 2 * r ^ 2) • helmholtzSphericalMoment u r +
        radialMoment (fun _ : UnitSphere3 => (0 : ℝ)) u r = 0 at h
    rw [hZero, add_zero] at h
    apply (hv r hr').congr_deriv
    have hfactor :
        r • ((2 : ℝ) • radialMomentFirst (fun _ => 1) u r +
          r • radialMomentSecond (fun _ => 1) u r +
          k ^ 2 • (r • helmholtzSphericalMoment u r)) = 0 := by
      convert h using 1
      module
    have hSum := (smul_eq_zero.mp hfactor).resolve_left hr.1.ne'
    exact eq_neg_of_add_eq_zero_left hSum

/-- On a centered ball, the normalized angular average is the central value
times the explicit sine factor and the mass of the unit sphere. -/
theorem helmholtzSphericalMoment_eq_sin
    {k R r : ℝ} {u : Space3 → ℂ} (hk : 0 < k)
    (hu : SolvesHelmholtzOn k u (Metric.ball 0 R)) (hr : r ∈ Ioo 0 R) :
    r • helmholtzSphericalMoment u r =
      (Real.sin (k * r) / k) • (((volume : Measure Space3).toSphere.real univ) • u 0) := by
  obtain ⟨v, hv0, hDeriv, hVDiff, hV⟩ := hasDerivAt_helmholtzSphericalMoment_oscillator hu
  let C := helmholtzSphericalMoment u 0
  let y (t : ℝ) := t • helmholtzSphericalMoment u t
  let y₀ (t : ℝ) := (Real.sin (k * t) / k) • C
  let v₀ (t : ℝ) := Real.cos (k * t) • C
  have hy₀ (t : ℝ) : HasDerivAt y₀ (v₀ t) t := by
    have hSin := ((Real.hasDerivAt_sin (k * t)).comp t ((hasDerivAt_id' t).const_mul k)).div_const k
    simpa [y₀, v₀, Function.comp_def, hk.ne'] using hSin.smul_const C
  have hv₀ (t : ℝ) : HasDerivAt v₀ (-(k ^ 2 • y₀ t)) t := by
    have hCos := (Real.hasDerivAt_cos (k * t)).comp t ((hasDerivAt_id' t).const_mul k)
    have h : HasDerivAt v₀ ((-Real.sin (k * t) * k) • C) t := by
      simpa [v₀, Function.comp_def] using hCos.smul_const C
    apply h.congr_deriv
    simp only [y₀, smul_smul, ← neg_smul]
    congr 1
    field_simp [hk.ne']
  let Y := y - y₀
  let V := v - v₀
  have hY (t : ℝ) (ht : t ∈ Ioo (-R) R) : HasDerivAt Y (V t) t :=
    (hDeriv t ht).sub (hy₀ t)
  have hV' (t : ℝ) (ht : t ∈ Ioo 0 R) : HasDerivAt V (-(k ^ 2 • Y t)) t := by
    change HasDerivAt (v - v₀) (-(k ^ 2 • (y t - y₀ t))) t
    rw [smul_sub, neg_sub]
    simpa only [sub_eq_add_neg, neg_neg, add_comm]
      using (hV t ht).sub (hv₀ t)
  let E (t : ℝ) := ‖V t‖ ^ 2 + k ^ 2 * ‖Y t‖ ^ 2
  have hI (t : ℝ) (ht : t ∈ Icc 0 r) : t ∈ Ioo (-R) R :=
    ⟨(neg_lt_zero.mpr (hr.1.trans hr.2)).trans_le ht.1, ht.2.trans_lt hr.2⟩
  have hCont : ContinuousOn E (Icc 0 r) := by
    intro t ht
    have hVc : ContinuousAt V t := (hVDiff t (hI t ht)).continuousAt.sub (hv₀ t).continuousAt
    exact ((hVc.norm.pow 2).add
      ((hY t (hI t ht)).continuousAt.norm.pow 2 |>.const_mul (k ^ 2))).continuousWithinAt
  have hE (t : ℝ) (ht : t ∈ Ioo 0 r) : HasDerivAt E 0 t := by
    have h := (hV' t ⟨ht.1, ht.2.trans hr.2⟩).norm_sq.add
      ((hY t (hI t ⟨ht.1.le, ht.2.le⟩)).norm_sq.const_mul (k ^ 2))
    convert h using 1
    rw [inner_neg_right, real_inner_smul_right, real_inner_comm (Y t) (V t)]
    ring
  have hE0 : E 0 = 0 := by
    simp [E, V, Y, y, y₀, v₀, C, hv0]
  obtain ⟨s, hs, hSlope⟩ := exists_hasDerivAt_eq_slope E (fun _ => 0) hr.1 hCont hE
  have hEr : E r = 0 := by
    simpa [hE0, hr.1.ne'] using hSlope.symm
  have hYr : Y r = 0 := by
    by_contra hy
    have hp : 0 < k ^ 2 * ‖Y r‖ ^ 2 :=
      mul_pos (pow_pos hk _) (pow_pos (norm_pos_iff.mpr hy) _)
    have hPos : 0 < E r := add_pos_of_nonneg_of_pos (sq_nonneg _) hp
    exact hPos.ne' hEr
  have hh : y r = y₀ r := sub_eq_zero.mp hYr
  simpa only [y, y₀, C, helmholtzSphericalMoment_zero] using hh

end InverseScattering
