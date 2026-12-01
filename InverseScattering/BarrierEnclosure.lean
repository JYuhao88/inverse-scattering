module

public import InverseScattering.EscapeRay
public import InverseScattering.ExposedBoundary
public import InverseScattering.VariationalShellMatching

/-! # Zero-free barriers confine a matching outer obstacle -/

public section

open Set MeasureTheory
open scoped BigOperators ContDiff NNReal
set_option autoImplicit false

namespace InverseScattering

private theorem preconnected_subset_open_or_exterior {X : Type*} [TopologicalSpace X]
    {U S : Set X} (hU : IsOpen U) (hS : IsPreconnected S)
    (havoid : Disjoint S (frontier U)) :
    S ⊆ U ∨ S ⊆ (closure U)ᶜ := by
  apply hS.subset_or_subset hU isClosed_closure.isOpen_compl
  · exact Set.disjoint_left.mpr (fun _ hx hy => hy (subset_closure hx))
  · intro x hx
    by_cases hxU : x ∈ U
    · exact Or.inl hxU
    · exact Or.inr (fun hxC => Set.disjoint_left.mp havoid hx
        (hU.frontier_eq.symm ▸ ⟨hxC, hxU⟩))

/-- For a connected barrier region and a preconnected candidate wall,
one barrier point outside the candidate selects the inner side of the
barrier for the entire candidate wall. -/
theorem frontier_subset_barrier_of_escaping_point {X : Type*} [TopologicalSpace X]
    {B O : Set X} (hB : IsOpen B) (hO : IsOpen O)
    (hBconn : IsPreconnected B) (hWallConn : IsPreconnected (frontier O))
    (hoverlap : (B ∩ O).Nonempty) (havoid : Disjoint (frontier O) (frontier B))
    {s : X} (hs : s ∈ frontier B) (hsout : s ∉ O) :
    frontier O ⊆ B := by
  rcases preconnected_subset_open_or_exterior hB hWallConn havoid with h | h
  · exact h
  · have hsep : Disjoint B (frontier O) :=
      Set.disjoint_left.mpr (fun _ hx hy => h hy (subset_closure hx))
    have hBO : B ⊆ O :=
      (preconnected_subset_open_or_exterior hO hBconn hsep).resolve_right
        (fun hOut => hoverlap.elim (fun _ hx => hOut hx.1 (subset_closure hx.2)))
    have hsC : s ∈ closure O := closure_mono hBO ((hB.frontier_eq ▸ hs).1)
    have hsO : s ∈ frontier O := hO.frontier_eq.symm ▸ ⟨hsC, hsout⟩
    exact (Set.disjoint_left.mp havoid hsO hs).elim

/-- A zero-free path from the barrier to the exterior excludes the option
that a matching candidate contains the barrier. -/
theorem frontier_subset_barrier_of_zeroFree_path {X A : Type*} [TopologicalSpace X] [Zero A]
    {B O : Set X} {u : X → A} (hB : IsOpen B) (hO : IsOpen O)
    (hBconn : IsPreconnected B) (hWallConn : IsPreconnected (frontier O))
    (hoverlap : (B ∩ O).Nonempty) (hWall : EqOn u 0 (frontier O))
    (hBarrier : ∀ x ∈ frontier B, u x ≠ 0)
    {γ : ℝ → X} (hγ : Continuous γ) {T : ℝ} (hT : 0 < T)
    (hStart : γ 0 ∈ frontier B) (hEnd : γ T ∉ closure O)
    (hZeroFree : ∀ t ∈ Icc 0 T, u (γ t) ≠ 0) :
    frontier O ⊆ B := by
  have havoid : Disjoint (frontier O) (frontier B) :=
    Set.disjoint_left.mpr (fun x hx hb => hBarrier x hb (hWall hx))
  have hStartOut : γ 0 ∉ O := by
    intro hin
    obtain ⟨t, ht, hHit⟩ := exists_frontier_on_path hO hγ hT hin hEnd
    exact hZeroFree t (Ioo_subset_Icc_self ht) (hWall hHit)
  exact frontier_subset_barrier_of_escaping_point hB hO hBconn hWallConn hoverlap
    havoid hStart hStartOut

