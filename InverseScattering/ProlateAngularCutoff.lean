module

public import InverseScattering.OscillatoryIncidence
public import InverseScattering.ProlateMeridian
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

end InverseScattering
