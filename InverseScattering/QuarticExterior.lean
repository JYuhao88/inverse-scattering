module

public import InverseScattering.QuarticFarField
import Mathlib.Analysis.Normed.Module.Connected
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity

/-! # The connected exterior of the quartic reference obstacle -/

public noncomputable section

open MeasureTheory Set Topology

set_option autoImplicit false

namespace InverseScattering

theorem closure_quarticReferenceObstacle_eq :
    closure quarticReferenceObstacle = {p | quarticReferenceLevel p ≤ 1} := by
  rw [closure_eq_self_union_frontier, quarticReference_frontier_eq]
  ext p
  change (quarticReferenceLevel p < 1 ∨ quarticReferenceLevel p = 1) ↔
    quarticReferenceLevel p ≤ 1
  exact le_iff_lt_or_eq.symm

theorem mem_quarticReferenceExterior_iff {p : Space3} :
    p ∈ (closure quarticReferenceObstacle)ᶜ ↔ 1 < quarticReferenceLevel p := by
  rw [closure_quarticReferenceObstacle_eq]
  change ¬quarticReferenceLevel p ≤ 1 ↔ 1 < quarticReferenceLevel p
  exact not_le

private theorem quarticReferenceLevel_le_smul {s : ℝ} (hs : 1 ≤ s) (p : Space3) :
    quarticReferenceLevel p ≤ quarticReferenceLevel (s • p) := by
  have hs₀ : 0 ≤ s := zero_le_one.trans hs
  unfold quarticReferenceLevel
  simp only [norm_smul, Real.norm_eq_abs, abs_of_nonneg hs₀, PiLp.smul_apply, smul_eq_mul,
    mul_pow]
  exact add_le_add (le_mul_of_one_le_left (sq_nonneg ‖p‖) (one_le_pow₀ hs))
    (le_mul_of_one_le_left (by positivity) (one_le_pow₀ hs))

private theorem quarticReference_joinedIn_smul {p : Space3}
    (hp : p ∈ (closure quarticReferenceObstacle)ᶜ) {s : ℝ} (hs : 1 ≤ s) :
    JoinedIn (closure quarticReferenceObstacle)ᶜ p (s • p) := by
  refine JoinedIn.ofLine (f := fun t : ℝ => (1 + t * (s - 1)) • p)
    (Continuous.continuousOn (by fun_prop)) (by simp) ?_ ?_
  · simp only [one_mul]
    rw [show 1 + (s - 1) = s by linarith]
  · rintro _ ⟨t, ht, rfl⟩
    apply mem_quarticReferenceExterior_iff.mpr
    exact (mem_quarticReferenceExterior_iff.mp hp).trans_le
      (quarticReferenceLevel_le_smul (by nlinarith only [mul_nonneg ht.1 (sub_nonneg.mpr hs)]) _)

