module

public import InverseScattering.WeakShellInterfaceCancellation
import Mathlib.Tactic.Abel

public noncomputable section

open Set MeasureTheory Filter
open scoped ContDiff Topology

namespace InverseScattering

/-- The normalized outgoing field has only one far-field amplitude. -/
theorem hasPhysicalFarField_unique_amplitude {k : ℝ} {s : Space3 → ℂ}
    {a b : UnitSphere3 → ℂ} (ha : HasPhysicalFarField k s a)
    (hb : HasPhysicalFarField k s b) : a = b := by
  unfold HasPhysicalFarField HasFarField at ha hb
  have hz := ha.sub hb
  rw [sub_zero] at hz
  have he : Tendsto (fun p : ℝ × UnitSphere3 => b p.2 - a p.2)
      (atTop ×ˢ (⊤ : Filter UnitSphere3)) (𝓝 0) := by
    refine hz.congr (fun p => ?_)
    simp only [Function.comp_apply]
    abel
  funext direction
  have hs : Tendsto (fun r : ℝ => (r, direction)) atTop
      (atTop ×ˢ (⊤ : Filter UnitSphere3)) := tendsto_id.prodMk tendsto_top
  have hconst : Tendsto (fun _ : ℝ => b direction - a direction) atTop (𝓝 (0 : ℂ)) := he.comp hs
  exact (sub_eq_zero.mp (tendsto_nhds_unique tendsto_const_nhds hconst)).symm

/-- Two physical field records that agree on an exterior tail have equal
actual amplitudes, even when supplied as separate records. -/
theorem soundSoftFarField_eq_of_eqOn_tail
    {k R : ℝ} {d : UnitSphere3} {Di Dj : Set Space3}
    {u v su sv : Space3 → ℂ} {a b : UnitSphere3 → ℂ}
    (hR : 0 ≤ R)
    (hTi : {x : Space3 | R < ‖x‖} ⊆ (closure Di)ᶜ)
    (hTj : {x : Space3 | R < ‖x‖} ⊆ (closure Dj)ᶜ)
    (hu : SoundSoftPlaneWaveField k d Di u su a)
    (hv : SoundSoftPlaneWaveField k d Dj v sv b)
    (he : EqOn u v {x : Space3 | R < ‖x‖}) : a = b := by
  apply hasPhysicalFarField_unique_amplitude (s := su) hu.farField
  apply (show HasFarField _ _ _ _ _ from hv.farField).congr_field
  have hRad : ∀ᶠ p : ℝ × UnitSphere3 in atTop ×ˢ (⊤ : Filter UnitSphere3), R < p.1 :=
    tendsto_fst.eventually (eventually_gt_atTop R)
  filter_upwards [hRad] with p hp
  let x : Space3 := p.1 • (p.2 : Space3)
  have hx : x ∈ {x : Space3 | R < ‖x‖} := by
    simpa only [x, mem_ofPred_eq, norm_radialPoint p.1 (hR.trans hp.le) p.2] using hp
  have h := he hx
  rw [hu.decomposition (hTi hx), hv.decomposition (hTj hx)] at h
  exact (add_left_cancel h).symm

