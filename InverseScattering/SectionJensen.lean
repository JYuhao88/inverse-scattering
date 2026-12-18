module

public import Mathlib.Analysis.Complex.JensenFormula
import Mathlib.Analysis.Complex.AbsMax
import Mathlib.Analysis.Normed.Module.Connected
import Mathlib.Tactic.Linarith

/-! # Counting distinct zeros of an analytic section

A nonzero value at the center rules out infinite order throughout the disk.
Each selected zero therefore contributes at least one to the integer divisor.
-/

public section

open Metric MeromorphicOn
set_option autoImplicit false

namespace InverseScattering

/-- A zero in a closed disk has positive divisor if the center is not a zero. -/
theorem section_one_le_divisor {c z : ℂ} {r : ℝ} {f : ℂ → ℂ}
    (hr : 0 ≤ r) (hf : AnalyticOnNhd ℂ f (closedBall c r)) (hc : f c ≠ 0)
    (hz : z ∈ closedBall c r) (hzero : f z = 0) :
    1 ≤ divisor f (closedBall c r) z := by
  have hc' : c ∈ closedBall c r := mem_closedBall_self hr
  have hfin := hf.analyticOrderAt_ne_top_of_isPreconnected isPreconnected_closedBall hc' hz
    (by rw [(hf c hc').analyticOrderAt_eq_zero.mpr hc]; exact ENat.zero_ne_top)
  obtain ⟨n, hn⟩ := ENat.ne_top_iff_exists.mp hfin
  have hpos : 1 ≤ n := Nat.one_le_iff_ne_zero.mpr fun h =>
    ((hf z hz).analyticOrderAt_ne_zero.mpr hzero) (by rw [← hn, h, Nat.cast_zero])
  rw [hf.divisor_apply hz, ← hn, ENat.map_natCast, WithTop.untop₀_coe]
  exact_mod_cast hpos

/-- Jensen's bound for a finite collection of distinct zeros in the smaller closed disk. -/
theorem section_count_jensen (S : Finset ℂ) {c : ℂ} {r R B : ℝ} {f : ℂ → ℂ}
    (hr : 0 < r) (hR : r < R) (hf : AnalyticOnNhd ℂ f (closedBall c R))
    (hc : f c = 1) (hb : ∀ z ∈ sphere c R, ‖f z‖ ≤ Real.exp B)
    (hS : ∀ z ∈ S, z ∈ closedBall c r ∧ f z = 0) :
    (S.card : ℝ) ≤ B / Real.log (R / r) := by
  classical
  have hR' := hr.trans hR
  have hM : 1 ≤ Real.exp B := by
    have hm := Complex.norm_le_of_forall_mem_frontier_norm_le isBounded_ball
      (hf.differentiableOn.diffContOnCl_ball subset_rfl)
      (fun z hz => hb z (frontier_ball_subset_sphere hz))
      (subset_closure (mem_ball_self hR'))
    simpa [hc] using hm
  have ha := hf.mono (closedBall_subset_closedBall hR.le)
  let g : ℂ → ℤ := fun z => if z ∈ S then 1 else 0
  have hs : Function.support g ⊆ (↑S : Set ℂ) := by
    intro z hz
    by_contra h
    exact hz (by simp [g, show z ∉ S from h])
  have hsum : ∑ᶠ z, g z = (S.card : ℤ) := by
    rw [finsum_eq_sum_of_support_subset _ hs]
    simp +contextual [g]
  have hm : ∀ z, g z ≤ divisor f (closedBall c r) z := by
    intro z
    by_cases hz : z ∈ S
    · rw [show g z = 1 from ite_eq_left hz]
      exact section_one_le_divisor hr.le ha (by simp [hc]) (hS z hz).1 (hS z hz).2
    · rw [show g z = 0 from ite_eq_right hz]
      exact ha.divisor_nonneg z
  have hle := finsum_le_finsum (S.finite_toSet.subset hs)
    ((divisor f (closedBall c r)).finiteSupport (isCompact_closedBall ..)) hm
  rw [hsum] at hle
  have hj := AnalyticOnNhd.sum_divisor_le
    (show 0 < |r| by rwa [abs_of_pos hr])
    (show |r| < |R| by rwa [abs_of_pos hr, abs_of_pos hR']) hM
    (c := c) (f := f) (by rwa [abs_of_pos hR']) (by simp [hc]) (by rwa [abs_of_pos hR'])
  rw [abs_of_pos hr, hc, norm_one, div_one, Real.log_exp] at hj
  exact le_trans (by exact_mod_cast hle) hj

/-- Count real zeros on the interval from one to two using a disk whose
center lies above or below the midpoint. -/
theorem section_interval_count_jensen (S : Finset ℝ) {b r R B : ℝ} {f : ℂ → ℂ}
    (hr : 0 < r) (hfit : 1 / 4 + b ^ 2 ≤ r ^ 2) (hR : r < R)
    (hf : AnalyticOnNhd ℂ f (closedBall (⟨3 / 2, b⟩ : ℂ) R))
    (hc : f ⟨3 / 2, b⟩ = 1)
    (hb : ∀ z ∈ sphere (⟨3 / 2, b⟩ : ℂ) R, ‖f z‖ ≤ Real.exp B)
    (hS : ∀ x ∈ S, x ∈ Set.Icc (1 : ℝ) 2 ∧ f x = 0) :
    (S.card : ℝ) ≤ B / Real.log (R / r) := by
  classical
  rw [← Finset.card_image_of_injective S Complex.ofReal_injective]
  apply section_count_jensen _ hr hR hf hc hb
  intro z hz
  obtain ⟨x, hx, rfl⟩ := Finset.mem_image.mp hz
  obtain ⟨⟨hx₁, hx₂⟩, hzero⟩ := hS x hx
  refine ⟨?_, hzero⟩
  rw [mem_closedBall, dist_eq_norm, ← sq_le_sq₀ (norm_nonneg _) hr.le,
    Complex.sq_norm, Complex.normSq_apply]
  simp only [Complex.sub_re, Complex.sub_im, Complex.ofReal_re, Complex.ofReal_im]
  nlinarith [mul_nonneg (sub_nonneg.mpr hx₁) (sub_nonneg.mpr hx₂)]

end InverseScattering
