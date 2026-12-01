module

public import InverseScattering.PolarAxisShellTrace
import InverseScattering.HelmholtzLineAnalytic
public import Mathlib.Analysis.Calculus.IteratedDeriv.Lemmas

/-! # Derivative divergence excludes an axial endpoint at a polar fold -/

public section

open Filter Set Topology
open scoped ContDiff

set_option autoImplicit false

namespace InverseScattering

private theorem not_derivative_divergence_of_right_representative
    {f v : ℝ → ℂ} {α β : ℝ} {m : ℕ} (hβ : α < β)
    (hEq : EqOn f v (Ioo α β)) (hv : ContDiffAt ℝ m v α)
    (hSingular : Tendsto (fun t => ‖iteratedDeriv m f t‖) (𝓝[>] α) atTop) : False := by
  have hD := hv.continuousAt_iteratedFDeriv (k := m) le_rfl
  have hCont : ContinuousAt (iteratedDeriv m v) α := by
    let ev : ContinuousMultilinearMap ℝ (fun _ : Fin m => ℝ) ℂ →L[ℝ] ℂ :=
      ContinuousMultilinearMap.apply ℝ (fun _ : Fin m => ℝ) ℂ (fun _ => 1)
    change ContinuousAt (fun t => iteratedDeriv m v t) α
    simp only [iteratedDeriv_eq_iteratedFDeriv]
    simpa only [Function.comp_def, ev, ContinuousMultilinearMap.apply_apply] using
      ev.continuous.continuousAt.comp hD
  have hFinite : Tendsto (fun t => ‖iteratedDeriv m f t‖) (𝓝[>] α)
      (𝓝 ‖iteratedDeriv m v α‖) := by
    refine (hCont.continuousWithinAt.tendsto.norm).congr' ?_
    filter_upwards [Ioo_mem_nhdsGT hβ] with t ht
    rw [hEq.iteratedDeriv_of_isOpen isOpen_Ioo m ht]
  exact not_tendsto_nhds_of_tendsto_atTop hSingular _ hFinite

/-- A divergent ordinary axial derivative at the reference fold rules out
an inner upper endpoint at or below that fold. A one-sided \(C^m\)
representative is needed only in the equality case; below the fold,
interior Helmholtz smoothness gives the required axial regularity. -/
theorem polarAxis_tip_gt_of_iteratedDeriv_norm_tendsto_atTop
    {k : ℝ} {d e : UnitSphere3} {inner : Set Space3} {u su : Space3 → ℂ}
    {a : UnitSphere3 → ℂ} (hk : 0 < k)
    (hu : SoundSoftPlaneWaveField k d inner u su a)
    {α h : ℝ} {m : ℕ}
    (hAxis : ∀ t > h, t • (e : Space3) ∈ (closure inner)ᶜ)
    {f : ℝ → ℂ} (hEq : EqOn f (fun t : ℝ => u (t • (e : Space3))) (Ioi (max α h)))
    (hExt : h = α → ∃ (β : ℝ) (v : ℝ → ℂ), h < β ∧ ContDiffAt ℝ m v h ∧
      EqOn (fun t : ℝ => u (t • (e : Space3))) v (Ioo h β))
    (hSingular : Tendsto (fun t => ‖iteratedDeriv m f t‖) (𝓝[>] α) atTop) : α < h := by
  by_contra! hle
  have hOn : EqOn f (fun t : ℝ => u (t • (e : Space3))) (Ioi α) := by
    simpa only [max_eq_left hle] using hEq
  rcases hle.eq_or_lt with he | hlt
  · obtain ⟨β, v, hβ, hv, hRep⟩ := hExt he
    subst h
    exact not_derivative_divergence_of_right_representative hβ
      (fun _ ht => (hOn ht.1).trans (hRep ht)) hv hSingular
  · have hSmooth := hu.equation.contDiffAt_interior hk isClosed_closure.isOpen_compl
      (hAxis α hlt)
    have hRay : ContDiffAt ℝ ∞ (fun t : ℝ => u (t • (e : Space3))) α := by
      apply hSmooth.comp α
      fun_prop
    exact not_derivative_divergence_of_right_representative (lt_add_one α)
      (fun x hx => hOn hx.1) (hRay.of_le (by simp)) hSingular