/-- If the barrier wall and candidate solid are preconnected, the same
escaped point confines the whole solid. This form needs no connectedness
assumption on the barrier's exterior. -/
theorem solid_subset_barrier_of_escaping_point {X : Type*} [TopologicalSpace X]
    {B O : Set X} (hB : IsOpen B) (hO : IsOpen O)
    (hBarrierConn : IsPreconnected (frontier B)) (hOconn : IsPreconnected O)
    (hoverlap : (B ∩ O).Nonempty) (havoid : Disjoint (frontier O) (frontier B))
    {s : X} (hs : s ∈ frontier B) (hsout : s ∉ O) :
    O ⊆ B := by
  have hOut : frontier B ⊆ (closure O)ᶜ :=
    (preconnected_subset_open_or_exterior hO hBarrierConn havoid.symm).resolve_left
      (fun h => hsout (h hs))
  have hsep : Disjoint O (frontier B) :=
    Set.disjoint_left.mpr (fun _ hx hy => hOut hy (subset_closure hx))
  exact (preconnected_subset_open_or_exterior hB hOconn hsep).resolve_right
    (fun hOut => hoverlap.elim (fun _ hx => hOut hx.2 (subset_closure hx.1)))

/-- The barrier confinement applies to actual matching sound-soft fields.
The escaped component can be any preconnected zero-free set meeting the
barrier and the complement of the candidate. -/
theorem outer_subset_barrier_of_same_farField
    {k R : ℝ} {d : UnitSphere3} {Di Do B S : Set Space3} {u v si so : Space3 → ℂ}
    {a : UnitSphere3 → ℂ} (hk : 0 < k) (hR : 0 ≤ R)
    (hB : IsOpen B) (hOpen : IsOpen Do) (hInclude : Di ⊆ Do)
    (hConnOut : IsPreconnected (closure Do)ᶜ)
    (hTail : {x | R < ‖x‖} ⊆ (closure Do)ᶜ)
    (hAccessible : frontier Do ⊆ closure (closure Do)ᶜ)
    (hu : SoundSoftPlaneWaveField k d Di u si a) (hv : SoundSoftPlaneWaveField k d Do v so a)
    (hBarrierConn : IsPreconnected (frontier B)) (hOconn : IsPreconnected Do)
    (hoverlap : (B ∩ Do).Nonempty)
    (hBarrier : ∀ x ∈ frontier B, u x ≠ 0)
    (hSconn : IsPreconnected S) (hS : ∀ x ∈ S, u x ≠ 0)
    (hMeet : (S ∩ frontier B).Nonempty) (hEscape : (S ∩ Doᶜ).Nonempty) :
    Do ⊆ B := by
  have hWall := outer_zeroBoundary_of_same_farField hk hR hOpen hInclude
    hConnOut hTail hAccessible hu hv
  have havoid : Disjoint (frontier Do) (frontier B) :=
    Set.disjoint_left.mpr (fun x hx hb => hBarrier x hb (hWall hx))
  have hSavoid : Disjoint S (frontier Do) :=
    Set.disjoint_left.mpr (fun x hx ho => hS x hx (hWall ho))
  have hSOut : S ⊆ (closure Do)ᶜ :=
    (preconnected_subset_open_or_exterior hOpen hSconn hSavoid).resolve_left
      (fun h => hEscape.elim (fun _ hx => hx.2 (h hx.1)))
  obtain ⟨s, hsS, hsB⟩ := hMeet
  exact solid_subset_barrier_of_escaping_point hB hOpen hBarrierConn hOconn hoverlap
    havoid hsB (fun hsO => hSOut hsS (subset_closure hsO))

private theorem l2_norm_sq_of_zero_on_sdiff {Ω B : Set Space3}
    (hB : MeasurableSet B) (hsub : Ω ⊆ B) {φ : Space3 → ℂ}
    (hφ : ∀ x ∈ B \ Ω, φ x = 0) {U : ShellL2 Ω} {V : ShellL2 B}
    (hU : (U : Space3 → ℂ) =ᵐ[volume.restrict Ω] φ)
    (hV : (V : Space3 → ℂ) =ᵐ[volume.restrict B] φ) :
    ‖U‖ ^ 2 = ‖V‖ ^ 2 := by
  have hrep {D : Set Space3} (W : ShellL2 D)
      (hW : (W : Space3 → ℂ) =ᵐ[volume.restrict D] φ) :
      inner ℂ W W = ∫ x in D, φ x * star (φ x) := by
    rw [L2.inner_def]
    apply integral_congr_ae
    filter_upwards [hW] with x hx
    rw [RCLike.inner_apply, hx]
    rfl
  have heq : inner ℂ U U = inner ℂ V V := by
    rw [hrep U hU, hrep V hV]
    symm
    apply setIntegral_eq_of_subset_of_forall_sdiff_eq_zero hB hsub
    intro x hx
    simp [hφ x hx]
  have hre := congrArg Complex.re heq
  rw [inner_self_eq_norm_sq_to_K, inner_self_eq_norm_sq_to_K] at hre
  simpa only [RCLike.ofReal_eq_complex_ofReal, ← Complex.ofReal_pow, Complex.ofReal_re] using hre

