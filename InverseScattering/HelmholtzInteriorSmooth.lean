module

public import InverseScattering.HelmholtzSphericalMean
import InverseScattering.HelmholtzSymmetry
import Mathlib.Analysis.Calculus.BumpFunction.Convolution
import Mathlib.Analysis.SpecialFunctions.SmoothTransition
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Sinc

/-! # Interior smoothness of classical Helmholtz fields by radial convolution -/

public noncomputable section

open Set Filter Topology MeasureTheory
open scoped Convolution ContDiff Laplacian

set_option autoImplicit false

namespace InverseScattering

/-- An integrable field whose integrals on all centered spheres vanish has
vanishing volume integral, by polar disintegration. -/
theorem integral_eq_zero_of_spherical_integrals
    {f : Space3 → ℂ} (hf : Integrable f volume)
    (hz : ∀ (r : ℝ), 0 < r → (∫ dir : UnitSphere3, f (r • (dir : Space3))
      ∂(volume : Measure Space3).toSphere) = 0) :
    (∫ x, f x) = 0 := by
  let e := homeomorphUnitSphereProd Space3
  let F (y : UnitSphere3 × Ioi (0 : ℝ)) : ℂ := f ((y.2 : ℝ) • (y.1 : Space3))
  let μ : Measure Space3 := volume
  have he := μ.measurePreserving_homeomorphUnitSphereProd
  have hEmbed := e.measurableEmbedding
  have hComp : F ∘ e = fun x : ({0}ᶜ : Set Space3) => f x := by
    funext x
    change f ((e x).2.1 • (e x).1.1) = f x
    rw [← homeomorphUnitSphereProd_symm_apply_coe, e.symm_apply_apply]
  have hmg := (measurableSet_singleton (0 : Space3)).compl
  have hSub : Integrable (fun x : ({0}ᶜ : Set Space3) => f x) (μ.comap Subtype.val) :=
    (integrableOn_iff_comap_subtypeVal hmg).mp (hf.integrableOn)
  have hInt := (he.integrable_comp_emb hEmbed (g := F)).mp (by rw [hComp]; exact hSub)
  have hZero : (∫ y, F y ∂μ.toSphere.prod (Measure.volumeIoiPow (Module.finrank ℝ Space3 - 1))) = 0 := by
    rw [integral_prod_symm _ hInt]
    exact integral_eq_zero_of_ae (Eventually.of_forall fun r => hz r r.property)
  calc
    (∫ x, f x) = ∫ x : ({0}ᶜ : Set Space3), f x ∂(μ.comap Subtype.val) := by
      rw [integral_subtype_comap hmg, restrict_compl_singleton]
    _ = ∫ y, F y ∂μ.toSphere.prod (Measure.volumeIoiPow (Module.finrank ℝ Space3 - 1)) := by
      have hAt (x : ({0}ᶜ : Set Space3)) : F ((homeomorphUnitSphereProd Space3) x) = f x :=
        congrFun hComp x
      simpa only [hAt] using he.integral_comp hEmbed F
    _ = 0 := hZero

