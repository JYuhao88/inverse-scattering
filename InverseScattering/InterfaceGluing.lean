module

public import InverseScattering.CauchyPaste
public import InverseScattering.WallCauchyJets

/-! # Gluing two classical Helmholtz solutions across a regular interface -/

public section

open Set Filter Topology
open scoped Laplacian
set_option autoImplicit false

namespace InverseScattering

/-- A twice continuously differentiable representative satisfies the equation at
every accessible boundary point when it solves the equation on one side. -/
theorem helmholtzAt_of_mem_closure {k : ℝ} {s : Set Space3} {u : Space3 → ℂ}
    {x : Space3} (hx : x ∈ closure s) (hDiff : ContDiffAt ℝ 2 u x)
    (hEq : ∀ y ∈ s, Δ u y + (k : ℂ)^2 * u y = 0) :
    Δ u x + (k : ℂ)^2 * u x = 0 := by
  have h₂ : ContinuousAt (fderiv ℝ (fderiv ℝ u)) x :=
    ((hDiff.fderiv_right (m := 1) (by decide)).fderiv_right (m := 0) (by decide)).continuousAt
  have hLap : ContinuousAt (Δ u) x := by
    change Tendsto (fun y => Δ u y) (𝓝 x) (𝓝 (Δ u x))
    simp only [InnerProductSpace.laplacian_eq_iteratedFDeriv_stdOrthonormalBasis,
      iteratedFDeriv_two_apply]
    exact tendsto_finsetSum _ fun _ _ => ((h₂.clm_apply continuousAt_const).clm_apply continuousAt_const).tendsto
  have hAt : ContinuousAt (fun y => Δ u y + (k : ℂ)^2 * u y) x :=
    hLap.add (continuousAt_const.mul hDiff.continuousAt)
  have : (𝓝[s] x).NeBot := mem_closure_iff_nhdsWithin_neBot.mp hx
  have he : (fun y => Δ u y + (k : ℂ)^2 * u y) =ᶠ[𝓝[s] x] fun _ => 0 :=
    Filter.Eventually.mono self_mem_nhdsWithin hEq
  exact tendsto_nhds_unique_of_eventuallyEq (hAt.continuousWithinAt (s := s)) tendsto_const_nhds he

/-- Only one-sided equations are needed. The two ambient representatives are
C² at the wall, where their values and derivatives along the same normal agree. -/
theorem solvesHelmholtzOn_piecewise_of_cauchy_match {k : ℝ} {U D : Set Space3}
    [DecidablePred (· ∈ D)] {f g : Space3 → ℂ} {ν : Space3 → Space3}
    (hU : IsOpen U) (hD : IsOpen D)
    (hWall : HasWallTangents (U ∩ frontier D) ν)
    (hAccess : ∀ x ∈ U ∩ frontier D, x ∈ closure (closure D)ᶜ)
    (hf : SolvesHelmholtzOn k f (U ∩ D))
    (hg : SolvesHelmholtzOn k g (U ∩ (closure D)ᶜ))
    (hReg : ∀ x ∈ U ∩ frontier D, ContDiffAt ℝ 2 f x ∧ ContDiffAt ℝ 2 g x)
    (hValue : EqOn f g (U ∩ frontier D))
    (hNormal : ∀ x ∈ U ∩ frontier D, fderiv ℝ f x (ν x) = fderiv ℝ g x (ν x)) :
    SolvesHelmholtzOn k (D.piecewise f g) U := by
  have side (x : Space3) (hx : x ∈ U ∩ frontier D) :
      x ∈ closure (U ∩ D) ∧ x ∈ closure (U ∩ (closure D)ᶜ) := by
    rw [inter_comm U D, inter_comm U (closure D)ᶜ]
    exact ⟨hU.closure_inter ⟨frontier_subset_closure hx.2, hx.1⟩,
      hU.closure_inter ⟨hAccess x hx, hx.1⟩⟩
  have diff (x : Space3) (hx : x ∈ U ∩ frontier D) : ContDiffAt ℝ 2 (f - g) x :=
    (hReg x hx).1.sub (hReg x hx).2
  have hv : EqOn (f - g) 0 (U ∩ frontier D) := fun x hx => sub_eq_zero.mpr (hValue hx)
  have hFirst := fderiv_eqOn_zero_of_wall_cauchy hWall
    (fun x hx => (diff x hx).differentiableAt (by decide)) hv (by
      intro x hx
      rw [fderiv_sub ((hReg x hx).1.differentiableAt (by decide))
        ((hReg x hx).2.differentiableAt (by decide))]
      exact sub_eq_zero.mpr (hNormal x hx))
  have hSecond := secondFDeriv_eqOn_zero_of_wall_firstJet_and_laplacian hWall diff hFirst (by
    intro x hx
    have h₁ := helmholtzAt_of_mem_closure (side x hx).1 (hReg x hx).1 (fun y hy => (hf y hy).2)
    have h₂ := helmholtzAt_of_mem_closure (side x hx).2 (hReg x hx).2 (fun y hy => (hg y hy).2)
    rw [(hReg x hx).1.laplacian_sub (hReg x hx).2]
    rw [hValue hx] at h₁
    exact sub_eq_zero.mpr (add_right_cancel (h₁.trans h₂.symm)))
  let u := D.piecewise f g
  have hin : SolvesHelmholtzOn k u (U ∩ D) :=
    hf.congr_of_eqOn (hU.inter hD) fun x hx => piecewise_eq_of_mem _ _ _ hx.2
  have hout : SolvesHelmholtzOn k u (U ∩ (closure D)ᶜ) :=
    hg.congr_of_eqOn (hU.inter isClosed_closure.isOpen_compl)
      fun x hx => piecewise_eq_of_notMem _ _ _ (fun h => hx.2 (subset_closure h))
  intro x hx
  by_cases hIn : x ∈ D
  · exact hin x ⟨hx, hIn⟩
  by_cases hc : x ∈ closure D
  · have hw : x ∈ U ∩ frontier D := ⟨hx, hD.frontier_eq.symm ▸ ⟨hc, hIn⟩⟩
    obtain ⟨V, hVmem, hV, hxV⟩ := mem_nhds_iff.mp
      (((hReg x hw).1.eventually (by simp)).and ((hReg x hw).2.eventually (by simp)))
    let N := V ∩ U
    have hN : IsOpen N := hV.inter hU
    have hxN : x ∈ N := ⟨hxV, hx⟩
    have hCont : ContDiffOn ℝ 2 (f - g) N := fun y hy =>
      ((hVmem hy.1).1.sub (hVmem hy.1).2).contDiffWithinAt
    have hFlat := (contDiffOn_two_piecewise_zero_of_wall_two_jets hN hD hCont (by
      intro y hy
      have hW : y ∈ U ∩ frontier D := ⟨hy.1.2, hy.2⟩
      exact ⟨hv hW, hFirst hW, hSecond hW⟩)).1
    have hRep : u = D.piecewise (f - g) 0 + g := by
      funext y
      by_cases hy : y ∈ D <;> simp [u, hy]
    have hu : ContDiffAt ℝ 2 u x := hRep ▸
      (((hFlat x hxN).contDiffAt (hN.mem_nhds hxN)).add (hReg x hw).2)
    exact ⟨hu, helmholtzAt_of_mem_closure (side x hw).2 hu (fun y hy => (hout y hy).2)⟩
  · exact hout x ⟨hx, hc⟩

end InverseScattering
