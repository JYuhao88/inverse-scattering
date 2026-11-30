module

public import InverseScattering.OscillatoryIncidence
public import InverseScattering.ProlateMeridian
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Tactic.Linarith

/-! # Axial incident waves exclude a fixed finite angular cutoff -/

public section

open Set Filter Topology

set_option autoImplicit false

namespace InverseScattering

/-- Along expanding prolate coordinate surfaces a physical axial plane wave
plus a scattered field cannot eventually have every meridional profile in one
fixed finite-dimensional angular space. The shell separation argument would
force just this cutoff for matching confocal Dirichlet boundaries. -/
theorem no_prolate_angular_cutoff_of_farField
    {k f R : ℝ} {s : Space3 → ℂ} {a : UnitSphere3 → ℂ}
    (hk : 0 < k) (hf : 0 < f) (hs : HasPhysicalFarField k s a)
    (hc : ContinuousOn s {x | R < ‖x‖}) (W : Submodule ℂ AngularProfile)
    [FiniteDimensional ℂ W] :
    ¬ ∀ᶠ ξ : ℝ in atTop, ∃ v : W, ∀ η : AngularCoordinate,
      (v : AngularProfile) η =
        planeWave k (EuclideanSpace.single 2 1) (prolateMeridian f ξ η) +
          s (prolateMeridian f ξ η) := by
  intro hCut
  have hsmall := hs.eventually_small_on_prolateMeridian hc hf (show 0 < (1/4 : ℝ) by norm_num)
  obtain ⟨L, hL⟩ := eventually_atTop.mp (hCut.and hsmall)
  have hFreq := frequently_angularPlaneWave_far_of_finiteDimensional W
  obtain ⟨t, ht, hfar⟩ := (hFreq.and_eventually (eventually_ge_atTop (L * (k * f)))).exists
  let ξ := t / (k * f)
  have hγ := mul_pos hk hf
  have hξ : L ≤ ξ := (le_div_iff₀ hγ).mpr hfar
  obtain ⟨⟨v, hv⟩, hε⟩ := hL ξ hξ
  have hPhase : k * f * ξ = t := by
    dsimp only [ξ]
    rw [mul_comm (k * f), div_mul_cancel₀ _ hγ.ne']
  have hnear : ‖angularPlaneWave t - (v : AngularProfile)‖ ≤ 1/4 := by
    apply (ContinuousMap.norm_le _ (by norm_num : 0 ≤ (1/4 : ℝ))).mpr
    intro η
    rw [ContinuousMap.sub_apply, hv, axial_planeWave_prolateMeridian, hPhase]
    change ‖Complex.exp ((t * (η : ℝ) : ℝ) * Complex.I) -
      (Complex.exp ((t * (η : ℝ) : ℝ) * Complex.I) + _)‖ ≤ _
    simpa only [sub_add_cancel_left, norm_neg] using hε η
  linarith [ht v]

/-- On a real meridian through the incident direction, a spheroidal slice has
incident phase `t * η + c / t * g η`, where `|g η| ≤ 1`. A uniformly small
scattered correction cannot put all large slices in a fixed finite angular span. -/
theorem no_angular_cutoff_of_reciprocal_phase
    (W : Submodule ℂ AngularProfile) [FiniteDimensional ℂ W]
    (c : ℝ) (g : AngularCoordinate → ℝ) (hg : ∀ η, |g η| ≤ 1)
    (s : ℝ → AngularCoordinate → ℂ)
    (hs : ∀ᶠ t : ℝ in atTop, ∀ η, ‖s t η‖ ≤ 1 / 8) :
    ¬ ∀ᶠ t : ℝ in atTop, ∃ v : W, ∀ η,
      (v : AngularProfile) η = angularPlaneWave t η *
        Complex.exp (Complex.I * ((c / t * g η : ℝ) : ℂ)) + s t η := by
  intro hCut
  obtain ⟨t, hFar, hCut, hs, hLarge⟩ :=
    ((frequently_angularPlaneWave_far_of_finiteDimensional W).and_eventually
      (hCut.and (hs.and (eventually_ge_atTop (1 + 8 * |c|))))).exists
  obtain ⟨v, hv⟩ := hCut
  have ht : 0 < t := by linarith [abs_nonneg c]
  have hc : |c| / t ≤ 1 / 8 := (div_le_iff₀ ht).2 (by linarith)
  have hNear : ‖angularPlaneWave t - (v : AngularProfile)‖ ≤ 1 / 4 := by
    apply (ContinuousMap.norm_le _ (by norm_num : 0 ≤ (1 / 4 : ℝ))).mpr
    intro η
    let δ : ℝ := c / t * g η
    have hδ : |δ| ≤ 1 / 8 := calc
      |δ| = (|c| / t) * |g η| := by simp [δ, abs_mul, abs_div, abs_of_pos ht]
      _ ≤ |c| / t := mul_le_of_le_one_right (by positivity) (hg η)
      _ ≤ _ := hc
    let phase : ℂ := Complex.exp (Complex.I * (δ : ℂ))
    have hPhase : ‖1 - phase‖ ≤ |δ| := by
      rw [norm_sub_rev]
      exact Real.norm_exp_I_mul_ofReal_sub_one_le
    rw [ContinuousMap.sub_apply, hv]
    change ‖angularPlaneWave t η - (angularPlaneWave t η * phase + s t η)‖ ≤ 1 / 4
    have hRewrite : angularPlaneWave t η - (angularPlaneWave t η * phase + s t η) =
        angularPlaneWave t η * (1 - phase) - s t η := by ring
    rw [hRewrite]
    calc
      _ ≤ ‖angularPlaneWave t η * (1 - phase)‖ + ‖s t η‖ := norm_sub_le _ _
      _ ≤ 1 / 4 := by
        rw [norm_mul, norm_angularPlaneWave_apply, one_mul]
        linarith [hPhase, hs η]
  linarith [hFar v]

end InverseScattering
