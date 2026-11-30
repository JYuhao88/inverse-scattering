module

public import InverseScattering.NormalTrace
public import InverseScattering.PlaneWaveExterior

/-! # Classical Dirichlet modes forced by equality of the exterior fields -/

public section

open Set Filter Topology
open scoped Laplacian

set_option autoImplicit false

namespace InverseScattering

/-- The region between the two open obstacles. -/
@[expose] def obstacleShell (inner outer : Set Space3) : Set Space3 :=
  outer ∩ (closure inner)ᶜ

theorem isOpen_obstacleShell {inner outer : Set Space3} (hOuter : IsOpen outer) :
    IsOpen (obstacleShell inner outer) :=
  hOuter.inter isClosed_closure.isOpen_compl

theorem frontier_obstacleShell_subset (inner outer : Set Space3) :
    frontier (obstacleShell inner outer) ⊆ frontier outer ∪ frontier inner := by
  intro x hx
  rcases frontier_inter_subset outer (closure inner)ᶜ hx with h | h
  · exact Or.inl h.1
  · exact Or.inr (frontier_closure_subset (by simpa only [frontier_compl] using h.2))

theorem outer_frontier_subset_inner_exterior {inner outer : Set Space3}
    (hOuter : IsOpen outer) (hNested : closure inner ⊆ outer) :
    frontier outer ⊆ (closure inner)ᶜ := by
  rw [hOuter.frontier_eq]
  exact fun _ hx hInner => hx.2 (hNested hInner)

/-- Classical bounded-domain eigenfunction data at eigenvalue k². Functions
are ambient representatives. All values used here lie on the closed domain. -/
structure ClassicalDirichletMode (k : ℝ) (Ω : Set Space3) (u : Space3 → ℂ) : Prop where
  equation : SolvesHelmholtzOn k u Ω
  continuousUpTo : ContinuousOn u (closure Ω)
  zeroBoundary : EqOn u 0 (frontier Ω)
  nontrivial : ∃ x ∈ Ω, u x ≠ 0

/-- Common incidence cancels in the total-field difference. The PDE is only
needed for the total fields and the far-field expansion only for their
scattered parts. -/
theorem eqOn_total_of_same_scattered_farField
    {k R : ℝ} {U : Set Space3} {incident u v su sv : Space3 → ℂ}
    {a : UnitSphere3 → ℂ} (hk : 0 < k) (hR : 0 ≤ R)
    (hOpen : IsOpen U) (hConn : IsPreconnected U) (hTail : {x | R < ‖x‖} ⊆ U)
    (hu : SolvesHelmholtzOn k u U) (hv : SolvesHelmholtzOn k v U)
    (huTotal : EqOn u (incident + su) U) (hvTotal : EqOn v (incident + sv) U)
    (huf : HasPhysicalFarField k su a) (hvf : HasPhysicalFarField k sv a) :
    EqOn u v U := by
  have hSub : HasPhysicalFarField k (su - sv) 0 := by
    simpa only [HasPhysicalFarField, Function.comp_def, Pi.sub_apply, sub_self, Pi.zero_apply] using
      farField_sub (show HasFarField _ _ _ _ _ from huf)
        (show HasFarField _ _ _ _ _ from hvf)
  have hFar : HasPhysicalFarField k (u - v) 0 := by
    unfold HasPhysicalFarField at hSub ⊢
    apply hSub.congr_field
    have hr : ∀ᶠ p : ℝ × UnitSphere3 in atTop ×ˢ (⊤ : Filter UnitSphere3), R < p.1 :=
      tendsto_fst.eventually (eventually_gt_atTop R)
    filter_upwards [hr] with p hp
    have hx : p.1 • (p.2 : Space3) ∈ U := hTail (by
      simpa only [mem_ofPred_eq, norm_radialPoint p.1 (hR.trans hp.le) p.2] using hp)
    simp only [Pi.sub_apply, huTotal hx, hvTotal hx, Pi.add_apply, add_sub_add_left_eq_sub]
  have hz : SolvesHelmholtzOn k 0 U := by
    intro x _
    exact ⟨contDiffAt_const, by simp [Pi.zero_def]⟩
  have hzf : HasPhysicalFarField k 0 0 := by
    simpa [HasPhysicalFarField, HasFarField] using
      (tendsto_const_nhds (x := (0 : ℂ)) (f := atTop ×ˢ (⊤ : Filter UnitSphere3)))
  have he := eqOn_of_same_physicalFarField hk hR hOpen hConn hTail (hu.sub hv) hz hFar hzf
  exact fun _ hx => sub_eq_zero.mp (he hx)

