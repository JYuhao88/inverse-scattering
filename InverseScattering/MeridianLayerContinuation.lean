module

public import InverseScattering.PolynomialMeridians
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Propagation of the physical layer along a connected set of observations -/

public section

open MeasureTheory Set Filter
open scoped Topology

set_option autoImplicit false

namespace InverseScattering

/-- Slit avoidance by the sources is only needed on the connected observation
set itself. Compactness of the source space supplies the locally uniform
neighborhoods needed for the holomorphic integral, even when the observation
set is a real path in the complex parameter plane. -/
theorem outgoingLayer_eqOn_incident_along_connected_set
    {A ι : Type*} [Fintype ι] [TopologicalSpace A] [CompactSpace A]
    [MeasurableSpace A] [OpensMeasurableSpace A]
    (μ : Measure A) [IsFiniteMeasure μ] (k : ℝ)
    {g : A → ℂ} (hg : Continuous g)
    {U K : Set ℂ} (hU : IsOpen U) (hKU : K ⊆ U) (hK : IsPreconnected K)
    {γ : ι → ℂ → ℂ} (hγ : ∀ j, AnalyticOnNhd ℂ (γ j) U)
    {y : A → ι → ℝ} (hy : ∀ j, Continuous (fun a => y a j))
    (hAvoid : ∀ z ∈ K, ∀ a, squaredDistanceAlong γ y (z, a) ∈ Complex.slitPlane)
    {incident : ℂ → ℂ} (hIncident : AnalyticOnNhd ℂ incident K)
    {z₀ : ℂ} (hz₀ : z₀ ∈ K)
    (hGerm : ∃ᶠ z in 𝓝[≠] z₀,
      (∫ a, outgoingKernelOfSquaredDistance k (squaredDistanceAlong γ y (z, a)) * g a ∂μ) =
        incident z) :
    EqOn (fun z => ∫ a, outgoingKernelOfSquaredDistance k (squaredDistanceAlong γ y (z, a)) *
      g a ∂μ) incident K := by
  have hLayer : AnalyticOnNhd ℂ (fun z => ∫ a, outgoingKernelOfSquaredDistance k
      (squaredDistanceAlong γ y (z, a)) * g a ∂μ) K := fun z hz =>
    analyticAt_outgoingLayer_along μ k hg hU (hKU hz) hγ hy (hAvoid z hz)
  exact hLayer.eqOn_of_preconnected_of_frequently_eq hIncident hK hz₀ hGerm

/-- On a real radial level, bounded real source coordinates perturb the
complex squared distance by at most a constant times the radial scale. -/
theorem meridian_source_error_at_real_level {ρ z : ℂ} {R a b c : ℝ}
    (hR : 1 ≤ R) (hLevel : ρ ^ 2 + z ^ 2 = (R : ℂ) ^ 2)
    (hρ : ‖ρ‖ ≤ 2 * R) (hz : ‖z‖ ≤ 2 * R)
    (ha : |a| ≤ 1) (hb : |b| ≤ 1) (hc : |c| ≤ 1) :
    ‖(ρ - (a : ℂ)) ^ 2 + (c : ℂ) ^ 2 + (z - (b : ℂ)) ^ 2 - (R : ℂ) ^ 2‖ ≤ 11 * R := by
  rw [← hLevel, show (ρ - (a : ℂ)) ^ 2 + (c : ℂ) ^ 2 + (z - (b : ℂ)) ^ 2 -
      (ρ ^ 2 + z ^ 2) = ((a : ℂ) ^ 2 + (b : ℂ) ^ 2 + (c : ℂ) ^ 2) -
      (2 * ρ * (a : ℂ) + 2 * z * (b : ℂ)) by ring]
  have hunit {v : ℝ} (hv : |v| ≤ 1) : ‖(v : ℂ) ^ 2‖ ≤ 1 := by
    rw [norm_pow, Complex.norm_real, Real.norm_eq_abs]
    simpa using pow_le_pow_left₀ (abs_nonneg v) hv 2
  have hlin {w : ℂ} {v : ℝ} (hw : ‖w‖ ≤ 2 * R) (hv : |v| ≤ 1) :
      ‖2 * w * (v : ℂ)‖ ≤ 4 * R := by
    rw [norm_mul, norm_mul, Complex.norm_real, Real.norm_eq_abs]
    norm_num
    calc
      2 * ‖w‖ * |v| ≤ 2 * ‖w‖ * 1 := by gcongr
      _ ≤ 4 * R := by linarith
  calc
    _ ≤ (‖(a : ℂ) ^ 2‖ + ‖(b : ℂ) ^ 2‖ + ‖(c : ℂ) ^ 2‖) +
          (‖2 * ρ * (a : ℂ)‖ + ‖2 * z * (b : ℂ)‖) := by
      refine (norm_sub_le _ _).trans (add_le_add ?_ (norm_add_le _ _))
      exact (norm_add_le _ _).trans (add_le_add_left (norm_add_le _ _) _)
    _ ≤ 11 * R := by linarith [hunit ha, hunit hb, hunit hc, hlin hρ ha, hlin hz hb]

end InverseScattering
