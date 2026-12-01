module

public import InverseScattering.ShellGluing
public import InverseScattering.PhysicalAxisGreen
public import Mathlib.Analysis.Analytic.Uniqueness
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic.Linarith

/-! # Axial endpoint tests for an actual shell normal match -/

public section

open Filter MeasureTheory Set Topology

set_option autoImplicit false

namespace InverseScattering

/-- The continuation of the reference's physical axis and the glued inner
axis agree on their entire common upper interval, by their far exterior germ. -/
theorem polarAxis_eqOn_of_piecewise_exterior_tail
    {outer : Set Space3} [DecidablePred (· ∈ outer)] {w v : Space3 → ℂ}
    {e : UnitSphere3} {α h R B : ℝ} (hR : 0 ≤ R) (hB : α ≤ B)
    (hTail : {x : Space3 | R < ‖x‖} ⊆ (closure outer)ᶜ)
    {f : ℝ → ℂ} (hf : AnalyticOnNhd ℝ f (Ioi α))
    (hvTail : EqOn f (fun t : ℝ => v (t • (e : Space3))) (Ioi B))
    (hu : AnalyticOnNhd ℝ (fun t : ℝ => outer.piecewise w v (t • (e : Space3))) (Ioi h)) :
    EqOn f (fun t : ℝ => outer.piecewise w v (t • (e : Space3))) (Ioi (max α h)) := by
  let T := max (max B R) h + 1
  have hT : max (max B R) h < T := lt_add_of_pos_right _ zero_lt_one
  have hTB : B < T := ((le_max_left B R).trans (le_max_left _ h)).trans_lt hT
  have hTh : h < T := (le_max_right _ h).trans_lt hT
  have hSeed : f =ᶠ[𝓝 T] (fun t : ℝ => outer.piecewise w v (t • (e : Space3))) := by
    filter_upwards [Ioi_mem_nhds hT] with t ht
    have hzR : R < t :=
      ((le_max_right B R).trans (le_max_left _ h)).trans_lt ht
    have hzB : B < t :=
      ((le_max_left B R).trans (le_max_left _ h)).trans_lt ht
    have hx : t • (e : Space3) ∈ (closure outer)ᶜ :=
      hTail (by simpa only [mem_ofPred_eq, norm_radialPoint t (hR.trans hzR.le) e] using hzR)
    exact (hvTail hzB).trans (piecewise_eq_of_notMem _ _ _
      (fun hh => hx (subset_closure hh))).symm
  exact (hf.mono fun _ hx => (le_max_left α h).trans_lt hx).eqOn_of_preconnected_of_eventuallyEq
    (hu.mono fun _ hx => (le_max_right α h).trans_lt hx) (isPreconnected_Ioi : IsPreconnected _)
    (max_lt (hB.trans_lt hTB) hTh) hSeed

private theorem tendsto_polarAxis_of_continuousUpTo
    {inner : Set Space3} {u : Space3 → ℂ} {e : UnitSphere3} {α h x : ℝ}
    (hu : ContinuousOn u innerᶜ) (hxInner : x • (e : Space3) ∈ innerᶜ)
    (hAxis : ∀ t > h, t • (e : Space3) ∈ (closure inner)ᶜ)
    (hxα : α ≤ x) (hxh : h ≤ x) {f : ℝ → ℂ}
    (hEq : EqOn f (fun t : ℝ => u (t • (e : Space3))) (Ioi (max α h))) :
    Tendsto f (𝓝[>] x) (𝓝 (u (x • (e : Space3)))) := by
  have hAxisLimit : Tendsto (fun t : ℝ => t • (e : Space3)) (𝓝[>] x)
      (𝓝[innerᶜ] (x • (e : Space3))) := by
    apply tendsto_nhdsWithin_iff.mpr
    refine ⟨(continuous_id.smul continuous_const).continuousAt.continuousWithinAt, ?_⟩
    filter_upwards [self_mem_nhdsWithin] with t ht
    exact fun hh => hAxis t (hxh.trans_lt ht) (subset_closure hh)
  refine ((hu _ hxInner).tendsto.comp hAxisLimit).congr' ?_
  filter_upwards [self_mem_nhdsWithin] with t ht
  exact (hEq ((max_le hxα hxh).trans_lt ht)).symm

