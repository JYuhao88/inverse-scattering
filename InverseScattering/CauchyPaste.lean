module

public import InverseScattering.ExteriorRellich
import Mathlib.Topology.Piecewise

/-! # Zero continuation across a wall from matching second-order jets -/

public section

open Filter Set Topology
open scoped Laplacian

set_option autoImplicit false

namespace InverseScattering

private theorem hasFDerivAt_piecewise_zero
    {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [NormedAddCommGroup F] [NormedSpace ℝ F]
    {D : Set E} [DecidablePred (· ∈ D)] {f : E → F} {x : E}
    (hD : IsOpen D) (hf : DifferentiableAt ℝ f x)
    (hWall : x ∈ frontier D → f x = 0 ∧ fderiv ℝ f x = 0) :
    HasFDerivAt (D.piecewise f 0) (D.piecewise (fderiv ℝ f) 0 x) x := by
  by_cases hx : x ∈ D
  · rw [piecewise_eq_of_mem _ _ _ hx]
    exact hf.hasFDerivAt.congr_of_eventuallyEq
      ((hD.eventually_mem hx).mono fun _ hy => piecewise_eq_of_mem _ _ _ hy)
  by_cases hc : x ∈ closure D
  · obtain ⟨hval, hder⟩ := hWall (by rw [hD.frontier_eq]; exact ⟨hc, hx⟩)
    have hSmall := hf.hasFDerivAt.isLittleO
    rw [Asymptotics.isLittleO_iff] at hSmall
    rw [piecewise_eq_of_notMem _ _ _ hx, Pi.zero_apply, hasFDerivAt_iff_isLittleO,
      Asymptotics.isLittleO_iff]
    intro ε hε
    filter_upwards [hSmall hε] with y hy
    rw [piecewise_eq_of_notMem _ _ _ hx]
    by_cases hyD : y ∈ D
    · simpa only [piecewise_eq_of_mem _ _ _ hyD, Pi.zero_apply, sub_zero,
        zero_apply, hval, hder] using hy
    · simp only [piecewise_eq_of_notMem _ _ _ hyD, Pi.zero_apply, sub_zero,
        zero_apply, norm_zero]
      exact mul_nonneg hε.le (norm_nonneg _)
  · rw [piecewise_eq_of_notMem _ _ _ hx, Pi.zero_apply]
    refine (hasFDerivAt_const (0 : F) x).congr_of_eventuallyEq ?_
    exact (isClosed_closure.isOpen_compl.eventually_mem hc).mono
      fun _ hy => piecewise_eq_of_notMem _ _ _ (fun hyD => hy (subset_closure hyD))

/-- If the value and the first two Fréchet derivatives vanish at the wall,
extension by zero is twice continuously differentiable. Its second derivative
is the original second derivative on the retained side and zero elsewhere. -/
theorem contDiffOn_two_piecewise_zero_of_wall_two_jets
    {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [NormedAddCommGroup F] [NormedSpace ℝ F]
    {U D : Set E} [DecidablePred (· ∈ D)] {f : E → F}
    (hU : IsOpen U) (hD : IsOpen D) (hf : ContDiffOn ℝ 2 f U)
    (hJets : ∀ x ∈ U ∩ frontier D,
      f x = 0 ∧ fderiv ℝ f x = 0 ∧ fderiv ℝ (fderiv ℝ f) x = 0) :
    ContDiffOn ℝ 2 (D.piecewise f 0) U ∧
      EqOn (fderiv ℝ (fderiv ℝ (D.piecewise f 0)))
        (D.piecewise (fderiv ℝ (fderiv ℝ f)) 0) U := by
  let g := D.piecewise f 0
  let g₁ := D.piecewise (fderiv ℝ f) 0
  let g₂ := D.piecewise (fderiv ℝ (fderiv ℝ f)) 0
  have hf₁ : ContDiffOn ℝ 1 (fderiv ℝ f) U :=
    hf.fderiv_of_isOpen hU (by decide)
  have hf₂ : ContinuousOn (fderiv ℝ (fderiv ℝ f)) U :=
    hf₁.continuousOn_fderiv_of_isOpen hU le_rfl
  have hg₁ : ∀ x ∈ U, HasFDerivAt g (g₁ x) x := by
    intro x hx
    apply hasFDerivAt_piecewise_zero hD
      ((hf.differentiableOn (by decide) x hx).differentiableAt (hU.mem_nhds hx))
    exact fun hxD => ⟨(hJets x ⟨hx, hxD⟩).1, (hJets x ⟨hx, hxD⟩).2.1⟩
  have hg₂ : ∀ x ∈ U, HasFDerivAt g₁ (g₂ x) x := by
    intro x hx
    apply hasFDerivAt_piecewise_zero hD
      ((hf₁.differentiableOn (by decide) x hx).differentiableAt (hU.mem_nhds hx))
    exact fun hxD => (hJets x ⟨hx, hxD⟩).2
  have hEq₁ : EqOn (fderiv ℝ g) g₁ U := fun _ hx => (hg₁ _ hx).fderiv
  have hEq₂ : EqOn (fderiv ℝ g₁) g₂ U := fun _ hx => (hg₂ _ hx).fderiv
  have hg₂cont : ContDiffOn ℝ 0 g₂ U := by
    apply contDiffOn_zero.mpr
    exact ContinuousOn.piecewise (fun x hx => (hJets x hx).2.2)
      (hf₂.mono inter_subset_left) continuousOn_const
  have hg₁cont : ContDiffOn ℝ 1 g₁ U := by
    apply (contDiffOn_succ_iff_fderiv_of_isOpen (n := 0) hU).mpr
    exact ⟨fun _ hx => (hg₂ _ hx).differentiableAt.differentiableWithinAt,
      by simp, hg₂cont.congr (fun _ hx => hEq₂ hx)⟩
  refine ⟨?_, ?_⟩
  · apply (contDiffOn_succ_iff_fderiv_of_isOpen (n := 1) hU).mpr
    exact ⟨fun _ hx => (hg₁ _ hx).differentiableAt.differentiableWithinAt,
      by simp, hg₁cont.congr (fun _ hx => hEq₁ hx)⟩
  · intro x hx
    have hNear : fderiv ℝ g =ᶠ[𝓝 x] g₁ :=
      (hU.eventually_mem hx).mono fun _ hy => hEq₁ hy
    exact hNear.fderiv_eq.trans (hEq₂ hx)

/-- The second-order zero extension is a classical Helmholtz solution
through the wall. This needs no regularity of the wall beyond the supplied
jet data. -/
theorem solvesHelmholtzOn_piecewise_zero_of_wall_two_jets
    {k : ℝ} {U D : Set Space3} [DecidablePred (· ∈ D)] {f : Space3 → ℂ}
    (hU : IsOpen U) (hD : IsOpen D) (hf : SolvesHelmholtzOn k f U)
    (hJets : ∀ x ∈ U ∩ frontier D,
      f x = 0 ∧ fderiv ℝ f x = 0 ∧ fderiv ℝ (fderiv ℝ f) x = 0) :
    SolvesHelmholtzOn k (D.piecewise f 0) U := by
  have hfCont : ContDiffOn ℝ 2 f U := fun x hx => (hf x hx).1.contDiffWithinAt
  obtain ⟨hCont, hSecond⟩ := contDiffOn_two_piecewise_zero_of_wall_two_jets hU hD hfCont hJets
  intro x hx
  refine ⟨(hCont x hx).contDiffAt (hU.mem_nhds hx), ?_⟩
  by_cases hxD : x ∈ D
  · have hNear : D.piecewise f 0 =ᶠ[𝓝 x] f :=
      (hD.eventually_mem hxD).mono fun _ hy => piecewise_eq_of_mem _ _ _ hy
    rw [(InnerProductSpace.laplacian_congr_nhds hNear).eq_of_nhds, hNear.eq_of_nhds]
    exact (hf x hx).2
  · have hz : fderiv ℝ (fderiv ℝ (D.piecewise f 0)) x = 0 := by
      simpa only [piecewise_eq_of_notMem _ _ _ hxD, Pi.zero_apply] using hSecond hx
    simp only [InnerProductSpace.laplacian_eq_iteratedFDeriv_stdOrthonormalBasis,
      iteratedFDeriv_two_apply, hz, zero_apply, Finset.sum_const_zero,
      piecewise_eq_of_notMem _ _ _ hxD, Pi.zero_apply, mul_zero, add_zero]

/-- An ambient Helmholtz wave with vanishing wall jets is zero wherever
it can be continued inside the connected neighborhood. Both sides must
contain an open piece in that neighborhood. -/
theorem eqOn_zero_of_helmholtz_of_vanishing_wall_two_jets
    {k : ℝ} {U D : Set Space3} {f : Space3 → ℂ}
    (hk : 0 < k) (hU : IsOpen U) (hConn : IsPreconnected U) (hD : IsOpen D)
    (hLeft : (U ∩ D).Nonempty) (hRight : (U ∩ (closure D)ᶜ).Nonempty)
    (hSol : SolvesHelmholtzOn k f U)
    (hJets : ∀ x ∈ U ∩ frontier D,
      f x = 0 ∧ fderiv ℝ f x = 0 ∧ fderiv ℝ (fderiv ℝ f) x = 0) :
    EqOn f 0 U := by
  classical
  obtain ⟨y, hyU, hyD⟩ := hRight
  have hNear : ∀ᶠ z in 𝓝 y, D.piecewise f 0 z = 0 :=
    (isClosed_closure.isOpen_compl.eventually_mem hyD).mono
      fun _ hz => piecewise_eq_of_notMem _ _ _ (fun hzD => hz (subset_closure hzD))
  have hFirst := eqOn_zero_of_helmholtz_of_eventuallyEq_zero hk hU hConn
    (solvesHelmholtzOn_piecewise_zero_of_wall_two_jets hU hD hSol hJets) hyU hNear
  obtain ⟨x, hxU, hxD⟩ := hLeft
  have hNear' : ∀ᶠ z in 𝓝 x, f z = 0 :=
    ((hU.inter hD).eventually_mem ⟨hxU, hxD⟩).mono fun _ hz =>
      (piecewise_eq_of_mem _ _ _ hz.2).symm.trans (hFirst hz.1)
  exact eqOn_zero_of_helmholtz_of_eventuallyEq_zero hk hU hConn hSol hxU hNear'


/-- A common limit point of the two open sides supplies the two
nonempty pieces for the local Cauchy argument. -/
theorem eqOn_zero_of_helmholtz_of_vanishing_two_jets_at_two_sided_wall
    {k : ℝ} {U D : Set Space3} {f : Space3 → ℂ} {x : Space3}
    (hk : 0 < k) (hU : IsOpen U) (hConn : IsPreconnected U) (hD : IsOpen D)
    (hx : x ∈ U) (hLeft : x ∈ closure D) (hRight : x ∈ closure (closure D)ᶜ)
    (hSol : SolvesHelmholtzOn k f U)
    (hJets : ∀ y ∈ U ∩ frontier D,
      f y = 0 ∧ fderiv ℝ f y = 0 ∧ fderiv ℝ (fderiv ℝ f) y = 0) :
    EqOn f 0 U :=
  eqOn_zero_of_helmholtz_of_vanishing_wall_two_jets hk hU hConn hD
    (mem_closure_iff.mp hLeft U hU hx) (mem_closure_iff.mp hRight U hU hx) hSol hJets

end InverseScattering
