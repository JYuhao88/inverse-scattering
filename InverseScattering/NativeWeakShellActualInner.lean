module

public import InverseScattering.WeakShellActualInner
public import InverseScattering.WeakShellGluing
import all InverseScattering.WeakShellGluing

/-! # Native distributional gluing and the actual inner far field -/

public noncomputable section

open Set MeasureTheory Filter
open scoped Distributions

namespace InverseScattering

/-- Combine the native-Archon distributional converse with comparison to the
independently supplied inner physical scattering solution. The physical outer
Green and weak-extension identities, local Helmholtz regularity with the
homogeneous inner trace, and direct exterior uniqueness are the analytic inputs.
The walls may touch. -/
theorem actualInnerFarField_eq_of_nativeWeakShellInterface
    {k R : ℝ} {d : UnitSphere3} {inner outer : Set Space3}
    {ui si v sv g : Space3 → ℂ} {ν : Space3 → Space3} {ai ao : UnitSphere3 → ℂ}
    {σ : Measure Space3} (hInner : IsOpen inner) (hOuter : IsOpen outer)
    (hNested : inner ⊆ outer)
    (Z : ShellEnergyData (obstacleShell inner outer))
    (hZ : WeakShellGluing.Core k (obstacleShell inner outer) Z)
    (hGreen : WeakShellGluing.OuterGreenData (WeakShellGluing.exterior inner) outer k v σ ν g)
    (hExtension : WeakShellGluing.WeakGradient (WeakShellGluing.exterior inner)
      (((closure outer)ᶜ).indicator v)
      (fun i => ((closure outer)ᶜ).indicator (WeakShellGluing.coordDeriv i v)))
    (hMatch : ∀ φ : 𝓓(WeakShellGluing.exterior inner, ℂ),
      WeakShellGluing.interface k Z φ = WeakShellGluing.flux outer σ g φ)
    (hi : SoundSoftPlaneWaveField k d inner ui si ai)
    (ho : SoundSoftPlaneWaveField k d outer v sv ao)
    (hR : 0 ≤ R) (hTail : {x : Space3 | R < ‖x‖} ⊆ (closure outer)ᶜ)
    (hUpgrade :
      let w := WeakShellGluing.glued (closure outer)ᶜ v Z
      let p := WeakShellGluing.gluedGradient (closure outer)ᶜ v Z
      LocallyIntegrableOn w (WeakShellGluing.exterior inner) volume →
      (∀ i, LocallyIntegrableOn (p i) (WeakShellGluing.exterior inner) volume) →
      WeakShellGluing.WeakGradient (WeakShellGluing.exterior inner) w p →
      WeakShellGluing.helmholtz (WeakShellGluing.exterior inner) k w = 0 →
      ∃ u : Space3 → ℂ, Continuous u ∧ u =ᵐ[volume] w ∧
        SolvesHelmholtzOn k u (closure inner)ᶜ)
    (hUnique : ∀ {u' s' : Space3 → ℂ} {a' : UnitSphere3 → ℂ},
      SoundSoftPlaneWaveField k d inner u' s' a' → EqOn ui u' (closure inner)ᶜ) :
    ai = ao := by
  obtain ⟨_, hval, hgrad, hwGrad, _, hPde, _⟩ :=
    WeakShellGluing.conditional_converse hOuter hNested Z hZ hGreen hExtension hMatch ho hR hTail
  obtain ⟨u, hu, hRep, hClassical⟩ := hUpgrade hval hgrad hwGrad hPde
  have hRep' : u =ᵐ[volume]
      (obstacleShell inner outer).indicator (Z.1 : Space3 → ℂ) + ((closure outer)ᶜ).indicator v := by
    simpa only [WeakShellGluing.glued, add_comm] using hRep
  exact actualInnerFarField_eq_of_contactShell_continuous_rep hInner hNested hR hTail
    hi ho hu hRep' hClassical hUnique

end InverseScattering
