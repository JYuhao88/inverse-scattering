module

public import InverseScattering.RayMultiplicity
public import Mathlib.Analysis.Complex.JensenFormula
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

/-! # Counting first hits by a demodulated ray function

The scattering argument provides a ray, a holomorphic extension on a disk after
reparametrization, and a geometric lower bound on the divisor at each image point.
These lemmas isolate the real multiplicity transfer and the complex Jensen estimate.
-/

public section

open Filter Metric MeromorphicOn Topology
set_option autoImplicit false

namespace InverseScattering

/-- No order is lost in replacing a total field by one minus the squared
modulus of its scattering correction, for unit incident modulus. -/
theorem ray_order_le_scattered_defect {u p : ℝ → ℂ} {x : ℝ} {m : ℕ}
    (hu : AnalyticAt ℝ u x) (hp : AnalyticAt ℝ p x)
    (hunit : ∀ᶠ t in 𝓝 x, ‖p t‖ = 1)
    (hm : (m : ℕ∞) ≤ analyticOrderAt u x) :
    (m : ℕ∞) ≤ analyticOrderAt (fun t => 1 - ‖u t - p t‖ ^ 2) x := by
  obtain ⟨g, hg, he⟩ := (natCast_le_analyticOrderAt hu).mp hm
  have ha : AnalyticAt ℝ (fun t => 1 - ‖u t - p t‖ ^ 2) x :=
    analyticAt_const.sub (analyticAt_ray_norm_sq (hu.sub hp))
  have gr : AnalyticAt ℝ (fun t => (g t).re) x := (Complex.reCLM.analyticAt _).comp hg
  have gi : AnalyticAt ℝ (fun t => (g t).im) x := (Complex.imCLM.analyticAt _).comp hg
  have pr : AnalyticAt ℝ (fun t => (p t).re) x := (Complex.reCLM.analyticAt _).comp hp
  have pi' : AnalyticAt ℝ (fun t => (p t).im) x := (Complex.imCLM.analyticAt _).comp hp
  have ur : AnalyticAt ℝ (fun t => (u t).re) x := (Complex.reCLM.analyticAt _).comp hu
  have ui : AnalyticAt ℝ (fun t => (u t).im) x := (Complex.imCLM.analyticAt _).comp hu
  apply (natCast_le_analyticOrderAt ha).mpr
  refine ⟨fun t => (g t).re * ((p t).re + (p t).re - (u t).re) +
    (g t).im * ((p t).im + (p t).im - (u t).im),
    (gr.mul ((pr.add pr).sub ur)).add (gi.mul ((pi'.add pi').sub ui)), ?_⟩
  filter_upwards [he, hunit] with t het hpt
  have hs : 1 = ‖p t‖ ^ 2 := by rw [hpt, one_pow]
  rw [hs, het, Complex.sq_norm, Complex.sq_norm, Complex.normSq_apply, Complex.normSq_apply]
  simp only [Complex.sub_re, Complex.sub_im, Complex.real_smul, Complex.mul_re, Complex.mul_im,
    Complex.ofReal_re, Complex.ofReal_im, smul_eq_mul]
  ring

/-- Finite families may assign several labels to the same last-hit
point. Each fiber is charged against the integer divisor, with multiplicity. -/
theorem ray_count_jensen {ι : Type*} (S : Finset ι) (hit : ι → ℂ)
    {r R B : ℝ} {f : ℂ → ℂ} (hr : 0 < |r|) (hR : |r| < |R|)
    (hB : 0 ≤ B) (hf : AnalyticOnNhd ℂ f (closedBall 0 |R|))
    (h0 : f 0 = 1) (hb : ∀ z ∈ sphere (0 : ℂ) |R|, ‖f z‖ ≤ Real.exp B)
    (hm : ∀ z : ℂ, ((S.filter (fun i => hit i = z)).card : ℤ) ≤
      divisor f (closedBall 0 |r|) z) :
    (S.card : ℝ) ≤ B / Real.log (R / r) := by
  classical
  let g : ℂ → ℤ := fun z => ((S.filter (fun i => hit i = z)).card : ℤ)
  have hs : Function.support g ⊆ (↑(S.image hit) : Set ℂ) := by
    intro z hz
    by_contra h
    have hempty : S.filter (fun i => hit i = z) = ∅ := by
      apply Finset.eq_empty_iff_forall_notMem.mpr
      intro i hi
      obtain ⟨hiS, rfl⟩ := Finset.mem_filter.mp hi
      exact h (Finset.mem_image_of_mem hit hiS)
    exact hz (by simp [g, hempty])
  have hsum : ∑ᶠ z, g z = (S.card : ℤ) := by
    rw [finsum_eq_sum_of_support_subset _ hs]
    simp only [g, ← Nat.cast_sum, Finset.card_eq_sum_card_image hit S |>.symm]
  have hle := finsum_le_finsum ((S.image hit).finite_toSet.subset hs)
    ((divisor f (closedBall 0 |r|)).finiteSupport (isCompact_closedBall ..)) hm
  rw [hsum] at hle
  have hj := AnalyticOnNhd.sum_divisor_le hr hR (Real.one_le_exp_iff.mpr hB) hf
    (by simp [h0]) hb
  rw [h0, norm_one, div_one, Real.log_exp] at hj
  exact le_trans (by exact_mod_cast hle) hj

/-- The positive derivative of each term in the confocal secular equation
is the scalar reason why the normal eigenvalue is simple. -/
theorem confocal_coefficient_difference {q a x y : ℝ} (hq : 0 < q) (ha : 0 ≤ a)
    (hx : q < x) (hy : x < y) :
    q + (q ^ 2 + 4 * a) / (y - q) < q + (q ^ 2 + 4 * a) / (x - q) := by
  apply add_lt_add_right
  exact div_lt_div_of_pos_left (by nlinarith) (sub_pos.mpr hx) (by linarith)

end InverseScattering