/-- At an exterior-accessible point of the outer boundary the inner total
field takes the sound-soft value by continuity. -/
theorem outer_zeroBoundary_of_exterior_eqOn
    {k : ℝ} {inner outer : Set Space3} {u v : Space3 → ℂ}
    (hOuter : IsOpen outer) (hNested : closure inner ⊆ outer)
    (hu : SolvesHelmholtzOn k u (closure inner)ᶜ)
    (hvCont : ContinuousOn v outerᶜ) (houtZero : EqOn v 0 (frontier outer))
    (hAccessible : frontier outer ⊆ closure (closure outer)ᶜ)
    (he : EqOn u v (closure outer)ᶜ) : EqOn u 0 (frontier outer) := by
  intro x hx
  have hxIn := outer_frontier_subset_inner_exterior hOuter hNested hx
  have hxOut : x ∈ outerᶜ := (hOuter.frontier_eq ▸ hx).2
  have hlimit := (hu x hxIn).1.continuousAt.continuousWithinAt (s := (closure outer)ᶜ)
  have hvLimit := (hvCont x hxOut).mono (compl_subset_compl.mpr subset_closure)
  have := mem_closure_iff_nhdsWithin_neBot.mp (hAccessible hx)
  exact (tendsto_nhds_unique_of_eventuallyEq hlimit hvLimit
    (he.eventuallyEq_of_mem self_mem_nhdsWithin)).trans (houtZero hx)

/-- Equality in the exterior gives zero Dirichlet values on the whole shell
boundary. Exterior accessibility is only needed at the outer boundary. -/
theorem shell_zeroBoundary_of_exterior_eqOn
    {k : ℝ} {inner outer : Set Space3} {u v : Space3 → ℂ}
    (hOuter : IsOpen outer) (hNested : closure inner ⊆ outer)
    (hu : SolvesHelmholtzOn k u (closure inner)ᶜ)
    (hvCont : ContinuousOn v outerᶜ)
    (hinZero : EqOn u 0 (frontier inner)) (houtZero : EqOn v 0 (frontier outer))
    (hAccessible : frontier outer ⊆ closure (closure outer)ᶜ)
    (he : EqOn u v (closure outer)ᶜ) :
    EqOn u 0 (frontier (obstacleShell inner outer)) := by
  have hOuterZero := outer_zeroBoundary_of_exterior_eqOn hOuter hNested hu hvCont houtZero
    hAccessible he
  intro x hx
  exact (frontier_obstacleShell_subset inner outer hx).elim (fun h => hOuterZero h) (fun h => hinZero h)

/-- Classical sound-soft total field with its scattered part and prescribed
far-field amplitude. Interior values of the ambient representatives are free. -/
structure SoundSoftPlaneWaveField (k : ℝ) (d : UnitSphere3) (D : Set Space3)
    (u s : Space3 → ℂ) (a : UnitSphere3 → ℂ) : Prop where
  equation : SolvesHelmholtzOn k u (closure D)ᶜ
  continuousUpTo : ContinuousOn u Dᶜ
  zeroBoundary : EqOn u 0 (frontier D)
  decomposition : EqOn u (planeWave k d + s) (closure D)ᶜ
  farField : HasPhysicalFarField k s a

/-- Equality for the one incident wave forces the inner total field to
vanish on the exterior-accessible boundary of an enclosing obstacle, including boundary contact. -/
theorem outer_zeroBoundary_of_same_farField
    {k R : ℝ} {d : UnitSphere3} {Di Do : Set Space3} {u v si so : Space3 → ℂ}
    {a : UnitSphere3 → ℂ} (hk : 0 < k) (hR : 0 ≤ R)
    (hOpen : IsOpen Do) (hInclude : Di ⊆ Do)
    (hConn : IsPreconnected (closure Do)ᶜ) (hTail : {x | R < ‖x‖} ⊆ (closure Do)ᶜ)
    (hAccessible : frontier Do ⊆ closure (closure Do)ᶜ)
    (hu : SoundSoftPlaneWaveField k d Di u si a) (hv : SoundSoftPlaneWaveField k d Do v so a) :
    EqOn u 0 (frontier Do) := by
  have hExt : (closure Do)ᶜ ⊆ (closure Di)ᶜ := compl_subset_compl.mpr (closure_mono hInclude)
  have he := eqOn_total_of_same_scattered_farField hk hR isClosed_closure.isOpen_compl hConn
    hTail (hu.equation.mono hExt) hv.equation (hu.decomposition.mono hExt) hv.decomposition
    hu.farField hv.farField
  intro x hx
  have hxOut : x ∈ Doᶜ := (hOpen.frontier_eq ▸ hx).2
  have hOut : (closure Do)ᶜ ⊆ Doᶜ := compl_subset_compl.mpr subset_closure
  have hIn : Doᶜ ⊆ Diᶜ := compl_subset_compl.mpr hInclude
  have hLu := (hu.continuousUpTo x (hIn hxOut)).mono (hOut.trans hIn)
  have hLv := (hv.continuousUpTo x hxOut).mono hOut
  have := mem_closure_iff_nhdsWithin_neBot.mp (hAccessible hx)
  exact (tendsto_nhds_unique_of_eventuallyEq hLu hLv
    (he.eventuallyEq_of_mem self_mem_nhdsWithin)).trans (hv.zeroBoundary hx)

