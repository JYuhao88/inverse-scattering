module

public import Mathlib.Analysis.Complex.Hadamard
import Mathlib.Analysis.Complex.AbsMax
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-! # Three-circle propagation and finite observation chains -/

public section

open Set Metric
open Complex.HadamardThreeLines

set_option autoImplicit false

namespace InverseScattering

/-- A translated three-circle bound, obtained by exponentiating the vertical
strip in the Hadamard three-lines theorem. -/
theorem norm_le_wall_observation_three_circles {E : Type*} [NormedAddCommGroup E]
    [NormedSpace ℂ E] [CompleteSpace E] {f : ℂ → E} {c z : ℂ} {r R a M : ℝ}
    (hr : 0 < r) (hrR : r < R) (hf : DiffContOnCl ℂ f (ball c R))
    (ha : ∀ w ∈ sphere c r, ‖f w‖ ≤ a) (hM : ∀ w ∈ closedBall c R, ‖f w‖ ≤ M)
    (hzlo : r ≤ dist z c) (hzhi : dist z c ≤ R) :
    ‖f z‖ ≤
      a ^ (1 - (Real.log (dist z c) - Real.log r) / (Real.log R - Real.log r)) *
        M ^ ((Real.log (dist z c) - Real.log r) / (Real.log R - Real.log r)) := by
  have hR := hr.trans hrR
  have hlog : Real.log r < Real.log R := Real.strictMonoOn_log hr hR hrR
  let X : ℂ → ℂ := fun w => c + Complex.exp w
  let g : ℂ → E := fun w => f (X w)
  have hdist (w : ℂ) : dist (X w) c = Real.exp w.re := by
    simp [X, dist_eq_norm, Complex.norm_exp]
  have hDc : Differentiable ℂ X := Complex.differentiable_exp.const_add c
  have hOpen : MapsTo X (verticalStrip (Real.log r) (Real.log R)) (ball c R) := by
    intro w hw
    rw [mem_ball, hdist, ← Real.exp_log hR]
    exact Real.exp_lt_exp.mpr hw.2
  have hClosed : MapsTo X (verticalClosedStrip (Real.log r) (Real.log R))
      (closedBall c R) := by
    intro w hw
    rw [mem_closedBall, hdist, ← Real.exp_log hR]
    exact Real.exp_le_exp.mpr hw.2
  have hSubset : closure (verticalStrip (Real.log r) (Real.log R)) ⊆
      verticalClosedStrip (Real.log r) (Real.log R) :=
    closure_minimal (fun _ hw => ⟨hw.1.le, hw.2.le⟩)
      (isClosed_Icc.preimage Complex.continuous_re)
  have hg : DiffContOnCl ℂ g (verticalStrip (Real.log r) (Real.log R)) :=
    ⟨hf.differentiableOn.comp hDc.differentiableOn hOpen,
      hf.continuousOn_ball.comp hDc.continuous.continuousOn (fun w hw => hClosed (hSubset hw))⟩
  have hB : BddAbove ((norm ∘ g) '' verticalClosedStrip (Real.log r) (Real.log R)) := by
    refine ⟨M, ?_⟩
    rintro _ ⟨w, hw, rfl⟩
    exact hM (X w) (hClosed hw)
  have hLeft : ∀ w ∈ Complex.re ⁻¹' {Real.log r}, ‖g w‖ ≤ a := by
    intro w hw
    apply ha
    change w.re = Real.log r at hw
    rw [mem_sphere, hdist, hw, Real.exp_log hr]
  have hRight : ∀ w ∈ Complex.re ⁻¹' {Real.log R}, ‖g w‖ ≤ M := by
    intro w hw
    apply hM
    change w.re = Real.log R at hw
    rw [mem_closedBall, hdist, hw, Real.exp_log hR]
  let w := Complex.log (z - c)
  have hzpos : 0 < dist z c := hr.trans_le hzlo
  have hwRe : w.re = Real.log (dist z c) := by simp [w, Complex.log_re, dist_eq_norm]
  have hw : w ∈ verticalClosedStrip (Real.log r) (Real.log R) := by
    change Real.log r ≤ w.re ∧ w.re ≤ Real.log R
    rw [hwRe]
    exact ⟨Real.strictMonoOn_log.monotoneOn hr hzpos hzlo,
      Real.strictMonoOn_log.monotoneOn hzpos hR hzhi⟩
  have hne : z - c ≠ 0 := norm_pos_iff.mp (by simpa only [dist_eq_norm] using hzpos)
  have hwz : g w = f z := by
    change f (c + Complex.exp (Complex.log (z - c))) = f z
    rw [Complex.exp_log hne]
    simp [add_comm c]
  have hh := norm_le_interp_of_mem_verticalClosedStrip' hlog hw hg hB hLeft hRight
  rwa [hwz, hwRe] at hh

