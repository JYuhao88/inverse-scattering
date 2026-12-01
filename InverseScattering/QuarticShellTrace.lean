module

public import InverseScattering.QuarticExterior
public import InverseScattering.ShellGluing

/-! # Exclusion of the actual shell normal trace on a quartic wall patch -/

public section

open MeasureTheory Set Filter
open scoped Topology

set_option autoImplicit false

namespace InverseScattering

/-- At any positive frequency the quartic support test excludes every regular
shell mode with the actual outer Neumann trace. The analytic input for the
inner obstacle is the physical Green single-layer representation for its
outgoing fields, with a continuous density allowed to depend on the field. -/
theorem quartic_no_shellNormalMatch_of_physical_layers
    {A : Type*} [TopologicalSpace A] [CompactSpace A] [MeasurableSpace A]
    [OpensMeasurableSpace A] (μ : Measure A) [IsFiniteMeasure μ]
    {k R : ℝ} {Di Do : Set Space3} {v so g : Space3 → ℂ} {ao : UnitSphere3 → ℂ}
    {ν : Space3 → Space3}
    (hk : 0 < k) (hR : 0 ≤ R) (hi : IsOpen Di) (ho : IsOpen Do) (hNest : closure Di ⊆ Do)
    (hConn : IsPreconnected (closure Do)ᶜ) (hTail : {x | R < ‖x‖} ⊆ (closure Do)ᶜ)
    (hAccessInner : frontier Di ⊆ closure (closure Di)ᶜ)
    (hWall : HasWallTangents (frontier Do) ν)
    (hOutside : ∀ x ∈ frontier Do, IsExteriorNormalRay (closure Do)ᶜ x (ν x))
    (hTrace : ∀ x ∈ frontier Do, HasOuterNormalTrace v x (ν x) (g x))
    (hOuterReg : ∀ x ∈ frontier Do, ContDiffAt ℝ 2 v x)
    (hv : SoundSoftPlaneWaveField k quarticAxialDirection Do v so ao)
    {source : A → Space3} (hsource : Continuous source) (hsourceIn : ∀ a, source a ∈ closure Di)
    (hbox : ∀ a j, |source a j| ≤ 1) (hstart : ∀ a, source a 0 < 1)
    (hsupport : ∀ a, source a 0 ≤ 3 / 5 ∨ source a 2 ≤ 0 ∨ source a 0 + 2 * source a 2 ≤ 1)
    (hPatch : ∀ᶠ x in 𝓝[>] (0 : ℝ), quarticRealWallPoint x ∈ frontier Do)
    (hGreen : ∀ u si, SoundSoftPlaneWaveField k quarticAxialDirection Di u si ao →
      ∃ density : A → ℂ, Continuous density ∧ ∀ x ∈ (closure Di)ᶜ,
        si x = -(∫ a, acousticGreen k x (source a) * density a ∂μ)) :
    ¬ ∃ w : Space3 → ℂ, ShellNormalMatch k (obstacleShell Di Do) (frontier Do) ν g w ∧
      ∀ x ∈ frontier Do, ContDiffAt ℝ 2 w x := by
  classical
  rintro ⟨w, hw, hreg⟩
  have hu := soundSoftPlaneWaveField_piecewise_of_shellNormalMatch hR hi ho hNest hTail
    hAccessInner hWall hOutside hTrace (fun x hx => ⟨hreg x hx, hOuterReg x hx⟩) hv hw
  obtain ⟨density, hDensity, hRep⟩ := hGreen _ _ hu
  have hAccess : frontier Do ⊆ closure (closure Do)ᶜ :=
    fun _ hx => mem_closure_of_eventually_outwardRay (hOutside _ hx)
  exact (quartic_axial_farField_ne_of_physical_layer μ hk hR ho hNest hConn hTail hAccess
    hu hv hsource hsourceIn hDensity hbox hstart hsupport hPatch hRep) rfl

/-- On the explicit quartic, any regular mode attaining the outer normal
trace forces an actual point of the inner wall above all three thresholds.
This statement uses the real boundary measure on the inner wall. -/
theorem inner_wall_witness_of_quartic_shellNormalMatch
    {k : ℝ} {Di : Set Space3} {w v so g : Space3 → ℂ} {ao : UnitSphere3 → ℂ}
    {ν : Space3 → Space3} (hk : 0 < k) (hi : IsOpen Di)
    (hNest : closure Di ⊆ quarticReferenceObstacle)
    (hAccessInner : frontier Di ⊆ closure (closure Di)ᶜ)
    (hWall : HasWallTangents (frontier quarticReferenceObstacle) ν)
    (hOutside : ∀ x ∈ frontier quarticReferenceObstacle,
      IsExteriorNormalRay (closure quarticReferenceObstacle)ᶜ x (ν x))
    (hTrace : ∀ x ∈ frontier quarticReferenceObstacle, HasOuterNormalTrace v x (ν x) (g x))
    (hReg : ∀ x ∈ frontier quarticReferenceObstacle, ContDiffAt ℝ 2 w x ∧ ContDiffAt ℝ 2 v x)
    (hv : SoundSoftPlaneWaveField k quarticAxialDirection quarticReferenceObstacle v so ao)
    (hw : ShellNormalMatch k (obstacleShell Di quarticReferenceObstacle)
      (frontier quarticReferenceObstacle) ν g w)
    (μ : Measure (frontier Di)) [IsFiniteMeasure μ]
    (hGreen : ∀ u si, SoundSoftPlaneWaveField k quarticAxialDirection Di u si ao →
      ∃ density : frontier Di → ℂ, Continuous density ∧ ∀ x ∈ (closure Di)ᶜ,
        si x = -(∫ b : frontier Di, acousticGreen k x (b : Space3) * density b ∂μ)) :
    ∃ b ∈ frontier Di, 3 / 5 < b 0 ∧ 0 < b 2 ∧ 1 < b 0 + 2 * b 2 := by
  classical
  have hu := soundSoftPlaneWaveField_piecewise_of_shellNormalMatch zero_le_one hi
    isOpen_quarticReferenceObstacle hNest quarticReference_tail hAccessInner hWall
    hOutside hTrace hReg hv hw
  obtain ⟨density, hDensity, hRep⟩ := hGreen _ _ hu
  exact exists_quartic_boundary_source_of_same_physical_farField hk hNest hu hv μ hDensity hRep

end InverseScattering