/-- A regular shell normal match with a divergent axial derivative puts the
inner axial tip strictly above the fold and in the reference zero set.
The glued inner field is analytic on the open ray by its Helmholtz equation.
One-sided trace regularity is only needed at equality. -/
theorem polarAxis_tip_mem_zeroSet_of_shellNormalMatch_of_derivative_divergence
    {k R : ℝ} {d : UnitSphere3} {inner outer : Set Space3}
    [DecidablePred (· ∈ outer)] {w v sv g : Space3 → ℂ}
    {ν : Space3 → Space3} {a : UnitSphere3 → ℂ}
    (hk : 0 < k) (hR : 0 ≤ R) (hInner : IsOpen inner) (hOuter : IsOpen outer)
    (hNested : closure inner ⊆ outer)
    (hTail : {x : Space3 | R < ‖x‖} ⊆ (closure outer)ᶜ)
    (hAccessInner : frontier inner ⊆ closure (closure inner)ᶜ)
    (hWall : HasWallTangents (frontier outer) ν)
    (hOutside : ∀ x ∈ frontier outer, IsExteriorNormalRay (closure outer)ᶜ x (ν x))
    (hTrace : ∀ x ∈ frontier outer, HasOuterNormalTrace v x (ν x) (g x))
    (hReg : ∀ x ∈ frontier outer, ContDiffAt ℝ 2 w x ∧ ContDiffAt ℝ 2 v x)
    (hv : SoundSoftPlaneWaveField k d outer v sv a)
    (hMatch : ShellNormalMatch k (obstacleShell inner outer) (frontier outer) ν g w)
    {e : UnitSphere3} {α h B : ℝ} {m : ℕ} (hB : α ≤ B)
    (hTip : h • (e : Space3) ∈ frontier inner)
    (hAxis : ∀ t > h, t • (e : Space3) ∈ (closure inner)ᶜ)
    {f : ℝ → ℂ} (hf : AnalyticOnNhd ℝ f (Ioi α))
    (hRefAxis : EqOn f (fun t : ℝ => v (t • (e : Space3))) (Ioi B))
    (hExt : h = α → ∃ (β : ℝ) (b : ℝ → ℂ), h < β ∧ ContDiffAt ℝ m b h ∧
      EqOn (fun t : ℝ => outer.piecewise w v (t • (e : Space3))) b (Ioo h β))
    (hSingular : Tendsto (fun t => ‖iteratedDeriv m f t‖) (𝓝[>] α) atTop)
    {Z : Set ℝ} (hZ : ∀ t > α, f t = 0 → t ∈ Z) : α < h ∧ h ∈ Z := by
  have hu := soundSoftPlaneWaveField_piecewise_of_shellNormalMatch hR hInner hOuter hNested
    hTail hAccessInner hWall hOutside hTrace hReg hv hMatch
  have hAnalytic := hu.equation.analyticOnNhd_ray hk isClosed_closure.isOpen_compl e
    (S := Ioi h) hAxis
  have hEq := polarAxis_eqOn_of_piecewise_exterior_tail hR hB hTail hf hRefAxis hAnalytic
  have hh := polarAxis_tip_gt_of_iteratedDeriv_norm_tendsto_atTop hk hu hAxis hEq hExt hSingular
  exact ⟨hh, polarAxis_tip_mem_zeroSet_of_shellNormalMatch hR hInner hOuter hNested
    hTail hAccessInner hWall hOutside hTrace hReg hv hMatch hh hB hTip hAxis hf hRefAxis
    (fun _ => hAnalytic) hZ⟩

end InverseScattering
