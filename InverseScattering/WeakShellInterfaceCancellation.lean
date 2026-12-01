module

public import InverseScattering.WeakShellZeroExtension
import Mathlib.Tactic.Abel

/-! # Compact-test residual cancellation for two zero extensions -/

public noncomputable section

open Set MeasureTheory Filter
open scoped BigOperators ContDiff

namespace InverseScattering

/-- The sesquilinear Helmholtz energy integrand for an actual value and three
Cartesian gradient representatives. -/
def contactShellWeakDensity (k : ℝ) (w : Space3 → ℂ) (dw : Fin 3 → Space3 → ℂ)
    (φ : Space3 → ℂ) (x : Space3) : ℂ :=
  (∑ i : Fin 3, dw i x * star (fderiv ℝ φ x (EuclideanSpace.basisFun (Fin 3) ℝ i))) -
    (k : ℂ) ^ 2 * w x * star (φ x)

private theorem contactShellWeakDensity_add (k : ℝ) (u v : Space3 → ℂ)
    (du dv : Fin 3 → Space3 → ℂ) (φ : Space3 → ℂ) (x : Space3) :
    contactShellWeakDensity k (u + v) (du + dv) φ x =
      contactShellWeakDensity k u du φ x + contactShellWeakDensity k v dv φ x := by
  simp only [contactShellWeakDensity, Pi.add_apply, add_mul, mul_add, Finset.sum_add_distrib]
  abel

theorem contactShellWeakDensity_indicator (k : ℝ) (Ω : Set Space3) (w : Space3 → ℂ)
    (dw : Fin 3 → Space3 → ℂ) (φ : Space3 → ℂ) :
    contactShellWeakDensity k (Ω.indicator w) (fun i => Ω.indicator (dw i)) φ =
      Ω.indicator (contactShellWeakDensity k w dw φ) := by
  funext x
  by_cases h : x ∈ Ω <;> simp [contactShellWeakDensity, h]

/-- Opposite weak interface functionals cancel on every compact smooth test
in the larger open exterior. No regularity of the interface is used in the
sum of the two zero extensions. -/
theorem contactShellWeakDensity_glued_eq_zero {k : ℝ} {E Ω O : Set Space3}
    (hΩ : MeasurableSet Ω) (hO : MeasurableSet O) (hs : Ω ⊆ E) (ht : O ⊆ E)
    {w v : Space3 → ℂ} {dw dv : Fin 3 → Space3 → ℂ} {φ : Space3 → ℂ}
    (hw : IntegrableOn (contactShellWeakDensity k w dw φ) Ω)
    (hv : IntegrableOn (contactShellWeakDensity k v dv φ) O)
    {G : ℂ} (hW : (∫ x in Ω, contactShellWeakDensity k w dw φ x) = G)
    (hV : (∫ x in O, contactShellWeakDensity k v dv φ x) = -G) :
    (∫ x in E, contactShellWeakDensity k (Ω.indicator w + O.indicator v)
      (fun i => Ω.indicator (dw i) + O.indicator (dv i)) φ x) = 0 := by
  let f := contactShellWeakDensity k w dw φ
  let g := contactShellWeakDensity k v dv φ
  have hAE : (fun x => contactShellWeakDensity k (Ω.indicator w + O.indicator v)
      (fun i => Ω.indicator (dw i) + O.indicator (dv i)) φ x) = Ω.indicator f + O.indicator g := by
    funext x
    change contactShellWeakDensity k (Ω.indicator w + O.indicator v)
      ((fun i => Ω.indicator (dw i)) + (fun i => O.indicator (dv i))) φ x = _
    rw [contactShellWeakDensity_add, contactShellWeakDensity_indicator,
      contactShellWeakDensity_indicator]
    rfl
  rw [hAE]
  have hfw : Integrable (Ω.indicator f) (volume.restrict E) := by
    rw [integrable_indicator_iff hΩ, IntegrableOn, Measure.restrict_restrict_of_subset hs]
    exact hw
  have hfv : Integrable (O.indicator g) (volume.restrict E) := by
    rw [integrable_indicator_iff hO, IntegrableOn, Measure.restrict_restrict_of_subset ht]
    exact hv
  change (∫ x in E, Ω.indicator f x + O.indicator g x) = 0
  rw [integral_add hfw hfv, integral_indicator hΩ, integral_indicator hO,
    Measure.restrict_restrict_of_subset hs, Measure.restrict_restrict_of_subset ht]
  change (∫ x in Ω, contactShellWeakDensity k w dw φ x) +
    (∫ x in O, contactShellWeakDensity k v dv φ x) = 0
  rw [hW, hV, add_neg_cancel]

