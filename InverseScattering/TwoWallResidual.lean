module

public import InverseScattering.ShellMatching
public import Mathlib.Algebra.Module.LinearMap.Prod

/-! # Simultaneous wall residuals for common far-field candidates -/

public section

open Set Filter Topology

set_option autoImplicit false

namespace InverseScattering

/-- The exterior data of a trial field before imposing the sound-soft wall. -/
structure PlaneWaveTrial (k : ℝ) (d : UnitSphere3) (D : Set Space3)
    (u s : Space3 → ℂ) (a : UnitSphere3 → ℂ) : Prop where
  equation : SolvesHelmholtzOn k u (closure D)ᶜ
  continuousUpTo : ContinuousOn u Dᶜ
  decomposition : EqOn u (planeWave k d + s) (closure D)ᶜ
  farField : HasPhysicalFarField k s a

/-- Rellich identifies trials with a common amplitude on the connected
exterior. Their Dirichlet traces agree by continuity at accessible points. -/
theorem PlaneWaveTrial.eqOn_boundary_of_same_farField
    {k R : ℝ} {d : UnitSphere3} {D : Set Space3} {u s v t : Space3 → ℂ}
    {a : UnitSphere3 → ℂ} (hTrial : PlaneWaveTrial k d D u s a)
    (hOther : PlaneWaveTrial k d D v t a)
    (hk : 0 < k) (hR : 0 ≤ R) (hD : IsOpen D)
    (hConn : IsPreconnected (closure D)ᶜ) (hTail : {x | R < ‖x‖} ⊆ (closure D)ᶜ)
    (hAccessible : frontier D ⊆ closure (closure D)ᶜ) :
    EqOn u v (frontier D) := by
  have hEq := eqOn_total_of_same_scattered_farField hk hR isClosed_closure.isOpen_compl
    hConn hTail hTrial.equation hOther.equation hTrial.decomposition hOther.decomposition
    hTrial.farField hOther.farField
  intro x hx
  have hxOut : x ∈ Dᶜ := (hD.frontier_eq ▸ hx).2
  have hExt : (closure D)ᶜ ⊆ Dᶜ := compl_subset_compl.mpr subset_closure
  have hu := (hTrial.continuousUpTo x hxOut).mono hExt
  have hv := (hOther.continuousUpTo x hxOut).mono hExt
  have := mem_closure_iff_nhdsWithin_neBot.mp (hAccessible hx)
  exact tendsto_nhds_unique_of_eventuallyEq hu hv
    (hEq.eventuallyEq_of_mem self_mem_nhdsWithin)

/-- A physical solution at the trial amplitude has the trial's Dirichlet
trace. In particular, the trial's wall residual vanishes. -/
theorem PlaneWaveTrial.zeroBoundary_of_physical
    {k R : ℝ} {d : UnitSphere3} {D : Set Space3} {u s v t : Space3 → ℂ}
    {a : UnitSphere3 → ℂ} (hTrial : PlaneWaveTrial k d D u s a)
    (hPhysical : SoundSoftPlaneWaveField k d D v t a)
    (hk : 0 < k) (hR : 0 ≤ R) (hD : IsOpen D)
    (hConn : IsPreconnected (closure D)ᶜ) (hTail : {x | R < ‖x‖} ⊆ (closure D)ᶜ)
    (hAccessible : frontier D ⊆ closure (closure D)ᶜ) :
    EqOn u 0 (frontier D) :=
  (hTrial.eqOn_boundary_of_same_farField
    ⟨hPhysical.equation, hPhysical.continuousUpTo, hPhysical.decomposition, hPhysical.farField⟩
    hk hR hD hConn hTail hAccessible).trans hPhysical.zeroBoundary

/-- For prescribed trial fields with a common amplitude, vanishing of both
wall residuals is equivalent to that amplitude being physical for both
obstacles. The physical representatives in the existence statement are
arbitrary. Necessity uses exterior uniqueness at fixed far field. -/
theorem twoWall_zero_iff_exists_common_physical_farField
    {k R : ℝ} {d : UnitSphere3} {inner outer : Set Space3}
    {ui uo si so : Space3 → ℂ} {a : UnitSphere3 → ℂ}
    (hi : PlaneWaveTrial k d inner ui si a) (ho : PlaneWaveTrial k d outer uo so a)
    (hk : 0 < k) (hR : 0 ≤ R) (hInner : IsOpen inner) (hOuter : IsOpen outer)
    (hNested : inner ⊆ outer)
    (hConnIn : IsPreconnected (closure inner)ᶜ)
    (hConnOut : IsPreconnected (closure outer)ᶜ)
    (hTail : {x | R < ‖x‖} ⊆ (closure outer)ᶜ)
    (hAccessIn : frontier inner ⊆ closure (closure inner)ᶜ)
    (hAccessOut : frontier outer ⊆ closure (closure outer)ᶜ) :
    (EqOn ui 0 (frontier inner) ∧ EqOn uo 0 (frontier outer)) ↔
      ∃ vi ti vo sto,
        SoundSoftPlaneWaveField k d inner vi ti a ∧
          SoundSoftPlaneWaveField k d outer vo sto a := by
  constructor
  · rintro ⟨hzi, hzo⟩
    exact ⟨ui, si, uo, so,
      ⟨hi.equation, hi.continuousUpTo, hzi, hi.decomposition, hi.farField⟩,
      ⟨ho.equation, ho.continuousUpTo, hzo, ho.decomposition, ho.farField⟩⟩
  · rintro ⟨vi, ti, vo, sto, hvi, hvo⟩
    have hTailIn := hTail.trans (compl_subset_compl.mpr (closure_mono hNested))
    exact ⟨hi.zeroBoundary_of_physical hvi hk hR hInner hConnIn hTailIn hAccessIn,
      ho.zeroBoundary_of_physical hvo hk hR hOuter hConnOut hTail hAccessOut⟩