/-- On the whole geometric-mean disk the squared norm is bounded by the
product of the inner circle bound and the outer disk bound. -/
theorem norm_sq_le_wall_observation_middle_disk {E : Type*} [NormedAddCommGroup E]
    [NormedSpace ℂ E] [CompleteSpace E] {f : ℂ → E} {c z : ℂ} {r R a M : ℝ}
    (hr : 0 < r) (hrR : r < R) (ha0 : 0 ≤ a) (hM0 : 0 ≤ M)
    (hf : DiffContOnCl ℂ f (ball c R))
    (ha : ∀ w ∈ sphere c r, ‖f w‖ ≤ a) (hM : ∀ w ∈ closedBall c R, ‖f w‖ ≤ M)
    (hz : z ∈ closedBall c (Real.sqrt (r * R))) : ‖f z‖ ^ 2 ≤ a * M := by
  have hR := hr.trans hrR
  have hprod := mul_pos hr hR
  have hrmid : r ≤ Real.sqrt (r * R) := by
    apply (sq_le_sq₀ hr.le (Real.sqrt_nonneg _)).mp
    rw [Real.sq_sqrt hprod.le, pow_two]
    exact mul_le_mul_of_nonneg_left hrR.le hr.le
  have hmidR : Real.sqrt (r * R) ≤ R := by
    apply (sq_le_sq₀ (Real.sqrt_nonneg _) hR.le).mp
    rw [Real.sq_sqrt hprod.le, pow_two]
    exact mul_le_mul_of_nonneg_right hrR.le hR.le
  have hhalf :
      (Real.log (Real.sqrt (r * R)) - Real.log r) / (Real.log R - Real.log r) = 1 / 2 := by
    have hlog := Real.strictMonoOn_log hr hR hrR
    rw [Real.log_sqrt hprod.le, Real.log_mul hr.ne' hR.ne']
    field_simp [(sub_pos.mpr hlog).ne']
    ring
  have hCircle (w : ℂ) (hw : w ∈ sphere c (Real.sqrt (r * R))) :
      ‖f w‖ ≤ Real.sqrt a * Real.sqrt M := by
    have he := mem_sphere.mp hw
    have hb := norm_le_wall_observation_three_circles hr hrR hf ha hM
      (he ▸ hrmid) (he ▸ hmidR)
    rw [he, hhalf, show (1 : ℝ) - 1 / 2 = 1 / 2 by ring,
      ← Real.sqrt_eq_rpow, ← Real.sqrt_eq_rpow] at hb
    exact hb
  have hFrontier (w : ℂ) (hw : w ∈ frontier (ball c (Real.sqrt (r * R)))) :
      ‖f w‖ ≤ Real.sqrt a * Real.sqrt M :=
    hCircle w (frontier_ball_subset_sphere hw)
  have hz' : z ∈ closure (ball c (Real.sqrt (r * R))) := by
    rwa [closure_ball c (Real.sqrt_pos.mpr hprod).ne']
  have hb := Complex.norm_le_of_forall_mem_frontier_norm_le isBounded_ball
    (hf.mono (ball_subset_ball hmidR)) hFrontier hz'
  calc
    ‖f z‖ ^ 2 ≤ (Real.sqrt a * Real.sqrt M) ^ 2 :=
      (sq_le_sq₀ (norm_nonneg _) (mul_nonneg (Real.sqrt_nonneg _) (Real.sqrt_nonneg _))).2 hb
    _ = a * M := by rw [mul_pow, Real.sq_sqrt ha0, Real.sq_sqrt hM0]

/-- Iterating a squared propagation step through a finite chain. -/
theorem wall_observation_chain_bound (x : ℕ → ℝ) {M : ℝ} (hM : 0 ≤ M)
    (hStep : ∀ n, x (n + 1) ^ 2 ≤ M * x n) (n : ℕ) :
    x n ^ (2 ^ n) ≤ M ^ (2 ^ n - 1) * x 0 := by
  induction n with
  | zero => simp
  | succ n ih =>
      have hpos : 0 < 2 ^ n := pow_pos (by decide : 0 < (2 : ℕ)) _
      calc
        x (n + 1) ^ (2 ^ (n + 1)) = (x (n + 1) ^ 2) ^ (2 ^ n) := by
          rw [pow_succ', pow_mul]
        _ ≤ (M * x n) ^ (2 ^ n) := pow_le_pow_left₀ (sq_nonneg _) (hStep n) _
        _ = M ^ (2 ^ n) * x n ^ (2 ^ n) := by rw [mul_pow]
        _ ≤ M ^ (2 ^ n) * (M ^ (2 ^ n - 1) * x 0) :=
          mul_le_mul_of_nonneg_left ih (pow_nonneg hM _)
        _ = M ^ (2 ^ (n + 1) - 1) * x 0 := by
          rw [← mul_assoc, ← pow_add]
          congr 2
          rw [pow_succ']
          omega

/-- Analytic germs on overlapping disks satisfy the finite propagation bound
for their actual supremum norms. The next small disk must lie in the previous
geometric-mean disk, on the common analytic determination. -/
theorem wall_observation_analytic_chain {E : Type*} [NormedAddCommGroup E]
    [NormedSpace ℂ E] [CompleteSpace E] (f : ℕ → ℂ → E) (c : ℕ → ℂ)
    {r R M : ℝ} (hr : 0 < r) (hrR : r < R) (hM0 : 0 ≤ M)
    (hf : ∀ j, DiffContOnCl ℂ (f j) (ball (c j) R))
    (hM : ∀ j, ∀ w ∈ closedBall (c j) R, ‖f j w‖ ≤ M)
    (hOverlap : ∀ j, ∀ w ∈ closedBall (c (j + 1)) r,
      w ∈ closedBall (c j) (Real.sqrt (r * R)) ∧ f (j + 1) w = f j w)
    (n : ℕ) :
    (sSup ((norm ∘ f n) '' closedBall (c n) r)) ^ (2 ^ n) ≤
      M ^ (2 ^ n - 1) * sSup ((norm ∘ f 0) '' closedBall (c 0) r) := by
  let S (j : ℕ) : Set ℝ := (norm ∘ f j) '' closedBall (c j) r
  let x (j : ℕ) : ℝ := sSup (S j)
  have hmem (j : ℕ) {w : ℂ} (hw : w ∈ closedBall (c j) r) : ‖f j w‖ ∈ S j :=
    ⟨w, hw, rfl⟩
  have hne (j : ℕ) : (S j).Nonempty := ⟨_, hmem j (mem_closedBall_self hr.le)⟩
  have hbdd (j : ℕ) : BddAbove (S j) := by
    refine ⟨M, ?_⟩
    rintro _ ⟨w, hw, rfl⟩
    exact hM j w (closedBall_subset_closedBall hrR.le hw)
  have hpos (j : ℕ) : 0 ≤ x j :=
    (norm_nonneg _).trans (le_csSup (hbdd j) (hmem j (mem_closedBall_self hr.le)))
  have hStep (j : ℕ) : x (j + 1) ^ 2 ≤ M * x j := by
    have hs : x (j + 1) ≤ Real.sqrt (x j * M) := by
      apply csSup_le (hne (j + 1))
      rintro _ ⟨w, hw, rfl⟩
      obtain ⟨hw', heq⟩ := hOverlap j w hw
      have hb := norm_sq_le_wall_observation_middle_disk hr hrR (hpos j) hM0 (hf j)
        (fun z hz => le_csSup (hbdd j) (hmem j (sphere_subset_closedBall hz))) (hM j) hw'
      rw [Function.comp_apply, heq]
      apply (sq_le_sq₀ (norm_nonneg _) (Real.sqrt_nonneg _)).mp
      rwa [Real.sq_sqrt (mul_nonneg (hpos j) hM0)]
    have hsq := (sq_le_sq₀ (hpos (j + 1)) (Real.sqrt_nonneg _)).mpr hs
    simpa only [Real.sq_sqrt (mul_nonneg (hpos j) hM0), mul_comm M (x j)] using hsq
  exact wall_observation_chain_bound x hM0 hStep n

/-- A lower bound in a final observation yields a quantitative lower bound
on the initial residual through the same chain. -/
theorem wall_observation_initial_lower_bound (x : ℕ → ℝ) {M C gap : ℝ}
    (hM : 0 < M) (hC : 0 < C) (hgap : 0 ≤ gap)
    (hStep : ∀ n, x (n + 1) ^ 2 ≤ M * x n) (n : ℕ) (hFinal : gap ≤ C * x n) :
    (gap / C) ^ (2 ^ n) / M ^ (2 ^ n - 1) ≤ x 0 := by
  have h := (div_le_iff₀ hC).mpr (by simpa only [mul_comm C (x n)] using hFinal)
  apply (div_le_iff₀ (pow_pos hM _)).mpr
  rw [mul_comm (x 0)]
  exact (pow_le_pow_left₀ (div_nonneg hgap hC.le) h _).trans
    (wall_observation_chain_bound x hM.le hStep n)

end InverseScattering
