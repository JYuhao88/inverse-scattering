module

public import InverseScattering.BarrierEnclosure
public import Mathlib.Analysis.Convex.PathConnected
import Mathlib.Analysis.Normed.Module.Convex

/-! # Discrete certificates for a zero-free polygonal escape from a nodal wall -/

public section

open Set
open scoped NNReal

set_option autoImplicit false

namespace InverseScattering

variable {X F : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X] [NormedAddCommGroup F]

/-- A nonzero sample larger than the Lipschitz variation along a segment
certifies that the entire segment has no zero. -/
theorem segment_nonzero_of_lipschitz_sample {u : X → F} {a b : X} {L : ℝ≥0}
    (hLip : LipschitzOnWith L u (segment ℝ a b))
    (hSample : (L : ℝ) * dist a b < ‖u a‖) :
    ∀ x ∈ segment ℝ a b, u x ≠ 0 := by
  have hBall : segment ℝ a b ⊆ Metric.closedBall a (dist a b) :=
    (convex_closedBall a _).segment_subset
      (Metric.mem_closedBall.mpr (by simp))
      (Metric.mem_closedBall.mpr (le_of_eq (dist_comm b a)))
  intro x hx hzero
  have hVar := hLip.dist_le_mul a (left_mem_segment ℝ a b) x hx
  rw [hzero, dist_zero_right] at hVar
  have hStep : dist a x ≤ dist a b := by
    rw [dist_comm a x]
    exact Metric.mem_closedBall.mp (hBall hx)
  exact (not_le_of_gt hSample) (hVar.trans (mul_le_mul_of_nonneg_left hStep L.coe_nonneg))

omit [NormedSpace ℝ X] in
/-- A rigorous pointwise error bar on a trial sample can be used in the
discrete certificate, without knowing the exact field at that sample. -/
theorem segment_sample_margin_of_error {u : X → F} {a b : X} {L : ℝ≥0}
    {approx : F} {ε : ℝ} (hErr : ‖approx - u a‖ ≤ ε)
    (hSample : (L : ℝ) * dist a b + ε < ‖approx‖) :
    (L : ℝ) * dist a b < ‖u a‖ := by
  have h := (norm_sub_norm_le approx (u a)).trans hErr
  linarith

/-- A finite sequence of samples with certified segments cannot escape
an open set on whose frontier the field vanishes. -/
theorem no_nodal_escape_of_segment_samples {u : X → F} {O : Set X}
    (hOpen : IsOpen O) (hWall : EqOn u 0 (frontier O))
    (p : ℕ → X) (L : ℕ → ℝ≥0) (n : ℕ)
    (hStart : p 0 ∈ O)
    (hLip : ∀ j < n, LipschitzOnWith (L j) u (segment ℝ (p j) (p (j + 1))))
    (hSample : ∀ j < n, (L j : ℝ) * dist (p j) (p (j + 1)) < ‖u (p j)‖) :
    p n ∈ O := by
  have hstay (j : ℕ) (hj : j ≤ n) : p j ∈ O := by
    induction j with
    | zero => exact hStart
    | succ j ih =>
      have hlt : j < n := hj
      have hpj := ih hlt.le
      have hSub : segment ℝ (p j) (p (j + 1)) ⊆ O :=
        zeroFree_subset_open_of_frontier_zero (U := Set.univ) hOpen
          (convex_segment (p j) (p (j + 1))).isPreconnected (subset_univ _)
          ⟨p j, left_mem_segment ℝ _ _, hpj⟩ (fun _ hx => hWall hx.1)
          (segment_nonzero_of_lipschitz_sample (hLip j hlt) (hSample j hlt))
      exact hSub (right_mem_segment ℝ _ _)
  exact hstay n le_rfl

/-- It suffices to connect the first certified sample to a zero-free collar
whose closure meets the interior. The limiting wall point itself may be a zero. -/
theorem no_nodal_escape_of_collar_and_segment_samples {u : X → F} {O A : Set X}
    (hOpen : IsOpen O) (hWall : EqOn u 0 (frontier O))
    (hAconn : IsPreconnected A) (hAfree : ∀ x ∈ A, u x ≠ 0)
    (hMeet : (closure A ∩ O).Nonempty)
    (p : ℕ → X) (L : ℕ → ℝ≥0) (n : ℕ) (hStart : p 0 ∈ A)
    (hLip : ∀ j < n, LipschitzOnWith (L j) u (segment ℝ (p j) (p (j + 1))))
    (hSample : ∀ j < n, (L j : ℝ) * dist (p j) (p (j + 1)) < ‖u (p j)‖) :
    p n ∈ O := by
  obtain ⟨x, hxa, hxo⟩ := hMeet
  have hAmeet : (A ∩ O).Nonempty := by
    have h := mem_closure_iff_nhds.mp hxa O (hOpen.mem_nhds hxo)
    simpa only [inter_comm] using h
  have hAin : A ⊆ O := zeroFree_subset_open_of_frontier_zero (U := Set.univ)
    hOpen hAconn (subset_univ _) hAmeet (fun _ hx => hWall hx.1) hAfree
  exact no_nodal_escape_of_segment_samples hOpen hWall p L n (hAin hStart) hLip hSample

/-- The discrete collar certificate applies to the true inner field at a
putative same-far-field strictly enclosing match. -/
theorem false_of_same_farField_of_nodal_segment_escape
    {k R : ℝ} {d : UnitSphere3} {Di Do A : Set Space3} {u v si so : Space3 → ℂ}
    {a : UnitSphere3 → ℂ} (hk : 0 < k) (hR : 0 ≤ R)
    (hOpen : IsOpen Do) (hNest : closure Di ⊆ Do)
    (hConn : IsPreconnected (closure Do)ᶜ) (hTail : {x | R < ‖x‖} ⊆ (closure Do)ᶜ)
    (hAccessible : frontier Do ⊆ closure (closure Do)ᶜ)
    (hu : SoundSoftPlaneWaveField k d Di u si a) (hv : SoundSoftPlaneWaveField k d Do v so a)
    (hAconn : IsPreconnected A) (hAfree : ∀ x ∈ A, u x ≠ 0)
    (hMeet : (closure A ∩ closure Di).Nonempty)
    (p : ℕ → Space3) (L : ℕ → ℝ≥0) (n : ℕ) (hStart : p 0 ∈ A) (hEnd : p n ∉ Do)
    (hLip : ∀ j < n, LipschitzOnWith (L j) u (segment ℝ (p j) (p (j + 1))))
    (hSample : ∀ j < n, (L j : ℝ) * dist (p j) (p (j + 1)) < ‖u (p j)‖) : False := by
  have hWall := outer_zeroBoundary_of_same_farField hk hR hOpen (subset_closure.trans hNest)
    hConn hTail hAccessible hu hv
  have hMeet' : (closure A ∩ Do).Nonempty := hMeet.mono (inter_subset_inter_right _ hNest)
  exact hEnd (no_nodal_escape_of_collar_and_segment_samples hOpen hWall hAconn hAfree
    hMeet' p L n hStart hLip hSample)

end InverseScattering
