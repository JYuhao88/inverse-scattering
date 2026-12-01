module

public import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
public import Mathlib.Analysis.Calculus.DerivativeTest
public import Mathlib.Analysis.Calculus.Deriv.Pow
public import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.MeasureTheory.Constructions.HaarToSphere
public import Mathlib.MeasureTheory.Measure.Haar.InnerProductSpace
public import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # A rational radial Dirichlet bound for a circular cylinder -/

public section

open MeasureTheory Set
open scoped Interval ENNReal

noncomputable section

namespace InverseScattering

/-- Ground-state comparison in the radial measure of a two-dimensional disk.
The endpoint at zero needs no Dirichlet condition on the test function. -/
theorem cylinderRadial_groundState_gap
    {b lam : ℝ} (hb : 0 < b) {f g p p₁ p₂ : ℝ → ℝ}
    (hfb : f b = 0)
    (hf : ∀ r ∈ Icc 0 b, HasDerivAt f (g r) r)
    (hg : ContinuousOn g (Icc 0 b))
    (hp : ∀ r ∈ Icc 0 b, HasDerivAt p (p₁ r) r)
    (hp₁ : ∀ r ∈ Icc 0 b, HasDerivAt p₁ (p₂ r) r)
    (hp₂ : ContinuousOn p₂ (Icc 0 b))
    (hpos : ∀ r ∈ Icc 0 b, 0 < p r)
    (hlower : ∀ r ∈ Icc 0 b, lam * r * p r ≤ -(p₁ r + r * p₂ r)) :
    lam * (∫ r in (0 : ℝ)..b, r * f r ^ 2) ≤ ∫ r in (0 : ℝ)..b, r * g r ^ 2 := by
  let c (r : ℝ) : ℝ := r * p₁ r / p r
  let d (r : ℝ) : ℝ := ((p₁ r + r * p₂ r) * p r - (r * p₁ r) * p₁ r) / p r ^ 2
  let F (r : ℝ) : ℝ := c r * f r ^ 2
  let DF (r : ℝ) : ℝ := d r * f r ^ 2 + c r * (2 * f r * g r)
  have hfc : ContinuousOn f (Icc 0 b) := fun r hr =>
    (hf r hr).continuousAt.continuousWithinAt
  have hpc : ContinuousOn p (Icc 0 b) := fun r hr =>
    (hp r hr).continuousAt.continuousWithinAt
  have hp₁c : ContinuousOn p₁ (Icc 0 b) := fun r hr =>
    (hp₁ r hr).continuousAt.continuousWithinAt
  have hden : ∀ r ∈ Icc 0 b, p r ≠ 0 := fun r hr => (hpos r hr).ne'
  have hcc : ContinuousOn c (Icc 0 b) :=
    (continuousOn_id.mul hp₁c).div hpc hden
  have hdc : ContinuousOn d (Icc 0 b) :=
    (((hp₁c.add (continuousOn_id.mul hp₂)).mul hpc).sub
      ((continuousOn_id.mul hp₁c).mul hp₁c)).div (hpc.pow 2)
      (fun r hr => pow_ne_zero _ (hden r hr))
  have hDFc : ContinuousOn DF (Icc 0 b) :=
    (hdc.mul (hfc.pow 2)).add (hcc.mul ((continuousOn_const.mul hfc).mul hg))
  have hDF (r : ℝ) (hr : r ∈ Icc 0 b) : HasDerivAt F (DF r) r := by
    have hC : HasDerivAt c (d r) r := by
      refine (((hasDerivAt_id r).fun_mul (hp₁ r hr)).fun_div (hp r hr)
        (hden r hr)).congr_deriv ?_
      simp [d]
    refine (hC.fun_mul ((hf r hr).fun_pow 2)).congr_deriv ?_
    simp [DF, pow_one, mul_assoc]
  have hDI : IntervalIntegrable DF volume 0 b := hDFc.intervalIntegrable_of_Icc hb.le
  have hFTC : (∫ r in (0 : ℝ)..b, DF r) = 0 := by
    rw [intervalIntegral.integral_eq_sub_of_hasDerivAt
      (fun r hr => hDF r (by simpa only [uIcc_of_le hb.le] using hr)) hDI]
    simp [F, c, hfb]
  have hM : IntervalIntegrable (fun r => r * f r ^ 2) volume 0 b :=
    (continuousOn_id.mul (hfc.pow 2)).intervalIntegrable_of_Icc hb.le
  have hE : IntervalIntegrable (fun r => r * g r ^ 2) volume 0 b :=
    (continuousOn_id.mul (hg.pow 2)).intervalIntegrable_of_Icc hb.le
  have hCmp (r : ℝ) (hr : r ∈ Icc 0 b) :
      DF r ≤ r * g r ^ 2 - lam * (r * f r ^ 2) := by
    have hL : 0 ≤ -(p₁ r + r * p₂ r) / p r - lam * r := by
      apply sub_nonneg.mpr
      exact (le_div_iff₀ (hpos r hr)).mpr (hlower r hr)
    have hId :
        r * g r ^ 2 - lam * (r * f r ^ 2) - DF r =
        r * (g r - (p₁ r / p r) * f r) ^ 2 +
          (-(p₁ r + r * p₂ r) / p r - lam * r) * f r ^ 2 := by
      dsimp [DF, c, d]
      field_simp [hden r hr]
      ring
    have hR := add_nonneg (mul_nonneg hr.1 (sq_nonneg (g r - (p₁ r / p r) * f r)))
      (mul_nonneg hL (sq_nonneg (f r)))
    linarith only [hId, hR]
  have h := intervalIntegral.integral_mono_on hb.le hDI (hE.sub (hM.const_mul lam)) hCmp
  rw [hFTC, intervalIntegral.integral_sub hE (hM.const_mul lam),
    intervalIntegral.integral_const_mul] at h
  linarith

