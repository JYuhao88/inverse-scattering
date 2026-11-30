module

public import InverseScattering.HolomorphicLayer
public import Mathlib.Analysis.Analytic.Composition
public import Mathlib.Analysis.Analytic.IsolatedZeros
public import Mathlib.Analysis.Real.Sqrt
public import Mathlib.Analysis.Complex.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Analytic continuation and explicit clearances for complex meridians -/

public section

open MeasureTheory Set Filter
open scoped Topology

set_option autoImplicit false

namespace InverseScattering

/-- A zero germ determines the restriction to a connected complex meridian
chart inside a domain of holomorphy. -/
theorem complex_meridian_eqOn_zero
    {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]
    {domain : Set ℂ} {tube : Set E} {chart : ℂ → E} {field : E → ℂ} {z₀ : ℂ}
    (hChart : AnalyticOnNhd ℂ chart domain) (hField : AnalyticOnNhd ℂ field tube)
    (hTube : MapsTo chart domain tube) (hConnected : IsPreconnected domain)
    (hz₀ : z₀ ∈ domain) (hZero : ∃ᶠ z in 𝓝[≠] z₀, field (chart z) = 0) :
    EqOn (field ∘ chart) 0 domain :=
  (hField.comp hChart hTube).eqOn_zero_of_preconnected_of_frequently_eq_zero
    hConnected hz₀ hZero

/-- Agreement with an analytic incident field on an accumulating germ forces
agreement with the actual outgoing layer along the connected chart. The
density absorbs the physical factor \(1/(4\pi)\). -/
theorem outgoingLayer_eqOn_incident_of_frequently_eq
    {A ι : Type*} [Fintype ι]
    [TopologicalSpace A] [CompactSpace A] [MeasurableSpace A] [OpensMeasurableSpace A]
    (μ : Measure A) [IsFiniteMeasure μ] (k : ℝ)
    {g : A → ℂ} (hg : Continuous g)
    {U : Set ℂ} (hU : IsOpen U) (hConnected : IsPreconnected U)
    {γ : ι → ℂ → ℂ} (hγ : ∀ j, AnalyticOnNhd ℂ (γ j) U)
    {y : A → ι → ℝ} (hy : ∀ j, Continuous (fun a => y a j))
    (hAvoid : ∀ z ∈ U, ∀ a, squaredDistanceAlong γ y (z, a) ∈ Complex.slitPlane)
    {incident : ℂ → ℂ} (hIncident : AnalyticOnNhd ℂ incident U)
    {z₀ : ℂ} (hz₀ : z₀ ∈ U)
    (hGerm : ∃ᶠ z in 𝓝[≠] z₀,
      (∫ a, outgoingKernelOfSquaredDistance k (squaredDistanceAlong γ y (z, a)) * g a ∂μ) =
        incident z) :
    EqOn (fun z => ∫ a, outgoingKernelOfSquaredDistance k (squaredDistanceAlong γ y (z, a)) *
      g a ∂μ) incident U := by
  have hLayer : AnalyticOnNhd ℂ (fun z => ∫ a,
      outgoingKernelOfSquaredDistance k (squaredDistanceAlong γ y (z, a)) * g a ∂μ) U :=
    fun z hz => analyticAt_outgoingLayer_along μ k hg hU hz hγ hy (hAvoid z hz)
  exact hLayer.eqOn_of_preconnected_of_frequently_eq hIncident hConnected hz₀ hGerm