private theorem shell_test_graph_norms_of_subset {Ω B : Set Space3}
    (hB : MeasurableSet B) (hsub : Ω ⊆ B) {φ : Space3 → ℂ}
    (hφ : tsupport φ ⊆ Ω) {U : ShellEnergyData Ω} {V : ShellEnergyData B}
    (hU : RepresentsShellEnergy U φ) (hV : RepresentsShellEnergy V φ) :
    ‖U.1‖ ^ 2 = ‖V.1‖ ^ 2 ∧
      (∑ i, ‖U.2 i‖ ^ 2) = ∑ i, ‖V.2 i‖ ^ 2 := by
  constructor
  · apply l2_norm_sq_of_zero_on_sdiff hB hsub _ hU.value hV.value
    intro x hx
    by_contra hne
    exact hx.2 (hφ (subset_closure (show x ∈ Function.support φ from hne)))
  · apply Finset.sum_congr rfl
    intro i _
    apply l2_norm_sq_of_zero_on_sdiff hB hsub _ (hU.partial i) (hV.partial i)
    intro x hx
    have hxφ : x ∉ tsupport φ := fun hin => hx.2 (hφ hin)
    simp [fderiv_of_notMem_tsupport ℝ hxφ]

/-- A lower Dirichlet energy bound on compact smooth tests in the barrier
passes to the graph closure of any smaller domain. Both norms are compared
through the same compact smooth test and its actual coordinate derivatives. -/
theorem dirichlet_energy_lower_bound_of_subset {Ω B : Set Space3} {c : ℝ}
    (hB : MeasurableSet B) (hsub : Ω ⊆ B)
    (hgap : ∀ V ∈ dirichletTestGraphs B, c * ‖V.1‖ ^ 2 ≤ ∑ i, ‖V.2 i‖ ^ 2)
    {U : ShellEnergyData Ω} (hU : U ∈ dirichletEnergyGraphs Ω) :
    c * ‖U.1‖ ^ 2 ≤ ∑ i, ‖U.2 i‖ ^ 2 := by
  have hclosed : IsClosed {V : ShellEnergyData Ω | c * ‖V.1‖ ^ 2 ≤ ∑ i, ‖V.2 i‖ ^ 2} :=
    isClosed_le (continuous_const.mul (continuous_fst.norm.pow _))
      (continuous_finsetSum _ fun i _ => (((continuous_apply i).comp continuous_snd).norm.pow _))
  apply closure_minimal _ hclosed hU
  intro V htest
  obtain ⟨φ, hφ, hc, hSupp, hV⟩ := mem_dirichletTestGraphs_iff.mp htest
  obtain ⟨W, hW, hRep⟩ := exists_dirichletTestGraph hφ hc (hSupp.trans hsub)
  obtain ⟨hm, hg⟩ := shell_test_graph_norms_of_subset hB hsub hSupp hV hRep
  change c * ‖V.1‖ ^ 2 ≤ ∑ i, ‖V.2 i‖ ^ 2
  rw [hm, hg]
  exact hgap W hW

/-- Once a shell is confined by the barrier, a strict ambient Dirichlet
energy gap excludes a nonzero variational Helmholtz mode in the shell. -/
theorem not_variational_mode_of_barrier_energy {Ω B : Set Space3} {k c : ℝ}
    (hB : MeasurableSet B) (hsub : Ω ⊆ B) (hk : k ^ 2 < c)
    (hgap : ∀ V ∈ dirichletTestGraphs B, c * ‖V.1‖ ^ 2 ≤ ∑ i, ‖V.2 i‖ ^ 2)
    (U : ShellEnergyData Ω) : ¬ VariationalShellMode k Ω U := by
  intro hu
  have hle := dirichlet_energy_lower_bound_of_subset hB hsub hgap hu.zeroTrace
  rw [hu.energy_eq] at hle
  exact (not_lt_of_ge hle) (mul_lt_mul_of_pos_right hk (sq_pos_of_pos (norm_pos_iff.mpr
    hu.nonzeroMass)))

