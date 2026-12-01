module

public import InverseScattering.ShellMatching
public import InverseScattering.StripSampleBudget

/-! # Outer-wall sample tests for a fixed physical plane wave -/

public section

set_option autoImplicit false

namespace InverseScattering

open Metric Set
open scoped BigOperators

/-- A bounded holomorphic probe agreeing at the sampled points with weighted
inner total-field values on the outer boundary gives a cardinality bound
whenever the two physical far fields agree. The probe can use any disk chart. -/
theorem outer_sample_count_of_same_farField
    {k R : ℝ} {d : UnitSphere3} {Di Do : Set Space3} {u v si so : Space3 → ℂ}
    {a : UnitSphere3 → ℂ} (hk : 0 < k) (hR : 0 ≤ R)
    (hOpen : IsOpen Do) (hInclude : Di ⊆ Do)
    (hConn : IsPreconnected (closure Do)ᶜ) (hTail : {x | R < ‖x‖} ⊆ (closure Do)ᶜ)
    (hAccessible : frontier Do ⊆ closure (closure Do)ᶜ)
    (hu : SoundSoftPlaneWaveField k d Di u si a) (hv : SoundSoftPlaneWaveField k d Do v so a)
    (s : Finset ℂ) {f : ℂ → ℂ} {w : ℂ} {B m θ : ℝ}
    {point : ℂ → Space3} {weight : ℂ → ℂ}
    (hwall : ∀ z ∈ s, point z ∈ frontier Do)
    (hvalue : ∀ z ∈ s, f z = weight z * u (point z))
    (hf : DifferentiableOn ℂ f (ball 0 1)) (hw : w ∈ ball 0 1)
    (hB : ∀ z ∈ ball 0 1, ‖f z‖ ≤ B) (hs : ∀ z ∈ s, z ∈ ball 0 1)
    (hθ : ∀ z ∈ s, ‖stripDiskFactor 1 z w‖ ≤ θ)
    (hθ0 : 0 < θ) (hθ1 : θ < 1) (hm : 0 < m) (hobs : m ≤ ‖f w‖) :
    (s.card : ℝ) ≤ Real.log (B / m) / (-Real.log θ) := by
  have hz := outer_zeroBoundary_of_same_farField hk hR hOpen hInclude hConn hTail hAccessible hu hv
  apply stripDisk_unit_card_le_log_ratio s hf hw hB hs _ hθ hθ0 hθ1 hm hobs
  intro z hzs
  simp only [hvalue z hzs, hz (hwall z hzs), Pi.zero_apply, mul_zero]

/-- Nearby samples carry an explicit error. A strict excess above the
interpolation bound distinguishes the actual far-field patterns. -/
theorem farField_ne_of_wall_sample_excess
    {k R : ℝ} {d : UnitSphere3} {Di Do : Set Space3} {u v si so : Space3 → ℂ}
    {ai ao : UnitSphere3 → ℂ} (hk : 0 < k) (hR : 0 ≤ R)
    (hOpen : IsOpen Do) (hInclude : Di ⊆ Do)
    (hConn : IsPreconnected (closure Do)ᶜ) (hTail : {x | R < ‖x‖} ⊆ (closure Do)ᶜ)
    (hAccessible : frontier Do ⊆ closure (closure Do)ᶜ)
    (hu : SoundSoftPlaneWaveField k d Di u si ai) (hv : SoundSoftPlaneWaveField k d Do v so ao)
    (s : Finset ℂ) {f : ℂ → ℂ} {w : ℂ} {B ε θ : ℝ}
    {point : ℂ → Space3} {weight : ℂ → ℂ}
    (hwall : ∀ z ∈ s, point z ∈ frontier Do)
    (herror : ∀ z ∈ s, ‖f z - weight z * u (point z)‖ ≤ ε)
    (hf : DifferentiableOn ℂ f (ball 0 1)) (hw : w ∈ ball 0 1)
    (hB : ∀ z ∈ ball 0 1, ‖f z‖ ≤ B) (hs : ∀ z ∈ s, z ∈ ball 0 1)
    (hε : 0 ≤ ε) (hθ : ∀ z ∈ s, ‖stripDiskFactor 1 z w‖ ≤ θ)
    (hexcess : B * θ ^ s.card +
      ε * (1 + θ ^ s.card) * ∑ z ∈ s, (stripDiskNodeGamma s z)⁻¹ < ‖f w‖) :
    ai ≠ ao := by
  rintro rfl
  have hz := outer_zeroBoundary_of_same_farField hk hR hOpen hInclude hConn hTail hAccessible hu hv
  apply hexcess.not_ge
  apply stripDisk_unit_norm_le_mul_pow_card_of_small_samples s hf hw hB hs hε _ hθ
  intro z hzs
  simpa only [hz (hwall z hzs), Pi.zero_apply, mul_zero, sub_zero] using herror z hzs

end InverseScattering
