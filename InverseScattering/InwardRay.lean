module

public import InverseScattering.EscapeRay
public import InverseScattering.PlaneWaveEquation
public import InverseScattering.PuncturedExterior
import InverseScattering.HelmholtzSymmetry


/-! # An inward-ray obstruction for a continued reference-ball field -/

public section

open Set Filter Topology
open scoped InnerProductSpace

set_option autoImplicit false

namespace InverseScattering

/-- Equal far fields identify the continued reference total field with the
candidate total field on its exterior, away from the continuation pole. -/
theorem eqOn_continued_total_punctured_exterior
    {k R : ℝ} {c : Space3} {D : Set Space3} {d : UnitSphere3}
    {b u s : Space3 → ℂ} {amplitude : UnitSphere3 → ℂ}
    (hk : 0 < k) (hR : ‖c‖ ≤ R)
    (hConn : IsPreconnected (closure D)ᶜ)
    (hTail : {x : Space3 | R < ‖x‖} ⊆ (closure D)ᶜ)
    (hb : SolvesHelmholtzOn k b {c}ᶜ) (hFar : HasPhysicalFarField k b amplitude)
    (hu : SoundSoftPlaneWaveField k d D u s amplitude) :
    EqOn (planeWave k d + b) u ((closure D)ᶜ \ {c}) := by
  have hs : SolvesHelmholtzOn k s (closure D)ᶜ := by
    apply (hu.equation.sub (solvesHelmholtzOn_planeWave k d _)).congr_of_eqOn
      isClosed_closure.isOpen_compl
    intro x hx
    simp only [Pi.sub_apply, hu.decomposition hx, Pi.add_apply, add_sub_cancel_left]
  have he := eqOn_punctured_exterior_of_same_farField hk hR
    isClosed_closure.isOpen_compl hConn hTail hb hs hFar hu.farField
  intro x hx
  rw [hu.decomposition hx.1]
  exact congrArg (fun z => planeWave k d x + z) (he hx)

/-- The continued reference total field takes the sound-soft boundary value
at each accessible candidate point distinct from the pole. -/
theorem continued_total_zero_on_candidate_wall
    {k R : ℝ} {c : Space3} {D : Set Space3} {d : UnitSphere3}
    {b u s : Space3 → ℂ} {amplitude : UnitSphere3 → ℂ}
    (hk : 0 < k) (hR : ‖c‖ ≤ R) (hD : IsOpen D)
    (hConn : IsPreconnected (closure D)ᶜ)
    (hTail : {x : Space3 | R < ‖x‖} ⊆ (closure D)ᶜ)
    (hAccessible : frontier D ⊆ closure (closure D)ᶜ)
    (hb : SolvesHelmholtzOn k b {c}ᶜ) (hFar : HasPhysicalFarField k b amplitude)
    (hu : SoundSoftPlaneWaveField k d D u s amplitude) :
    EqOn (planeWave k d + b) 0 (frontier D \ {c}) := by
  let U := (closure D)ᶜ \ ({c} : Set Space3)
  have he := eqOn_continued_total_punctured_exterior hk hR hConn hTail hb hFar hu
  have hTotal := (solvesHelmholtzOn_planeWave k d ({c} : Set Space3)ᶜ).add hb
  intro x hx
  have hxD : x ∈ Dᶜ := (hD.frontier_eq ▸ hx.1).2
  have hxCl : x ∈ closure U :=
    isClosed_singleton.isOpen_compl.closure_inter ⟨hAccessible hx.1, hx.2⟩
  have hUmem : U ⊆ Dᶜ :=
    fun _ hy hDmem => hy.1 (subset_closure hDmem)
  have hfLim := (hTotal x hx.2).1.continuousAt.continuousWithinAt (s := U)
  have huLim := (hu.continuousUpTo x hxD).mono hUmem
  have := mem_closure_iff_nhdsWithin_neBot.mp hxCl
  exact (tendsto_nhds_unique_of_eventuallyEq hfLim huLim
     (he.eventuallyEq_of_mem self_mem_nhdsWithin)).trans (hu.zeroBoundary hx.1)

/-- A zero-free inward ray segment cannot run from the pole inside the
candidate to a point outside its closure if the continued field vanishes
on the candidate wall away from the pole. -/
theorem false_of_zeroFree_inward_ray
    {D : Set Space3} {c : Space3} {a : ℝ} {u : Space3 → ℂ}
    (hD : IsOpen D) (ha : 0 < a) (hc : c ∈ D) (e : UnitSphere3)
    (hEnd : normalRay c e a ∉ closure D)
    (hWall : EqOn u 0 (frontier D \ {c}))
    (hNonzero : ∀ t ∈ Ioo 0 a, u (normalRay c e t) ≠ 0) : False := by
  have hCont : Continuous (normalRay c (e : Space3)) :=
    continuous_const.add (continuous_id.smul continuous_const)
  obtain ⟨t, ht, hHit⟩ := exists_frontier_on_path hD hCont ha
    (by simpa only [normalRay_zero] using hc) hEnd
  have hDist : ‖normalRay c e t - c‖ = t := by
    rw [normalRay, add_sub_cancel_left, norm_radialPoint t ht.1.le e]
  have hne : normalRay c e t ∉ ({c} : Set Space3) := by
    intro he
    rw [mem_singleton_iff.mp he, sub_self, norm_zero] at hDist
    exact ht.1.ne' hDist.symm
  exact hNonzero t ht (hWall ⟨hHit, hne⟩)

