module

public import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
public import Mathlib.MeasureTheory.Integral.DominatedConvergence
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-! # Two axial heights distinguish two atoms over a transverse projection -/

public section

set_option autoImplicit false

namespace InverseScattering

open Filter MeasureTheory Set Topology
open scoped BigOperators

/-- The determinant of the two exponential rows at opposite imaginary heights
is nonzero when the two real axial components are different. -/
theorem poleAxialWeights_det_ne_zero {h a b : ℝ} (hh : h ≠ 0) (hab : a ≠ b) :
    (Real.exp (-h * a) : ℂ) * (Real.exp (h * b) : ℂ) -
      (Real.exp (-h * b) : ℂ) * (Real.exp (h * a) : ℂ) ≠ 0 := by
  intro heq
  have hR := congrArg Complex.re (sub_eq_zero.mp heq)
  simp only [← Complex.ofReal_mul, Complex.ofReal_re, ← Real.exp_add] at hR
  have hp := Real.exp_injective hR
  have hz : h * (a - b) = 0 := by linear_combination -hp / 2
  exact hab (sub_eq_zero.mp ((mul_eq_zero.mp hz).resolve_left hh))

/-- The two limiting pole equations determine both complex amplitudes. -/
theorem poleAxialWeights_eq_zero {h a b : ℝ} (hh : h ≠ 0) (hab : a ≠ b) {p q : ℂ}
    (hplus : (Real.exp (-h * a) : ℂ) * p + (Real.exp (-h * b) : ℂ) * q = 0)
    (hminus : (Real.exp (h * a) : ℂ) * p + (Real.exp (h * b) : ℂ) * q = 0) :
    p = 0 ∧ q = 0 := by
  have hp : p = 0 := by
    refine (mul_eq_zero.mp ?_).resolve_left (poleAxialWeights_det_ne_zero hh hab)
    linear_combination (Real.exp (h * b) : ℂ) * hplus - (Real.exp (-h * b) : ℂ) * hminus
  have hq : q = 0 := by
    rw [hp, mul_zero, zero_add] at hplus
    exact (mul_eq_zero.mp hplus).resolve_left
      (Complex.ofReal_ne_zero.mpr (Real.exp_ne_zero _))
  exact ⟨hp, hq⟩

/-- Evaluating a physical complex exponential at imaginary axial height. -/
theorem poleAxialWeight_at_imaginary (k H a : ℝ) :
    Complex.exp (Complex.I * (k : ℂ) * (Complex.I * (H : ℂ)) * (a : ℂ)) =
      (Real.exp (-(k * H) * a) : ℂ) := by
  rw [Complex.ofReal_exp]
  congr 1
  push_cast
  calc
    _ = (Complex.I * Complex.I) * ((k : ℂ) * (H : ℂ) * (a : ℂ)) := by ring
    _ = _ := by rw [Complex.I_mul_I, neg_one_mul, neg_mul]

/-- The two physical equations at opposite imaginary axial heights. -/
theorem poleAxialWeights_physical_eq_zero {k H a b : ℝ}
    (hk : k ≠ 0) (hH : H ≠ 0) (hab : a ≠ b) {p q : ℂ}
    (hplus : Complex.exp (Complex.I * (k : ℂ) * (Complex.I * (H : ℂ)) * (a : ℂ)) * p +
      Complex.exp (Complex.I * (k : ℂ) * (Complex.I * (H : ℂ)) * (b : ℂ)) * q = 0)
    (hminus : Complex.exp (Complex.I * (k : ℂ) * (Complex.I * ((-H : ℝ) : ℂ)) * (a : ℂ)) * p +
      Complex.exp (Complex.I * (k : ℂ) * (Complex.I * ((-H : ℝ) : ℂ)) * (b : ℂ)) * q = 0) :
    p = 0 ∧ q = 0 := by
  apply poleAxialWeights_eq_zero (mul_ne_zero hk hH) hab
  · simpa only [poleAxialWeight_at_imaginary] using hplus
  · simpa only [poleAxialWeight_at_imaginary, mul_neg, neg_neg] using hminus

