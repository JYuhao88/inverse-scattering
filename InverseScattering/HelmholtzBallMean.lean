module

public import InverseScattering.HelmholtzInteriorSmooth
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Sinc
import InverseScattering.RadialDilation
import Mathlib.MeasureTheory.Group.Measure

/-! # The ball mean identity for classical Helmholtz fields in three dimensions -/

public noncomputable section

open MeasureTheory Set
open scoped ENNReal

set_option autoImplicit false

namespace InverseScattering

/-- The scalar reproducing coefficient for a ball of radius \(b\). -/
@[expose] def helmholtzBallCoefficient (k b : ℝ) : ℝ :=
  ∫ y in Metric.ball (0 : Space3) b, Real.sinc (k * ‖y‖)

private theorem integrableOn_sinc_ball (k b : ℝ) :
    IntegrableOn (fun y : Space3 => Real.sinc (k * ‖y‖)) (Metric.ball 0 b) :=
  (ContinuousOn.integrableOn_compact (isCompact_closedBall (0 : Space3) b)
    (Real.continuous_sinc.comp (continuous_const.mul continuous_norm)).continuousOn).mono_set
    Metric.ball_subset_closedBall

/-- A classical Helmholtz field is reproduced by integration over a ball,
up to a scalar independent of the center. The closed-ball containment
ensures integrability without any additional growth requirement. -/
theorem SolvesHelmholtzOn.integral_ball_eq_smul
    {k b : ℝ} {U : Set Space3} {u : Space3 → ℂ} {x : Space3}
    (hu : SolvesHelmholtzOn k u U) (hk : 0 < k) (hBall : Metric.closedBall x b ⊆ U) :
    (∫ y in Metric.ball x b, u y) = helmholtzBallCoefficient k b • u x := by
  let v (y : Space3) := u (x + y)
  have hLoc (y : Space3) (hy : y ∈ Metric.closedBall (0 : Space3) b) : x + y ∈ U := by
    apply hBall
    simpa [Metric.mem_closedBall, dist_eq_norm] using hy
  have hV : SolvesHelmholtzOn k v (Metric.closedBall 0 b) := by
    intro y hy
    have h := hu _ (hLoc y hy)
    exact ⟨contDiffAt_translate h.1, by simpa only [v, laplacian_translate] using h.2⟩
  have hVBall := hV.mono (V := Metric.ball 0 b) Metric.ball_subset_closedBall
  let B := Metric.ball (0 : Space3) b
  let f (y : Space3) := v y - Real.sinc (k * ‖y‖) • u x
  have hIntV : IntegrableOn v B :=
    (hV.continuousOn.integrableOn_compact (isCompact_closedBall 0 b)).mono_set
      Metric.ball_subset_closedBall
  have hIntC : IntegrableOn (fun y : Space3 => Real.sinc (k * ‖y‖) • u x) B :=
    (integrableOn_sinc_ball k b).smul_const (u x)
  have hIntF : Integrable (B.indicator f) volume :=
    (integrable_indicator_iff Metric.isOpen_ball.measurableSet).mpr (hIntV.sub hIntC)
  have hZero := integral_eq_zero_of_spherical_integrals hIntF (by
    intro r hr
    by_cases hrb : r < b
    · have hRadius (dir : UnitSphere3) : (r • (dir : Space3)) ∈ B := by
        simpa only [B, Metric.mem_ball, dist_zero_right, norm_radialPoint r hr.le dir] using hrb
      have hMean := helmholtzSphericalMoment_eq_sin hk hVBall (r := r) ⟨hr, hrb⟩
      have hMean' :
          (∫ dir : UnitSphere3, v (r • (dir : Space3)) ∂(volume : Measure Space3).toSphere) =
          ((volume : Measure Space3).toSphere.real univ) • (Real.sinc (k * r) • u x) := by
        apply (smul_right_inj hr.ne').mp
        have hcoef : r * (Real.sin (k * r) / (k * r)) = Real.sin (k * r) / k := by
          field_simp [hk.ne', hr.ne']
        rw [smul_comm r ((volume : Measure Space3).toSphere.real univ), smul_smul r,
          Real.sinc_of_ne_zero (mul_ne_zero hk.ne' hr.ne'), hcoef, smul_comm]
        simpa [helmholtzSphericalMoment, radialMoment, v] using hMean
      have hEq (dir : UnitSphere3) : B.indicator f (r • (dir : Space3)) =
          v (r • (dir : Space3)) - Real.sinc (k * r) • u x := by
        simp only [indicator_of_mem (hRadius dir), f, norm_radialPoint r hr.le dir]
      simp_rw [hEq]
      rw [integral_sub, hMean', integral_const, sub_self]
      · have hS : Continuous (fun dir : UnitSphere3 => v (r • (dir : Space3))) :=
          hVBall.continuousOn.comp_continuous (continuous_radialPoint r) hRadius
        exact hS.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
      · exact integrable_const _
    · apply integral_eq_zero_of_ae
      exact Filter.Eventually.of_forall fun dir => by
        apply indicator_of_notMem
        simpa only [B, Metric.mem_ball, dist_zero_right, norm_radialPoint r hr.le dir] using hrb)
  rw [integral_indicator Metric.isOpen_ball.measurableSet, show f = _ from rfl,
    integral_sub hIntV hIntC, integral_smul_const] at hZero
  have hTranslate : (∫ y in B, v y) = ∫ y in Metric.ball x b, u y := by
    have hPre : (fun y : Space3 => x + y) ⁻¹' Metric.ball x b = B := by
      ext y
      simp [B, Metric.mem_ball, dist_eq_norm]
    have hPres := measurePreserving_add_left (volume : Measure Space3) x
    simpa only [hPre, v] using
      hPres.setIntegral_preimage_emb (Homeomorph.addLeft x).measurableEmbedding u (Metric.ball x b)
  rw [hTranslate] at hZero
  exact (sub_eq_zero.mp hZero : _)

/-- Reproduction at every moving center in a set with a common admissible
closed-ball radius. -/
theorem SolvesHelmholtzOn.eqOn_integral_ball_smul
    {k b : ℝ} {U S : Set Space3} {u : Space3 → ℂ}
    (hu : SolvesHelmholtzOn k u U) (hk : 0 < k)
    (hBall : ∀ x ∈ S, Metric.closedBall x b ⊆ U) :
    EqOn (fun x => ∫ y in Metric.ball x b, u y)
      (fun x => helmholtzBallCoefficient k b • u x) S :=
  fun x hx => hu.integral_ball_eq_smul hk (hBall x hx)

/-- For short radii the reproducing coefficient is at least half the
volume, with the cutoff \(kb \le \pi/3\). -/
theorem helmholtzBallCoefficient_ge_half_volume {k b : ℝ}
    (hk : 0 ≤ k) (hkb : k * b ≤ Real.pi / 3) :
    (volume : Measure Space3).real (Metric.ball 0 b) / 2 ≤ helmholtzBallCoefficient k b := by
  have hC : IntegrableOn (fun _ : Space3 => (1 / 2 : ℝ)) (Metric.ball 0 b) :=
    integrableOn_const (measure_ball_lt_top : volume (Metric.ball (0 : Space3) b) < ∞).ne
  have h := setIntegral_mono_on hC (integrableOn_sinc_ball k b)
    Metric.isOpen_ball.measurableSet
    (fun y hy => by
      have ht : 0 ≤ k * ‖y‖ := mul_nonneg hk (norm_nonneg y)
      have htb : k * ‖y‖ ≤ Real.pi / 3 :=
        (mul_le_mul_of_nonneg_left (by simpa using (Metric.mem_ball.mp hy).le) hk).trans hkb
      have hcos := Real.cos_le_cos_of_nonneg_of_le_pi ht (by linarith [Real.pi_pos]) htb
      rw [Real.cos_pi_div_three] at hcos
      exact hcos.trans (Real.cos_le_sinc (by rw [abs_of_nonneg ht]; linarith [Real.pi_pos])))
  simpa [helmholtzBallCoefficient, setIntegral_const, smul_eq_mul, div_eq_mul_inv] using h

/-- The reproducing coefficient is strictly positive at each positive
radius satisfying the short-radius condition. -/
theorem helmholtzBallCoefficient_pos {k b : ℝ}
    (hk : 0 ≤ k) (hb : 0 < b) (hkb : k * b ≤ Real.pi / 3) :
    0 < helmholtzBallCoefficient k b := by
  have hvol : 0 < (volume : Measure Space3).real (Metric.ball 0 b) :=
    ENNReal.toReal_pos (Metric.measure_ball_pos volume (0 : Space3) hb).ne'
      (measure_ball_lt_top : volume (Metric.ball (0 : Space3) b) < ∞).ne
  exact (half_pos hvol).trans_le (helmholtzBallCoefficient_ge_half_volume hk hkb)

end InverseScattering