/-- A regular shell normal match forces every upper axial last contact
above the fold to belong to the reference's continued zero set. The exterior
analyticity of a classical Helmholtz solution along the inner axis is an
explicit input. The common far germ comes from the physical gluing. -/
theorem polarAxis_tip_mem_zeroSet_of_shellNormalMatch
    {k R : ℝ} {d : UnitSphere3} {inner outer : Set Space3}
    [DecidablePred (· ∈ outer)] {w v sv g : Space3 → ℂ}
    {ν : Space3 → Space3} {a : UnitSphere3 → ℂ}
    (hR : 0 ≤ R) (hInner : IsOpen inner) (hOuter : IsOpen outer)
    (hNested : closure inner ⊆ outer)
    (hTail : {x : Space3 | R < ‖x‖} ⊆ (closure outer)ᶜ)
    (hAccessInner : frontier inner ⊆ closure (closure inner)ᶜ)
    (hWall : HasWallTangents (frontier outer) ν)
    (hOutside : ∀ x ∈ frontier outer, IsExteriorNormalRay (closure outer)ᶜ x (ν x))
    (hTrace : ∀ x ∈ frontier outer, HasOuterNormalTrace v x (ν x) (g x))
    (hReg : ∀ x ∈ frontier outer, ContDiffAt ℝ 2 w x ∧ ContDiffAt ℝ 2 v x)
    (hv : SoundSoftPlaneWaveField k d outer v sv a)
    (hMatch : ShellNormalMatch k (obstacleShell inner outer) (frontier outer) ν g w)
    {e : UnitSphere3} {α h B : ℝ} (hh : α < h) (hB : α ≤ B)
    (hTip : h • (e : Space3) ∈ frontier inner)
    (hAxis : ∀ t > h, t • (e : Space3) ∈ (closure inner)ᶜ)
    {f : ℝ → ℂ} (hf : AnalyticOnNhd ℝ f (Ioi α))
    (hRefAxis : EqOn f (fun t : ℝ => v (t • (e : Space3))) (Ioi B))
    (hInnerAnalytic : SolvesHelmholtzOn k (outer.piecewise w v) (closure inner)ᶜ →
      AnalyticOnNhd ℝ (fun t : ℝ => outer.piecewise w v (t • (e : Space3))) (Ioi h))
    {Z : Set ℝ} (hZ : ∀ t > α, f t = 0 → t ∈ Z) : h ∈ Z := by
  have hu := soundSoftPlaneWaveField_piecewise_of_shellNormalMatch hR hInner hOuter hNested
    hTail hAccessInner hWall hOutside hTrace hReg hv hMatch
  have hEq := polarAxis_eqOn_of_piecewise_exterior_tail hR hB hTail hf hRefAxis
    (hInnerAnalytic hu.equation)
  have huTip := tendsto_polarAxis_of_continuousUpTo hu.continuousUpTo
    ((hInner.frontier_eq ▸ hTip).2) hAxis hh.le le_rfl hEq
  have hfTip : Tendsto f (𝓝[>] h) (𝓝 (f h)) := (hf h hh).continuousAt.continuousWithinAt
  exact hZ h hh ((tendsto_nhds_unique hfTip huTip).trans (hu.zeroBoundary hTip))

