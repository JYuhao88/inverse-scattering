module

public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Topology.Maps.Proper.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-! # Elementary bounds for a projected complex nodal curve -/

public section

open Set
open scoped Topology

set_option autoImplicit false

namespace InverseScattering

private theorem radius_le_mul_exp_of_log_div_le {a R q : ℝ} (ha : 0 < a)
    (h : Real.log (R / a) ≤ q) : R ≤ a * Real.exp q := by
  simpa only [mul_comm] using (div_le_iff₀ ha).mp (Real.le_exp_of_log_le h)

private theorem log_div_add_le_of_exp_le {a R phase q : ℝ} (ha : 0 < a) (hR : 0 < R)
    (h : Real.exp phase ≤ (a / R) * Real.exp q) :
    Real.log (R / a) + phase ≤ q := by
  have hScaled := mul_le_mul_of_nonneg_left h (div_pos hR ha).le
  rw [← mul_assoc, div_mul_div_comm, mul_comm R, div_self (mul_ne_zero ha.ne' hR.ne'),
    one_mul] at hScaled
  rwa [← Real.exp_log (div_pos hR ha), ← Real.exp_add, Real.exp_le_exp] at hScaled

/-- Cancellation of the two conjugate radial phases produces an absolute
imaginary-phase bound, retaining the logarithmic radial term. -/
theorem ball_nodal_log_bound_of_paired_exp_bounds {a R k q : ℝ} {w : ℂ}
    (ha : 0 < a) (hR : 0 < R)
    (hPlus : Real.exp (k * w.im) ≤ (a / R) * Real.exp q)
    (hMinus : Real.exp (-(k * w.im)) ≤ (a / R) * Real.exp q) :
    Real.log (R / a) + k * |w.im| ≤ q := by
  rcases le_or_gt 0 w.im with h | h
  · rw [abs_of_nonneg h]
    exact log_div_add_le_of_exp_le ha hR hPlus
  · rw [abs_of_neg h, mul_neg]
    exact log_div_add_le_of_exp_le ha hR hMinus

/-- Projection to the phase variable bounds the radius over each bounded
set of phase parameters. The input need only hold outside the reference ball. -/
theorem ball_nodal_radius_le_max {a k C : ℝ} {r w : ℂ}
    (ha : 0 < a) (hk : 0 ≤ k) (hC : 0 ≤ C)
    (hLog : a ≤ ‖r‖ →
      Real.log (‖r‖ / a) + k * |w.im| ≤ C * (2 + ‖w‖ / ‖r‖)) :
    ‖r‖ ≤ max (a * Real.exp (3 * C)) ‖w‖ := by
  by_cases hOutside : a ≤ ‖r‖
  · by_cases hOrder : ‖r‖ ≤ ‖w‖
    · exact hOrder.trans (le_max_right _ _)
    have hR := ha.trans_le hOutside
    have hQuot : ‖w‖ / ‖r‖ ≤ 1 := (div_le_iff₀ hR).2 (by simpa using (not_le.mp hOrder).le)
    have hUpper : Real.log (‖r‖ / a) ≤ 3 * C := calc
      _ ≤ Real.log (‖r‖ / a) + k * |w.im| := le_add_of_nonneg_right (mul_nonneg hk (abs_nonneg _))
      _ ≤ C * (2 + ‖w‖ / ‖r‖) := hLog hOutside
      _ ≤ 3 * C := by
        have h := mul_le_mul_of_nonneg_left (add_le_add_right hQuot (2 : ℝ)) hC
        linarith only [h]
    exact (radius_le_mul_exp_of_log_div_le ha hUpper).trans (le_max_left _ _)
  · have hExp : a ≤ a * Real.exp (3 * C) :=
      le_mul_of_one_le_right ha.le (Real.one_le_exp_iff.mpr (by positivity))
    exact (not_le.mp hOutside).le.trans (hExp.trans (le_max_left _ _))

