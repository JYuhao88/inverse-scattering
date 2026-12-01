module

public import InverseScattering.CylindricalHelmholtz
public import InverseScattering.HolomorphicLayer
public import InverseScattering.LayerCapacity
import Mathlib.Analysis.Analytic.Constructions

/-! # Real analyticity of a physical acoustic layer along the axis -/

public noncomputable section

open Filter MeasureTheory Set Topology
open scoped InnerProductSpace

set_option autoImplicit false

namespace InverseScattering

private def axisChart (e : Space3) (j : Fin 3) (z : ℂ) : ℂ :=
  z * (e j : ℂ)

private theorem axisChart_ofReal (e : Space3) (j : Fin 3) (z : ℝ) :
    axisChart e j (z : ℂ) = ((z • e) j : ℂ) := by
  simp [axisChart, ← Complex.ofReal_mul]

private theorem squaredDistanceAlong_axis_ofReal {A : Type*} (source : A → Space3)
    (e : Space3) (z : ℝ) (a : A) :
    squaredDistanceAlong (axisChart e) (fun b j => source b j) ((z : ℂ), a) =
      (dist (z • e) (source a) : ℂ) ^ 2 := by
  unfold squaredDistanceAlong
  simp_rw [axisChart_ofReal, ← Complex.ofReal_sub, ← Complex.ofReal_pow, ← Complex.ofReal_sum]
  congr 1
  rw [dist_eq_norm, EuclideanSpace.real_norm_sq_eq]
  rfl