private def diskα : ℝ := 577 / 400

/-- Degree-five polynomial in the squared normalized radius. -/
def cylinderDiskPolynomial (t : ℝ) : ℝ :=
  1 - diskα * t + diskα ^ 2 / 4 * t ^ 2 - diskα ^ 3 / 36 * t ^ 3 +
    diskα ^ 4 / 576 * t ^ 4 - diskα ^ 5 / 14400 * t ^ 5

private def diskP₁ (t : ℝ) : ℝ :=
  -diskα + diskα ^ 2 / 2 * t - diskα ^ 3 / 12 * t ^ 2 +
    diskα ^ 4 / 144 * t ^ 3 - diskα ^ 5 / 2880 * t ^ 4

private def diskP₂ (t : ℝ) : ℝ :=
  diskα ^ 2 / 2 - diskα ^ 3 / 6 * t +
    diskα ^ 4 / 48 * t ^ 2 - diskα ^ 5 / 720 * t ^ 3

private theorem hasDerivAt_diskP (t : ℝ) :
    HasDerivAt cylinderDiskPolynomial (diskP₁ t) t := by
  let I := hasDerivAt_id t
  convert (((((hasDerivAt_const t (1 : ℝ)).sub (I.const_mul diskα)).add
    ((I.fun_pow 2).const_mul (diskα ^ 2 / 4))).sub
    ((I.fun_pow 3).const_mul (diskα ^ 3 / 36))).add
    ((I.fun_pow 4).const_mul (diskα ^ 4 / 576))).sub
    ((I.fun_pow 5).const_mul (diskα ^ 5 / 14400)) using 1
  · rfl
  · simp [diskP₁]
    ring

private theorem hasDerivAt_diskP₁ (t : ℝ) :
    HasDerivAt diskP₁ (diskP₂ t) t := by
  let I := hasDerivAt_id t
  convert (((((hasDerivAt_const t (-diskα)).add (I.const_mul (diskα ^ 2 / 2))).sub
    ((I.fun_pow 2).const_mul (diskα ^ 3 / 12))).add
    ((I.fun_pow 3).const_mul (diskα ^ 4 / 144))).sub
    ((I.fun_pow 4).const_mul (diskα ^ 5 / 2880))) using 1
  · rfl
  · simp [diskP₂]
    ring