/-- Conditional endpoint for the already constructed weak glue. The conclusion
concerns the far field of the independently supplied inner physical solution.
The two inputs beyond glue are the existence of its continuous classical
representative and direct exterior uniqueness for the inner problem. -/
theorem actualInnerFarField_eq_of_contactShell_continuous_rep
    {k R : ℝ} {d : UnitSphere3} {inner outer : Set Space3}
    {w u ui si v sv : Space3 → ℂ} {ai ao : UnitSphere3 → ℂ}
    (hInner : IsOpen inner) (hNested : inner ⊆ outer)
    (hR : 0 ≤ R) (hTail : {x : Space3 | R < ‖x‖} ⊆ (closure outer)ᶜ)
    (hi : SoundSoftPlaneWaveField k d inner ui si ai)
    (ho : SoundSoftPlaneWaveField k d outer v sv ao)
    (hu : Continuous u)
    (hRep : u =ᵐ[volume] (obstacleShell inner outer).indicator w + ((closure outer)ᶜ).indicator v)
    (hPde : SolvesHelmholtzOn k u (closure inner)ᶜ)
    (hUnique : ∀ {u' s' : Space3 → ℂ} {a' : UnitSphere3 → ℂ},
      SoundSoftPlaneWaveField k d inner u' s' a' → EqOn ui u' (closure inner)ᶜ) :
    ai = ao := by
  have hPhysical := soundSoftPlaneWaveField_of_contactShell_continuous_rep
    hInner hNested hR hTail ho hu hRep hPde
  have hTi : {x : Space3 | R < ‖x‖} ⊆ (closure inner)ᶜ :=
    hTail.trans (compl_subset_compl.mpr (closure_mono hNested))
  exact soundSoftFarField_eq_of_eqOn_tail hR hTi hTi hi hPhysical
    ((hUnique hPhysical).mono hTi)

/-- The physical outer interface functional yields equality with the
independently given inner far field once the weak regularity/Dirichlet-trace
upgrade and direct exterior uniqueness are supplied. Weak nesting is enough.
The upgrade consumes the actual zero shell graph and the glued test equation. -/
theorem actualInnerFarField_eq_of_contactShell_interface
    {k R : ℝ} {d : UnitSphere3} {inner outer : Set Space3}
    {ui si v sv g : Space3 → ℂ} {ai ao : UnitSphere3 → ℂ} (σ : Measure Space3)
    (hInner : IsOpen inner) (hOuter : IsOpen outer) (hNested : inner ⊆ outer)
    {U : ShellEnergyData (obstacleShell inner outer)}
    (hGraph : U ∈ dirichletEnergyGraphs (obstacleShell inner outer))
    (hR : 0 ≤ R) (hTail : {x : Space3 | R < ‖x‖} ⊆ (closure outer)ᶜ)
    (hi : SoundSoftPlaneWaveField k d inner ui si ai)
    (ho : SoundSoftPlaneWaveField k d outer v sv ao)
    (hMatch : ∀ φ : Space3 → ℂ, ContDiff ℝ ∞ φ → HasCompactSupport φ →
      tsupport φ ⊆ (closure inner)ᶜ →
      (∫ x in obstacleShell inner outer, contactShellWeakDensity k U.1
        (fun i => U.2 i) φ x) = ∫ x in frontier outer, g x * star (φ x) ∂σ)
    (hGreen : ∀ φ : Space3 → ℂ, ContDiff ℝ ∞ φ → HasCompactSupport φ →
      tsupport φ ⊆ (closure inner)ᶜ →
      IntegrableOn (contactShellWeakDensity k v
        (fun i x => fderiv ℝ v x (EuclideanSpace.basisFun (Fin 3) ℝ i)) φ)
          (closure outer)ᶜ ∧
      (∫ x in (closure outer)ᶜ, contactShellWeakDensity k v
        (fun i x => fderiv ℝ v x (EuclideanSpace.basisFun (Fin 3) ℝ i)) φ x) =
          -(∫ x in frontier outer, g x * star (φ x) ∂σ))
    (hUpgrade :
      let Ω := obstacleShell inner outer
      let O := (closure outer)ᶜ
      let w : Space3 → ℂ := Ω.indicator U.1 + O.indicator v
      let dw : Fin 3 → Space3 → ℂ := fun i => Ω.indicator (U.2 i) +
        O.indicator (fun x => fderiv ℝ v x (EuclideanSpace.basisFun (Fin 3) ℝ i))
      U ∈ dirichletEnergyGraphs Ω →
      (∀ φ : Space3 → ℂ, ContDiff ℝ ∞ φ → HasCompactSupport φ →
        tsupport φ ⊆ (closure inner)ᶜ →
        (∫ x in (closure inner)ᶜ, contactShellWeakDensity k w dw φ x) = 0) →
      ∃ u : Space3 → ℂ, Continuous u ∧ u =ᵐ[volume] w ∧
        SolvesHelmholtzOn k u (closure inner)ᶜ)
    (hUnique : ∀ {u' s' : Space3 → ℂ} {a' : UnitSphere3 → ℂ},
      SoundSoftPlaneWaveField k d inner u' s' a' → EqOn ui u' (closure inner)ᶜ) :
    ai = ao := by
  have hGlued := contactShellGlued_testEq_and_farField σ hOuter hNested hR hTail ho hMatch hGreen
  obtain ⟨u, hu, hRep, hPde⟩ := hUpgrade hGraph hGlued.1
  exact actualInnerFarField_eq_of_contactShell_continuous_rep hInner hNested hR hTail
    hi ho hu hRep hPde hUnique

end InverseScattering
