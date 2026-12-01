module

public import InverseScattering.ShellMatching
import Mathlib.Analysis.Normed.Module.Connected
import Mathlib.Tactic.NormNum

/-! Confinement by a zero-free physical far zone. -/

public section

open Filter Metric Set Topology NormedSpace

namespace InverseScattering

private theorem isPreconnected_farNorm {R : ℝ} (hR : 0 ≤ R) :
    IsPreconnected {x : Space3 | R < ‖x‖} := by
  have hdim : 1 < Module.rank ℝ Space3 := by
    rw [← Module.finrank_eq_rank, finrank_euclideanSpace_fin]
    norm_num
  let polar : ℝ × Space3 → Space3 := fun p => p.1 • p.2
  have hc : Continuous polar := continuous_fst.smul continuous_snd
  have hdom : IsPreconnected (Ioi R ×ˢ sphere (0 : Space3) 1) :=
    isPreconnected_Ioi.prod (isPreconnected_sphere hdim (0 : Space3) 1)
  have hpc := hdom.image polar hc.continuousOn
  have heq : polar '' (Ioi R ×ˢ sphere (0 : Space3) 1) = {x | R < ‖x‖} := by
    ext x
    constructor
    · rintro ⟨p, hp, rfl⟩
      have hp₂ : ‖p.2‖ = 1 := by simpa only [mem_sphere, dist_zero_right] using hp.2
      have hp₁ : R < p.1 := hp.1
      simpa only [mem_ofPred_eq, polar, norm_smul, Real.norm_of_nonneg (hR.trans hp₁.le),
        hp₂, mul_one] using hp₁
    · intro hx
      have hx0 := hR.trans_lt hx
      have hn : ‖x‖ ≠ 0 := hx0.ne'
      refine ⟨(‖x‖, ‖x‖⁻¹ • x), ⟨hx, ?_⟩, ?_⟩
      · rw [mem_sphere, dist_zero_right, norm_smul,
          Real.norm_of_nonneg (inv_nonneg.mpr hx0.le), inv_mul_cancel₀ hn]
      · simp only [polar, smul_smul, mul_inv_cancel₀ hn, one_smul]
  rwa [heq] at hpc