/-- On the imaginary phase axis the imaginary term controls the full phase
norm and gives a uniform radius bound. -/
theorem ball_nodal_radius_le_max_on_imaginary_axis {a k C : ℝ} {r w : ℂ}
    (ha : 0 < a) (hk : 0 < k) (hC : 0 ≤ C) (hRe : w.re = 0)
    (hLog : a ≤ ‖r‖ →
      Real.log (‖r‖ / a) + k * |w.im| ≤ C * (2 + ‖w‖ / ‖r‖)) :
    ‖r‖ ≤ max (a * Real.exp (2 * C)) (C / k) := by
  by_cases hOutside : a ≤ ‖r‖
  · by_cases hThreshold : C / k ≤ ‖r‖
    · have hR := ha.trans_le hOutside
      have hW : ‖w‖ = |w.im| := by
        have hw : (w.im : ℂ) * Complex.I = w := by
          simpa only [hRe, Complex.ofReal_zero, zero_add] using Complex.re_add_im w
        calc
          ‖w‖ = ‖(w.im : ℂ) * Complex.I‖ := congrArg norm hw.symm
          _ = |w.im| := by simp [Real.norm_eq_abs]
      have hCdiv : C / ‖r‖ ≤ k := (div_le_iff₀ hR).2
        (by simpa only [mul_comm] using (div_le_iff₀ hk).1 hThreshold)
      have hPh : C * (‖w‖ / ‖r‖) ≤ k * |w.im| := by
        rw [← mul_div_assoc, mul_comm C ‖w‖, mul_div_assoc, hW, mul_comm |w.im|]
        exact mul_le_mul_of_nonneg_right hCdiv (abs_nonneg _)
      have hAll := hLog hOutside
      rw [mul_add] at hAll
      have hBound : Real.log (‖r‖ / a) ≤ 2 * C := by linarith only [hAll, hPh]
      exact (radius_le_mul_exp_of_log_div_le ha hBound).trans (le_max_left _ _)
    · exact (not_le.mp hThreshold).le.trans (le_max_right _ _)
  · have hExp : a ≤ a * Real.exp (2 * C) :=
      le_mul_of_one_le_right ha.le (Real.one_le_exp_iff.mpr (by positivity))
    exact (not_le.mp hOutside).le.trans (hExp.trans (le_max_left _ _))

/-- A bounded fiber closed away from zero attains its maximum radius whenever
it contains a nonzero point. Filling in zero suffices for the compactness step. -/
theorem exists_maximum_radius_of_punctured_fiber
    {S : Set ℂ} {B : ℝ} (hClosed : IsClosed (insert 0 S))
    (hBound : ∀ z ∈ S, ‖z‖ ≤ B) {z₀ : ℂ} (hz₀ : z₀ ∈ S) (hNonzero : z₀ ≠ 0) :
    ∃ z ∈ S, ∀ w ∈ S, ‖w‖ ≤ ‖z‖ := by
  have hB : 0 ≤ B := (norm_nonneg z₀).trans (hBound z₀ hz₀)
  have hSubset : insert 0 S ⊆ Metric.closedBall (0 : ℂ) B := by
    intro z hz
    rw [Metric.mem_closedBall, dist_zero_right]
    rcases mem_insert_iff.mp hz with rfl | hzS
    · simpa using hB
    · exact hBound z hzS
  have hCompact : IsCompact (insert 0 S) :=
    (isCompact_closedBall _ _).of_isClosed_subset hClosed hSubset
  obtain ⟨z, hz, hMax⟩ := hCompact.exists_isMaxOn
    ⟨z₀, mem_insert_of_mem _ hz₀⟩ continuous_norm.continuousOn
  have hNorm₀ : ‖z₀‖ ≤ ‖z‖ := hMax (mem_insert_of_mem _ hz₀)
  have hNz : z ≠ 0 := norm_pos_iff.mp ((norm_pos_iff.mpr hNonzero).trans_le hNorm₀)
  exact ⟨z, (mem_insert_iff.mp hz).resolve_left hNz, fun w hw => hMax (mem_insert_of_mem _ hw)⟩