/-- The polynomial is positive all the way through the normalized unit circle. -/
theorem cylinderDiskPolynomial_pos {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) :
    0 < cylinderDiskPolynomial t := by
  have h₁ : AntitoneOn cylinderDiskPolynomial (Icc 0 1) := by
    apply antitoneOn_of_deriv_nonpos (convex_Icc _ _)
      (fun x _ => (hasDerivAt_diskP x).continuousAt.continuousWithinAt)
      (fun x _ => (hasDerivAt_diskP x).differentiableAt.differentiableWithinAt)
    intro x hx
    rw [interior_Icc] at hx
    rw [(hasDerivAt_diskP x).deriv]
    have hx₃ : x ^ 3 ≤ 1 := by simpa using pow_le_pow_left₀ hx.1.le hx.2.le 3
    have hx₂ : 0 ≤ x ^ 2 := sq_nonneg _
    have hx₄ : 0 ≤ x ^ 4 := pow_nonneg hx.1.le _
    unfold diskP₁ diskα
    linarith [hx.2.le, hx₃]
  have hEnd : 0 < cylinderDiskPolynomial 1 := by
    norm_num [cylinderDiskPolynomial, diskα]
  exact hEnd.trans_le (h₁ ht (by simp) ht.2)

/-- The rational positive supersolution gives a strict improvement on \((12/5)^2\).
The radial derivative term is the ordinary derivative along each fixed ray. -/
theorem cylinderRadial_weighted_gap {b s : ℝ} (hb : 0 < b) (hs : 0 < s)
    (hsb : s * b ^ 2 ≤ 1) {f g : ℝ → ℝ} (hfb : f b = 0)
    (hf : ∀ r ∈ Icc 0 b, HasDerivAt f (g r) r)
    (hg : ContinuousOn g (Icc 0 b)) :
    ((577 / 100) * s) * (∫ r in (0 : ℝ)..b, r * f r ^ 2) ≤
      ∫ r in (0 : ℝ)..b, r * g r ^ 2 := by
  let t (r : ℝ) := s * r ^ 2
  let p (r : ℝ) := cylinderDiskPolynomial (t r)
  let p₁ (r : ℝ) := (2 * s * r) * diskP₁ (t r)
  let p₂ (r : ℝ) := (2 * s) * diskP₁ (t r) + (2 * s * r) ^ 2 * diskP₂ (t r)
  have ht (r : ℝ) : HasDerivAt t (2 * s * r) r := by
    refine (((hasDerivAt_id r).fun_pow 2).const_mul s).congr_deriv ?_
    norm_num
    ring
  have hP (r : ℝ) : HasDerivAt p (p₁ r) r := by
    refine ((hasDerivAt_diskP (t r)).comp r (ht r)).congr_deriv ?_
    exact mul_comm _ _
  have hP₁ (r : ℝ) : HasDerivAt p₁ (p₂ r) r := by
    refine (((hasDerivAt_id r).const_mul (2 * s)).fun_mul
      ((hasDerivAt_diskP₁ (t r)).comp r (ht r))).congr_deriv ?_
    simp [p₂]
    ring
  have hP₂ : Continuous p₂ := by
    unfold p₂ diskP₂ diskP₁ t
    fun_prop
  refine cylinderRadial_groundState_gap hb hfb hf hg (fun r _ => hP r)
    (fun r _ => hP₁ r) hP₂.continuousOn ?_ ?_
  · intro r hr
    apply cylinderDiskPolynomial_pos
    exact ⟨mul_nonneg hs.le (sq_nonneg r),
      (mul_le_mul_of_nonneg_left (pow_le_pow_left₀ hr.1 hr.2 2) hs.le).trans hsb⟩
  · intro r hr
    have heq : -(p₁ r + r * p₂ r) - (577 / 100) * s * r * p r =
        (4 * diskα ^ 6 / 14400) * s ^ 6 * r ^ 11 := by
      unfold p₁ p₂ p t cylinderDiskPolynomial diskP₁ diskP₂ diskα
      ring
    have hn : 0 ≤ (4 * diskα ^ 6 / 14400) * s ^ 6 * r ^ 11 := by
      exact mul_nonneg (mul_nonneg (by norm_num [diskα]) (pow_nonneg hs.le _))
        (pow_nonneg hr.1 _)
    linarith only [heq, hn]

/-- The Euclidean horizontal plane of a circular cylinder. -/
abbrev CylinderPlane := EuclideanSpace ℝ (Fin 2)

private abbrev CylinderCircle := Metric.sphere (0 : CylinderPlane) 1

