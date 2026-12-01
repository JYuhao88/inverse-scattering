module

public import InverseScattering.StripSampleBudget
import Mathlib.Tactic.Linarith

/-! # Disk bounds for the multiplicity of a contact zero -/

public noncomputable section

set_option autoImplicit false

namespace InverseScattering

open Filter Metric Set
open scoped Topology ComplexConjugate

private theorem stripDiskFactor_eq_inv_canonical (R : ℝ) (a z : ℂ) :
    stripDiskFactor R a z = (Complex.canonicalFactor R a z)⁻¹ := by
  rw [stripDiskFactor, Complex.canonicalFactor_apply, inv_div]

/-- The analytic quotient by one Blaschke factor to the full contact order
has the original bound on a closed disk. -/
theorem stripDisk_remove_contact {R B : ℝ} {a : ℂ} {f g : ℂ → ℂ} (n : ℕ)
    (ha : a ∈ ball 0 R) (hf : DifferentiableOn ℂ f (closedBall 0 R))
    (hB : ∀ z ∈ closedBall 0 R, ‖f z‖ ≤ B)
    (hg : DifferentiableAt ℂ g a)
    (hcontact : f =ᶠ[𝓝 a] fun z => (z - a) ^ n * g z) :
    ∃ q : ℂ → ℂ, DifferentiableOn ℂ q (closedBall 0 R) ∧
      (∀ z ∈ closedBall 0 R, ‖q z‖ ≤ B) ∧
      (∀ z ∈ closedBall 0 R, f z = stripDiskFactor R a z ^ n * q z) := by
  have hR : 0 < R := pos_of_mem_ball ha
  have hRC : (R : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr hR.ne'
  let L : ℂ → ℂ := fun z => ((R : ℂ) ^ 2 - conj a * z) / (R : ℂ)
  let q : ℂ → ℂ := fun z =>
    if z = a then L z ^ n * g z else Complex.canonicalFactor R a z ^ n * f z
  have hl (z : ℂ) (hz : z ≠ a) :
      Complex.canonicalFactor R a z * (z - a) = L z := by
    rw [Complex.canonicalFactor_apply]
    dsimp only [L]
    field_simp [hRC, sub_ne_zero.mpr hz]
  have hlocal : q =ᶠ[𝓝 a] fun z => L z ^ n * g z := by
    filter_upwards [hcontact] with z hz
    by_cases hza : z = a
    · simp only [q, ite_eq_left hza]
    · simp only [q, ite_eq_right hza]
      rw [hz, ← mul_assoc, ← mul_pow, hl z hza]
  have hq : DifferentiableOn ℂ q (closedBall 0 R) := by
    intro z hz
    by_cases hza : z = a
    · subst z
      have hL : DifferentiableAt ℂ L a := by dsimp only [L]; fun_prop
      exact ((hL.pow n).mul hg).congr_of_eventuallyEq hlocal |>.differentiableWithinAt
    · have heq : q =ᶠ[𝓝 z] fun x => Complex.canonicalFactor R a x ^ n * f x := by
        filter_upwards [isOpen_ne.mem_nhds hza] with x hx
        simp only [q, ite_eq_right hx]
      have hc : DifferentiableAt ℂ (Complex.canonicalFactor R a) z :=
        (Complex.analyticOnNhd_canonicalFactor R a z hza).differentiableAt
      exact (((hc.pow n).differentiableWithinAt).mul (hf z hz)).congr_of_eventuallyEq
        (heq.filter_mono nhdsWithin_le_nhds) heq.eq_of_nhds
  have hfac (z : ℂ) (hz : z ∈ closedBall 0 R) :
      f z = stripDiskFactor R a z ^ n * q z := by
    by_cases hza : z = a
    · subst z
      have hv := hcontact.eq_of_nhds
      cases n with
      | zero => simpa [q] using hv
      | succ n => simpa [stripDiskFactor, q] using hv
    · have hcn := Complex.canonicalFactor_ne_zero ha hz hza
      simp only [q, ite_eq_right hza]
      rw [stripDiskFactor_eq_inv_canonical, ← mul_assoc, ← mul_pow,
        inv_mul_cancel₀ hcn, one_pow, one_mul]
  have hbq (z : ℂ) (hz : z ∈ closedBall 0 R) : ‖q z‖ ≤ B := by
    apply Complex.norm_le_of_forall_mem_frontier_norm_le
      (U := ball 0 R) isBounded_ball (hq.diffContOnCl_ball subset_rfl) _ _
    · intro x hx
      have hxs := frontier_ball_subset_sphere hx
      have hxc : x ∈ closedBall 0 R := sphere_subset_closedBall hxs
      have hfct : ‖stripDiskFactor R a x‖ = 1 := by
        rw [stripDiskFactor_eq_inv_canonical, inv_eq_one_div, Complex.norm_div,
          Complex.norm_canonicalFactor_eval_circle_eq_one ha hxs, div_one,
          ← Complex.ofReal_one, Complex.norm_real, Real.norm_eq_abs, abs_one]
      simpa only [hfac x hxc, Complex.norm_mul, Complex.norm_pow, hfct, one_pow, one_mul]
        using hB x hxc
    · rwa [closure_ball _ hR.ne']
  exact ⟨q, hq, hbq, hfac⟩

/-- Contact of order at least `n` contributes the (n)th power of its disk
Blaschke factor, even under a locally supplied holomorphic factorization. -/
theorem stripDisk_unit_norm_le_mul_pow_contact {B : ℝ} {a w : ℂ} {f g : ℂ → ℂ}
    (n : ℕ) (ha : a ∈ ball 0 1) (hw : w ∈ ball 0 1)
    (hf : DifferentiableOn ℂ f (ball 0 1)) (hB : ∀ z ∈ ball 0 1, ‖f z‖ ≤ B)
    (hg : DifferentiableAt ℂ g a)
    (hcontact : f =ᶠ[𝓝 a] fun z => (z - a) ^ n * g z) :
    ‖f w‖ ≤ B * ‖stripDiskFactor 1 a w‖ ^ n := by
  by_cases hwa : w = a
  · subst w
    cases n with
    | zero => simpa using hB a ha
    | succ n =>
      have hz : f a = 0 := by simpa using hcontact.eq_of_nhds
      simp [hz, stripDiskFactor]
  · have hfa : ContinuousAt (fun R : ℝ => ‖stripDiskFactor R a w‖) 1 := by
      have hd : (1 : ℂ) ^ 2 - conj a * w ≠ 0 := by
        intro hz
        have hcn := Complex.canonicalFactor_ne_zero ha (ball_subset_closedBall hw) hwa
        apply hcn
        rw [Complex.canonicalFactor_apply, Complex.ofReal_one, hz, zero_div]
      unfold stripDiskFactor
      exact ((Complex.continuous_ofReal.continuousAt.mul continuousAt_const).div
        ((Complex.continuous_ofReal.continuousAt.pow 2).sub continuousAt_const)
          (by
            change (↑(1 : ℝ) : ℂ) ^ 2 - conj a * w ≠ 0
            rwa [Complex.ofReal_one])).norm
    have hlim : Tendsto (fun R : ℝ => B * ‖stripDiskFactor R a w‖ ^ n)
        (𝓝[<] 1) (𝓝 (B * ‖stripDiskFactor 1 a w‖ ^ n)) :=
      tendsto_const_nhds.mul (hfa.continuousWithinAt.pow n)
    apply ge_of_tendsto hlim
    have hac : ∀ᶠ R : ℝ in 𝓝[<] 1, ‖a‖ < R :=
      mem_nhdsWithin_of_mem_nhds (Ioi_mem_nhds (mem_ball_zero_iff.mp ha))
    have hwc : ∀ᶠ R : ℝ in 𝓝[<] 1, ‖w‖ < R :=
      mem_nhdsWithin_of_mem_nhds (Ioi_mem_nhds (mem_ball_zero_iff.mp hw))
    filter_upwards [self_mem_nhdsWithin, hac, hwc] with R hR hRa hRw
    have hsub : closedBall (0 : ℂ) R ⊆ ball 0 1 := closedBall_subset_ball hR
    have hwR : w ∈ closedBall 0 R := ball_subset_closedBall (mem_ball_zero_iff.mpr hRw)
    obtain ⟨q, -, hqB, hq⟩ := stripDisk_remove_contact n (mem_ball_zero_iff.mpr hRa)
      (hf.mono hsub) (fun z hz => hB z (hsub hz)) hg hcontact
    rw [hq w hwR, Complex.norm_mul, Complex.norm_pow, mul_comm]
    exact mul_le_mul_of_nonneg_right (hqB w hwR) (pow_nonneg (norm_nonneg _) _)

/-- A positive disk observation limits the order of any single contact. -/
theorem stripDisk_unit_contact_le_log_ratio {B m θ : ℝ} {a w : ℂ} {f g : ℂ → ℂ}
    (n : ℕ) (ha : a ∈ ball 0 1) (hw : w ∈ ball 0 1)
    (hf : DifferentiableOn ℂ f (ball 0 1)) (hB : ∀ z ∈ ball 0 1, ‖f z‖ ≤ B)
    (hg : DifferentiableAt ℂ g a)
    (hcontact : f =ᶠ[𝓝 a] fun z => (z - a) ^ n * g z)
    (hfactor : ‖stripDiskFactor 1 a w‖ ≤ θ) (hθ0 : 0 < θ) (hθ1 : θ < 1)
    (hm : 0 < m) (hobs : m ≤ ‖f w‖) :
    (n : ℝ) ≤ Real.log (B / m) / (-Real.log θ) := by
  have hB0 : 0 < B := hm.trans_le (hobs.trans (hB w hw))
  have hpow := pow_le_pow_left₀ (norm_nonneg _) hfactor n
  have hbound := (stripDisk_unit_norm_le_mul_pow_contact n ha hw hf hB hg hcontact).trans
    (mul_le_mul_of_nonneg_left hpow hB0.le)
  have hlog := Real.log_le_log hm (hobs.trans hbound)
  rw [Real.log_mul hB0.ne' (pow_pos hθ0 _).ne', Real.log_pow] at hlog
  apply (le_div_iff₀ (neg_pos.mpr (Real.log_neg hθ0 hθ1))).2
  rw [Real.log_div hB0.ne' hm.ne']
  linarith only [hlog]

end InverseScattering