/-- A nonzero transverse frequency contributes at most two inverse-frequency
units to any finite Cesàro numerator. -/
theorem poleAxialWeights_interval_oscillation_bound {ω : ℝ} (hω : ω ≠ 0) (T : ℝ) :
    ‖∫ t : ℝ in (0 : ℝ)..T, Complex.exp (((ω : ℂ) * Complex.I) * (t : ℂ))‖ ≤
      2 / |ω| := by
  have hcoef : (ω : ℂ) * Complex.I ≠ 0 :=
    mul_ne_zero (Complex.ofReal_ne_zero.mpr hω) Complex.I_ne_zero
  rw [integral_exp_mul_complex hcoef, norm_div, norm_mul, Complex.norm_I, mul_one,
    Complex.norm_real]
  refine div_le_div_of_nonneg_right ?_ (abs_nonneg _)
  have ht : ‖Complex.exp (((ω : ℂ) * Complex.I) * (T : ℂ))‖ = 1 := by
    convert Complex.norm_exp_ofReal_mul_I (ω * T) using 3
    push_cast
    ring
  have hz : ‖Complex.exp (((ω : ℂ) * Complex.I) * ((0 : ℝ) : ℂ))‖ = 1 := by simp
  calc
    _ ≤ _ + _ := norm_sub_le _ _
    _ = 2 := by rw [ht, hz]; norm_num