private theorem cylinderCircle_radius (r : ℝ) (hr : 0 ≤ r) (d : CylinderCircle) :
    ‖r • (d : CylinderPlane)‖ = r := by
  have hd : ‖(d : CylinderPlane)‖ = 1 := by
    simpa only [Metric.mem_sphere, dist_zero_right] using d.property
  rw [norm_smul, Real.norm_eq_abs, abs_of_nonneg hr, hd, mul_one]

private theorem disk_polar_disintegration {F : CylinderPlane → ℝ} {b : ℝ} (hb : 0 < b)
    (hF : Integrable F volume) (hZero : ∀ x ∉ Metric.ball (0 : CylinderPlane) b, F x = 0) :
    Integrable (fun dir : CylinderCircle => ∫ r in (0 : ℝ)..b, r * F (r • (dir : CylinderPlane)))
      (volume : Measure CylinderPlane).toSphere ∧
    (∫ x in Metric.ball (0 : CylinderPlane) b, F x) =
      ∫ dir : CylinderCircle, (∫ r in (0 : ℝ)..b, r * F (r • (dir : CylinderPlane)))
        ∂(volume : Measure CylinderPlane).toSphere := by
  let μ : Measure CylinderPlane := volume
  let e := homeomorphUnitSphereProd CylinderPlane
  let P (y : CylinderCircle × Ioi (0 : ℝ)) : ℝ := F ((y.2 : ℝ) • (y.1 : CylinderPlane))
  have he := μ.measurePreserving_homeomorphUnitSphereProd
  have hDim : Module.finrank ℝ CylinderPlane - 1 = 1 := by simp [CylinderPlane]
  rw [hDim] at he
  have hAt (x : ({0}ᶜ : Set CylinderPlane)) : P ((homeomorphUnitSphereProd CylinderPlane) x) = F x := by
    change F ((e x).2.1 • (e x).1.1) = F x
    rw [← homeomorphUnitSphereProd_symm_apply_coe, e.symm_apply_apply]
  have hComp : P ∘ homeomorphUnitSphereProd CylinderPlane = fun x : ({0}ᶜ : Set CylinderPlane) => F x :=
    funext hAt
  have hMeas := (measurableSet_singleton (0 : CylinderPlane)).compl
  have hSub : Integrable (fun x : ({0}ᶜ : Set CylinderPlane) => F x) (μ.comap Subtype.val) :=
    (integrableOn_iff_comap_subtypeVal hMeas).mp hF.integrableOn
  have hP : Integrable P (μ.toSphere.prod (Measure.volumeIoiPow 1)) :=
    (he.integrable_comp_emb e.measurableEmbedding (g := P)).mp (by rw [hComp]; exact hSub)
  have hRadial (dir : CylinderCircle) :
      (∫ r : Ioi (0 : ℝ), P (dir, r) ∂Measure.volumeIoiPow 1) =
      ∫ r in (0 : ℝ)..b, r * F (r • (dir : CylinderPlane)) := by
    simp only [P, Measure.volumeIoiPow, ENNReal.ofReal, pow_one]
    rw [integral_withDensity_eq_integral_smul]
    · rw [integral_subtype_comap measurableSet_Ioi
        (fun r : ℝ => Real.toNNReal r • F (r • (dir : CylinderPlane)))]
      calc
        _ = ∫ r in Ioi (0 : ℝ), r * F (r • (dir : CylinderPlane)) := by
          apply setIntegral_congr_fun measurableSet_Ioi
          intro r hr
          change Real.toNNReal r • F (r • (dir : CylinderPlane)) =
            r * F (r • (dir : CylinderPlane))
          rw [NNReal.smul_def, Real.coe_toNNReal _ hr.le, smul_eq_mul]
        _ = _ := by
          rw [intervalIntegral.integral_of_le hb.le]
          let f (r : ℝ) := r * F (r • (dir : CylinderPlane))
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
            have hz : F (r • (dir : CylinderPlane)) = 0 := hZero _ (by
              simpa only [Metric.mem_ball, dist_zero_right, cylinderCircle_radius r hr.le dir, not_lt]
                using (le_of_not_ge hrb))
            simp [f, hz]
    · exact by simpa only [pow_one] using measurable_subtype_coe.real_toNNReal
  refine ⟨by simpa only [hRadial] using hP.integral_prod_left, ?_⟩
  calc
    (∫ x in Metric.ball (0 : CylinderPlane) b, F x) = ∫ x, F x := by
      rw [← integral_indicator Metric.isOpen_ball.measurableSet]
      apply integral_congr_ae
      filter_upwards with x
      by_cases hx : x ∈ Metric.ball (0 : CylinderPlane) b
      · rw [indicator_of_mem hx]
      · rw [indicator_of_notMem hx, hZero x hx]
    _ = ∫ x : ({0}ᶜ : Set CylinderPlane), F x ∂(μ.comap Subtype.val) := by
      rw [integral_subtype_comap hMeas, restrict_compl_singleton]
    _ = ∫ y, P y ∂μ.toSphere.prod (Measure.volumeIoiPow 1) := by
      simpa only [hAt] using he.integral_comp e.measurableEmbedding P
    _ = _ := by rw [integral_prod _ hP]; simp_rw [hRadial, μ]

