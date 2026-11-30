module

public import InverseScattering.EscapeRay
import Mathlib.Analysis.Calculus.MeanValue

/-! # Stability and boundary crossing of a zero-free escape curve -/

public section

open Set

set_option autoImplicit false

namespace InverseScattering

/-- Equal boundary values and a small derivative error give a perturbation
bound proportional to the distance parameter from the boundary. This
preserves a strictly larger linear lower bound on the reference real part. -/
theorem re_pos_of_small_collarDerivative
    {reference perturbed errorDerivative : ℝ → ℂ} {δ ε : ℝ}
    (hBoundary : perturbed 0 = reference 0)
    (hDerivative : ∀ t ∈ Icc 0 δ,
      HasDerivWithinAt (fun s => perturbed s - reference s) (errorDerivative t) (Icc 0 δ) t)
    (hBound : ∀ t ∈ Ico 0 δ, ‖errorDerivative t‖ ≤ ε)
    {t : ℝ} (ht : t ∈ Ioc 0 δ) (hRef : ε * t < (reference t).re) :
    0 < (perturbed t).re := by
  have hError : ‖perturbed t - reference t‖ ≤ ε * t := by
    simpa only [hBoundary, sub_self, sub_zero] using
      norm_image_sub_le_of_norm_deriv_le_segment' hDerivative hBound t ⟨ht.1.le, ht.2⟩
  have hLower := (abs_le.mp ((Complex.abs_re_le_norm (perturbed t - reference t)).trans hError)).1
  rw [Complex.sub_re] at hLower
  linarith only [hRef, hLower]

/-- A mirror-invariant enclosing obstacle forces simultaneous zeros at
each boundary crossing and its reflected point. A path may switch between
the two nonzero values, as happens with the two standing-wave components. -/
theorem false_of_same_farField_of_mirror_escape_path
    {k R : ℝ} {d : UnitSphere3} {Di Do : Set Space3} {u v si so : Space3 → ℂ}
    {a : UnitSphere3 → ℂ} (hk : 0 < k) (hR : 0 ≤ R)
    (hOpen : IsOpen Do) (hNest : closure Di ⊆ Do)
    (hConn : IsPreconnected (closure Do)ᶜ) (hTail : {x | R < ‖x‖} ⊆ (closure Do)ᶜ)
    (hAccessible : frontier Do ⊆ closure (closure Do)ᶜ)
    (hu : SoundSoftPlaneWaveField k d Di u si a) (hv : SoundSoftPlaneWaveField k d Do v so a)
    {γ : ℝ → Space3} (hγ : Continuous γ) {T : ℝ} (hT : 0 < T)
    (hStart : γ 0 ∈ closure Di) (hEnd : γ T ∉ closure Do)
    (S : Space3 → Space3) (hMirror : MapsTo S (frontier Do) (frontier Do))
    (hPath : ∀ t ∈ Ioo 0 T, u (γ t) ≠ 0 ∨ u (S (γ t)) ≠ 0) : False := by
  have hZero := outer_zeroBoundary_of_same_farField hk hR hOpen (subset_closure.trans hNest)
    hConn hTail hAccessible hu hv
  obtain ⟨t, ht, hBoundary⟩ := exists_frontier_on_path hOpen hγ hT (hNest hStart) hEnd
  exact (hPath t ht).elim (fun h => h (hZero hBoundary))
    (fun h => h (hZero (hMirror hBoundary)))

/-- The zero-free path certificate applies to a curved path, such as the
image of a reference ray under an ambient perturbation. -/
theorem false_of_same_farField_of_zeroFree_path
    {k R : ℝ} {d : UnitSphere3} {Di Do : Set Space3} {u v si so : Space3 → ℂ}
    {a : UnitSphere3 → ℂ} (hk : 0 < k) (hR : 0 ≤ R)
    (hOpen : IsOpen Do) (hNest : closure Di ⊆ Do)
    (hConn : IsPreconnected (closure Do)ᶜ) (hTail : {x | R < ‖x‖} ⊆ (closure Do)ᶜ)
    (hAccessible : frontier Do ⊆ closure (closure Do)ᶜ)
    (hu : SoundSoftPlaneWaveField k d Di u si a) (hv : SoundSoftPlaneWaveField k d Do v so a)
    {γ : ℝ → Space3} (hγ : Continuous γ) {T : ℝ} (hT : 0 < T)
    (hStart : γ 0 ∈ closure Di) (hEnd : γ T ∉ closure Do)
    (hNonzero : ∀ t ∈ Ioo 0 T, u (γ t) ≠ 0) : False := by
  exact false_of_same_farField_of_mirror_escape_path hk hR hOpen hNest hConn hTail hAccessible
    hu hv hγ hT hStart hEnd id (fun _ hx => hx) (fun t ht => Or.inl (hNonzero t ht))

end InverseScattering