/-- When the reference closure lies inside the prescribed ball and its physical total
field is zero-free on and beyond that sphere, any open compact-closure comparison with
the same one-wave far field has its closure inside the same ball. -/
theorem closure_subset_ball_of_same_farField_nonzero_tail
    {k b : ℝ} {d : UnitSphere3} {D O : Set Space3} {u v su sv : Space3 → ℂ}
    {a : UnitSphere3 → ℂ} (hk : 0 < k) (hb : 0 < b)
    (hD : closure D ⊆ Metric.ball (0 : Space3) b) (hO : IsOpen O)
    (hCompact : IsCompact (closure O))
    (hNonzero : ∀ x : Space3, b ≤ ‖x‖ → u x ≠ 0)
    (hu : SoundSoftPlaneWaveField k d D u su a) (hv : SoundSoftPlaneWaveField k d O v sv a) :
    closure O ⊆ Metric.ball (0 : Space3) b := by
  intro x hx
  by_contra hx'
  have hxb : b ≤ ‖x‖ := not_lt.mp (fun h => hx' (by
    simpa only [Metric.mem_ball, dist_zero_right] using h))
  obtain ⟨p, hp, hmax⟩ :=
    hCompact.exists_isMaxOn ⟨x, hx⟩ ((continuous_norm : Continuous (norm : Space3 → ℝ)).continuousOn)
  let R := ‖p‖
  have hbR : b ≤ R := hxb.trans (hmax hx)
  let T : Set Space3 := {y | R < ‖y‖}
  have hTO : T ⊆ (closure O)ᶜ := fun _ hy hcl => (not_lt_of_ge (hmax hcl)) hy
  have hTD : T ⊆ (closure D)ᶜ := by
    intro y hy hcl
    have hyb : ‖y‖ < b := by
      simpa only [Metric.mem_ball, dist_zero_right] using hD hcl
    exact hyb.not_ge (hbR.trans hy.le)
  have hpD : p ∈ (closure D)ᶜ := by
    intro hp'
    have hpb : ‖p‖ < b := by
      simpa only [Metric.mem_ball, dist_zero_right] using hD hp'
    exact hpb.not_ge hbR
  have hpT : p ∈ closure T := by
    have hTeq : T = (closedBall (0 : Space3) R)ᶜ := by
      ext y
      simp [T, Metric.mem_closedBall, dist_zero_right]
    rw [hTeq, closure_compl, interior_closedBall _ (hb.trans_le hbR).ne']
    simp [Metric.mem_ball, dist_zero_right, R]
  have hpO : p ∈ Oᶜ := by
    have hsub : T ⊆ Oᶜ := hTO.trans (compl_subset_compl.mpr subset_closure)
    have hcl : closure T ⊆ Oᶜ := (closure_minimal hsub hO.isClosed_compl)
    exact hcl hpT
  have hpFr : p ∈ frontier O := hO.frontier_eq.symm ▸ ⟨hp, hpO⟩
  have he : EqOn u v T := eqOn_total_of_same_scattered_farField hk (hb.le.trans hbR)
    (isOpen_lt continuous_const continuous_norm) (isPreconnected_farNorm (hb.le.trans hbR))
    (fun _ h => h) (hu.equation.mono hTD) (hv.equation.mono hTO)
    (hu.decomposition.mono hTD) (hv.decomposition.mono hTO) hu.farField hv.farField
  have hU := (hu.equation p hpD).1.continuousAt.continuousWithinAt (s := T)
  have hV := (hv.continuousUpTo p hpO).mono
    (hTO.trans (compl_subset_compl.mpr subset_closure))
  have := mem_closure_iff_nhdsWithin_neBot.mp hpT
  have hpZ : u p = 0 :=
    (tendsto_nhds_unique_of_eventuallyEq hU hV
      (he.eventuallyEq_of_mem self_mem_nhdsWithin)).trans (hv.zeroBoundary hpFr)
  exact hNonzero p hbR hpZ


/-- If only open confinement of the reference and a zero-free strict exterior
tail are known, the same argument gives closed-ball confinement of the comparison. -/
theorem closure_subset_closedBall_of_same_farField_nonzero_tail
    {k b : ℝ} {d : UnitSphere3} {D O : Set Space3} {u v su sv : Space3 → ℂ}
    {a : UnitSphere3 → ℂ} (hk : 0 < k) (hb : 0 ≤ b)
    (hD : D ⊆ Metric.ball (0 : Space3) b) (hO : IsOpen O)
    (hCompact : IsCompact (closure O))
    (hNonzero : ∀ x : Space3, x ∉ closure D → b < ‖x‖ → u x ≠ 0)
    (hu : SoundSoftPlaneWaveField k d D u su a) (hv : SoundSoftPlaneWaveField k d O v sv a) :
    closure O ⊆ Metric.closedBall (0 : Space3) b := by
  have hDc : closure D ⊆ Metric.closedBall (0 : Space3) b :=
    closure_minimal (hD.trans ball_subset_closedBall) isClosed_closedBall
  intro x hx
  rw [Metric.mem_closedBall, dist_zero_right]
  by_contra! hn
  have hD' : closure D ⊆ Metric.ball (0 : Space3) ‖x‖ := by
    intro y hy
    rw [Metric.mem_ball, dist_zero_right]
    exact (by simpa only [Metric.mem_closedBall, dist_zero_right] using hDc hy : ‖y‖ ≤ b).trans_lt hn
  have hN (y : Space3) (hy : ‖x‖ ≤ ‖y‖) : u y ≠ 0 := by
    have hyb := hn.trans_le hy
    apply hNonzero y (fun hm => hyb.not_ge ?_) hyb
    simpa only [Metric.mem_closedBall, dist_zero_right] using hDc hm
  have h := closure_subset_ball_of_same_farField_nonzero_tail hk (hb.trans_lt hn)
    hD' hO hCompact hN hu hv hx
  simp only [Metric.mem_ball, dist_zero_right, lt_self_iff_false] at h

end InverseScattering