/-- On the horizontal disk, the same rational constant bounds the Dirichlet
energy of a real test, with the norm of the horizontal Fréchet derivative. -/
theorem cylinderDiskDirichletGap_real {R : ℝ} (hR : 0 < R)
    (u : CylinderPlane → ℝ) (D : CylinderPlane → CylinderPlane →L[ℝ] ℝ)
    (hD : ∀ x, HasFDerivAt u (D x) x) (hDc : Continuous D)
    (hSupp : tsupport u ⊆ Metric.ball 0 R) :
    ((577 / 100) / R ^ 2) * (∫ x, u x ^ 2) ≤ ∫ x, ‖D x‖ ^ 2 := by
  have huZero (x : CylinderPlane) (hx : x ∉ Metric.ball 0 R) : u x = 0 :=
    image_eq_zero_of_notMem_tsupport fun h => hx (hSupp h)
  have hDZero (x : CylinderPlane) (hx : x ∉ Metric.ball 0 R) : D x = 0 :=
    (hD x).fderiv.symm.trans (fderiv_of_notMem_tsupport ℝ fun h => hx (hSupp h))
  have hInt {F : CylinderPlane → ℝ} (hc : Continuous F)
      (hz : ∀ x ∉ Metric.ball (0 : CylinderPlane) R, F x = 0) : Integrable F volume := by
    apply hc.integrable_of_hasCompactSupport
    refine HasCompactSupport.of_support_subset_isCompact (isCompact_closedBall 0 R) ?_
    intro x hx
    exact Metric.ball_subset_closedBall (by
      by_contra hn
      exact hx (hz x hn))
  have hMZero (x : CylinderPlane) (hx : x ∉ Metric.ball 0 R) : u x ^ 2 = 0 :=
    by simp [huZero x hx]
  have hEZero (x : CylinderPlane) (hx : x ∉ Metric.ball 0 R) : ‖D x‖ ^ 2 = 0 :=
    by simp [hDZero x hx]
  have hu : Continuous u := continuous_iff_continuousAt.mpr fun x => (hD x).continuousAt
  obtain ⟨hMassI, hMass⟩ := disk_polar_disintegration (F := fun x => u x ^ 2) hR
    (hInt (hu.pow 2) hMZero) hMZero
  obtain ⟨hEnergyI, hEnergy⟩ := disk_polar_disintegration (F := fun x => ‖D x‖ ^ 2) hR
    (hInt (hDc.norm.pow 2) hEZero) hEZero
  rw [← setIntegral_eq_integral_of_forall_compl_eq_zero hMZero,
    ← setIntegral_eq_integral_of_forall_compl_eq_zero hEZero,
    hMass, hEnergy, ← integral_const_mul]
  apply integral_mono (hMassI.const_mul _) hEnergyI
  intro d
  let f (r : ℝ) := u (r • (d : CylinderPlane))
  let g (r : ℝ) := D (r • (d : CylinderPlane)) (d : CylinderPlane)
  let h (r : ℝ) := ‖D (r • (d : CylinderPlane))‖
  have hfb : f R = 0 := huZero _ (by
    simp only [Metric.mem_ball, dist_zero_right, cylinderCircle_radius R hR.le d,
      lt_self_iff_false, not_false_eq_true])
  have hf (r : ℝ) (_ : r ∈ Icc 0 R) : HasDerivAt f (g r) r := by
    have hLine : HasDerivAt (fun t : ℝ => t • (d : CylinderPlane)) (d : CylinderPlane) r := by
      simpa only [id_eq, one_smul] using (hasDerivAt_id r).smul_const (d : CylinderPlane)
    exact (hD _).comp_hasDerivAt r hLine
  have hLine : Continuous (fun r : ℝ => r • (d : CylinderPlane)) :=
    continuous_id.smul continuous_const
  have hg : Continuous g := (hDc.comp hLine).clm_apply continuous_const
  have hh : Continuous h := (hDc.comp hLine).norm
  have hs : 0 < (R ^ 2)⁻¹ := inv_pos.mpr (sq_pos_of_pos hR)
  have hsb : (R ^ 2)⁻¹ * R ^ 2 ≤ 1 :=
    (inv_mul_cancel₀ (pow_ne_zero _ hR.ne')).le
  have hp := cylinderRadial_weighted_gap hR hs hsb hfb hf hg.continuousOn
  rw [← div_eq_mul_inv] at hp
  refine hp.trans (intervalIntegral.integral_mono_on hR.le
    ((continuous_id.mul (hg.pow 2)).intervalIntegrable _ _)
    ((continuous_id.mul (hh.pow 2)).intervalIntegrable _ _) ?_)
  intro r hr
  apply mul_le_mul_of_nonneg_left _ hr.1
  have hd : ‖(d : CylinderPlane)‖ = 1 := by
    simpa only [Metric.mem_sphere, dist_zero_right] using d.property
  have hNorm : ‖g r‖ ≤ ‖D (r • (d : CylinderPlane))‖ := by
    simpa only [g, hd, mul_one] using
      (D (r • (d : CylinderPlane))).le_opNorm (d : CylinderPlane)
  simpa only [Real.norm_eq_abs, sq_abs] using pow_le_pow_left₀ (norm_nonneg _) hNorm 2

/-- The three-dimensional cylinder gap for horizontally differentiable real tests
with square-integrable mass and horizontal derivative. The radius constrains each
horizontal slice and there is no condition on a vertical length. -/
theorem cylinderDirichletGap_real {R : ℝ} (hR : 0 < R)
    (u : CylinderPlane × ℝ → ℝ) (D : CylinderPlane × ℝ → CylinderPlane →L[ℝ] ℝ)
    (hD : ∀ x z, HasFDerivAt (fun y => u (y, z)) (D (x, z)) x)
    (hDc : Continuous D)
    (hSupp : ∀ z, tsupport (fun x => u (x, z)) ⊆ Metric.ball 0 R)
    (hMass : Integrable (fun X => u X ^ 2) volume)
    (hEnergy : Integrable (fun X => ‖D X‖ ^ 2) volume) :
    ((577 / 100) / R ^ 2) * (∫ X, u X ^ 2) ≤ ∫ X, ‖D X‖ ^ 2 := by
  rw [Measure.volume_eq_prod] at hMass hEnergy ⊢
  rw [integral_prod_symm _ hMass, integral_prod_symm _ hEnergy, ← integral_const_mul]
  apply integral_mono (hMass.swap.integral_prod_left.const_mul _) hEnergy.swap.integral_prod_left
  intro z
  exact cylinderDiskDirichletGap_real hR (fun x => u (x, z)) (fun x => D (x, z))
    (fun x => hD x z) (hDc.comp (continuous_id.prodMk continuous_const)) (hSupp z)

/-- The exact rational coefficient is strictly beyond the requested endpoint
\(kR=12/5\). -/
theorem cylinderDirichletGap_threshold {k R : ℝ} (hk : 0 ≤ k) (hR : 0 < R)
    (h : k * R ≤ 12 / 5) : k ^ 2 < (577 / 100) / R ^ 2 := by
  apply (lt_div_iff₀ (sq_pos_of_pos hR)).mpr
  rw [← mul_pow]
  exact (pow_le_pow_left₀ (mul_nonneg hk hR.le) h 2).trans_lt (by norm_num)

end InverseScattering
