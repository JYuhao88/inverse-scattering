module

public import Mathlib.MeasureTheory.Function.L2Space
public import Mathlib.Topology.MetricSpace.HausdorffDistance
import Mathlib.Tactic.FieldSimp

/-! # Invariance of three-dimensional surface \(L^2\) under Neumann dilation -/

public noncomputable section

open MeasureTheory
open scoped ENNReal

set_option autoImplicit false

namespace InverseScattering

variable {α β : Type*} [MeasurableSpace α] [MeasurableSpace β]

/-- The physical surface measure after dilation, with the area factor \(s^2\). -/
@[expose] def dilatedNeumannMeasure (e : α ≃ᵐ β) (s : ℝ) (μ : Measure α) : Measure β :=
  ENNReal.ofReal (s ^ 2) • Measure.map e μ

/-- Dilation preserves the squared \(L^2\) integral when surface area scales
quadratically and the Neumann value scales inversely. -/
theorem dilatedNeumann_integral_norm_sq (e : α ≃ᵐ β) {s : ℝ} (hs : 0 < s)
    (μ : Measure α) {f : α → ℂ} {g : β → ℂ}
    (hg : ∀ᵐ x ∂μ, g (e x) = (s⁻¹ : ℝ) • f x) :
    (∫ y, ‖g y‖ ^ 2 ∂dilatedNeumannMeasure e s μ) =
      ∫ x, ‖f x‖ ^ 2 ∂μ := by
  rw [dilatedNeumannMeasure, integral_smul_measure, ENNReal.toReal_ofReal (sq_nonneg _),
    integral_map_equiv, smul_eq_mul, ← integral_const_mul]
  apply integral_congr_ae
  filter_upwards [hg] with x hx
  rw [hx, norm_smul, Real.norm_eq_abs, abs_of_pos (inv_pos.mpr hs), mul_pow]
  field_simp

/-- Any isometry taking a comparison set onto the transported set preserves
the distance to that entire set. -/
theorem dilatedNeumann_infDist_of_image {X Y : Type*} [PseudoMetricSpace X] [PseudoMetricSpace Y]
    {F : X → Y} (hF : Isometry F) {S : Set X} {T : Set Y} (hT : F '' S = T) (x : X) :
    Metric.infDist (F x) T = Metric.infDist x S := by
  rw [← hT]
  exact Metric.infDist_image hF

private theorem memLp_dilatedNeumann (e : α ≃ᵐ β) (s : ℝ) (μ : Measure α)
    (f : Lp ℂ 2 μ) :
    MemLp (fun y => (s⁻¹ : ℝ) • f (e.symm y)) 2 (dilatedNeumannMeasure e s μ) := by
  have he : MeasurePreserving (e.symm : β → α) (Measure.map e μ) μ :=
    ⟨e.symm.measurable, e.map_symm_map⟩
  exact (((Lp.memLp f).comp_measurePreserving he).const_smul s⁻¹).smul_measure ENNReal.ofReal_ne_top

/-- Transport physical Neumann values between the two surface \(L^2\) spaces. -/
def dilatedNeumannLp (e : α ≃ᵐ β) (s : ℝ) (μ : Measure α)
    (f : Lp ℂ 2 μ) : Lp ℂ 2 (dilatedNeumannMeasure e s μ) :=
  (memLp_dilatedNeumann e s μ f).toLp _

theorem dilatedNeumannLp_apply_ae (e : α ≃ᵐ β) (s : ℝ) (μ : Measure α) (f : Lp ℂ 2 μ) :
    (dilatedNeumannLp e s μ f : β → ℂ) =ᵐ[dilatedNeumannMeasure e s μ]
      (fun y => (s⁻¹ : ℝ) • f (e.symm y)) :=
  (memLp_dilatedNeumann e s μ f).coeFn_toLp

private theorem lp_two_norm_sq_eq_integral {γ : Type*} [MeasurableSpace γ] {ν : Measure γ}
    (f : Lp ℂ 2 ν) : ‖f‖ ^ 2 = ∫ y, ‖f y‖ ^ 2 ∂ν := by
  rw [← inner_self_eq_norm_sq (𝕜 := ℂ), L2.inner_def]
  simp_rw [inner_self_eq_norm_sq_to_K]
  change (∫ a, (↑‖f a‖ : ℂ) ^ 2 ∂ν).re = _
  simp_rw [← Complex.ofReal_pow]
  rw [integral_complex_ofReal, Complex.ofReal_re]

/-- The physical transport is an isometry on the actual \(L^2\) spaces. -/
theorem isometry_dilatedNeumannLp (e : α ≃ᵐ β) {s : ℝ} (hs : 0 < s) (μ : Measure α) :
    Isometry (dilatedNeumannLp e s μ) := by
  apply Isometry.of_dist_eq
  intro f h
  rw [dist_eq_norm, dist_eq_norm]
  apply (sq_eq_sq₀ (norm_nonneg _) (norm_nonneg _)).mp
  rw [lp_two_norm_sq_eq_integral, lp_two_norm_sq_eq_integral]
  let g (y : β) := (s⁻¹ : ℝ) • (f (e.symm y) - h (e.symm y))
  have hg := dilatedNeumann_integral_norm_sq e hs μ (f := fun x => f x - h x) (g := g)
    (Filter.Eventually.of_forall fun x => by simp [g])
  calc
    _ = ∫ y, ‖g y‖ ^ 2 ∂dilatedNeumannMeasure e s μ := by
      apply integral_congr_ae
      filter_upwards [Lp.coeFn_sub (dilatedNeumannLp e s μ f) (dilatedNeumannLp e s μ h),
        dilatedNeumannLp_apply_ae e s μ f, dilatedNeumannLp_apply_ae e s μ h]
        with y hsub hf hh
      change ‖(dilatedNeumannLp e s μ f - dilatedNeumannLp e s μ h) y‖ ^ 2 = ‖g y‖ ^ 2
      simp only [Pi.sub_apply] at hsub
      rw [hsub, hf, hh, ← smul_sub]
    _ = ∫ x, ‖f x - h x‖ ^ 2 ∂μ := hg
    _ = _ := by
      apply integral_congr_ae
      filter_upwards [Lp.coeFn_sub f h] with x hx
      change ‖f x - h x‖ ^ 2 = ‖(f - h) x‖ ^ 2
      rw [hx, Pi.sub_apply]

/-- The \(L^2\) distance to a whole transported shell trace set is invariant. -/
theorem dilatedNeumannLp_infDist_image (e : α ≃ᵐ β) {s : ℝ} (hs : 0 < s) (μ : Measure α)
    (S : Set (Lp ℂ 2 μ)) (f : Lp ℂ 2 μ) :
    Metric.infDist (dilatedNeumannLp e s μ f) (dilatedNeumannLp e s μ '' S) =
      Metric.infDist f S :=
  Metric.infDist_image (isometry_dilatedNeumannLp e hs μ)

end InverseScattering