/-- On an equatorial ray, the fixed incident wave has its value at the
center, with no choice of global complex phase needed. -/
theorem planeWave_eq_center_on_equatorial_ray
    (k : ℝ) (d e : UnitSphere3) (c : Space3) (t : ℝ)
    (hEquator : ⟪(d : Space3), (e : Space3)⟫_ℝ = 0) :
    planeWave k d (normalRay c e t) = planeWave k d c := by
  simp only [planeWave, normalRay, inner_add_right, real_inner_smul_right,
    hEquator, mul_zero, add_zero]

/-- For a candidate strictly inside a ball and containing its center, a
zero-free equatorial profile of the continued reference total field
excludes equality of the measured far fields. The continuation of the
scattered field is identified with the ball field on the ball exterior.
The analytically supplied profile concerns only positive interior radii. -/
theorem false_of_strict_inner_ball_match_of_equatorial_profile
    {k a : ℝ} {c : Space3} {D : Set Space3} {d : UnitSphere3}
    {uB sB u s b : Space3 → ℂ} {amplitude : UnitSphere3 → ℂ}
    (hk : 0 < k) (ha : 0 < a) (hD : IsOpen D)
    (hStrict : closure D ⊆ Metric.ball c a) (hc : c ∈ D)
    (hConn : IsPreconnected (closure D)ᶜ)
    (hAccessible : frontier D ⊆ closure (closure D)ᶜ)
    (hBall : SoundSoftPlaneWaveField k d (Metric.ball c a) uB sB amplitude)
    (hu : SoundSoftPlaneWaveField k d D u s amplitude)
    (hb : SolvesHelmholtzOn k b {c}ᶜ)
    (hExtension : EqOn b sB (closure (Metric.ball c a))ᶜ)
    (e : UnitSphere3) (hEquator : ⟪(d : Space3), (e : Space3)⟫_ℝ = 0)
    {profile : ℝ → ℂ}
    (hProfile : ∀ t ∈ Ioo 0 a, profile t = planeWave k d c + b (normalRay c e t))
    (hNonzero : ∀ t ∈ Ioo 0 a, profile t ≠ 0) : False := by
  let R := ‖c‖ + a
  have hR : ‖c‖ ≤ R := le_add_of_nonneg_right ha.le
  have hTailBall : {x : Space3 | R < ‖x‖} ⊆ (closure (Metric.ball c a))ᶜ := by
    intro x hx hy
    have hDist : ‖x - c‖ ≤ a := by
      simpa only [Metric.mem_closedBall, dist_eq_norm] using Metric.closure_ball_subset_closedBall hy
    have hNorm : ‖x‖ ≤ ‖x - c‖ + ‖c‖ := by
      simpa only [sub_add_cancel] using norm_add_le (x - c) c
    exact (not_lt_of_ge (hNorm.trans (by simpa only [R, add_comm] using add_le_add_right hDist ‖c‖))) hx
  have hTail : {x : Space3 | R < ‖x‖} ⊆ (closure D)ᶜ :=
    hTailBall.trans (compl_subset_compl.mpr (hStrict.trans subset_closure))
  have hFar : HasPhysicalFarField k b amplitude := by
    apply (show HasFarField _ _ _ _ _ from hBall.farField).congr_field
    have hr : ∀ᶠ p : ℝ × UnitSphere3 in atTop ×ˢ (⊤ : Filter UnitSphere3), R < p.1 :=
      tendsto_fst.eventually (eventually_gt_atTop R)
    filter_upwards [hr] with p hp
    have hx : p.1 • (p.2 : Space3) ∈ (closure (Metric.ball c a))ᶜ := hTailBall (by
      simpa only [mem_ofPred_eq, norm_radialPoint p.1 ((norm_nonneg _).trans (hR.trans hp.le)) p.2]
        using hp)
    exact (hExtension hx).symm
  have hWall := continued_total_zero_on_candidate_wall hk hR hD hConn hTail hAccessible hb hFar hu
  have hEnd : normalRay c e a ∉ closure D := by
    intro h
    have hBallMem := hStrict h
    rw [Metric.mem_ball, dist_eq_norm, normalRay, add_sub_cancel_left, norm_radialPoint a ha.le e] at hBallMem
    exact lt_irrefl a hBallMem
  apply false_of_zeroFree_inward_ray hD ha hc e hEnd hWall
  intro t ht
  rw [Pi.add_apply, planeWave_eq_center_on_equatorial_ray k d e c t hEquator, ← hProfile t ht]
  exact hNonzero t ht

end InverseScattering