/-- The actual sum of shell and outer zero extensions has the original outer
scattered far field, since it equals the outer total at every sufficiently
distant point. Only the weak nesting geometry is needed. -/
theorem contactShellGlued_hasPhysicalFarField
    {k R : ℝ} {d : UnitSphere3} {inner outer : Set Space3}
    {v sv w : Space3 → ℂ} {a : UnitSphere3 → ℂ}
    (hR : 0 ≤ R) (hTail : {x : Space3 | R < ‖x‖} ⊆ (closure outer)ᶜ)
    (hOuter : SoundSoftPlaneWaveField k d outer v sv a) :
    HasPhysicalFarField k
      ((obstacleShell inner outer).indicator w + ((closure outer)ᶜ).indicator v -
        planeWave k d) a := by
  classical
  apply (show HasFarField _ _ _ _ _ from hOuter.farField).congr_field
  have hRad : ∀ᶠ p : ℝ × UnitSphere3 in atTop ×ˢ (⊤ : Filter UnitSphere3), R < p.1 :=
    tendsto_fst.eventually (eventually_gt_atTop R)
  filter_upwards [hRad] with p hp
  have hx : p.1 • (p.2 : Space3) ∈ (closure outer)ᶜ := hTail (by
    simpa only [mem_ofPred_eq, norm_radialPoint p.1 (hR.trans hp.le) p.2] using hp)
  have hxShell : p.1 • (p.2 : Space3) ∉ obstacleShell inner outer :=
    fun hy => hx (subset_closure hy.1)
  simp only [Pi.sub_apply, Pi.add_apply, indicator_of_notMem hxShell, indicator_of_mem hx,
    zero_add, hOuter.decomposition hx, add_sub_cancel_left]

/-- Compact C¹ tests give integrable pairings with all restricted L²
components of a shell energy graph. -/
theorem contactShellWeakDensity_integrable_energyData {k : ℝ} {Ω : Set Space3}
    (U : ShellEnergyData Ω) {φ : Space3 → ℂ}
    (hφ : ContDiff ℝ 1 φ) (hc : HasCompactSupport φ) :
    IntegrableOn (contactShellWeakDensity k U.1 (fun i => U.2 i) φ) Ω := by
  obtain ⟨V, hV⟩ := exists_shellEnergyData_of_compact_C1 (Ω := Ω) hφ hc
  have hgrad (i : Fin 3) :
      Integrable (fun x : Space3 => (U.2 i : Space3 → ℂ) x *
        star (fderiv ℝ φ x (EuclideanSpace.basisFun (Fin 3) ℝ i)))
        (volume.restrict Ω) := by
    refine (L2.integrable_inner (𝕜 := ℂ) (V.2 i) (U.2 i)).congr ?_
    filter_upwards [hV.partial i] with x hx
    simp only [RCLike.inner_apply, hx]
    rfl
  have hmass : Integrable (fun x : Space3 => (U.1 : Space3 → ℂ) x * star (φ x))
      (volume.restrict Ω) := by
    refine (L2.integrable_inner (𝕜 := ℂ) V.1 U.1).congr ?_
    filter_upwards [hV.value] with x hx
    simp only [RCLike.inner_apply, hx]
    rfl
  have hm := hmass.const_mul ((k : ℂ) ^ 2)
  have hsum := integrable_finsetSum Finset.univ (fun i _ => hgrad i)
  exact (hsum.sub hm).congr (Eventually.of_forall fun x => by
    simp only [contactShellWeakDensity, Pi.sub_apply, ← mul_assoc])

/-- The compact-test interface identity and the exterior Green identity
give the weakly glued field together with its actual scattered far field.
The two Green inputs are written with the same surface measure and outward
normal datum. The weak conclusion does not impose classical interface
regularity and requires only inclusion of the open obstacles. -/
theorem contactShellGlued_testEq_and_farField
    {k R : ℝ} {d : UnitSphere3} {inner outer : Set Space3}
    {v sv g : Space3 → ℂ} {a : UnitSphere3 → ℂ} (σ : Measure Space3)
    (hOuter : IsOpen outer) (hNested : inner ⊆ outer)
    {U : ShellEnergyData (obstacleShell inner outer)}
    (hR : 0 ≤ R) (hTail : {x : Space3 | R < ‖x‖} ⊆ (closure outer)ᶜ)
    (hv : SoundSoftPlaneWaveField k d outer v sv a)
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
          -(∫ x in frontier outer, g x * star (φ x) ∂σ)) :
    let Ω := obstacleShell inner outer
    let O := (closure outer)ᶜ
    let u : Space3 → ℂ := Ω.indicator U.1 + O.indicator v
    let du : Fin 3 → Space3 → ℂ := fun i => Ω.indicator (U.2 i) +
      O.indicator (fun x => fderiv ℝ v x (EuclideanSpace.basisFun (Fin 3) ℝ i))
    (∀ φ : Space3 → ℂ, ContDiff ℝ ∞ φ → HasCompactSupport φ →
      tsupport φ ⊆ (closure inner)ᶜ →
      (∫ x in (closure inner)ᶜ, contactShellWeakDensity k u du φ x) = 0) ∧
      HasPhysicalFarField k (u - planeWave k d) a := by
  dsimp only
  refine ⟨?_, contactShellGlued_hasPhysicalFarField hR hTail hv⟩
  intro φ hφ hc hs
  have hW := hMatch φ hφ hc hs
  have hWi := contactShellWeakDensity_integrable_energyData (k := k) U (hφ.of_le (by simp)) hc
  obtain ⟨hVi, hV⟩ := hGreen φ hφ hc hs
  exact contactShellWeakDensity_glued_eq_zero
    (isOpen_obstacleShell hOuter).measurableSet isClosed_closure.isOpen_compl.measurableSet
    (fun _ hx => hx.2) (compl_subset_compl.mpr (closure_mono hNested)) hWi hVi hW hV

