module

public import InverseScattering.SphericalDecay
public import Mathlib.MeasureTheory.Measure.Lebesgue.VolumeOfBalls
import Mathlib.Analysis.Calculus.Deriv.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Interior derivative estimate from translated ball averages -/

public noncomputable section

open MeasureTheory Metric Set Filter
open scoped Topology

namespace InverseScattering

private theorem realVolume_ball3 (p : Space3) {r : ℝ} (hr : 0 ≤ r) :
    volume.real (ball p r) = r ^ 3 * (Real.pi * 4 / 3) := by
  simp [measureReal_def, EuclideanSpace.volume_ball_fin_three, ENNReal.toReal_ofReal hr,
    ENNReal.toReal_ofReal (show 0 ≤ Real.pi * 4 / 3 by positivity)]

/-- Compare ball integrals via their common inner ball. The cubic volume loss
gives a Lipschitz bound in the displacement of their centers. -/
theorem norm_ballIntegral_sub_ballIntegral_le {p q : Space3} {b M : ℝ}
    {u : Space3 → ℂ} (hb : 0 < b) (hd : dist p q < b) (hM : 0 ≤ M)
    (hi : ∀ x ∈ ({p, q} : Set Space3), IntegrableOn u (ball x b))
    (hu : ∀ x ∈ ball p b ∪ ball q b, ‖u x‖ ≤ M) :
    ‖(∫ y in ball q b, u y) - ∫ y in ball p b, u y‖ ≤
      6 * M * (Real.pi * 4 / 3) * b ^ 2 * dist p q := by
  let core := ball p (b - dist p q)
  have hp : core ⊆ ball p b := ball_subset_ball (sub_le_self _ dist_nonneg)
  have hq : core ⊆ ball q b := ball_subset_ball' (by linarith)
  have bound (x : Space3) (hx : x ∈ ({p, q} : Set Space3)) (hc : core ⊆ ball x b) :
      ‖(∫ y in ball x b, u y) - ∫ y in core, u y‖ ≤
        M * ((b ^ 3 - (b - dist p q) ^ 3) * (Real.pi * 4 / 3)) := by
    rw [← setIntegral_sdiff measurableSet_ball (hi x hx) hc]
    have hs : volume (ball x b \ core) < ⊤ :=
      (measure_mono sdiff_subset).trans_lt measure_ball_lt_top
    have hz (y : Space3) (hy : y ∈ ball x b \ core) : ‖u y‖ ≤ M := by
      rcases Set.mem_insert_iff.mp hx with rfl | hx
      · exact hu y (Or.inl hy.1)
      · obtain rfl := Set.mem_singleton_iff.mp hx
        exact hu y (Or.inr hy.1)
    have ht := norm_setIntegral_le_of_norm_le_const hs hz
    rw [measureReal_sdiff hc measurableSet_ball measure_ball_lt_top.ne,
      realVolume_ball3 x hb.le, realVolume_ball3 p (sub_nonneg.mpr hd.le), ← sub_mul] at ht
    exact ht
  have hdiff :
      ‖(∫ y in ball q b, u y) - ∫ y in ball p b, u y‖ ≤
      ‖(∫ y in ball q b, u y) - ∫ y in core, u y‖ +
      ‖(∫ y in ball p b, u y) - ∫ y in core, u y‖ := by
    simpa only [dist_eq_norm, norm_sub_rev (∫ y in core, u y)] using
      (dist_triangle (∫ y in ball q b, u y) (∫ y in core, u y) (∫ y in ball p b, u y))
  refine hdiff.trans ((add_le_add (bound q (by simp) hq) (bound p (by simp) hp)).trans ?_)
  have hcub : b ^ 3 - (b - dist p q) ^ 3 ≤ 3 * b ^ 2 * dist p q := by
    nlinarith only [mul_nonneg (sq_nonneg (dist p q)) (show 0 ≤ 3*b-dist p q by linarith)]
  have hpc : 0 ≤ Real.pi * 4 / 3 := by positivity
  have hf := mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_right hcub hpc) hM
  linarith only [hf]


/-- A half-volume reproducing coefficient gives a uniform interior derivative
bound. Only centers with distance smaller than one averaging radius are used. -/
theorem norm_deriv_le_of_reproducing_ball_means {p e : Space3} {b M c : ℝ}
    {u : Space3 → ℂ} (hb : 0 < b) (he : ‖e‖ = 1) (hM : 0 ≤ M)
    (hc : volume.real (ball p b) / 2 ≤ c)
    (hu : ∀ y ∈ ball p (2 * b), ‖u y‖ ≤ M)
    (hi : ∀ q ∈ ball p b, IntegrableOn u (ball q b))
    (hMean : ∀ q ∈ ball p b, (∫ y in ball q b, u y) = c • u q) :
    ‖deriv (fun t : ℝ => u (p + t • e)) 0‖ ≤ 12 * M / b := by
  rw [realVolume_ball3 p hb.le] at hc
  have hcpos : 0 < c := lt_of_lt_of_le (by positivity) hc
  apply norm_deriv_le_of_lip' (by positivity)
  filter_upwards [Metric.ball_mem_nhds (0 : ℝ) hb] with t ht
  let q := p + t • e
  have hd : dist p q = |t| := by
    rw [dist_comm]
    simp [q, dist_eq_norm, norm_smul, he, Real.norm_eq_abs]
  have ht' : |t| < b := by simpa [Metric.mem_ball, Real.dist_eq] using ht
  have hq : q ∈ ball p b := by simpa [Metric.mem_ball, dist_comm q p, hd] using ht'
  have hpp : p ∈ ball p b := mem_ball_self hb
  have him : ∀ x ∈ ({p,q} : Set Space3), IntegrableOn u (ball x b) := by
    intro x hx
    rcases Set.mem_insert_iff.mp hx with rfl | hx
    · exact hi _ hpp
    · exact Set.mem_singleton_iff.mp hx ▸ hi _ hq
  have hsub : ball q b ⊆ ball p (2 * b) :=
    ball_subset_ball' (by rw [dist_comm q p,hd]; linarith)
  have hdiff := norm_ballIntegral_sub_ballIntegral_le hb (hd ▸ ht') hM him
    (fun x hx => hu x (hx.elim (fun h => ball_subset_ball (by linarith) h) (fun h => hsub h)))
  rw [hMean _ hq, hMean _ hpp, ← smul_sub, norm_smul, Real.norm_eq_abs,
    abs_of_pos hcpos, hd] at hdiff
  simp only [zero_smul, add_zero, sub_zero, Real.norm_eq_abs]
  change ‖u q - u p‖ ≤ 12 * M / b * |t|
  have hL := mul_le_mul_of_nonneg_right hc (norm_nonneg (u q - u p))
  have hpos : 0 < b ^ 2 * (Real.pi * 4 / 3) := by positivity
  rw [div_mul_eq_mul_div, le_div_iff₀ hb]
  apply le_of_mul_le_mul_right (a := b ^ 2 * (Real.pi * 4 / 3))
  · nlinarith only [hL, hdiff]
  · exact hpos

end InverseScattering
