module

public import Mathlib.MeasureTheory.Integral.IntervalIntegral.AbsolutelyContinuousFun
public import Mathlib.Analysis.Real.Sqrt
import Mathlib.MeasureTheory.Integral.IntervalIntegral.LebesgueDifferentiationThm
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.ContDiff.Operations
import Mathlib.Tactic.Linarith

/-! # Comparison of a positive rearrangement with a reference profile

This is the one-dimensional step of the projection argument. The coarea inequality,
the reference ODE and the normalization of the reference profile are external inputs.
The coefficient may be singular at zero. Absolute continuity of the rearrangement
is only needed on compact subintervals of the open unit interval.
-/

public section

open Filter Set MeasureTheory
open scoped Topology

set_option autoImplicit false

namespace InverseScattering.ProjectionProfile

/-- In the volume application, `K a = (π²/9) a^(-4/3)` and `e` is the normalized
radial ground state in the volume variable, with the continuous value assigned at zero. -/
structure Comparison (p e K : ℝ → ℝ) : Prop where
  p_int : IntervalIntegrable p volume 0 1
  p_ac : ∀ a b, uIcc a b ⊆ Ioo (0 : ℝ) 1 → AbsolutelyContinuousOnInterval p a b
  p_nonneg : ∀ x ∈ Ioo (0 : ℝ) 1, 0 ≤ p x
  e_cont : ContinuousOn e (Icc 0 1)
  e_smooth : ContDiffOn ℝ 1 e (Ioo 0 1)
  e_pos : ∀ x ∈ Ioo (0 : ℝ) 1, 0 < e x
  ode : ∀ᵐ x : ℝ, x ∈ Ioo (0 : ℝ) 1 →
    0 ≤ K x ∧ -(K x) * (∫ s in (0 : ℝ)..x, p s) ≤ deriv p x ∧
      deriv e x = -(K x) * (∫ s in (0 : ℝ)..x, e s)