/-- The continuous Cesàro average isolates the zero transverse frequency. -/
theorem poleAxialWeights_tendsto_oscillatory_average (ω : ℝ) :
    Tendsto (fun T : ℝ =>
      (∫ t : ℝ in (0 : ℝ)..T, Complex.exp (((ω : ℂ) * Complex.I) * (t : ℂ))) /
        (T : ℂ)) atTop (𝓝 (if ω = 0 then 1 else 0)) := by
  by_cases hω : ω = 0
  · simp only [hω, Complex.ofReal_zero, zero_mul, Complex.exp_zero]
    apply tendsto_const_nhds.congr'
    filter_upwards [eventually_gt_atTop (0 : ℝ)] with T hT
    simp [hT.ne']
  · rw [ite_eq_right hω]
    rw [Metric.tendsto_nhds]
    intro ε hε
    filter_upwards [eventually_gt_atTop (0 : ℝ),
      eventually_gt_atTop ((2 / |ω|) / ε)] with T hT hlarge
    rw [dist_zero_right, norm_div, Complex.norm_real, Real.norm_of_nonneg hT.le]
    apply (div_lt_iff₀ hT).2
    exact (poleAxialWeights_interval_oscillation_bound hω T).trans_lt
      ((div_lt_iff₀ hε).1 hlarge |>.trans_eq (mul_comm T ε))

/-- Demodulated Cesàro averages of finitely many weighted atoms converge to
the total weight at the selected projected frequency, including collisions. -/
theorem poleAxialWeights_tendsto_finite_atom_average {J : Type*}
    (atoms : Finset J) (frequency : J → ℝ) (weight : J → ℂ) (ω : ℝ) :
    Tendsto (fun T : ℝ => ∑ j ∈ atoms,
      weight j * ((∫ t : ℝ in (0 : ℝ)..T,
        Complex.exp ((((frequency j - ω : ℝ) : ℂ) * Complex.I) * (t : ℂ))) /
          (T : ℂ))) atTop (𝓝 (∑ j ∈ atoms, if frequency j = ω then weight j else 0)) := by
  refine tendsto_finsetSum atoms fun j _ => ?_
  have h := (poleAxialWeights_tendsto_oscillatory_average (frequency j - ω)).const_mul (weight j)
  by_cases heq : frequency j = ω <;> simpa [sub_eq_zero, heq] using h

/-- A nonnegative nondecreasing cumulative quantity cannot be dominated by
its own Volterra integral against a nonnegative integrable kernel. -/
theorem poleAxialWeights_zero_of_monotone_volterra {T : ℝ} (hT : 0 ≤ T)
    {F q : ℝ → ℝ}
    (hmono : MonotoneOn F (Icc 0 T)) (hnonneg : ∀ x ∈ Icc 0 T, 0 ≤ F x)
    (hq : IntervalIntegrable q volume 0 T) (hqn : ∀ x ∈ Icc 0 T, 0 ≤ q x)
    (hineq : ∀ x ∈ Icc 0 T, F x ≤ ∫ u in (0 : ℝ)..x, q u * F u) :
    ∀ x ∈ Icc 0 T, F x = 0 := by
  have hMF : AEMeasurable F (volume.restrict (uIoc 0 T)) := by
    apply aemeasurable_restrict_of_monotoneOn measurableSet_uIoc
    rw [uIoc_of_le hT]
    exact hmono.mono Ioc_subset_Icc_self
  have hprod : IntervalIntegrable (fun x => q x * F x) volume 0 T := by
    refine (hq.mul_const (F T)).mono_fun
      (hq.def'.aemeasurable.mul hMF).aestronglyMeasurable ?_
    rw [uIoc_of_le hT]
    filter_upwards [ae_restrict_mem measurableSet_Ioc] with x hx
    have hxI : x ∈ Icc 0 T := ⟨hx.1.le, hx.2⟩
    have hTI : T ∈ Icc 0 T := ⟨hT, le_rfl⟩
    change ‖q x * F x‖ ≤ ‖q x * F T‖
    rw [Real.norm_of_nonneg (mul_nonneg (hqn x hxI) (hnonneg x hxI)),
      Real.norm_of_nonneg (mul_nonneg (hqn x hxI) (hnonneg T hTI))]
    exact mul_le_mul_of_nonneg_left (hmono hxI hTI hx.2) (hqn x hxI)
  let Z : Set ℝ := {x | x ∈ Icc 0 T ∧ F x = 0}
  have h0 : (0 : ℝ) ∈ Icc 0 T := ⟨le_rfl, hT⟩
  have hz0 : (0 : ℝ) ∈ Z := ⟨h0, le_antisymm (by simpa using hineq 0 h0) (hnonneg 0 h0)⟩
  have hne : Z.Nonempty := ⟨0, hz0⟩
  have hbounded : BddAbove Z := ⟨T, fun _ hx => hx.1.2⟩
  let b := sSup Z
  have hb : b ∈ Icc 0 T := ⟨le_csSup hbounded hz0, csSup_le hne (fun _ hx => hx.1.2)⟩
  have hbelow {x : ℝ} (hx : 0 ≤ x) (hxb : x < b) : F x = 0 := by
    obtain ⟨z, hz, hxz⟩ := exists_lt_of_lt_csSup hne hxb
    have hI : x ∈ Icc 0 T := ⟨hx, hxb.le.trans hb.2⟩
    exact le_antisymm (hz.2 ▸ hmono hI hz.1 hxz.le) (hnonneg x hI)
  have hintegral : (∫ x in (0 : ℝ)..b, q x * F x) = 0 := by
    trans ∫ _x in (0 : ℝ)..b, (0 : ℝ)
    · apply intervalIntegral.integral_congr_Ioo_of_le hb.1
      intro x hx
      change q x * F x = 0
      rw [hbelow hx.1.le hx.2, mul_zero]
    · simp
  have hbZero : F b = 0 := le_antisymm (hintegral ▸ hineq b hb) (hnonneg b hb)
  have hbEq : b = T := by
    by_contra! hne'
    have hbLt : b < T := lt_of_le_of_ne hb.2 hne'
    have hc : ContinuousOn (fun t => ∫ x in b..t, q x) (Icc 0 T) := by
      rw [← uIcc_of_le hT]
      exact intervalIntegral.continuousOn_primitive_interval' hq (uIcc_of_le hT ▸ hb)
    obtain ⟨δ, hδ, hδSmall⟩ :=
      Metric.continuousWithinAt_iff.mp (hc b hb) 1 zero_lt_one
    let t := min T (b + δ / 2)
    have hbt : b < t := lt_min hbLt (by linarith)
    have ht : t ∈ Icc 0 T := ⟨hb.1.trans hbt.le, min_le_left ..⟩
    have hdist : dist t b < δ := by
      rw [Real.dist_eq, abs_of_nonneg (sub_nonneg.mpr hbt.le)]
      have hm : t ≤ b + δ / 2 := min_le_right ..
      linarith only [hm, hδ]
    have hqSmall : (∫ x in b..t, q x) < 1 := by
      have hh := hδSmall ht hdist
      simpa only [intervalIntegral.integral_same, dist_zero_right, Real.norm_eq_abs]
        using (lt_of_le_of_lt (le_abs_self _) (by simpa using hh))
    have subProd {l r : ℝ} (hl : 0 ≤ l) (hlr : l ≤ r) (hr : r ≤ T) :
        IntervalIntegrable (fun x => q x * F x) volume l r := by
      apply hprod.mono_set
      rw [uIcc_of_le hT, uIcc_of_le hlr]
      exact Icc_subset_Icc hl hr
    have hqbt : IntervalIntegrable q volume b t := by
      apply hq.mono_set
      rw [uIcc_of_le hT, uIcc_of_le hbt.le]
      exact Icc_subset_Icc hb.1 ht.2
    have hcontract : F t ≤ (∫ x in b..t, q x) * F t := by
      calc
        F t ≤ ∫ x in (0 : ℝ)..t, q x * F x := hineq t ht
        _ = ∫ x in b..t, q x * F x := by
          rw [← intervalIntegral.integral_add_adjacent_intervals
            (subProd le_rfl hb.1 hb.2) (subProd hb.1 hbt.le ht.2), hintegral, zero_add]
        _ ≤ ∫ x in b..t, q x * F t := by
          apply intervalIntegral.integral_mono_on hbt.le (subProd hb.1 hbt.le ht.2)
            (hqbt.mul_const _)
          intro x hx
          have hxI : x ∈ Icc 0 T := ⟨hb.1.trans hx.1, hx.2.trans ht.2⟩
          exact mul_le_mul_of_nonneg_left (hmono hxI ht hx.2) (hqn x hxI)
        _ = _ := intervalIntegral.integral_mul_const _ _
    have htZero : F t = 0 := by
      apply le_antisymm _ (hnonneg t ht)
      by_contra! hpos
      exact (not_lt_of_ge hcontract) (by simpa using (mul_lt_mul_of_pos_right hqSmall hpos))
    exact (not_lt_of_ge (le_csSup hbounded ⟨ht, htZero⟩)) hbt
  intro x hx
  apply le_antisymm _ (hnonneg x hx)
  have hxB : x ≤ b := hbEq ▸ hx.2
  simpa only [hbZero] using hmono hx hb hxB

/-- The square-root singularity is integrable even when the left endpoint is zero. -/
theorem poleAxialWeights_inv_sqrt_integrable {T : ℝ} (hT : 0 ≤ T) (C : ℝ) :
    IntervalIntegrable (fun x : ℝ => C / √x) volume 0 T := by
  have h : IntervalIntegrable (fun x : ℝ => x ^ (- (1 / 2) : ℝ)) volume 0 T :=
    intervalIntegral.intervalIntegrable_rpow' (by norm_num)
  apply (h.const_mul C).congr
  rw [uIoc_of_le hT]
  intro x hx
  simp [div_eq_mul_inv, Real.sqrt_eq_rpow, Real.rpow_neg hx.1.le]

/-- The exact square-root kernel mass, including an interval starting at zero. -/
theorem poleAxialWeights_integral_inv_sqrt {a b : ℝ} (ha : 0 ≤ a) (hab : a ≤ b) (C : ℝ) :
    (∫ x in a..b, C / √x) = 2 * C * (√b - √a) := by
  calc
    _ = C * (∫ x in a..b, x ^ (- (1 / 2) : ℝ)) := by
      rw [← intervalIntegral.integral_const_mul]
      apply intervalIntegral.integral_congr_Ioo_of_le hab
      intro x hx
      simp [div_eq_mul_inv, Real.sqrt_eq_rpow, Real.rpow_neg (ha.trans hx.1.le)]
    _ = _ := by
      rw [integral_rpow (Or.inl (by norm_num : (-1 : ℝ) < -(1 / 2 : ℝ))),
        Real.sqrt_eq_rpow, Real.sqrt_eq_rpow]
      norm_num
      ring

/-- The singular comparison used after Abel inversion. Monotonicity gives
the needed measurability on the interval. -/
theorem poleAxialWeights_zero_of_singular_volterra {T C : ℝ} (hT : 0 ≤ T) (hC : 0 ≤ C)
    {F : ℝ → ℝ}
    (hmono : MonotoneOn F (Icc 0 T)) (hnonneg : ∀ x ∈ Icc 0 T, 0 ≤ F x)
    (hineq : ∀ x ∈ Icc 0 T, F x ≤ ∫ u in (0 : ℝ)..x, (C / √u) * F u) :
    ∀ x ∈ Icc 0 T, F x = 0 :=
  poleAxialWeights_zero_of_monotone_volterra hT hmono hnonneg
    (poleAxialWeights_inv_sqrt_integrable hT C)
    (fun x _ => div_nonneg hC (Real.sqrt_nonneg x)) hineq

end InverseScattering