/-- An upper bound on the outgoing kernel at a point of the chart rules out
the germ of a zero total field if the incident modulus exceeds the resulting
source integral bound. -/
theorem outgoingLayer_not_frequently_eq_incident_of_kernel_bound
    {A ι : Type*} [Fintype ι]
    [TopologicalSpace A] [CompactSpace A] [MeasurableSpace A] [OpensMeasurableSpace A]
    (μ : Measure A) [IsFiniteMeasure μ] (k : ℝ)
    {g : A → ℂ} (hg : Continuous g)
    {U : Set ℂ} (hU : IsOpen U) (hConnected : IsPreconnected U)
    {γ : ι → ℂ → ℂ} (hγ : ∀ j, AnalyticOnNhd ℂ (γ j) U)
    {y : A → ι → ℝ} (hy : ∀ j, Continuous (fun a => y a j))
    (hAvoid : ∀ z ∈ U, ∀ a, squaredDistanceAlong γ y (z, a) ∈ Complex.slitPlane)
    {incident : ℂ → ℂ} (hIncident : AnalyticOnNhd ℂ incident U)
    {z₀ z₁ : ℂ} (hz₀ : z₀ ∈ U) (hz₁ : z₁ ∈ U)
    {B : ℝ}
    (hBound : ∀ a,
      ‖outgoingKernelOfSquaredDistance k (squaredDistanceAlong γ y (z₁, a))‖ ≤ B)
    (hLarge : B * (∫ a, ‖g a‖ ∂μ) < ‖incident z₁‖) :
    ¬ (∃ᶠ z in 𝓝[≠] z₀,
      (∫ a, outgoingKernelOfSquaredDistance k (squaredDistanceAlong γ y (z, a)) * g a ∂μ) =
        incident z) := by
  intro hGerm
  have hEq := outgoingLayer_eqOn_incident_of_frequently_eq
    μ k hg hU hConnected hγ hy hAvoid hIncident hz₀ hGerm hz₁
  let Q (a : A) := squaredDistanceAlong γ y (z₁, a)
  have hQ : Continuous Q := by
    unfold Q squaredDistanceAlong
    exact continuous_finsetSum _ (fun j _ =>
      ((show Continuous (fun _ : A => γ j z₁) from continuous_const).sub
        (Complex.continuous_ofReal.comp (hy j))).pow 2)
  let F (a : A) := outgoingKernelOfSquaredDistance k (Q a) * g a
  have hF : Continuous F :=
    ((analyticOnNhd_outgoingKernelOfSquaredDistance k).continuousOn.comp_continuous
      hQ (fun a => hAvoid z₁ hz₁ a)).mul hg
  apply hLarge.not_ge
  calc
    ‖incident z₁‖ = ‖∫ a, F a ∂μ‖ := by rw [← hEq]
    _ ≤ ∫ a, ‖F a‖ ∂μ := norm_integral_le_integral_norm _
    _ ≤ ∫ a, B * ‖g a‖ ∂μ := by
      have hMajorant : Integrable (fun a => B * ‖g a‖) μ :=
        (continuous_const.mul hg.norm).integrable_of_hasCompactSupport
          (HasCompactSupport.of_compactSpace _)
      apply integral_mono
        (hF.norm.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)) hMajorant
      intro a
      change ‖outgoingKernelOfSquaredDistance k (squaredDistanceAlong γ y (z₁, a)) * g a‖ ≤
        B * ‖g a‖
      rw [norm_mul]
      exact mul_le_mul_of_nonneg_right (hBound a) (norm_nonneg (g a))
    _ = B * (∫ a, ‖g a‖ ∂μ) := integral_const_mul B _

/-- Passage across a quartic forbidden radial interval only requires a
uniform clearance equal to the height of the imaginary radius. -/
theorem quartic_meridian_imaginary_radius_le
    {A a b z : ℝ} (hA : 0 ≤ A) (hab : a ^ 2 ≤ b ^ 2) :
    Real.sqrt (A * ((z ^ 2 - a ^ 2) * (b ^ 2 - z ^ 2))) ≤
      Real.sqrt A * ((b ^ 2 - a ^ 2) / 2) := by
  rw [Real.sqrt_mul hA]
  refine mul_le_mul_of_nonneg_left ?_ (Real.sqrt_nonneg A)
  apply Real.sqrt_le_iff.mpr
  constructor
  · linarith
  · nlinarith [sq_nonneg (2 * z ^ 2 - a ^ 2 - b ^ 2)]

/-- For the sextic profile (1-z²)(1+z⁴), the radial point along the
imaginary equatorial path remains uniformly farther out than its imaginary
displacement by at least √2 - 1. -/
theorem sextic_meridian_imaginary_height_le {t : ℝ} (ht : 0 ≤ t) :
    t + (Real.sqrt 2 - 1) ≤ Real.sqrt ((1 + t ^ 2) * (1 + t ^ 4)) := by
  have hs : (Real.sqrt 2) ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  have hsOne : 1 ≤ Real.sqrt 2 := (Real.le_sqrt (by norm_num) (by norm_num)).2 (by norm_num)
  by_cases htOne : t ≤ 1
  · have h : t + (Real.sqrt 2 - 1) ≤ Real.sqrt (1 + t ^ 2) := by
      apply (Real.le_sqrt (by linarith) (by positivity)).2
      nlinarith [mul_nonneg (sub_nonneg.mpr htOne) (sub_nonneg.mpr hsOne)]
    exact h.trans (Real.sqrt_le_sqrt (by nlinarith [mul_nonneg (sq_nonneg t) (by positivity :
      0 ≤ t ^ 4)]))
  · have htOne' : 1 ≤ t := le_of_not_ge htOne
    have hPow : 1 ≤ t ^ 4 := one_le_pow₀ htOne'
    have hSqrt : Real.sqrt 2 * t ≤ Real.sqrt ((1 + t ^ 2) * (1 + t ^ 4)) := by
      apply (Real.le_sqrt (by positivity) (by positivity)).2
      rw [mul_pow, hs]
      nlinarith [mul_nonneg (sq_nonneg t) (sub_nonneg.mpr hPow)]
    exact (show t + (Real.sqrt 2 - 1) ≤ Real.sqrt 2 * t by
      nlinarith [mul_nonneg (sub_nonneg.mpr htOne') (sub_nonneg.mpr hsOne)]).trans hSqrt

end InverseScattering