set_option maxHeartbeats 800000 in
/-- A classical homogeneous Helmholtz field on an open set is smooth at all
interior points. A radial compact smooth convolution reproduces the field
locally up to a fixed nonzero scalar. -/
theorem SolvesHelmholtzOn.contDiffAt_interior
    {k : ℝ} {U : Set Space3} {u : Space3 → ℂ} {p : Space3}
    (hu : SolvesHelmholtzOn k u U) (hk : 0 < k) (hU : IsOpen U) (hp : p ∈ U) :
    ContDiffAt ℝ ∞ u p := by
  obtain ⟨R, hR, hBall⟩ := Metric.isOpen_iff.mp hU p hp
  let ρ := min (R / 4) (Real.pi / (2 * k))
  have hρ : 0 < ρ := lt_min (by positivity) (by positivity)
  have h3R : 3 * ρ < R := by
    have h := min_le_left (R / 4) (Real.pi / (2 * k))
    dsimp [ρ] at *
    linarith
  have hFreq : k * ρ < Real.pi := by
    have h := mul_le_mul_of_nonneg_left (min_le_right (R / 4) (Real.pi / (2 * k))) hk.le
    dsimp [ρ]
    have hEq : k * (Real.pi / (2 * k)) = Real.pi / 2 := by field_simp
    rw [hEq] at h
    linarith [Real.pi_pos]
  let χ : ContDiffBump p := ⟨2 * ρ, 3 * ρ, by positivity, by linarith⟩
  have hχ : tsupport (χ : Space3 → ℝ) ⊆ U := by
    rw [χ.tsupport_eq]
    exact fun x hx => hBall (Metric.mem_ball.mpr ((Metric.mem_closedBall.mp hx).trans_lt h3R))
  let v (x : Space3) := χ x • u x
  have hV : Continuous v := by
    apply continuous_iff_continuousAt.mpr
    intro x
    by_cases hx : x ∈ U
    · exact χ.continuous.continuousAt.smul (hu x hx).1.continuousAt
    · have hχx : x ∉ tsupport (χ : Space3 → ℝ) := fun h => hx (hχ h)
      have he := notMem_tsupport_iff_eventuallyEq.mp hχx
      apply (continuousAt_const (y := (0 : ℂ))).congr_of_eventuallyEq
      exact he.mono fun y hy => by simp [v, show χ y = 0 from hy]
  let φ (x : Space3) : ℝ := Real.smoothTransition (1 - ‖x‖ ^ 2 / ρ ^ 2)
  have hφ : ContDiff ℝ ∞ φ :=
    Real.smoothTransition.contDiff.comp (contDiff_const.sub
      ((ContDiff.norm_sq (𝕜 := ℝ) (contDiff_id : ContDiff ℝ ∞ (id : Space3 → Space3))).div_const _))
  have hφZero (x : Space3) (hx : ρ ≤ ‖x‖) : φ x = 0 := by
    apply Real.smoothTransition.zero_of_nonpos
    apply sub_nonpos.mpr
    exact (le_div_iff₀ (sq_pos_of_pos hρ)).mpr (by
      simpa using pow_le_pow_left₀ hρ.le hx 2)
  have hφC : HasCompactSupport φ := by
    apply HasCompactSupport.of_support_subset_isCompact (isCompact_closedBall 0 ρ)
    intro x hx
    have hn : ‖x‖ < ρ := lt_of_not_ge fun h => hx (hφZero x h)
    exact Metric.mem_closedBall.mpr (by simpa only [dist_zero_right] using hn.le)
  let L := ContinuousLinearMap.lsmul ℝ ℝ (E := ℂ)
  let ψ := φ ⋆[L, volume] v
  have hψ : ContDiff ℝ ∞ ψ :=
    hφC.contDiff_convolution_left L hφ hV.locallyIntegrable
  let c (x : Space3) : ℝ := φ x * Real.sinc (k * ‖x‖)
  let C : ℝ := ∫ x, c x
  have hc : Continuous c := hφ.continuous.mul
    (Real.continuous_sinc.comp (continuous_const.mul continuous_norm))
  have hcC : HasCompactSupport c := hφC.mul_right
  have hC : 0 < C := by
    apply integral_pos_of_integrable_nonneg_nonzero (x := (0 : Space3)) hc
      (hc.integrable_of_hasCompactSupport hcC)
    · intro x
      by_cases hx : ρ ≤ ‖x‖
      · simp [c, hφZero x hx]
      · apply mul_nonneg (Real.smoothTransition.nonneg _)
        apply (Real.sinc_pos _).le
        rw [abs_of_nonneg (mul_nonneg hk.le (norm_nonneg _))]
        exact (mul_lt_mul_of_pos_left (lt_of_not_ge hx) hk).trans hFreq
    · simp [c, φ]
  have hEq (x : Space3) (hx : x ∈ Metric.ball p ρ) : ψ x = C • u x := by
    let F (y : Space3) := φ y • (v (x - y) - Real.sinc (k * ‖y‖) • u x)
    have hF : Continuous F := hφ.continuous.smul ((hV.comp (continuous_const.sub continuous_id)).sub
      ((Real.continuous_sinc.comp (continuous_const.mul continuous_norm)).smul continuous_const))
    have hFC : HasCompactSupport F := hφC.smul_right
    have hz := integral_eq_zero_of_spherical_integrals
      (hF.integrable_of_hasCompactSupport hFC)
    have hInt : (∫ y, F y) = 0 := hz (by
      intro r hr
      by_cases hrl : r < ρ
      · have hLoc (w : Space3) (hw : w ∈ Metric.ball 0 ρ) : x + w ∈ U := by
          apply hBall
          have hd := Metric.mem_ball.mp hx
          have hw' := Metric.mem_ball.mp hw
          rw [dist_zero_right] at hw'
          rw [Metric.mem_ball]
          have ht := dist_triangle (x + w) x p
          have hd0 : dist (x + w) x = ‖w‖ := by rw [dist_eq_norm, add_sub_cancel_left]
          rw [hd0] at ht
          linarith
        have hTrans : SolvesHelmholtzOn k (fun w => u (x + w)) (Metric.ball 0 ρ) := by
          intro w hw
          have h := hu _ (hLoc w hw)
          exact ⟨contDiffAt_translate h.1, by simpa only [laplacian_translate] using h.2⟩
        have hReflect : SolvesHelmholtzOn k (fun w => u (x - w)) (Metric.ball 0 ρ) := by
          have h := (hTrans.comp_isometry (LinearIsometryEquiv.neg ℝ)).mono (V := Metric.ball 0 ρ) (by
            intro w hw
            simpa [Metric.mem_ball, dist_zero_right] using hw)
          simpa only [Function.comp_def, LinearIsometryEquiv.coe_neg, sub_eq_add_neg] using h
        have hMean := helmholtzSphericalMoment_eq_sin hk hReflect (r := r) ⟨hr, hrl⟩
        have hMean' :
            (∫ dir : UnitSphere3, u (x - r • (dir : Space3)) ∂(volume : Measure Space3).toSphere) =
            ((volume : Measure Space3).toSphere.real univ) •
              (Real.sinc (k * r) • u x) := by
          apply (smul_right_inj hr.ne').mp
          have hcoef : r * (Real.sin (k * r) / (k * r)) = Real.sin (k * r) / k := by
            field_simp [hk.ne', hr.ne']
          rw [smul_comm r ((volume : Measure Space3).toSphere.real univ),
            smul_smul r, Real.sinc_of_ne_zero (mul_ne_zero hk.ne' hr.ne'), hcoef, smul_comm]
          simpa [helmholtzSphericalMoment, radialMoment] using hMean
        have hRep (dir : UnitSphere3) : v (x - r • (dir : Space3)) = u (x - r • (dir : Space3)) := by
          have ht := dist_triangle (x - r • (dir : Space3)) x p
          have ht0 : dist (x - r • (dir : Space3)) x = r := by
            rw [dist_eq_norm, sub_sub_cancel_left, norm_neg, norm_radialPoint r hr.le dir]
          rw [ht0] at ht
          have hClose : x - r • (dir : Space3) ∈ Metric.closedBall p χ.rIn :=
            Metric.mem_closedBall.mpr (by dsimp [χ]; linarith [Metric.mem_ball.mp hx])
          simp [v, χ.one_of_mem_closedBall hClose]
        have he (dir : UnitSphere3) : F (r • (dir : Space3)) =
            Real.smoothTransition (1 - r ^ 2 / ρ ^ 2) •
              (u (x - r • (dir : Space3)) - Real.sinc (k * r) • u x) := by
          simp only [F, φ, norm_radialPoint r hr.le, hRep]
        simp_rw [he]
        rw [integral_smul, integral_sub, hMean', integral_const, sub_self, smul_zero]
        · have hS : Continuous (fun dir : UnitSphere3 => u (x - r • (dir : Space3))) :=
            hReflect.continuousOn.comp_continuous (continuous_radialPoint r) (fun dir => by
              simpa only [Metric.mem_ball, dist_zero_right, norm_radialPoint r hr.le dir] using hrl)
          exact hS.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
        · exact integrable_const _
      · apply integral_eq_zero_of_ae
        exact Eventually.of_forall fun dir => by
          have hZero : φ (r • (dir : Space3)) = 0 :=
            hφZero _ (by simpa only [norm_radialPoint r hr.le dir] using le_of_not_gt hrl)
          simp [F, hZero])
    have hA : Integrable (fun y => φ y • v (x - y)) := by
      apply Continuous.integrable_of_hasCompactSupport
      · exact hφ.continuous.smul (hV.comp (continuous_const.sub continuous_id))
      · exact hφC.smul_right
    have hB : Integrable (fun y => c y • u x) volume :=
      (hc.integrable_of_hasCompactSupport hcC).smul_const (u x)
    have hRepr (y : Space3) : F y = φ y • v (x - y) - c y • u x := by
      simp [F, c, smul_sub, mul_assoc]
    simp_rw [hRepr] at hInt
    rw [integral_sub hA hB, integral_smul_const] at hInt
    exact sub_eq_zero.mp hInt
  have hReg : ContDiffAt ℝ ∞ (fun x => C⁻¹ • ψ x) p :=
    (hψ.const_smul C⁻¹).contDiffAt
  refine hReg.congr_of_eventuallyEq ?_
  filter_upwards [Metric.ball_mem_nhds p hρ] with x hx
  rw [hEq x hx, smul_smul, inv_mul_cancel₀ hC.ne', one_smul]

end InverseScattering