private theorem isClosed_snd_image_of_uniform_radius_bound {C : Set (ℂ × ℂ)} {B : ℝ}
    (hClosed : IsClosed C) (hBound : ∀ p ∈ C, ‖p.1‖ ≤ B) :
    IsClosed (Prod.snd '' C) := by
  let K := Metric.closedBall (0 : ℂ) B
  let : CompactSpace K := isCompact_iff_compactSpace.mp (isCompact_closedBall _ _)
  let inclusion : K × ℂ → ℂ × ℂ := fun p => ((p.1 : ℂ), p.2)
  have hContinuous : Continuous inclusion :=
    (continuous_subtype_val.comp continuous_fst).prodMk continuous_snd
  have hRestricted : IsClosed (Prod.snd '' (inclusion ⁻¹' C)) :=
    isClosedMap_snd_of_compactSpace _ (hClosed.preimage hContinuous)
  have hImage : Prod.snd '' C = Prod.snd '' (inclusion ⁻¹' C) := by
    ext w
    constructor
    · rintro ⟨⟨r, y⟩, hp, rfl⟩
      have hr : r ∈ K := by simpa [K, Metric.mem_closedBall] using hBound (r, y) hp
      exact ⟨(⟨r, hr⟩, y), hp, rfl⟩
    · rintro ⟨⟨r, y⟩, hp, rfl⟩
      exact ⟨((r : ℂ), y), hp, rfl⟩
  rw [hImage]
  exact hRestricted

/-- A radius superlevel set has closed phase projection. Closedness and
compactness are needed only after imposing the radius cutoff and localizing
the phase variable, so an accumulation at radius zero can be discarded. -/
theorem isClosed_ball_nodal_radius_superlevel
    {C : Set (ℂ × ℂ)} {threshold B : ℝ}
    (hCutClosed : IsClosed (C ∩ {p | threshold ≤ ‖p.1‖}))
    (hBound : ∀ p ∈ C, ‖p.1‖ ≤ max B ‖p.2‖) :
    IsClosed {w : ℂ | ∃ r, (r, w) ∈ C ∧ threshold ≤ ‖r‖} := by
  let E := C ∩ {p | threshold ≤ ‖p.1‖}
  have hImage : {w : ℂ | ∃ r, (r, w) ∈ C ∧ threshold ≤ ‖r‖} = Prod.snd '' E := by
    ext w
    constructor
    · rintro ⟨r, hC, hr⟩
      exact ⟨(r, w), ⟨hC, hr⟩, rfl⟩
    · rintro ⟨⟨r, y⟩, hp, rfl⟩
      exact ⟨r, hp⟩
  rw [hImage, ← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro w hw
  let K := Metric.closedBall (0 : ℂ) (‖w‖ + 1)
  let F := E ∩ Prod.snd ⁻¹' K
  have hFClosed : IsClosed F := hCutClosed.inter (Metric.isClosed_closedBall.preimage continuous_snd)
  have hFBound : ∀ p ∈ F, ‖p.1‖ ≤ max B (‖w‖ + 1) := by
    intro p hp
    apply (hBound p hp.1.1).trans
    apply max_le_max_left
    simpa [K, Metric.mem_closedBall] using hp.2
  have hLocalClosed := isClosed_snd_image_of_uniform_radius_bound hFClosed hFBound
  have hwOutside : w ∈ (Prod.snd '' F)ᶜ := by
    rintro ⟨p, hp, hpw⟩
    exact hw ⟨p, hp.1, hpw⟩
  have hwInside : w ∈ Metric.ball (0 : ℂ) (‖w‖ + 1) := by
    simp [Metric.mem_ball]
  refine Filter.mem_of_superset
    (Filter.inter_mem (hLocalClosed.isOpen_compl.mem_nhds hwOutside)
      (Metric.isOpen_ball.mem_nhds hwInside)) ?_
  rintro y ⟨hyOutside, hyInside⟩ ⟨p, hpE, hpY⟩
  have hyK : y ∈ K := Metric.ball_subset_closedBall hyInside
  have hpK : p ∈ Prod.snd ⁻¹' K := by
    change p.2 ∈ K
    rw [hpY]
    exact hyK
  exact hyOutside ⟨p, ⟨hpE, hpK⟩, hpY⟩

end InverseScattering