/-- The two signs use the same vector. Negative parameters approach the
interface through the shell, so the trace does not depend on values chosen
for the shell function outside its closed domain. -/
structure ShellNormalMatch (k : ℝ) (Ω Γ : Set Space3) (ν : Space3 → Space3)
    (g u : Space3 → ℂ) : Prop where
  mode : ClassicalDirichletMode k Ω u
  fromShell : ∀ x ∈ Γ, ∀ᶠ t in 𝓝[<] (0 : ℝ), normalRay x (ν x) t ∈ Ω
  normalTrace : ∀ x ∈ Γ, HasDerivWithinAt (u ∘ normalRay x (ν x)) (g x) (Iio 0) 0

/-- Equal scattered far fields force the physical inner total field to realize
the exterior Neumann trace as a nonzero Dirichlet mode on the strict shell.
The two ray-side assumptions follow locally from a regular defining function
whose derivative in the chosen outward direction is positive. -/
theorem shellNormalMatch_of_same_farField
    {k R : ℝ} {d : UnitSphere3} {inner outer : Set Space3}
    {u v su sv g : Space3 → ℂ} {ν : Space3 → Space3} {a : UnitSphere3 → ℂ}
    (hk : 0 < k) (hR : 0 ≤ R) (hInner : IsOpen inner) (hOuter : IsOpen outer)
    (hNested : closure inner ⊆ outer) (hShell : (obstacleShell inner outer).Nonempty)
    (hConnIn : IsPreconnected (closure inner)ᶜ) (hConnOut : IsPreconnected (closure outer)ᶜ)
    (hTail : {x | R < ‖x‖} ⊆ (closure outer)ᶜ)
    (hu : SoundSoftPlaneWaveField k d inner u su a)
    (hv : SoundSoftPlaneWaveField k d outer v sv a)
    (hOutside : ∀ x ∈ frontier outer, IsExteriorNormalRay (closure outer)ᶜ x (ν x))
    (hInside : ∀ x ∈ frontier outer, ∀ᶠ t in 𝓝[<] (0 : ℝ), normalRay x (ν x) t ∈ outer)
    (hTrace : ∀ x ∈ frontier outer, HasOuterNormalTrace v x (ν x) (g x)) :
    ShellNormalMatch k (obstacleShell inner outer) (frontier outer) ν g u := by
  have hExt : (closure outer)ᶜ ⊆ (closure inner)ᶜ :=
    compl_subset_compl.mpr (hNested.trans subset_closure)
  have hShellIn : obstacleShell inner outer ⊆ (closure inner)ᶜ := inter_subset_right
  have hClosure : closure (obstacleShell inner outer) ⊆ innerᶜ :=
    closure_minimal (hShellIn.trans (compl_subset_compl.mpr subset_closure)) hInner.isClosed_compl
  have he := eqOn_total_of_same_scattered_farField hk hR isClosed_closure.isOpen_compl hConnOut
    hTail (hu.equation.mono hExt) hv.equation (hu.decomposition.mono hExt) hv.decomposition
    hu.farField hv.farField
  have hFront := outer_frontier_subset_inner_exterior hOuter hNested
  refine ⟨⟨hu.equation.mono hShellIn, hu.continuousUpTo.mono hClosure, ?_, ?_⟩, ?_, ?_⟩
  · exact shell_zeroBoundary_of_exterior_eqOn hOuter hNested hu.equation hv.continuousUpTo
      hu.zeroBoundary hv.zeroBoundary (fun x hx => mem_closure_of_eventually_outwardRay
        (hOutside x hx)) he
  · exact exists_ne_zero_on_open_of_totalPlaneWave hk isClosed_closure.isOpen_compl hConnIn
      (hTail.trans hExt) hu.equation hu.decomposition hu.farField
      (isOpen_obstacleShell hOuter) hShell hShellIn
  · intro x hx
    exact (hInside x hx).and ((normalRay_tendstoWithin x (ν x) (Iio 0)).eventually
      (isClosed_closure.isOpen_compl.eventually_mem (hFront hx)))
  · intro x hx
    have hDiff := (hu.equation x (hFront hx)).1.differentiableAt (by decide)
    rw [outerNormalTrace_eq_fderiv_of_eqOn he.symm (hOutside x hx) (hTrace x hx) hDiff]
    exact (hasDerivAt_normalRay hDiff.hasFDerivAt).hasDerivWithinAt

end InverseScattering