/-- A nonremovable singularity certified by divergence in norm excludes an
inner upper-axis endpoint at or below its height when the actual inner
physical field would be continuous there. This includes a nonzero leading
logarithmic term with uniformly bounded remainder. -/
theorem polarAxis_tip_gt_of_norm_tendsto_atTop
    {k : ℝ} {d e : UnitSphere3} {inner : Set Space3} {u su : Space3 → ℂ}
    {a : UnitSphere3 → ℂ} (hInner : IsOpen inner)
    (hu : SoundSoftPlaneWaveField k d inner u su a)
    {α h : ℝ} (hTip : h • (e : Space3) ∈ frontier inner)
    (hAxis : ∀ t > h, t • (e : Space3) ∈ (closure inner)ᶜ)
    {f : ℝ → ℂ} (hEq : EqOn f (fun t : ℝ => u (t • (e : Space3))) (Ioi (max α h)))
    (hSingular : Tendsto (fun t => ‖f t‖) (𝓝[>] α) atTop) : α < h := by
  by_contra! hle
  have hαInner : α • (e : Space3) ∈ innerᶜ := by
    rcases hle.eq_or_lt with he | ht
    · subst α
      exact (hInner.frontier_eq ▸ hTip).2
    · exact fun h => hAxis α ht (subset_closure h)
  have hFinite := (tendsto_polarAxis_of_continuousUpTo hu.continuousUpTo
    hαInner hAxis le_rfl hle hEq).norm
  exact not_tendsto_nhds_of_tendsto_atTop hSingular _ hFinite

/-- The axial zero-set test with analyticity supplied by a physical acoustic
Green representation. With a divergent fold value, the same representation
also rules out endpoints at or below the fold. -/
theorem polarAxis_tip_mem_zeroSet_of_shellNormalMatch_of_physical_layer
    {A : Type*} [TopologicalSpace A] [CompactSpace A] [MeasurableSpace A]
    [OpensMeasurableSpace A] (μ : Measure A) [IsFiniteMeasure μ]
    {k R : ℝ} {d : UnitSphere3} {inner outer : Set Space3}
    [DecidablePred (· ∈ outer)] {w v sv g : Space3 → ℂ}
    {ν : Space3 → Space3} {a : UnitSphere3 → ℂ}
    (hR : 0 ≤ R) (hInner : IsOpen inner) (hOuter : IsOpen outer)
    (hNested : closure inner ⊆ outer)
    (hTail : {x : Space3 | R < ‖x‖} ⊆ (closure outer)ᶜ)
    (hAccessInner : frontier inner ⊆ closure (closure inner)ᶜ)
    (hWall : HasWallTangents (frontier outer) ν)
    (hOutside : ∀ x ∈ frontier outer, IsExteriorNormalRay (closure outer)ᶜ x (ν x))
    (hTrace : ∀ x ∈ frontier outer, HasOuterNormalTrace v x (ν x) (g x))
    (hReg : ∀ x ∈ frontier outer, ContDiffAt ℝ 2 w x ∧ ContDiffAt ℝ 2 v x)
    (hv : SoundSoftPlaneWaveField k d outer v sv a)
    (hMatch : ShellNormalMatch k (obstacleShell inner outer) (frontier outer) ν g w)
    {e : UnitSphere3} {α h B : ℝ} (hB : α ≤ B)
    (hTip : h • (e : Space3) ∈ frontier inner)
    (hAxis : ∀ t > h, t • (e : Space3) ∈ (closure inner)ᶜ)
    {f : ℝ → ℂ} (hf : AnalyticOnNhd ℝ f (Ioi α))
    (hRefAxis : EqOn f (fun t : ℝ => v (t • (e : Space3))) (Ioi B))
    (hAbove : α < h ∨ Tendsto (fun t => ‖f t‖) (𝓝[>] α) atTop)
    {source : A → Space3} (hSource : Continuous source)
    (hSourceIn : ∀ b, source b ∈ closure inner)
    (hGreen : ∀ u su, SoundSoftPlaneWaveField k d inner u su a →
      ∃ density : A → ℂ, Continuous density ∧ ∀ x ∈ (closure inner)ᶜ,
        su x = -(∫ b, acousticGreen k x (source b) * density b ∂μ))
    {Z : Set ℝ} (hZ : ∀ t > α, f t = 0 → t ∈ Z) : α < h ∧ h ∈ Z := by
  have hu := soundSoftPlaneWaveField_piecewise_of_shellNormalMatch hR hInner hOuter hNested
    hTail hAccessInner hWall hOutside hTrace hReg hv hMatch
  obtain ⟨density, hDensity, hRep⟩ := hGreen _ _ hu
  have huAxis : AnalyticOnNhd ℝ
      (fun t : ℝ => outer.piecewise w v (t • (e : Space3))) (Ioi h) := by
    apply analyticOnNhd_physicalTotal_ray_of_layer μ hSource hDensity
    · intro t ht b he
      exact hAxis t ht (he.symm ▸ hSourceIn b)
    · intro t ht
      let x : Space3 := t • (e : Space3)
      have hx : x ∈ (closure inner)ᶜ := hAxis t ht
      simpa only [Pi.add_apply, sub_eq_add_neg] using
        (hu.decomposition hx).trans (congrArg (fun z => planeWave k d x + z) (hRep x hx))
  have hh : α < h := hAbove.elim id fun hs =>
    polarAxis_tip_gt_of_norm_tendsto_atTop hInner hu hTip hAxis
      (polarAxis_eqOn_of_piecewise_exterior_tail hR hB hTail hf hRefAxis huAxis) hs
  exact ⟨hh, polarAxis_tip_mem_zeroSet_of_shellNormalMatch hR hInner hOuter hNested hTail
    hAccessInner hWall hOutside hTrace hReg hv hMatch hh hB hTip hAxis hf hRefAxis
    (fun _ => huAxis) hZ⟩