private theorem endpoints_le {a b : ℝ} {f : ℝ → ℝ} (hab : a ≤ b)
    (hf : AbsolutelyContinuousOnInterval f a b)
    (hd : ∀ᵐ x : ℝ, x ∈ uIcc a b → 0 ≤ deriv f x) : f a ≤ f b := by
  rw [← sub_nonneg, ← hf.integral_deriv_eq_sub]
  apply intervalIntegral.integral_nonneg_of_ae_restrict hab
  apply (ae_restrict_iff' measurableSet_Icc).2
  filter_upwards [hd] with x hx h
  exact hx (Icc_subset_uIcc h)

variable {p e K : ℝ → ℝ}

private theorem inner_subset {a b : ℝ} (ha : a ∈ Ioo (0 : ℝ) 1)
    (hb : b ∈ Ioo (0 : ℝ) 1) (hab : a ≤ b) : uIcc a b ⊆ Ioo (0 : ℝ) 1 := by
  rw [uIcc_of_le hab]
  exact fun _ hx => ⟨ha.1.trans_le hx.1, hx.2.trans_lt hb.2⟩

private theorem ref_integral_pos (h : Comparison p e K) {x : ℝ} (hx : x ∈ Ioo (0 : ℝ) 1) :
    0 < ∫ s in (0 : ℝ)..x, e s :=
  intervalIntegral.integral_pos hx.1 (h.e_cont.mono (Icc_subset_Icc_right hx.2.le))
    (fun s hs => (h.e_pos s ⟨hs.1, hs.2.trans_lt hx.2⟩).le)
    ⟨x, ⟨hx.1.le, le_rfl⟩, h.e_pos _ hx⟩

/-- The Wronskian is monotone even when the differential inequality holds only a.e. -/
theorem Comparison.wronskian_mono (h : Comparison p e K) :
    MonotoneOn (fun x => p x * (∫ s in (0 : ℝ)..x, e s) -
      e x * (∫ s in (0 : ℝ)..x, p s)) (Ioo (0 : ℝ) 1) := by
  intro a ha b hb hab
  have hs := inner_subset ha hb hab
  have hs' : uIcc a b ⊆ uIcc (0 : ℝ) 1 := hs.trans (Ioo_subset_Icc_self.trans Icc_subset_uIcc)
  have hi : IntervalIntegrable e volume 0 1 := h.e_cont.intervalIntegrable_of_Icc zero_le_one
  have hp := h.p_ac a b hs
  have he := (h.e_smooth.mono hs).absolutelyContinuousOnInterval
  have hP := (h.p_int.absolutelyContinuousOnInterval_intervalIntegral (c := 0) (by simp)).mono hs'
  have hJ := (hi.absolutelyContinuousOnInterval_intervalIntegral (c := 0) (by simp)).mono hs'
  apply endpoints_le hab ((hp.fun_mul hJ).fun_sub (he.fun_mul hP))
  filter_upwards [hp.ae_differentiableAt, he.ae_differentiableAt,
    h.p_int.ae_hasDerivAt_integral, hi.ae_hasDerivAt_integral, h.ode]
    with x hxp hxe hxP hxJ hode hx
  have hpJ := (hxp hx).hasDerivAt.fun_mul (hxJ (hs' hx) 0 (by simp))
  have heP := (hxe hx).hasDerivAt.fun_mul (hxP (hs' hx) 0 (by simp))
  rw [(hpJ.fun_sub heP).deriv, (hode (hs hx)).2.2]
  linarith only [mul_le_mul_of_nonneg_right (hode (hs hx)).2.1 (ref_integral_pos h (hs hx)).le]

/-- At zero we need only a lower bound by `-e P`, which tends to zero.
No pointwise limit of `p` or derivative information at zero is assumed. -/
theorem Comparison.wronskian_nonneg (h : Comparison p e K) {x : ℝ}
    (hx : x ∈ Ioo (0 : ℝ) 1) :
    0 ≤ p x * (∫ s in (0 : ℝ)..x, e s) - e x * (∫ s in (0 : ℝ)..x, p s) := by
  have hP := (h.p_int.absolutelyContinuousOnInterval_intervalIntegral
    (c := 0) (by simp)).continuousOn
  rw [uIcc_of_le zero_le_one] at hP
  have hlim : Tendsto (fun y => -(e y * (∫ s in (0 : ℝ)..y, p s))) (𝓝[>] 0) (𝓝 0) := by
    have hc := ((h.e_cont.mul hP).neg.continuousWithinAt
      (left_mem_Icc.mpr zero_le_one)).mono_of_mem_nhdsWithin (Icc_mem_nhdsGT zero_lt_one)
    simpa using! hc.tendsto
  apply le_of_tendsto hlim
  filter_upwards [Ioo_mem_nhdsGT hx.1] with y hy
  have hy' : y ∈ Ioo (0 : ℝ) 1 := ⟨hy.1, hy.2.trans hx.2⟩
  refine le_trans ?_ (h.wronskian_mono hy' hx hy.2.le)
  linarith only [mul_nonneg (h.p_nonneg y hy') (ref_integral_pos h hy').le]

/-- The ratio is nondecreasing on the open unit interval. -/
theorem Comparison.ratio_mono (h : Comparison p e K) :
    MonotoneOn (fun x => p x / e x) (Ioo (0 : ℝ) 1) := by
  intro a ha b hb hab
  have hs := inner_subset ha hb hab
  have hp := h.p_ac a b hs
  have he := (h.e_smooth.mono hs).absolutelyContinuousOnInterval
  have hq : AbsolutelyContinuousOnInterval (fun x => p x / e x) a b := by
    simp only [div_eq_mul_inv]
    exact hp.fun_mul ((h.e_smooth.mono hs).fun_inv
      (fun x hx => (h.e_pos x (hs hx)).ne')).absolutelyContinuousOnInterval
  apply endpoints_le hab hq
  filter_upwards [hp.ae_differentiableAt, he.ae_differentiableAt, h.ode]
    with x hxp hxe hode hx
  have hpos := h.e_pos x (hs hx)
  obtain ⟨hK, hlow, heq⟩ := hode (hs hx)
  rw [((hxp hx).hasDerivAt.fun_div (hxe hx).hasDerivAt hpos.ne').deriv, heq]
  apply div_nonneg _ (sq_nonneg _)
  linarith only [mul_le_mul_of_nonneg_right hlow hpos.le,
    mul_nonneg hK (h.wronskian_nonneg (hs hx))]

/-- For a decreasing nonnegative rearrangement, take `x` to be the volume
above threshold `t` and `w` the support volume. The tail bound includes `x`
when positive, but does not impose a value at zero. -/
structure Threshold (p : ℝ → ℝ) (t x w M : ℝ) : Prop where
  t_nonneg : 0 ≤ t
  x_mem : x ∈ Icc 0 w
  p_sq : IntervalIntegrable (fun s => p s ^ 2) volume 0 w
  mass : (∫ s in (0 : ℝ)..w, p s ^ 2) = M
  tail : ∀ s ∈ Icc x w, 0 < s → |p s| ≤ t

variable {t x w M c : ℝ}

theorem Threshold.tail_mass (d : Threshold p t x w M) :
    (∫ s in x..w, p s ^ 2) ≤ (w - x) * t ^ 2 := by
  have htail := d.p_sq.mono_set (uIcc_subset_uIcc_right (Icc_subset_uIcc d.x_mem))
  calc
    _ ≤ ∫ _ in x..w, t ^ 2 := by
      apply intervalIntegral.integral_mono_on_of_le_Ioo d.x_mem.2 htail intervalIntegrable_const
      intro y hy
      exact sq_le_sq.mpr ((d.tail y (Ioo_subset_Icc_self hy)
        (d.x_mem.1.trans_lt hy.1)).trans (le_abs_self _))
    _ = _ := by rw [intervalIntegral.integral_const, smul_eq_mul]

theorem Threshold.pos (d : Threshold p t x w M) (hM : w * t ^ 2 < M) : 0 < x := by
  refine lt_of_le_of_ne d.x_mem.1 fun h => ?_
  have htail := d.tail_mass
  rw [← h, sub_zero, d.mass] at htail
  exact hM.not_ge htail

/-- Integrate the ratio bound up to the cut, then use the tail estimate.
This keeps the shorter tail length `w - x`. -/
theorem Comparison.threshold_mass (h : Comparison p e K) (d : Threshold p t x w M)
    (hnorm : (∫ s in (0 : ℝ)..1, e s ^ 2) = 1) (hx : x ∈ Ioo (0 : ℝ) 1) :
    M ≤ (t / e x) ^ 2 + (w - x) * t ^ 2 := by
  have hex := h.e_pos x hx
  have hie : IntervalIntegrable (fun s => e s ^ 2) volume 0 1 :=
    (h.e_cont.pow 2).intervalIntegrable_of_Icc zero_le_one
  have hsub := uIcc_subset_uIcc_left (Icc_subset_uIcc (Ioo_subset_Icc_self hx))
  have hfront := d.p_sq.mono_set (uIcc_subset_uIcc_left (Icc_subset_uIcc d.x_mem))
  have htail := d.p_sq.mono_set (uIcc_subset_uIcc_right (Icc_subset_uIcc d.x_mem))
  have hnorm' : (∫ s in (0 : ℝ)..x, e s ^ 2) ≤ 1 := by
    refine le_trans ?_ hnorm.le
    apply intervalIntegral.integral_mono_interval le_rfl hx.1.le hx.2.le _ hie
    exact ae_of_all _ fun _ => sq_nonneg _
  rw [← d.mass, ← intervalIntegral.integral_add_adjacent_intervals hfront htail]
  refine add_le_add ?_ d.tail_mass
  calc
    _ ≤ ∫ s in (0 : ℝ)..x, (t / e x) ^ 2 * e s ^ 2 := by
      apply intervalIntegral.integral_mono_on_of_le_Ioo hx.1.le hfront
        ((hie.mono_set hsub).const_mul _)
      intro y hy
      have hy' : y ∈ Ioo (0 : ℝ) 1 := ⟨hy.1, hy.2.trans hx.2⟩
      have htx := (le_abs_self (p x)).trans (d.tail x ⟨le_rfl, d.x_mem.2⟩ hx.1)
      have hq : p y / e y ≤ t / e x :=
        (h.ratio_mono hy' hx hy.2.le).trans (div_le_div_of_nonneg_right htx hex.le)
      have hpt := (div_le_iff₀ (h.e_pos _ hy')).mp hq
      rw [← mul_pow]
      exact (sq_le_sq₀ (h.p_nonneg _ hy') ((h.p_nonneg _ hy').trans hpt)).mpr hpt
    _ ≤ _ := by
      rw [intervalIntegral.integral_const_mul]
      exact mul_le_of_le_one_right (sq_nonneg _) hnorm'

/-- Volume missing below one, with the actual mass and support volume.
The lower envelope for the reference state is a separate input. -/
theorem Comparison.missing_volume (h : Comparison p e K) (d : Threshold p t x w M)
    (hnorm : (∫ s in (0 : ℝ)..1, e s ^ 2) = 1)
    (hc : 0 < c) (hlower : ∀ y ∈ Ioo (0 : ℝ) 1, c * (1 - y) ≤ e y)
    (hM : w * t ^ 2 < M) :
    1 - x ≤ t / (c * Real.sqrt (M - w * t ^ 2)) := by
  have hroot := Real.sqrt_pos.mpr (sub_pos.mpr hM)
  rcases lt_or_ge x 1 with hx | hx
  · have hx' : x ∈ Ioo (0 : ℝ) 1 := ⟨d.pos hM, hx⟩
    have ht : M - w * t ^ 2 ≤ (t / e x) ^ 2 := by
      linarith only [h.threshold_mass d hnorm hx', mul_nonneg d.x_mem.1 (sq_nonneg t)]
    have hex := h.e_pos x hx'
    have hsq := (Real.sqrt_le_left (div_nonneg d.t_nonneg hex.le)).mpr ht
    rw [le_div_iff₀ (mul_pos hc hroot)]
    linarith only [(le_div_iff₀ hex).mp hsq,
      mul_le_mul_of_nonneg_left (hlower x hx') hroot.le]
  · exact (sub_nonpos.mpr hx).trans (div_nonneg d.t_nonneg (mul_pos hc hroot).le)

/-- The one-sign estimate at the numerical threshold used in the volume argument.
The dependence on the mass is left explicit for averaging over angles. -/
theorem Comparison.missing_volume_at_cut (h : Comparison p e K)
    (d : Threshold p 0.04 x w M) (hnorm : (∫ s in (0 : ℝ)..1, e s ^ 2) = 1)
    (hc : 0 < c) (hlower : ∀ y ∈ Ioo (0 : ℝ) 1, c * (1 - y) ≤ e y)
    (hw : w ≤ 1.02) (hM : 0.42 ≤ M) :
    1 - x ≤ 0.04 / (c * Real.sqrt M * Real.sqrt (1 - 1.02 * 0.04 ^ 2 / 0.42)) := by
  have hpos : 0 < M := by linarith
  have hfac : (0 : ℝ) < 1 - 1.02 * 0.04 ^ 2 / 0.42 := by norm_num
  refine (h.missing_volume d hnorm hc hlower (by linarith)).trans ?_
  apply div_le_div_of_nonneg_left d.t_nonneg
  · exact mul_pos (mul_pos hc (Real.sqrt_pos.mpr hpos)) (Real.sqrt_pos.mpr hfac)
  · rw [mul_assoc, ← Real.sqrt_mul hpos.le]
    exact mul_le_mul_of_nonneg_left (Real.sqrt_le_sqrt (by linarith only [hw, hM])) hc.le

/-- If the rearrangement has a finite right limit, its height is controlled by
the total mass and the central value of the normalized reference profile. -/
theorem Comparison.height_le (h : Comparison p e K) {A : ℝ}
    (hlim : Tendsto p (𝓝[>] 0) (𝓝 A)) (he0 : 0 < e 0)
    (hnorm : (∫ s in (0 : ℝ)..1, e s ^ 2) = 1)
    (hint : IntervalIntegrable (fun s => p s ^ 2) volume 0 1)
    (hmass : (∫ s in (0 : ℝ)..1, p s ^ 2) ≤ M) :
    A ≤ Real.sqrt M * e 0 := by
  have hA : 0 ≤ A := by
    apply ge_of_tendsto hlim
    filter_upwards [Ioo_mem_nhdsGT (zero_lt_one : (0 : ℝ) < 1)] with y hy
    exact h.p_nonneg y hy
  have he := (h.e_cont.continuousWithinAt
    (left_mem_Icc.mpr zero_le_one)).mono_of_mem_nhdsWithin (Icc_mem_nhdsGT zero_lt_one)
  rw [← div_le_iff₀ he0]
  apply Real.le_sqrt_of_sq_le
  have hie : IntervalIntegrable (fun s => e s ^ 2) volume 0 1 :=
    (h.e_cont.pow 2).intervalIntegrable_of_Icc zero_le_one
  calc
    _ = ∫ s in (0 : ℝ)..1, (A / e 0) ^ 2 * e s ^ 2 := by
      rw [intervalIntegral.integral_const_mul, hnorm, mul_one]
    _ ≤ ∫ s in (0 : ℝ)..1, p s ^ 2 := by
      apply intervalIntegral.integral_mono_on_of_le_Ioo zero_le_one (hie.const_mul _) hint
      intro y hy
      have hl : A / e 0 ≤ p y / e y := by
        apply le_of_tendsto (hlim.div he.tendsto he0.ne')
        filter_upwards [Ioo_mem_nhdsGT hy.1] with z hz
        exact h.ratio_mono ⟨hz.1, hz.2.trans hy.2⟩ hy hz.2.le
      rw [← mul_pow]
      exact (sq_le_sq₀ (mul_nonneg (div_nonneg hA he0.le) (h.e_pos _ hy).le)
        (h.p_nonneg _ hy)).mpr ((le_div_iff₀ (h.e_pos _ hy)).mp hl)
    _ ≤ _ := hmass

end InverseScattering.ProjectionProfile