/-- A continuous exterior Helmholtz representative of the zero-extended
glued field has the correct Dirichlet boundary values and far field.
Boundary contact is allowed. The existence of this representative is the
separate weak regularity input. -/
theorem soundSoftPlaneWaveField_of_contactShell_continuous_rep
    {k R : ℝ} {d : UnitSphere3} {inner outer : Set Space3}
    {w u v sv : Space3 → ℂ} {a : UnitSphere3 → ℂ}
    (hInner : IsOpen inner) (hNested : inner ⊆ outer)
    (hR : 0 ≤ R) (hTail : {x : Space3 | R < ‖x‖} ⊆ (closure outer)ᶜ)
    (hv : SoundSoftPlaneWaveField k d outer v sv a)
    (hu : Continuous u)
    (hrep : u =ᵐ[volume] (obstacleShell inner outer).indicator w + ((closure outer)ᶜ).indicator v)
    (hPDE : SolvesHelmholtzOn k u (closure inner)ᶜ) :
    SoundSoftPlaneWaveField k d inner u (u - planeWave k d) a := by
  let Ω := obstacleShell inner outer
  let O := (closure outer)ᶜ
  let glued := Ω.indicator w + O.indicator v
  have hIn : EqOn glued 0 inner := by
    intro x hx
    have hs : x ∉ Ω := fun h => h.2 (subset_closure hx)
    have ho : x ∉ O := fun h => h (subset_closure (hNested hx))
    simp [glued, hs, ho]
  have hZero : EqOn u 0 inner := by
    apply Measure.eqOn_open_of_ae_eq (μ := volume) _ hInner hu.continuousOn continuousOn_const
    filter_upwards [ae_restrict_of_ae hrep, self_mem_ae_restrict hInner.measurableSet] with x he hx
    exact he.trans (hIn hx)
  have hWall : EqOn u 0 (frontier inner) :=
    (hZero.closure hu continuous_const).mono frontier_subset_closure
  have hOpenO : IsOpen O := isClosed_closure.isOpen_compl
  have hOut : EqOn glued v O := by
    intro x hx
    have hs : x ∉ Ω := fun h => hx (subset_closure h.1)
    simp [glued, hs, hx]
  have hEq : EqOn u glued O := by
    have heq : EqOn u v O := by
      apply Measure.eqOn_open_of_ae_eq (μ := volume) _ hOpenO hu.continuousOn
        (hv.continuousUpTo.mono (compl_subset_compl.mpr subset_closure))
      filter_upwards [ae_restrict_of_ae hrep, self_mem_ae_restrict hOpenO.measurableSet]
        with x he hx
      exact he.trans (hOut hx)
    exact heq.trans hOut.symm
  have hFar := contactShellGlued_hasPhysicalFarField (inner := inner) (w := w) hR hTail hv
  have hFarU : HasPhysicalFarField k (u - planeWave k d) a := by
    apply (show HasFarField _ _ _ _ _ from hFar).congr_field
    have hRad : ∀ᶠ p : ℝ × UnitSphere3 in atTop ×ˢ (⊤ : Filter UnitSphere3), R < p.1 :=
      tendsto_fst.eventually (eventually_gt_atTop R)
    filter_upwards [hRad] with p hp
    have hx : p.1 • (p.2 : Space3) ∈ O := hTail (by
      simpa only [mem_ofPred_eq, norm_radialPoint p.1 (hR.trans hp.le) p.2] using hp)
    simp only [Pi.sub_apply, hEq hx]
    rfl
  exact ⟨hPDE, hu.continuousOn, hWall,
    fun x _ => by simp only [Pi.add_apply, Pi.sub_apply, ← add_sub_assoc, add_sub_cancel_left],
    hFarU⟩

end InverseScattering