/-- Kernel corrections to a compressed solution preserve both unprojected wall
values when the corresponding linear trace maps kill the compressed kernel. -/
theorem eq_twoWall_of_eq_compressed
    {V W : Type*} [AddCommGroup V] [Module ℂ V] [AddCommGroup W] [Module ℂ W]
    {In Out : Type*} (A : V →ₗ[ℂ] W)
    (Li : V →ₗ[ℂ] (In → ℂ)) (Lo : V →ₗ[ℂ] (Out → ℂ))
    (hKi : A.ker ≤ Li.ker) (hKo : A.ker ≤ Lo.ker)
    {t t₀ : V} (ht : A t = A t₀) :
    Li t = Li t₀ ∧ Lo t = Lo t₀ := by
  have hK : t - t₀ ∈ A.ker := by simp [LinearMap.mem_ker, ht]
  have hi := LinearMap.mem_ker.mp (hKi hK)
  have ho := LinearMap.mem_ker.mp (hKo hK)
  exact ⟨sub_eq_zero.mp (by simpa only [map_sub] using hi),
    sub_eq_zero.mp (by simpa only [map_sub] using ho)⟩

/-- The two full wall equations on the compressed fiber can be tested at any
one representative. -/
theorem exists_exact_twoWall_iff_representative
    {V W : Type*} [AddCommGroup V] [Module ℂ V] [AddCommGroup W] [Module ℂ W]
    {In Out : Type*} (A : V →ₗ[ℂ] W)
    (Li : V →ₗ[ℂ] (In → ℂ)) (Lo : V →ₗ[ℂ] (Out → ℂ))
    (hKi : A.ker ≤ Li.ker) (hKo : A.ker ≤ Lo.ker)
    {b : W} {t₀ : V} (h₀ : A t₀ = b) (Ii : In → ℂ) (Io : Out → ℂ) :
    (∃ t, A t = b ∧ Li t = Ii ∧ Lo t = Io) ↔ Li t₀ = Ii ∧ Lo t₀ = Io := by
  constructor
  · rintro ⟨t, ht, hi, ho⟩
    obtain ⟨hEqIn, hEqOut⟩ := eq_twoWall_of_eq_compressed A Li Lo hKi hKo
      (h₀.trans ht.symm)
    exact ⟨hEqIn.trans hi, hEqOut.trans ho⟩
  · exact fun ⟨hi, ho⟩ => ⟨t₀, h₀, hi, ho⟩

/-- Failure gives a boundary evaluation at which every compressed solution
has a nonzero residual. -/
theorem twoWall_failure_iff_exists_persistent_witness
    {V W : Type*} [AddCommGroup V] [Module ℂ V] [AddCommGroup W] [Module ℂ W]
    {In Out : Type*} (A : V →ₗ[ℂ] W)
    (Li : V →ₗ[ℂ] (In → ℂ)) (Lo : V →ₗ[ℂ] (Out → ℂ))
    (hKi : A.ker ≤ Li.ker) (hKo : A.ker ≤ Lo.ker)
    {b : W} {t₀ : V} (h₀ : A t₀ = b) (Ii : In → ℂ) (Io : Out → ℂ) :
    (¬ ∃ t, A t = b ∧ Li t = Ii ∧ Lo t = Io) ↔
      (∃ x, ∀ t, A t = b → Li t x ≠ Ii x) ∨
        (∃ x, ∀ t, A t = b → Lo t x ≠ Io x) := by
  classical
  constructor
  · intro hNone
    by_cases hi : Li t₀ = Ii
    · have ho : Lo t₀ ≠ Io := fun h => hNone ⟨t₀, h₀, hi, h⟩
      have hw : ∃ x, Lo t₀ x ≠ Io x := by
        by_contra! h
        exact ho (funext h)
      obtain ⟨x, hx⟩ := hw
      exact Or.inr ⟨x, fun t ht => by
        rw [(eq_twoWall_of_eq_compressed A Li Lo hKi hKo (ht.trans h₀.symm)).2]
        exact hx⟩
    · have hw : ∃ x, Li t₀ x ≠ Ii x := by
        by_contra! h
        exact hi (funext h)
      obtain ⟨x, hx⟩ := hw
      exact Or.inl ⟨x, fun t ht => by
        rw [(eq_twoWall_of_eq_compressed A Li Lo hKi hKo (ht.trans h₀.symm)).1]
        exact hx⟩
  · rintro (⟨x, hx⟩ | ⟨x, hx⟩) ⟨t, ht, hi, ho⟩
    · exact hx t ht (congrFun hi x)
    · exact hx t ht (congrFun ho x)

end InverseScattering