/-- An actual nonzero logarithmic fold coefficient with bounded error
supplies the norm divergence in the physical endpoint test. -/
theorem polarAxis_norm_tendsto_atTop_of_logarithmic_term
    {α M : ℝ} {c : ℂ} (hc : c ≠ 0) {f : ℝ → ℂ}
    (hError : ∀ᶠ t in 𝓝[>] α, ‖f t - c * (Real.log (t - α) : ℂ)‖ ≤ M) :
    Tendsto (fun t => ‖f t‖) (𝓝[>] α) atTop := by
  have hShift : Tendsto (fun t : ℝ => t - α) (𝓝[>] α) (𝓝[>] (0 : ℝ)) := by
    refine tendsto_nhdsWithin_iff.mpr ⟨?_, ?_⟩
    · have hCont : ContinuousWithinAt (fun t : ℝ => t - α) (Ioi α) α :=
        (continuous_id.sub continuous_const).continuousAt.continuousWithinAt
      change Tendsto (fun t : ℝ => t - α) (𝓝[>] α) (𝓝 (α - α)) at hCont
      simpa only [sub_self] using hCont
    · filter_upwards [self_mem_nhdsWithin] with t ht
      exact sub_pos.mpr ht
  have hLog := Real.tendsto_log_nhdsGT_zero.comp hShift
  have hcPos : 0 < ‖c‖ := norm_pos_iff.mpr hc
  refine tendsto_atTop.mpr fun R => ?_
  filter_upwards [tendsto_atBot.mp hLog (-(R + M) / ‖c‖), hError] with t ht he
  have hprod : R + M ≤ ‖c‖ * -Real.log (t - α) := by
    have h := (le_div_iff₀ hcPos).mp ht
    change Real.log (t - α) * ‖c‖ ≤ -(R + M) at h
    linarith only [h]
  have hnorm : ‖c‖ * -Real.log (t - α) ≤ ‖c * (Real.log (t - α) : ℂ)‖ := by
    rw [norm_mul, Complex.norm_real, Real.norm_eq_abs]
    exact mul_le_mul_of_nonneg_left (neg_le_abs _) hcPos.le
  have he' : ‖c * (Real.log (t - α) : ℂ) - f t‖ ≤ M := by rwa [norm_sub_rev]
  have htri : ‖c * (Real.log (t - α) : ℂ)‖ ≤ M + ‖f t‖ := by
    calc
      _ = ‖(c * (Real.log (t - α) : ℂ) - f t) + f t‖ := by rw [sub_add_cancel]
      _ ≤ _ := (norm_add_le _ _).trans (add_le_add he' le_rfl)
  linarith only [hprod, hnorm, htri]

end InverseScattering