/-- Proper open containment and regular openness of the smaller solid give
a nonempty open difference even when the walls touch. -/
theorem obstacleShell_nonempty_of_proper_subset_of_regularOpen {Di Do : Set Space3}
    (hOuter : IsOpen Do) (hInclude : Di ⊆ Do) (hProper : Di ≠ Do)
    (hReg : interior (closure Di) = Di) :
    (obstacleShell Di Do).Nonempty := by
  by_contra hEmpty
  have hSub : Do ⊆ closure Di := by
    intro x hx
    by_contra hNot
    exact hEmpty ⟨x, hx, hNot⟩
  have hSub' : Do ⊆ Di := (interior_maximal hSub hOuter).trans_eq hReg
  exact hProper (hInclude.antisymm hSub')

/-- A weakly enclosing match still supplies a nontrivial classical Dirichlet
mode on its open difference. Contact points are covered by the original
zero boundary condition and continuity to the outer wall. -/
theorem classicalShellMode_of_enclosing_same_farField
    {k R : ℝ} {d : UnitSphere3} {Di Do : Set Space3} {u v si so : Space3 → ℂ}
    {a : UnitSphere3 → ℂ} (hk : 0 < k) (hR : 0 ≤ R)
    (hInner : IsOpen Di) (hOuter : IsOpen Do) (hInclude : Di ⊆ Do)
    (hShell : (obstacleShell Di Do).Nonempty)
    (hConnIn : IsPreconnected (closure Di)ᶜ) (hConnOut : IsPreconnected (closure Do)ᶜ)
    (hTail : {x | R < ‖x‖} ⊆ (closure Do)ᶜ)
    (hAccessible : frontier Do ⊆ closure (closure Do)ᶜ)
    (hu : SoundSoftPlaneWaveField k d Di u si a) (hv : SoundSoftPlaneWaveField k d Do v so a) :
    ClassicalDirichletMode k (obstacleShell Di Do) u := by
  have hout := outer_zeroBoundary_of_same_farField hk hR hOuter hInclude hConnOut hTail
    hAccessible hu hv
  have hShellIn : obstacleShell Di Do ⊆ (closure Di)ᶜ := inter_subset_right
  have hClosure : closure (obstacleShell Di Do) ⊆ Diᶜ :=
    closure_minimal (hShellIn.trans (compl_subset_compl.mpr subset_closure)) hInner.isClosed_compl
  have hInTail : {x | R < ‖x‖} ⊆ (closure Di)ᶜ :=
    hTail.trans (compl_subset_compl.mpr (closure_mono hInclude))
  exact ⟨hu.equation.mono hShellIn, hu.continuousUpTo.mono hClosure,
    fun x hx => (frontier_obstacleShell_subset Di Do hx).elim (fun ho => hout ho)
      (fun hi => hu.zeroBoundary hi),
    exists_ne_zero_on_open_of_totalPlaneWave hk isClosed_closure.isOpen_compl hConnIn
      hInTail hu.equation hu.decomposition hu.farField (isOpen_obstacleShell hOuter) hShell
      hShellIn⟩

/-- A continuous zero-free connection through a surrounding barrier and a
strict Dirichlet energy bound in its interior shell rule out actual equality
of the two far fields. The defining function supplies compact test density
for the candidate shell. -/
theorem farField_ne_of_zeroFree_barrier_energy
    {k R c : ℝ} {d : UnitSphere3} {Di Do B S : Set Space3} {u v si so : Space3 → ℂ}
    {ai ao : UnitSphere3 → ℂ} {ρ : Space3 → ℝ} {G : ℝ≥0}
    (hk : 0 < k) (hR : 0 ≤ R) (hInner : IsOpen Di) (hOuter : IsOpen Do)
    (hB : IsOpen B) (hNested : closure Di ⊆ Do) (hShell : (obstacleShell Di Do).Nonempty)
    (hConnIn : IsPreconnected (closure Di)ᶜ) (hConnOut : IsPreconnected (closure Do)ᶜ)
    (hTail : {x | R < ‖x‖} ⊆ (closure Do)ᶜ)
    (hAccessible : frontier Do ⊆ closure (closure Do)ᶜ)
    (hu : SoundSoftPlaneWaveField k d Di u si ai) (hv : SoundSoftPlaneWaveField k d Do v so ao)
    (hBarrierConn : IsPreconnected (frontier B)) (hOconn : IsPreconnected Do)
    (hoverlap : (B ∩ Do).Nonempty)
    (hBarrier : ∀ x ∈ frontier B, u x ≠ 0)
    (hSconn : IsPreconnected S) (hS : ∀ x ∈ S, u x ≠ 0)
    (hMeet : (S ∩ frontier B).Nonempty) (hEscape : (S ∩ Doᶜ).Nonempty)
    (hb : Bornology.IsBounded (obstacleShell Di Do))
    (hρ : ContDiff ℝ ∞ ρ) (hpos : obstacleShell Di Do = {x | 0 < ρ x})
    (hreg : ∀ x ∈ frontier (obstacleShell Di Do), fderiv ℝ ρ x ≠ 0)
    (hgrad : ∀ x ∈ obstacleShell Di Do, ‖fderiv ℝ u x‖ ≤ (G : ℝ))
    (hkc : k ^ 2 < c)
    (hgap : ∀ V ∈ dirichletTestGraphs (obstacleShell Di B),
      c * ‖V.1‖ ^ 2 ≤ ∑ i, ‖V.2 i‖ ^ 2) : ai ≠ ao := by
  intro hEq
  subst ao
  have hInclude : Di ⊆ Do := subset_closure.trans hNested
  have hoB := outer_subset_barrier_of_same_farField hk hR hB hOuter hInclude hConnOut hTail
    hAccessible hu hv hBarrierConn hOconn hoverlap hBarrier hSconn hS hMeet hEscape
  have hMode := classicalShellMode_of_enclosing_same_farField hk hR hInner hOuter hInclude
    hShell hConnIn hConnOut hTail hAccessible hu hv
  obtain ⟨U, -, hU⟩ := hMode.variational_of_regularDefiningFunction hb hρ hpos hreg hgrad
  have hShellSub : obstacleShell Di Do ⊆ obstacleShell Di B := fun _ hx => ⟨hoB hx.1, hx.2⟩
  exact not_variational_mode_of_barrier_energy (isOpen_obstacleShell hB).measurableSet
    hShellSub hkc hgap U hU

/-- A preconnected nonvanishing set inside the reference exterior cannot
leave an open common exterior component through its exposed zero frontier. -/
theorem zeroFree_subset_open_of_frontier_zero {X A : Type*} [TopologicalSpace X] [Zero A]
    {U G K : Set X} {u : X → A} (hG : IsOpen G) (hKconn : IsPreconnected K)
    (hKU : K ⊆ U) (hMeet : (K ∩ G).Nonempty)
    (hWall : EqOn u 0 (frontier G ∩ U)) (hFree : ∀ x ∈ K, u x ≠ 0) :
    K ⊆ G := by
  have hAvoid : Disjoint K (frontier G) :=
    Set.disjoint_left.mpr (fun x hx hFront => hFree x hx (hWall ⟨hFront, hKU hx⟩))
  exact (preconnected_subset_open_or_exterior hG hKconn hAvoid).resolve_right
    (fun hOut => hMeet.elim (fun _ hx => hOut hx.1 (subset_closure hx.2)))

/-- The exposed part of the frontier of the unbounded common exterior is
a true zero boundary for the reference field. Equality of the fields is
only used on that common component. -/
theorem zeroFree_subset_commonExterior_of_same_farField
    {k R : ℝ} {d : UnitSphere3} {D C K : Set Space3} {base : Space3}
    {u v su sv : Space3 → ℂ} {a : UnitSphere3 → ℂ}
    (hk : 0 < k) (hR : 0 ≤ R) (hC : IsOpen C)
    (hBase : base ∈ (closure D)ᶜ ∩ (closure C)ᶜ)
    (hTail : {x | R < ‖x‖} ⊆ connectedComponentIn ((closure D)ᶜ ∩ (closure C)ᶜ) base)
    (hu : SoundSoftPlaneWaveField k d D u su a) (hv : SoundSoftPlaneWaveField k d C v sv a)
    (hKconn : IsPreconnected K) (hKU : K ⊆ (closure D)ᶜ)
    (hMeet : (K ∩ connectedComponentIn ((closure D)ᶜ ∩ (closure C)ᶜ) base).Nonempty)
    (hFree : ∀ x ∈ K, u x ≠ 0) :
    K ⊆ connectedComponentIn ((closure D)ᶜ ∩ (closure C)ᶜ) base := by
  let U := (closure D)ᶜ ∩ (closure C)ᶜ
  let G := connectedComponentIn U base
  have hG : G ⊆ U := connectedComponentIn_subset _ _
  have hUopen : IsOpen U := isClosed_closure.isOpen_compl.inter isClosed_closure.isOpen_compl
  have hGopen : IsOpen G := hUopen.connectedComponentIn
  have he := eqOn_total_of_same_scattered_farField hk hR hGopen
    isPreconnected_connectedComponentIn hTail (hu.equation.mono (hG.trans inter_subset_left))
    (hv.equation.mono (hG.trans inter_subset_right)) (hu.decomposition.mono
    (hG.trans inter_subset_left)) (hv.decomposition.mono (hG.trans inter_subset_right))
    hu.farField hv.farField
  have hExposed := eq_zero_on_exposed_boundary hC hG hu hv he
  apply zeroFree_subset_open_of_frontier_zero hGopen hKconn hKU hMeet _ hFree
  intro x hx
  have hxc : x ∈ closure G := frontier_subset_closure hx.1
  have hxNotG : x ∉ G := (hGopen.frontier_eq ▸ hx.1).2
  have hxClC : x ∈ closure C := by
    by_contra hxcC
    have hxU : x ∈ U := ⟨hx.2, hxcC⟩
    have hi : IsPreconnected (insert x G) :=
      isPreconnected_connectedComponentIn.subset_closure (subset_insert x G)
        (insert_subset hxc subset_closure)
    have hb : base ∈ insert x G := mem_insert_of_mem x (mem_connectedComponentIn hBase)
    exact hxNotG (hi.subset_connectedComponentIn hb (insert_subset hxU hG) (mem_insert x G))
  have hxNotC : x ∉ C :=
    closure_minimal (hG.trans (inter_subset_right.trans
      (compl_subset_compl.mpr subset_closure))) hC.isClosed_compl hxc
  exact hExposed ⟨hC.frontier_eq.symm ▸ ⟨hxClC, hxNotC⟩, hx.2, hxc⟩

/-- A preconnected set missing a sphere is wholly inside its open ball or
wholly outside its closed ball. This also covers a comparison closure by
applying it to the closure of a preconnected set. -/
theorem preconnected_subset_ball_or_outside_sphere {X : Type*} [PseudoMetricSpace X]
    {K : Set X} {c : X} {r : ℝ} (hK : IsPreconnected K)
    (hAvoid : Disjoint K (Metric.sphere c r)) :
    K ⊆ Metric.ball c r ∨ K ⊆ (Metric.closedBall c r)ᶜ := by
  have hOutside : (Metric.closedBall c r)ᶜ = {x : X | r < dist x c} := by
    ext x
    simp only [mem_compl_iff, Metric.mem_closedBall, not_le, mem_ofPred_eq]
  rw [hOutside]
  apply hK.subset_or_subset Metric.isOpen_ball
    (isOpen_lt continuous_const (continuous_id.dist continuous_const))
  · exact Set.disjoint_left.mpr (fun _ hx hy => (not_lt_of_ge hy.le) (Metric.mem_ball.mp hx))
  · intro x hx
    rcases lt_trichotomy (dist x c) r with h | h | h
    · exact Or.inl (Metric.mem_ball.mpr h)
    · exact (Set.disjoint_left.mp hAvoid hx (Metric.mem_sphere.mpr h)).elim
    · exact Or.inr h

theorem closure_subset_ball_or_outside_sphere {X : Type*} [PseudoMetricSpace X]
    {C : Set X} {c : X} {r : ℝ} (hC : IsPreconnected C)
    (hAvoid : Disjoint (closure C) (Metric.sphere c r)) :
    closure C ⊆ Metric.ball c r ∨ closure C ⊆ (Metric.closedBall c r)ᶜ :=
  preconnected_subset_ball_or_outside_sphere hC.closure hAvoid

end InverseScattering
