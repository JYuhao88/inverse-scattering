module

public import InverseScattering.BallDirichletGap
public import InverseScattering.CommonExteriorChamber
public import InverseScattering.FarthestWallConfinement
public import InverseScattering.HarmonicReceiverTail
public import InverseScattering.OneSmallObstacleBound

/-! # Single-wave uniqueness from a physical far-zone bound and the ball gap -/

public section

open Set

set_option autoImplicit false

namespace InverseScattering

/-- Compare unrestricted regular-open obstacles at a common far field.
Only the first obstacle and its physical scattered field have a prescribed
size bound. The other obstacle can cross its wall. -/
theorem eq_of_same_farField_of_one_scattered_tail
    {k b : ℝ} {d : UnitSphere3} {D O : Set Space3}
    {u v su sv : Space3 → ℂ} {a : UnitSphere3 → ℂ}
    (hk : 0 < k) (hb : 0 < b) (hkb : k * b < Real.pi)
    (hD : interior (closure D) = D) (hO : interior (closure O) = O)
    (hConnD : IsPreconnected (closure D)ᶜ) (hConnO : IsPreconnected (closure O)ᶜ)
    (hSmall : closure D ⊆ Metric.ball 0 b) (hCompact : IsCompact (closure O))
    (hScat : ∀ x : Space3, b ≤ ‖x‖ → ‖su x‖ < 1)
    (hu : SoundSoftPlaneWaveField k d D u su a) (hv : SoundSoftPlaneWaveField k d O v sv a) :
    D = O := by
  have hNonzero (x : Space3) (hx : b ≤ ‖x‖) : u x ≠ 0 := by
    have hxD : x ∈ (closure D)ᶜ := fun h =>
      hx.not_gt (by simpa only [Metric.mem_ball, dist_zero_right] using hSmall h)
    intro hz
    have hadd : planeWave k d x + su x = 0 := (hu.decomposition hxD).symm.trans hz
    have hneg : su x = -planeWave k d x := by linear_combination hadd
    have hlt := hScat x hx
    simp only [hneg, norm_neg, norm_planeWave, lt_self_iff_false] at hlt
  have hOther := closure_subset_ball_of_same_farField_nonzero_tail hk hb hSmall
    (hO ▸ isOpen_interior) hCompact hNonzero hu hv
  have hFreq : k < Real.pi / b := (lt_div_iff₀ hb).2 hkb
  have hGap : k ^ 2 < (Real.pi / b) ^ 2 := pow_lt_pow_left₀ hFreq hk.le (by decide)
  exact eq_obstacles_of_same_farField_of_enclosingSet_energy_gap hk hD hO hConnD hConnO
    Metric.isBounded_ball
    (isPreconnected_compl_of_bounded_convex Metric.isBounded_ball (convex_ball _ _))
    hSmall hOther hu hv Metric.isOpen_ball.measurableSet Subset.rfl hGap
    (fun φ hφ _ hSupp => ballDirichletGap_real hb φ hφ hSupp)

/-- At unit length scale, the trace and outward transfer estimates of the
harmonic cutoff proof imply uniqueness through wavenumber one half. -/
theorem oneSmallObstacle_eq_of_receiver_bounds
    {k H : ℝ} {d : UnitSphere3} {D O : Set Space3}
    {u v su sv : Space3 → ℂ} {a : UnitSphere3 → ℂ}
    (hk : 0 < k) (hHalf : k ≤ 1 / 2)
    (hD : interior (closure D) = D) (hO : interior (closure O) = O)
    (hConnD : IsPreconnected (closure D)ᶜ) (hConnO : IsPreconnected (closure O)ᶜ)
    (hSmall : D ⊆ Metric.closedBall 0 1) (hCompact : IsCompact (closure O))
    (hTrace : H ≤ (Real.sqrt (3 + k ^ 2 / 2) + (3 / 4) * k ^ 2) /
      (Real.sqrt (3 / 2) * (1 - 9 * k ^ 2 / 8)))
    (hTransfer : ∀ x : Space3, 6 ≤ ‖x‖ →
      ‖su x‖ ≤ ((3 / 2) / ‖x‖) * (7 / 4) * H)
    (hu : SoundSoftPlaneWaveField k d D u su a) (hv : SoundSoftPlaneWaveField k d O v sv a) :
    D = O := by
  have hSmall' : closure D ⊆ Metric.ball 0 6 :=
    (closure_minimal hSmall Metric.isClosed_closedBall).trans
      (Metric.closedBall_subset_ball (by norm_num))
  exact eq_of_same_farField_of_one_scattered_tail hk (by norm_num)
    (by linarith only [Real.pi_gt_three, hHalf]) hD hO hConnD hConnO hSmall' hCompact
    (fun x hx => oneSmallObstacle_scattered_norm_lt_one_of_halfBand_trace
      hk.le hHalf hx hTrace (hTransfer x hx)) hu hv


/-- The same conclusion using individual outgoing angular blocks. The squared
radial-multiplier budget through wavenumber one half is supplied by
`harmonicReceiver_tsum_radius_three_budget` for the measured-sphere ratios. -/
theorem oneSmallObstacle_eq_of_receiver_modes
    {k H : ℝ} {d : UnitSphere3} {D O : Set Space3}
    {u v su sv : Space3 → ℂ} {a : UnitSphere3 → ℂ}
    (hk : 0 < k) (hHalf : k ≤ 1 / 2)
    (hD : interior (closure D) = D) (hO : interior (closure O) = O)
    (hConnD : IsPreconnected (closure D)ᶜ) (hConnO : IsPreconnected (closure O)ᶜ)
    (hSmall : D ⊆ Metric.closedBall 0 1) (hCompact : IsCompact (closure O))
    (hH : 0 ≤ H) (hTrace : H ≤ (Real.sqrt (3 + k ^ 2 / 2) + (3 / 4) * k ^ 2) /
      (Real.sqrt (3 / 2) * (1 - 9 * k ^ 2 / 8)))
    {q B : ℕ → ℝ} (hQsum : Summable (fun l : ℕ => (2 * (l : ℝ) + 1) * q l ^ 2))
    (hQ : (∑' l : ℕ, (2 * (l : ℝ) + 1) * q l ^ 2) ≤ (7 / 4 : ℝ) ^ 2)
    (hBsum : Summable (fun l : ℕ => B l ^ 2)) (hB : (∑' l : ℕ, B l ^ 2) ≤ H ^ 2)
    (hExpansion : ∀ x : Space3, 6 ≤ ‖x‖ → ∃ Z : ℕ → ℂ, HasSum Z (su x) ∧
      ∀ l, ‖Z l‖ ≤ ((3 / 2) / ‖x‖) * Real.sqrt (2 * (l : ℝ) + 1) * q l * B l)
    (hu : SoundSoftPlaneWaveField k d D u su a) (hv : SoundSoftPlaneWaveField k d O v sv a) :
    D = O := by
  apply oneSmallObstacle_eq_of_receiver_bounds hk hHalf hD hO hConnD hConnO
    hSmall hCompact hTrace _ hu hv
  intro x hx
  obtain ⟨Z, hZ, hterm⟩ := hExpansion x hx
  rw [← hZ.tsum_eq]
  exact (summable_norm_and_tsum_receiver_components_le_of_sq_budget
    (component := Z) (C := (3 / 2) / ‖x‖) (Q := 7 / 4)
    (by positivity) (by norm_num) hH hterm hQsum hQ hBsum hB).2

end InverseScattering
