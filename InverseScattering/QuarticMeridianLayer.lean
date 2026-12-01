module

public import InverseScattering.ConjugateMeridianLayer
public import InverseScattering.MeridianLayerContinuation
public import InverseScattering.QuarticMeridianChart
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Axial incidence on the quartic wall and its actual source integral -/

public noncomputable section

open MeasureTheory Set Filter
open scoped Topology

set_option autoImplicit false

namespace InverseScattering

private theorem quartic_chart_distance {A : Type*} (Y : A → Fin 3 → ℝ) (z : ℂ) (a : A) :
    squaredDistanceAlong quarticMeridianChart Y (z, a) =
      (quarticMeridianRadius z - (Y a 0 : ℂ)) ^ 2 + (Y a 1 : ℂ) ^ 2 +
        (z - (Y a 2 : ℂ)) ^ 2 := by
  simp [squaredDistanceAlong, Fin.sum_univ_three, quarticMeridianChart, add_assoc]

/-- For sources inside the unit coordinate box, a deficient support in the
specified horizontal direction, upper half, or tilted direction keeps their
single layer from reproducing the axial plane wave on an accumulating quartic
wall germ. Each source may fail a different one of the three witness tests. -/
theorem quartic_axial_layer_not_frequently_eq
    {A : Type*} [TopologicalSpace A] [CompactSpace A] [MeasurableSpace A]
    [OpensMeasurableSpace A] (μ : Measure A) [IsFiniteMeasure μ]
    {k : ℝ} (hk : 0 ≤ k) {g : A → ℂ} (hg : Continuous g)
    {Y : A → Fin 3 → ℝ} (hY : ∀ j, Continuous (fun a => Y a j))
    (hbox : ∀ a j, |Y a j| ≤ 1) (hstart : ∀ a, Y a 0 < 1)
    (hsupport : ∀ a, Y a 0 ≤ 3 / 5 ∨ Y a 2 ≤ 0 ∨ Y a 0 + 2 * Y a 2 ≤ 1) :
    ¬ ∃ᶠ z in 𝓝[≠] (0 : ℂ),
      (∫ a, outgoingKernelOfSquaredDistance k (squaredDistanceAlong quarticMeridianChart Y (z, a)) *
        g a ∂μ) = Complex.exp ((k : ℂ) * z * Complex.I) := by
  intro hGerm
  let K : Set ℂ := quarticLowerRay '' Ici 0
  have hK : IsPreconnected K := isPreconnected_Ici.image _ continuous_quarticLowerRay.continuousOn
  have hz₀ : (0 : ℂ) ∈ K := ⟨0, le_rfl, quarticLowerRay_zero⟩
  have hKU : K ⊆ quarticMeridianDomain := by
    rintro _ ⟨t, _, rfl⟩
    exact quarticLowerRay_mem_quarticMeridianDomain t
  have hAvoid : ∀ z ∈ K, ∀ a, squaredDistanceAlong quarticMeridianChart Y (z, a) ∈
      Complex.slitPlane := by
    rintro _ ⟨t, ht, rfl⟩ a
    rw [quartic_chart_distance]
    exact quarticLowerRay_squaredDistance_mem_slitPlane ht (hstart a) (hsupport a)
  have hIncident : AnalyticOnNhd ℂ (fun z : ℂ => Complex.exp ((k : ℂ) * z * Complex.I)) K :=
    fun _ _ => ((analyticAt_const.mul analyticAt_id).mul analyticAt_const).cexp
  have hEq := outgoingLayer_eqOn_incident_along_connected_set μ k hg isOpen_quarticMeridianDomain
    hKU hK analyticOnNhd_quarticMeridianChart hY hAvoid hIncident hz₀ hGerm
  let N := 2 * Real.exp (k * 11) * ∫ a, ‖g a‖ ∂μ
  let t := max 22 (N + 1)
  have ht : 22 ≤ t := le_max_left _ _
  have ht₀ : 0 ≤ t := by linarith
  have htR : t ≤ quarticRayScale t := calc
    t = (quarticLowerRay t).re := (quarticLowerRay_re t).symm
    _ ≤ ‖quarticLowerRay t‖ := Complex.re_le_norm _
    _ ≤ _ := norm_quarticLowerRay_le t
  have hR : 0 < quarticRayScale t := by linarith
  have hfar : N < quarticRayScale t := by linarith [show N + 1 ≤ t from le_max_right _ _]
  have hzt : quarticLowerRay t ∈ K := ⟨t, ht₀, rfl⟩
  let q := fun a => squaredDistanceAlong quarticMeridianChart Y (quarticLowerRay t, a)
  let w := fun a => q a ^ ((1 : ℂ) / 2)
  have htail (a : A) : w a ^ 2 = q a ∧ ‖q a - (quarticRayScale t : ℂ) ^ 2‖ ≤ 11 * quarticRayScale t := by
    refine ⟨(principalSqrt_sq_and_re_pos (hAvoid _ hzt a)).1, ?_⟩
    dsimp only [q]
    rw [quartic_chart_distance]
    exact meridian_source_error_at_real_level (by linarith) (quarticLowerRay_radial_level t)
      (norm_quarticMeridianRadius_lowerRay_le t) (norm_quarticLowerRay_le_two_scale t)
      (hbox a 0) (hbox a 2) (hbox a 1)
  have hInt := norm_integral_complexOutgoingKernel_le_of_near_real_square μ
    (hg.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)) hk hR
    (C := 11) (by linarith) (Filter.Eventually.of_forall htail)
  have hBound : (2 * Real.exp (k * 11) / quarticRayScale t) * (∫ a, ‖g a‖ ∂μ) < 1 := by
    rw [div_mul_eq_mul_div, div_lt_one hR]
    exact hfar
  have hSmall : ‖Complex.exp ((k : ℂ) * quarticLowerRay t * Complex.I)‖ < 1 := by
    have h := hEq hzt
    dsimp only at h
    rw [← h]
    simpa only [outgoingKernelOfSquaredDistance, q, w, mul_comm (g _) _] using hInt.trans_lt hBound
  rw [Complex.norm_exp_mul_I, Real.exp_lt_one_iff, Complex.mul_im, Complex.ofReal_im,
    Complex.ofReal_re, zero_mul, add_zero, quarticLowerRay_im, mul_neg, neg_neg] at hSmall
  exact (not_lt_of_ge (mul_nonneg hk ht₀)) hSmall