private theorem axis_kernel_mul_eq_acousticGreen
    {A : Type*} (k z : ℝ) (e : Space3) (source : A → Space3) (a : A)
    (ha : z • e ≠ source a) (g : ℂ) :
    outgoingKernelOfSquaredDistance k
        (squaredDistanceAlong (axisChart e) (fun b j => source b j) ((z : ℂ), a)) *
        (g / (4 * (Real.pi : ℂ))) = acousticGreen k (z • e) (source a) * g := by
  have hdist : 0 < dist (z • e) (source a) := dist_pos.mpr ha
  rw [squaredDistanceAlong_axis_ofReal, outgoingKernelOfSquaredDistance_real_sq k hdist,
    acousticGreen]
  push_cast
  field_simp [Complex.ofReal_ne_zero.mpr hdist.ne', Complex.ofReal_ne_zero.mpr Real.pi_ne_zero]

/-- A compact continuous physical acoustic layer is real-analytic on every
open set of axis heights separated pointwise from the source. -/
theorem analyticOnNhd_acousticGreenLayer_ray
    {A : Type*} [TopologicalSpace A] [CompactSpace A] [MeasurableSpace A]
    [OpensMeasurableSpace A] (μ : Measure A) [IsFiniteMeasure μ]
    (k : ℝ) (e : Space3) {source : A → Space3} (hsource : Continuous source)
    {g : A → ℂ} (hg : Continuous g) {J : Set ℝ} (hJ : IsOpen J)
    (havoid : ∀ z ∈ J, ∀ a, z • e ≠ source a) :
    AnalyticOnNhd ℝ (fun z =>
      ∫ a, acousticGreen k (z • e) (source a) * g a ∂μ) J := by
  intro z hz
  have hChart (j : Fin 3) : AnalyticOnNhd ℂ (axisChart e j) univ := by
    intro w _
    exact analyticAt_id.mul analyticAt_const
  have hcoord (j : Fin 3) : Continuous (fun a => source a j) := by fun_prop
  have hslit (a : A) :
      squaredDistanceAlong (axisChart e) (fun b j => source b j) ((z : ℂ), a) ∈
        Complex.slitPlane := by
    rw [squaredDistanceAlong_axis_ofReal]
    exact Complex.mem_slitPlane_iff.mpr (Or.inl (by
      rw [← Complex.ofReal_pow, Complex.ofReal_re]
      exact pow_pos (dist_pos.mpr (havoid z hz a)) _))
  have han := analyticAt_outgoingLayer_along μ k (hg.div_const (4 * (Real.pi : ℂ)))
    isOpen_univ (mem_univ (z : ℂ)) hChart hcoord hslit
  have hreal := (han.restrictScalars (𝕜 := ℝ)).comp (Complex.ofRealCLM.analyticAt z)
  refine hreal.congr ?_
  filter_upwards [hJ.eventually_mem hz] with t ht
  apply integral_congr_ae
  filter_upwards with a
  exact axis_kernel_mul_eq_acousticGreen k t e source a (havoid t ht a) (g a)

/-- A physical plane wave restricts to a real-analytic function on a line. -/
theorem analyticAt_planeWave_ray (k : ℝ) (d e : Space3) (z : ℝ) :
    AnalyticAt ℝ (fun t => planeWave k d (t • e)) z := by
  have hReal : AnalyticAt ℝ (fun t : ℝ => k * (t * ⟪d, e⟫_ℝ)) z :=
    analyticAt_const.mul (analyticAt_id.mul analyticAt_const)
  have hphase : AnalyticAt ℝ
      (fun t : ℝ => ((k * (t * ⟪d, e⟫_ℝ) : ℝ) : ℂ) * Complex.I) z :=
    ((Complex.ofRealCLM.analyticAt _).comp hReal).mul analyticAt_const
  have hw : (fun t => planeWave k d (t • e)) =
      fun t => Complex.exp (((k * (t * ⟪d, e⟫_ℝ) : ℝ) : ℂ) * Complex.I) := by
    funext t
    rw [planeWave, real_inner_smul_right]
  rw [hw, Complex.exp_eq_exp_ℂ]
  exact (NormedSpace.exp_analytic (𝕂 := ℝ) _).comp hphase

/-- The physical total field on an exterior axis tail is real-analytic given
its plane-wave and physical single-layer representation there. -/
theorem analyticOnNhd_physicalTotal_ray_of_layer
    {A : Type*} [TopologicalSpace A] [CompactSpace A] [MeasurableSpace A]
    [OpensMeasurableSpace A] (μ : Measure A) [IsFiniteMeasure μ]
    {k h : ℝ} {d e : Space3} {u : Space3 → ℂ}
    {source : A → Space3} (hsource : Continuous source) {g : A → ℂ} (hg : Continuous g)
    (havoid : ∀ z > h, ∀ a, z • e ≠ source a)
    (hrep : ∀ z > h, u (z • e) = planeWave k d (z • e) -
      ∫ a, acousticGreen k (z • e) (source a) * g a ∂μ) :
    AnalyticOnNhd ℝ (fun z => u (z • e)) (Ioi h) := by
  intro z hz
  have han := (analyticAt_planeWave_ray k d e z).sub
    (analyticOnNhd_acousticGreenLayer_ray μ k e hsource hg isOpen_Ioi havoid z hz)
  refine han.congr ?_
  filter_upwards [isOpen_Ioi.eventually_mem hz] with t ht
  exact (hrep t ht).symm

/-- The ray theorem specialized to the physical meridian axis. -/
theorem analyticOnNhd_physicalTotal_axis_of_layer
    {A : Type*} [TopologicalSpace A] [CompactSpace A] [MeasurableSpace A]
    [OpensMeasurableSpace A] (μ : Measure A) [IsFiniteMeasure μ]
    {k h : ℝ} {d : Space3} {u : Space3 → ℂ}
    {source : A → Space3} (hsource : Continuous source) {g : A → ℂ} (hg : Continuous g)
    (havoid : ∀ z > h, ∀ a, meridianPoint 0 z ≠ source a)
    (hrep : ∀ z > h, u (meridianPoint 0 z) = planeWave k d (meridianPoint 0 z) -
      ∫ a, acousticGreen k (meridianPoint 0 z) (source a) * g a ∂μ) :
    AnalyticOnNhd ℝ (fun z => u (meridianPoint 0 z)) (Ioi h) := by
  simp only [meridianPoint, zero_smul, zero_add] at havoid hrep ⊢
  exact analyticOnNhd_physicalTotal_ray_of_layer μ hsource hg havoid hrep

end InverseScattering
