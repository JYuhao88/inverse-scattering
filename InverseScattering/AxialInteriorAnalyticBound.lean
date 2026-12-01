module

public import Mathlib.Analysis.Analytic.Constructions
public import Mathlib.Analysis.Analytic.OfScalars
public import Mathlib.Analysis.Calculus.Taylor
public import Mathlib.Analysis.Complex.Exponential
public import Mathlib.Analysis.Normed.Group.Basic
public import Mathlib.Tactic.FieldSimp

/-! Nested-ball estimates for an iterated family of interior derivatives. -/

public section

namespace InverseScattering

open Metric
open scoped Nat

variable {E F : Type*} [MetricSpace E] [NormedAddCommGroup F]

/-- Iterating a uniform first-order interior estimate costs one layer of radius per step. -/
theorem nestedBall_iterated_norm_le (g : ℕ → E → F) {p : E} {R C M δ : ℝ}
    (hδ : 0 < δ)
    (hbase : ∀ y ∈ ball p R, ‖g 0 y‖ ≤ M)
    (hstep : ∀ (j : ℕ) (x : E) (s A : ℝ), 0 < s →
      ball x s ⊆ ball p R →
      (∀ y ∈ ball x s, ‖g j y‖ ≤ A) → ‖g (j + 1) x‖ ≤ (C / s) * A)
    (n : ℕ) {x : E} (hx : x ∈ ball p (R - (n : ℝ) * δ)) :
    ‖g n x‖ ≤ (C / δ) ^ n * M := by
  induction n generalizing x with
  | zero =>
    simpa using hbase x (by simpa using hx)
  | succ n ih =>
    have hsmall : ball x δ ⊆ ball p (R - (n : ℝ) * δ) := by
      intro y hy
      rw [Metric.mem_ball, Nat.cast_succ] at hx
      rw [Metric.mem_ball] at hy ⊢
      have ht := dist_triangle y x p
      linarith
    have hbig : ball x δ ⊆ ball p R := by
      intro y hy
      apply Metric.mem_ball.mpr
      have hy' := Metric.mem_ball.mp (hsmall hy)
      have hmul := mul_nonneg (Nat.cast_nonneg (α := ℝ) n) hδ.le
      linarith
    simpa [pow_succ', mul_assoc] using
      hstep n x δ ((C / δ) ^ n * M) hδ hbig (fun y hy => ih (hsmall hy))

/-- Equally spaced radii give a factorial bound at any fixed positive distance from the
outer ball. The family can, for example, consist of repeated directional derivatives. -/
theorem nestedBall_iterated_norm_le_factorial (g : ℕ → E → F) {p : E} {R r C M : ℝ}
    (hr : r < R) (hC : 0 ≤ C) (hM : 0 ≤ M)
    (hbase : ∀ y ∈ ball p R, ‖g 0 y‖ ≤ M)
    (hstep : ∀ (j : ℕ) (x : E) (s A : ℝ), 0 < s →
      ball x s ⊆ ball p R →
      (∀ y ∈ ball x s, ‖g j y‖ ≤ A) → ‖g (j + 1) x‖ ≤ (C / s) * A)
    (n : ℕ) {x : E} (hx : x ∈ ball p r) :
    ‖g n x‖ ≤ M * ((C / (R - r)) * Real.exp 1) ^ n * (n ! : ℝ) := by
  cases n with
  | zero =>
    simpa using hbase x (Metric.ball_subset_ball hr.le hx)
  | succ n =>
    have hn : 0 < ((n + 1 : ℕ) : ℝ) := by positivity
    have hR : 0 < R - r := sub_pos.mpr hr
    let δ : ℝ := (R - r) / ((n + 1 : ℕ) : ℝ)
    have hδ : 0 < δ := div_pos hR hn
    have hmul : ((n + 1 : ℕ) : ℝ) * δ = R - r := by
      dsimp [δ]
      field_simp
    have hx' : x ∈ ball p (R - ((n + 1 : ℕ) : ℝ) * δ) := by
      rw [hmul, sub_sub_cancel]
      exact hx
    have heq : C / δ = (C / (R - r)) * ((n + 1 : ℕ) : ℝ) := by
      dsimp [δ]
      field_simp
    have hfac : 0 < ((n + 1)! : ℝ) := by positivity
    have he : Real.exp (((n + 1 : ℕ) : ℝ)) = (Real.exp 1) ^ (n + 1) := by
      rw [← Real.exp_nat_mul, mul_one]
    have hb :
        ((n + 1 : ℕ) : ℝ) ^ (n + 1) ≤ (Real.exp 1) ^ (n + 1) * ((n + 1)! : ℝ) := by
      rw [← he, ← div_le_iff₀ hfac]
      exact Real.pow_div_factorial_le_exp _ hn.le _
    calc
      ‖g (n + 1) x‖ ≤ (C / δ) ^ (n + 1) * M :=
        nestedBall_iterated_norm_le g hδ hbase hstep (n + 1) hx'
      _ = ((C / (R - r)) ^ (n + 1) * M) * ((n + 1 : ℕ) : ℝ) ^ (n + 1) := by
        rw [heq, mul_pow]
        ring
      _ ≤ ((C / (R - r)) ^ (n + 1) * M) *
          ((Real.exp 1) ^ (n + 1) * ((n + 1)! : ℝ)) := by
        gcongr
      _ = M * ((C / (R - r)) * Real.exp 1) ^ (n + 1) * ((n + 1)! : ℝ) := by
        rw [mul_pow]
        ring


open Filter Set
open scoped Topology ContDiff NNReal ENNReal

/-- A uniform factorial bound on actual iterated derivatives guarantees real analyticity
by convergence of the Taylor polynomials. -/
theorem analyticAt_real_of_iteratedDeriv_norm_le_factorial {f : ℝ → ℝ} {p R M B : ℝ}
    (hR : 0 < R) (hM : 0 ≤ M) (hB : 0 ≤ B)
    (hsmooth : ∀ y ∈ ball p R, ContDiffAt ℝ ∞ f y)
    (hbound : ∀ (n : ℕ) (y : ℝ), y ∈ ball p R →
      ‖iteratedDeriv n f y‖ ≤ M * B ^ n * (n ! : ℝ)) :
    AnalyticAt ℝ f p := by
  let ρ : ℝ := min (R / 2) (1 / (2 * (B + 1)))
  have hρ : 0 < ρ := lt_min (by positivity) (by positivity)
  have hρR : ρ < R := (min_le_left _ _).trans_lt (by linarith)
  have hρB : B * ρ < 1 := by
    have h₁ : ρ ≤ 1 / (2 * (B + 1)) := min_le_right _ _
    have h₂ : 0 < 2 * (B + 1) := by positivity
    have h₃ := (le_div_iff₀ h₂).mp h₁
    nlinarith
  let r : ℝ≥0 := ⟨ρ, hρ.le⟩
  let c (n : ℕ) : ℝ := iteratedDeriv n f p / (n ! : ℝ)
  let P := FormalMultilinearSeries.ofScalars ℝ c
  have hc (n : ℕ) : ‖c n‖ ≤ M * B ^ n := by
    have hf : 0 < (n ! : ℝ) := by positivity
    change ‖iteratedDeriv n f p / (n ! : ℝ)‖ ≤ _
    rw [norm_div, Real.norm_of_nonneg hf.le, div_le_iff₀ hf]
    exact hbound n p (mem_ball_self hR)
  have hrad : (r : ℝ≥0∞) ≤ P.radius := by
    apply P.le_radius_of_bound M
    intro n
    rw [FormalMultilinearSeries.ofScalars_norm ℝ c]
    change ‖c n‖ * ρ ^ n ≤ M
    calc
      _ ≤ (M * B ^ n) * ρ ^ n := mul_le_mul_of_nonneg_right (hc n) (pow_nonneg hρ.le _)
      _ = M * (B * ρ) ^ n := by rw [mul_pow, mul_assoc]
      _ ≤ M := mul_le_of_le_one_right hM (pow_le_one₀ (mul_nonneg hB hρ.le) hρB.le)
  refine ⟨P, r, hrad, by exact_mod_cast hρ, ?_⟩
  intro y hy
  have hy' : y ∈ ball (0 : ℝ) (r : ℝ) := by simpa only [Metric.eball_coe] using hy
  have hyρ : ‖y‖ < ρ := by
    change ‖y‖ < (r : ℝ)
    rwa [Metric.mem_ball, dist_zero_right] at hy'
  have hyB : B * ‖y‖ < 1 :=
    (mul_le_mul_of_nonneg_left hyρ.le hB).trans_lt hρB
  simp only [P, FormalMultilinearSeries.ofScalars_apply_eq, smul_eq_mul]
  have hsum : Summable (fun n : ℕ => ‖c n * y ^ n‖) := by
    apply Summable.of_nonneg_of_le (fun _ => norm_nonneg _) _
      ((summable_geometric_of_lt_one (mul_nonneg hB (norm_nonneg y)) hyB).mul_left M)
    intro n
    rw [norm_mul, norm_pow, mul_pow, ← mul_assoc]
    exact mul_le_mul_of_nonneg_right (hc n) (pow_nonneg (norm_nonneg y) _)
  rw [hasSum_iff_tendsto_nat_of_summable_norm hsum]
  rw [← map_add_atTop_eq_nat 1]
  change Tendsto (fun n : ℕ => ∑ j ∈ Finset.range (n + 1), c j * y ^ j)
    atTop (𝓝 (f (p + y)))
  by_cases hy0 : y = 0
  · subst y
    have hz (n : ℕ) : (∑ j ∈ Finset.range (n + 1), c j * (0 : ℝ) ^ j) = f p := by
      rw [Finset.sum_eq_single 0]
      · simp [c]
      · intro j _ hj
        simp [zero_pow hj]
      · simp
    simp only [hz, add_zero]
    exact tendsto_const_nhds
  have hpx : p ≠ p + y := by intro h; apply hy0; linarith
  have hseg : uIcc p (p + y) ⊆ ball p R := by
    have hleft : p ∈ ball p R := mem_ball_self hR
    have hright : p + y ∈ ball p R := by
      rw [mem_ball, dist_eq_norm, add_sub_cancel_left]
      exact hyρ.trans hρR
    rw [Real.ball_eq_Ioo] at hleft hright ⊢
    intro x hx
    exact ⟨(lt_min hleft.1 hright.1).trans_le hx.1, hx.2.trans_lt (max_lt hleft.2 hright.2)⟩
  have htay (n : ℕ) :
      taylorWithinEval f n (uIcc p (p + y)) p (p + y) =
      ∑ j ∈ Finset.range (n + 1), c j * y ^ j := by
    rw [taylor_within_apply]
    apply Finset.sum_congr rfl
    intro j _
    rw [iteratedDerivWithin_eq_iteratedDeriv (uniqueDiffOn_uIcc hpx)
      ((hsmooth p (mem_ball_self hR)).of_le (by simp)) left_mem_uIcc]
    simp only [smul_eq_mul, add_sub_cancel_left]
    dsimp [c]
    ring
  have herr (n : ℕ) : ‖f (p + y) - ∑ j ∈ Finset.range (n + 1), c j * y ^ j‖
      ≤ M * (B * ‖y‖) ^ (n + 1) := by
    have hcont : ContDiffOn ℝ (n + 1) f (uIcc p (p + y)) := by
      intro x hx
      exact ((hsmooth x (hseg hx)).of_le (by simp)).contDiffWithinAt
    obtain ⟨x, hx, hlagrange⟩ := taylor_mean_remainder_lagrange_iteratedDeriv hpx hcont
    rw [← htay, hlagrange, add_sub_cancel_left, norm_div, norm_mul, norm_pow,
      Real.norm_of_nonneg (by positivity : (0 : ℝ) ≤ ((n + 1) ! : ℝ))]
    have hb := hbound (n + 1) x (hseg (Ioo_subset_Icc_self hx))
    calc
      _ ≤ (M * B ^ (n + 1) * ((n + 1) ! : ℝ)) * ‖y‖ ^ (n + 1) /
          ((n + 1) ! : ℝ) := by gcongr
      _ = M * (B * ‖y‖) ^ (n + 1) := by
        rw [mul_pow]
        field_simp
  have hzero : Tendsto (fun n : ℕ => M * (B * ‖y‖) ^ (n + 1)) atTop (𝓝 0) := by
    simpa [pow_succ', mul_assoc] using
      (tendsto_const_nhds.mul
        (tendsto_pow_atTop_nhds_zero_of_lt_one (mul_nonneg hB (norm_nonneg y)) hyB) :
        Tendsto (fun n : ℕ => (M * (B * ‖y‖)) * (B * ‖y‖) ^ n) atTop (𝓝 (_ * 0)))
  have hsub := squeeze_zero (fun n => norm_nonneg _) herr hzero
  apply tendsto_sub_nhds_zero_iff.mp
  apply tendsto_zero_iff_norm_tendsto_zero.mpr
  simpa only [norm_sub_rev] using hsub


/-- The factorial criterion for a complex-valued function of a real variable. -/
theorem analyticAt_of_iteratedDeriv_norm_le_factorial {f : ℝ → ℂ} {p R M B : ℝ}
    (hR : 0 < R) (hM : 0 ≤ M) (hB : 0 ≤ B)
    (hsmooth : ∀ y ∈ ball p R, ContDiffAt ℝ ∞ f y)
    (hbound : ∀ (n : ℕ) (y : ℝ), y ∈ ball p R →
      ‖iteratedDeriv n f y‖ ≤ M * B ^ n * (n ! : ℝ)) :
    AnalyticAt ℝ f p := by
  have hproj (L : ℂ →L[ℝ] ℝ) (hL : ∀ z, ‖L z‖ ≤ ‖z‖) :
      AnalyticAt ℝ (L ∘ f) p := by
    refine analyticAt_real_of_iteratedDeriv_norm_le_factorial hR hM hB
      (fun y hy => L.contDiff.contDiffAt.comp y (hsmooth y hy)) ?_
    intro n y hy
    have heq : iteratedDeriv n (L ∘ f) y = L (iteratedDeriv n f y) := by
      have hc := L.iteratedFDeriv_comp_left (contDiffAt_infty.mp (hsmooth y hy) n) (i := n)
        le_rfl
      simp only [iteratedDeriv_eq_iteratedFDeriv]
      rw [hc]
      rfl
    rw [heq]
    exact (hL _).trans (hbound n y hy)
  have hre := hproj Complex.reCLM Complex.abs_re_le_norm
  have him := hproj Complex.imCLM Complex.abs_im_le_norm
  have hre' : AnalyticAt ℝ (Complex.ofRealCLM ∘ (Complex.reCLM ∘ f)) p :=
    (Complex.ofRealCLM.analyticAt _).comp hre
  have him' : AnalyticAt ℝ (Complex.ofRealCLM ∘ (Complex.imCLM ∘ f)) p :=
    (Complex.ofRealCLM.analyticAt _).comp him
  have heq : (fun x => Complex.ofRealCLM (Complex.reCLM (f x)) +
      Complex.ofRealCLM (Complex.imCLM (f x)) * Complex.I) = f := by
    funext x
    simp
  rw [← heq]
  exact hre'.add (him'.mul analyticAt_const)

end InverseScattering