/-- In particular the true outgoing layer differs from the incident wave at
all sufficiently small positive real heights along the quartic outer wall. -/
theorem quartic_axial_layer_eventually_ne_on_real_wall
    {A : Type*} [TopologicalSpace A] [CompactSpace A] [MeasurableSpace A]
    [OpensMeasurableSpace A] (μ : Measure A) [IsFiniteMeasure μ]
    {k : ℝ} (hk : 0 ≤ k) {g : A → ℂ} (hg : Continuous g)
    {Y : A → Fin 3 → ℝ} (hY : ∀ j, Continuous (fun a => Y a j))
    (hbox : ∀ a j, |Y a j| ≤ 1) (hstart : ∀ a, Y a 0 < 1)
    (hsupport : ∀ a, Y a 0 ≤ 3 / 5 ∨ Y a 2 ≤ 0 ∨ Y a 0 + 2 * Y a 2 ≤ 1) :
    ∀ᶠ (x : ℝ) in 𝓝[>] (0 : ℝ),
      (∫ a, outgoingKernelOfSquaredDistance k (squaredDistanceAlong quarticMeridianChart Y
        ((x : ℂ), a)) * g a ∂μ) ≠ Complex.exp ((k : ℂ) * (x : ℂ) * Complex.I) := by
  have hlim : Tendsto (fun x : ℝ => (x : ℂ)) (𝓝[>] 0) (𝓝[≠] 0) :=
    Complex.continuous_ofReal.continuousWithinAt.tendsto_nhdsWithin
      (fun _ hx => by simpa using (ne_of_gt hx))
  exact hlim.eventually (not_frequently.mp (quartic_axial_layer_not_frequently_eq μ hk hg hY hbox hstart hsupport))

end InverseScattering