private theorem quarticReference_joinedIn_sphere {p : Space3}
    (hp : p ∈ (closure quarticReferenceObstacle)ᶜ) {R : ℝ} (hR : ‖p‖ ≤ R) :
    ∃ q ∈ Metric.sphere (0 : Space3) R, JoinedIn (closure quarticReferenceObstacle)ᶜ p q := by
  have hp₀ : p ≠ 0 := by
    intro he
    have h := mem_quarticReferenceExterior_iff.mp hp
    norm_num [he, quarticReferenceLevel] at h
  have hn := norm_pos_iff.mpr hp₀
  have hs : 1 ≤ R / ‖p‖ :=
    (le_div_iff₀ hn).mpr (by simpa only [one_mul] using hR)
  refine ⟨(R / ‖p‖) • p, ?_, quarticReference_joinedIn_smul hp hs⟩
  rw [Metric.mem_sphere, dist_zero_right, norm_smul,
    Real.norm_of_nonneg (zero_le_one.trans hs), div_mul_cancel₀ R hn.ne']

/-- Any two exterior points can be joined by radial segments and an arc on
a sufficiently large sphere. -/
theorem isPathConnected_quarticReferenceExterior :
    IsPathConnected (closure quarticReferenceObstacle)ᶜ := by
  have hdim : 1 < Module.rank ℝ Space3 := by
    rw [← Module.finrank_eq_rank, finrank_euclideanSpace_fin]
    norm_num
  have sphere_subset (R : ℝ) (hR : 1 < R) :
      Metric.sphere (0 : Space3) R ⊆ (closure quarticReferenceObstacle)ᶜ := by
    intro p hp
    apply quarticReference_tail
    rw [Metric.mem_sphere, dist_zero_right] at hp
    change 1 < ‖p‖
    rwa [hp]
  apply isPathConnected_iff.mpr
  refine ⟨(isPathConnected_sphere hdim (0 : Space3) (by norm_num : 0 ≤ (2 : ℝ))).nonempty.mono
    (sphere_subset 2 (by norm_num)), ?_⟩
  intro p hp q hq
  let R := 2 + ‖p‖ + ‖q‖
  have hR : 1 < R := by dsimp [R]; linarith only [norm_nonneg p, norm_nonneg q]
  obtain ⟨p', hp', hpp'⟩ := quarticReference_joinedIn_sphere hp
    (R := R) (by dsimp [R]; linarith only [norm_nonneg q])
  obtain ⟨q', hq', hqq'⟩ := quarticReference_joinedIn_sphere hq
    (R := R) (by dsimp [R]; linarith only [norm_nonneg p])
  have hp'q' := (isPathConnected_sphere hdim (0 : Space3) (zero_le_one.trans hR.le)).joinedIn
    p' hp' q' hq'
  exact hpp'.trans ((hp'q'.mono (sphere_subset R hR)).trans hqq'.symm)

theorem isPreconnected_quarticReferenceExterior :
    IsPreconnected (closure quarticReferenceObstacle)ᶜ :=
  isPathConnected_quarticReferenceExterior.isConnected.isPreconnected

/-- Equal physical far fields force a point on the inner wall to meet the
three support tests, when the scattered field has its real Green representation. -/
theorem exists_quartic_boundary_source_of_same_physical_farField
    {k : ℝ} {Di : Set Space3} {u v si so : Space3 → ℂ} {a : UnitSphere3 → ℂ}
    (hk : 0 < k) (hNest : closure Di ⊆ quarticReferenceObstacle)
    (hu : SoundSoftPlaneWaveField k quarticAxialDirection Di u si a)
    (hv : SoundSoftPlaneWaveField k quarticAxialDirection quarticReferenceObstacle v so a)
    (μ : Measure (frontier Di)) [IsFiniteMeasure μ] {g : frontier Di → ℂ} (hg : Continuous g)
    (hRep : ∀ x ∈ (closure Di)ᶜ,
      si x = -(∫ b : frontier Di, acousticGreen k x (b : Space3) * g b ∂μ)) :
    ∃ b ∈ frontier Di, 3 / 5 < b 0 ∧ 0 < b 2 ∧ 1 < b 0 + 2 * b 2 := by
  have hCompact : IsCompact (frontier Di) := by
    apply (isCompact_closedBall (0 : Space3) (1 : ℝ)).of_isClosed_subset isClosed_frontier
    intro p hp
    have h := hNest (frontier_subset_closure hp)
    change ‖p‖ ^ 2 + (p 2) ^ 4 < 1 at h
    rw [Metric.mem_closedBall, dist_zero_right]
    apply (sq_le_sq₀ (norm_nonneg _) zero_le_one).mp
    nlinarith only [h, show 0 ≤ (p 2) ^ 4 by positivity]
  let : CompactSpace (frontier Di) := isCompact_iff_compactSpace.mp hCompact
  obtain ⟨b, hb⟩ := exists_quartic_source_of_same_physical_farField μ hk hNest
    isPreconnected_quarticReferenceExterior hu hv continuous_subtype_val
    (fun b : frontier Di => frontier_subset_closure b.property) hg hRep
  exact ⟨b, b.property, hb⟩

end InverseScattering
