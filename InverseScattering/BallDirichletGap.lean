module

public import InverseScattering.RadialCollarPoincare
public import InverseScattering.SphericalDecay
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.MeasureTheory.Constructions.HaarToSphere
import Mathlib.Tactic.Ring

/-! # The Dirichlet energy gap on a three-dimensional ball -/

public section

open MeasureTheory Set
open scoped Interval ENNReal ContDiff BigOperators

set_option autoImplicit false

namespace InverseScattering

/-- Multiplication by the radius transfers radial energy to ordinary
one-dimensional Dirichlet energy. Only the outer value of the unweighted
field is required to vanish. -/
theorem ballRadial_weighted_energy {b : ℝ} (hb : 0 ≤ b) {f g : ℝ → ℝ}
    (hfb : f b = 0) (hf : ∀ r ∈ Icc 0 b, HasDerivAt f (g r) r)
    (hg : ContinuousOn g (Icc 0 b)) :
    (∫ r in (0 : ℝ)..b, (r * g r + f r) ^ 2) =
      ∫ r in (0 : ℝ)..b, r ^ 2 * g r ^ 2 := by
  have hfc : ContinuousOn f (Icc 0 b) := fun r hr =>
    (hf r hr).continuousAt.continuousWithinAt
  let W (r : ℝ) := f r ^ 2 + r * (2 * f r * g r)
  have hWi : IntervalIntegrable W volume 0 b :=
    ((hfc.pow 2).add (continuousOn_id.mul
      ((continuousOn_const.mul hfc).mul hg))).intervalIntegrable_of_Icc hb
  have hW : (∫ r in (0 : ℝ)..b, W r) = 0 := by
    have hDeriv (r : ℝ) (hr : r ∈ uIcc 0 b) :
        HasDerivAt (fun s => s * f s ^ 2) (W r) r := by
      have hr' : r ∈ Icc 0 b := by simpa only [uIcc_of_le hb] using hr
      convert (hasDerivAt_id r).fun_mul ((hf r hr').fun_pow 2) using 1 <;> simp [W]
    rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hDeriv hWi]
    simp [hfb]
  have hWeight : IntervalIntegrable (fun r : ℝ => r ^ 2 * g r ^ 2) volume 0 b :=
    ((continuousOn_id.pow 2).mul (hg.pow 2)).intervalIntegrable_of_Icc hb
  have hEq (r : ℝ) : (r * g r + f r) ^ 2 = r ^ 2 * g r ^ 2 + W r := by
    dsimp [W]
    ring
  simp_rw [hEq]
  rw [intervalIntegral.integral_add hWeight hWi, hW, add_zero]

/-- Sharp radial comparison on a ball, with no Dirichlet condition at the
origin before multiplying the field by the radius. -/
theorem ballRadial_weighted_poincare_dirichlet {b : ℝ} (hb : 0 < b) {f g : ℝ → ℝ}
    (hfb : f b = 0) (hf : ∀ r ∈ Icc 0 b, HasDerivAt f (g r) r)
    (hg : ContinuousOn g (Icc 0 b)) :
    (Real.pi / b) ^ 2 * (∫ r in (0 : ℝ)..b, r ^ 2 * f r ^ 2) ≤
      ∫ r in (0 : ℝ)..b, r ^ 2 * g r ^ 2 := by
  have hw (r : ℝ) (hr : r ∈ Icc 0 b) :
      HasDerivAt (fun s => s * f s) (r * g r + f r) r := by
    simpa [mul_comm, add_comm] using (hasDerivAt_id r).fun_mul (hf r hr)
  have hfc : ContinuousOn f (Icc 0 b) :=
    fun r hr => (hf r hr).continuousAt.continuousWithinAt
  have hc : ContinuousOn (fun r => r * g r + f r) (Icc 0 b) :=
    (continuousOn_id.mul hg).add hfc
  have h := radialCollar_poincare_dirichlet hb (f := fun r => r * f r)
    (by simp) (by simp [hfb]) hw hc
  simp only [sub_zero, Real.norm_eq_abs, sq_abs, mul_pow] at h
  rwa [ballRadial_weighted_energy hb.le hfb hf hg] at h

private theorem ball_polar_disintegration {F : Space3 → ℝ} {b : ℝ} (hb : 0 < b)
    (hF : Integrable F volume) (hZero : ∀ x ∉ Metric.ball (0 : Space3) b, F x = 0) :
    Integrable (fun dir : UnitSphere3 => ∫ r in (0 : ℝ)..b, r ^ 2 * F (r • (dir : Space3)))
      (volume : Measure Space3).toSphere ∧
    (∫ x in Metric.ball (0 : Space3) b, F x) =
      ∫ dir : UnitSphere3, (∫ r in (0 : ℝ)..b, r ^ 2 * F (r • (dir : Space3)))
        ∂(volume : Measure Space3).toSphere := by
  let μ : Measure Space3 := volume
  let e := homeomorphUnitSphereProd Space3
  let P (y : UnitSphere3 × Ioi (0 : ℝ)) : ℝ := F ((y.2 : ℝ) • (y.1 : Space3))
  have he := μ.measurePreserving_homeomorphUnitSphereProd
  have hDim : Module.finrank ℝ Space3 - 1 = 2 := by simp [Space3]
  rw [hDim] at he
  have hAt (x : ({0}ᶜ : Set Space3)) : P ((homeomorphUnitSphereProd Space3) x) = F x := by
    change F ((e x).2.1 • (e x).1.1) = F x
    rw [← homeomorphUnitSphereProd_symm_apply_coe, e.symm_apply_apply]
  have hComp : P ∘ homeomorphUnitSphereProd Space3 = fun x : ({0}ᶜ : Set Space3) => F x :=
    funext hAt
  have hMeas := (measurableSet_singleton (0 : Space3)).compl
  have hSub : Integrable (fun x : ({0}ᶜ : Set Space3) => F x) (μ.comap Subtype.val) :=
    (integrableOn_iff_comap_subtypeVal hMeas).mp hF.integrableOn
  have hP : Integrable P (μ.toSphere.prod (Measure.volumeIoiPow 2)) :=
    (he.integrable_comp_emb e.measurableEmbedding (g := P)).mp (by rw [hComp]; exact hSub)
  have hRadial (dir : UnitSphere3) :
      (∫ r : Ioi (0 : ℝ), P (dir, r) ∂Measure.volumeIoiPow 2) =
      ∫ r in (0 : ℝ)..b, r ^ 2 * F (r • (dir : Space3)) := by
    simp only [P, Measure.volumeIoiPow, ENNReal.ofReal]
    rw [integral_withDensity_eq_integral_smul]
    · rw [integral_subtype_comap measurableSet_Ioi
        (fun r : ℝ => Real.toNNReal (r ^ 2) • F (r • (dir : Space3)))]
      calc
        _ = ∫ r in Ioi (0 : ℝ), r ^ 2 * F (r • (dir : Space3)) := by
          apply setIntegral_congr_fun measurableSet_Ioi
          intro r hr
          change Real.toNNReal (r ^ 2) • F (r • (dir : Space3)) =
            r ^ 2 * F (r • (dir : Space3))
          rw [NNReal.smul_def, Real.coe_toNNReal _ (sq_nonneg r), smul_eq_mul]
        _ = _ := by
          rw [intervalIntegral.integral_of_le hb.le]
          let f (r : ℝ) := r ^ 2 * F (r • (dir : Space3))
          change (∫ r in Ioi (0 : ℝ), f r) = ∫ r in Ioc 0 b, f r
          have hIoc : Ioc (0 : ℝ) b ⊆ Ioi 0 := fun _ hr => hr.1
          rw [← inter_eq_right.mpr hIoc, ← setIntegral_indicator measurableSet_Ioc]
          apply setIntegral_congr_fun measurableSet_Ioi
          intro r (hr : 0 < r)
          by_cases hrb : r ≤ b
          · have hrIoc : r ∈ Ioc (0 : ℝ) b := ⟨hr, hrb⟩
            rw [indicator_of_mem hrIoc]
          · have hrIoc : r ∉ Ioc (0 : ℝ) b := fun h => hrb h.2
            rw [indicator_of_notMem hrIoc]
            have hz : F (r • (dir : Space3)) = 0 := hZero _ (by
              simpa only [Metric.mem_ball, dist_zero_right, norm_radialPoint r hr.le dir, not_lt]
                using (le_of_not_ge hrb))
            simp [f, hz]
    · exact (measurable_subtype_coe.pow_const _).real_toNNReal
  refine ⟨by simpa only [hRadial] using hP.integral_prod_left, ?_⟩
  calc
    (∫ x in Metric.ball (0 : Space3) b, F x) = ∫ x, F x := by
      rw [← integral_indicator Metric.isOpen_ball.measurableSet]
      apply integral_congr_ae
      filter_upwards with x
      by_cases hx : x ∈ Metric.ball (0 : Space3) b
      · rw [indicator_of_mem hx]
      · rw [indicator_of_notMem hx, hZero x hx]
    _ = ∫ x : ({0}ᶜ : Set Space3), F x ∂(μ.comap Subtype.val) := by
      rw [integral_subtype_comap hMeas, restrict_compl_singleton]
    _ = ∫ y, P y ∂μ.toSphere.prod (Measure.volumeIoiPow 2) := by
      simpa only [hAt] using he.integral_comp e.measurableEmbedding P
    _ = _ := by rw [integral_prod _ hP]; simp_rw [hRadial, μ]

private theorem ball_radial_derivative_sq_le {φ : Space3 → ℝ} (x : Space3) (dir : UnitSphere3) :
    (fderiv ℝ φ x (dir : Space3)) ^ 2 ≤
      ∑ i : Fin 3, (fderiv ℝ φ x (EuclideanSpace.basisFun (Fin 3) ℝ i)) ^ 2 := by
  let e := EuclideanSpace.basisFun (Fin 3) ℝ
  have hExpand : (∑ i : Fin 3, (dir : Space3) i • e i) = (dir : Space3) := by
    simpa only [e, EuclideanSpace.basisFun_repr] using e.sum_repr (dir : Space3)
  have hApply : fderiv ℝ φ x (dir : Space3) =
      ∑ i : Fin 3, (dir : Space3) i * fderiv ℝ φ x (e i) := by
    conv_lhs => rw [← hExpand]
    simp only [map_sum, map_smul, smul_eq_mul]
  have hNorm : (∑ i : Fin 3, (dir : Space3) i ^ 2) = 1 := by
    have hdir : ‖(dir : Space3)‖ = 1 := by
      simpa only [Metric.mem_sphere, dist_zero_right] using dir.property
    rw [← EuclideanSpace.real_norm_sq_eq, hdir, one_pow]
  have hCS := Finset.sum_mul_sq_le_sq_mul_sq Finset.univ
    (fun i : Fin 3 => (dir : Space3) i) (fun i => fderiv ℝ φ x (e i))
  simpa only [hApply, hNorm, one_mul, e] using hCS

/-- The exact lower bound (π/b)² for the Dirichlet energy of a real
compactly supported C¹ test in the three-dimensional ball. -/
theorem ballDirichletGap_real {b : ℝ} (hb : 0 < b)
    (φ : Space3 → ℝ) (hφ : ContDiff ℝ 1 φ) (hSupp : tsupport φ ⊆ Metric.ball 0 b) :
    (Real.pi / b) ^ 2 * (∫ x in Metric.ball (0 : Space3) b, φ x ^ 2) ≤
      ∫ x in Metric.ball (0 : Space3) b,
        ∑ i : Fin 3, (fderiv ℝ φ x (EuclideanSpace.basisFun (Fin 3) ℝ i)) ^ 2 := by
  let E (x : Space3) := ∑ i : Fin 3, (fderiv ℝ φ x (EuclideanSpace.basisFun (Fin 3) ℝ i)) ^ 2
  have hDer : Continuous (fderiv ℝ φ) := hφ.continuous_fderiv (by norm_num)
  have hE : Continuous E := by
    apply continuous_finsetSum
    intro i _
    exact (hDer.clm_apply continuous_const).pow 2
  have hFZero (x : Space3) (hx : x ∉ Metric.ball (0 : Space3) b) : φ x = 0 :=
    image_eq_zero_of_notMem_tsupport (fun h => hx (hSupp h))
  have hEZero (x : Space3) (hx : x ∉ Metric.ball (0 : Space3) b) : E x = 0 := by
    simp [E, fderiv_of_notMem_tsupport ℝ (fun h => hx (hSupp h))]
  have hInt {F : Space3 → ℝ} (hc : Continuous F)
      (hz : ∀ x ∉ Metric.ball (0 : Space3) b, F x = 0) : Integrable F volume := by
    apply hc.integrable_of_hasCompactSupport
    refine HasCompactSupport.of_support_subset_isCompact (isCompact_closedBall 0 b) ?_
    intro x hx
    exact Metric.ball_subset_closedBall (by
      by_contra hn
      exact hx (hz x hn))
  obtain ⟨hMassI, hMass⟩ := ball_polar_disintegration (F := fun x => φ x ^ 2) hb
    (hInt (hφ.continuous.pow 2) (fun x hx => by simp [hFZero x hx]))
    (fun x hx => by simp [hFZero x hx])
  obtain ⟨hEnergyI, hEnergy⟩ := ball_polar_disintegration hb (hInt hE hEZero) hEZero
  change _ ≤ ∫ x in Metric.ball (0 : Space3) b, E x
  rw [hMass, hEnergy, ← integral_const_mul]
  apply integral_mono (hMassI.const_mul _) hEnergyI
  intro dir
  let f (r : ℝ) := φ (r • (dir : Space3))
  let g (r : ℝ) := fderiv ℝ φ (r • (dir : Space3)) (dir : Space3)
  have hfb : f b = 0 := hFZero _ (by
    simp only [Metric.mem_ball, dist_zero_right, norm_radialPoint b hb.le dir, lt_self_iff_false,
      not_false_eq_true])
  have hf (r : ℝ) (_ : r ∈ Icc 0 b) : HasDerivAt f (g r) r := by
    have hLine : HasDerivAt (fun t : ℝ => t • (dir : Space3)) (dir : Space3) r := by
      simpa only [id_eq, one_smul] using (hasDerivAt_id r).smul_const (dir : Space3)
    exact ((hφ.differentiable (by norm_num) _).hasFDerivAt).comp_hasDerivAt r hLine
  have hLine : Continuous (fun r : ℝ => r • (dir : Space3)) :=
    continuous_id.smul continuous_const
  have hg : Continuous g := (hDer.comp hLine).clm_apply continuous_const
  have hp := ballRadial_weighted_poincare_dirichlet hb hfb hf hg.continuousOn
  have hRadialInt : Continuous (fun r : ℝ => r ^ 2 * g r ^ 2) :=
    (continuous_id.pow 2).mul (hg.pow 2)
  have hFullInt : Continuous (fun r : ℝ => r ^ 2 * E (r • (dir : Space3))) :=
    (continuous_id.pow 2).mul (hE.comp hLine)
  refine hp.trans (intervalIntegral.integral_mono_on hb.le
    (hRadialInt.intervalIntegrable _ _) (hFullInt.intervalIntegrable _ _) ?_)
  exact fun r _ => mul_le_mul_of_nonneg_left
    (ball_radial_derivative_sq_le (φ := φ) (r • (dir : Space3)) dir) (sq_nonneg r)

end InverseScattering
