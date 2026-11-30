module

public import Mathlib.Analysis.InnerProductSpace.Calculus
public import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Analysis.InnerProductSpace.Continuous
import Mathlib.Tactic.Linarith

/-! # A pointwise trace estimate from radial interval integrals -/

public section

open MeasureTheory Set
open scoped Interval InnerProductSpace

set_option autoImplicit false

namespace InverseScattering

/-- A bound on the modulus of the derivative controls the oscillation on
any two points of a closed interval. -/
theorem intervalTrace_abs_sub_le {q q' G : ℝ → ℝ} {l r s t : ℝ}
    (hderiv : ∀ u ∈ Icc l r, HasDerivAt q (q' u) u)
    (hcont' : ContinuousOn q' (Icc l r)) (hG : ContinuousOn G (Icc l r))
    (hbound : ∀ u ∈ Icc l r, |q' u| ≤ G u)
    (hs : s ∈ Icc l r) (ht : t ∈ Icc l r) :
    |q s - q t| ≤ ∫ u in l..r, G u := by
  have hnonneg : 0 ≤ᵐ[volume.restrict (Ioc l r)] G :=
    (ae_restrict_mem measurableSet_Ioc).mono fun u hu =>
      (abs_nonneg _).trans (hbound u (Ioc_subset_Icc_self hu))
  have hordered (x y : ℝ) (hx : x ∈ Icc l r) (hy : y ∈ Icc l r) (hxy : x ≤ y) :
      |q y - q x| ≤ ∫ u in l..r, G u := by
    have hsub : Icc x y ⊆ Icc l r := fun _ hu =>
      ⟨hx.1.trans hu.1, hu.2.trans hy.2⟩
    have hint' : IntervalIntegrable q' volume x y :=
      (hcont'.mono hsub).intervalIntegrable_of_Icc hxy
    have hintAbs : IntervalIntegrable (fun u => |q' u|) volume x y :=
      (continuous_abs.comp_continuousOn (hcont'.mono hsub)).intervalIntegrable_of_Icc hxy
    have hint : IntervalIntegrable G volume x y :=
      (hG.mono hsub).intervalIntegrable_of_Icc hxy
    have hFTC : (∫ u in x..y, q' u) = q y - q x := by
      apply intervalIntegral.integral_eq_sub_of_hasDerivAt _ hint'
      rw [uIcc_of_le hxy]
      exact fun u hu => hderiv u (hsub hu)
    calc
      |q y - q x| = |∫ u in x..y, q' u| := by rw [hFTC]
      _ ≤ ∫ u in x..y, |q' u| := intervalIntegral.abs_integral_le_integral_abs hxy
      _ ≤ ∫ u in x..y, G u :=
        intervalIntegral.integral_mono_on hxy hintAbs hint (fun u hu => hbound u (hsub hu))
      _ ≤ ∫ u in l..r, G u :=
        intervalIntegral.integral_mono_interval hx.1 hxy hy.2 hnonneg
          (hG.intervalIntegrable_of_Icc (hx.1.trans hx.2))
  rcases le_total s t with hst | hts
  · rw [abs_sub_comm]
    exact hordered s t hs ht hst
  · exact hordered t s ht hs hts

/-- Averaging the interval oscillation bound controls the value at any
radial sample, with the interval length on both sides. -/
theorem intervalTrace_mul_le {q q' G : ℝ → ℝ} {l r s : ℝ}
    (hderiv : ∀ u ∈ Icc l r, HasDerivAt q (q' u) u)
    (hcont' : ContinuousOn q' (Icc l r)) (hG : ContinuousOn G (Icc l r))
    (hbound : ∀ u ∈ Icc l r, |q' u| ≤ G u) (hs : s ∈ Icc l r) :
    (r - l) * q s ≤ (∫ u in l..r, q u) + (r - l) * (∫ u in l..r, G u) := by
  let A := ∫ u in l..r, G u
  have hlr : l ≤ r := hs.1.trans hs.2
  have hcont : ContinuousOn q (Icc l r) := fun u hu =>
    (hderiv u hu).continuousAt.continuousWithinAt
  have hint : IntervalIntegrable q volume l r := hcont.intervalIntegrable_of_Icc hlr
  have hA : IntervalIntegrable (fun _ => A) volume l r := intervalIntegrable_const
  have hsInt : IntervalIntegrable (fun _ => q s) volume l r := intervalIntegrable_const
  have havg : (∫ _ in l..r, q s) ≤ ∫ t in l..r, q t + A := by
    apply intervalIntegral.integral_mono_on hlr hsInt (hint.add hA)
    intro t ht
    have hosc : |q s - q t| ≤ A := intervalTrace_abs_sub_le hderiv hcont' hG hbound hs ht
    linarith only [(le_abs_self (q s - q t)).trans hosc]
  simpa only [intervalIntegral.integral_add hint hA, intervalIntegral.integral_const,
    smul_eq_mul] using havg

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

private theorem norm_sq_trace_data {f f' : ℝ → E} {l r : ℝ}
    (hderiv : ∀ u ∈ Icc l r, HasDerivAt f (f' u) u)
    (hcont' : ContinuousOn f' (Icc l r)) :
    (∀ u ∈ Icc l r, HasDerivAt (fun v => ‖f v‖ ^ 2) (2 * ⟪f u, f' u⟫_ℝ) u) ∧
    ContinuousOn (fun u => 2 * ⟪f u, f' u⟫_ℝ) (Icc l r) ∧
    ContinuousOn (fun u => 2 * (‖f u‖ * ‖f' u‖)) (Icc l r) ∧
    (∀ u ∈ Icc l r, |2 * ⟪f u, f' u⟫_ℝ| ≤ 2 * (‖f u‖ * ‖f' u‖)) := by
  have hcont : ContinuousOn f (Icc l r) := fun u hu =>
    (hderiv u hu).continuousAt.continuousWithinAt
  refine ⟨fun u hu => (hderiv u hu).norm_sq,
    continuousOn_const.mul (hcont.inner hcont'),
    continuousOn_const.mul (hcont.norm.mul hcont'.norm), fun u _ => ?_⟩
  rw [abs_mul, abs_of_nonneg (by norm_num : (0 : ℝ) ≤ 2)]
  exact mul_le_mul_of_nonneg_left (abs_real_inner_le_norm _ _) (by norm_num)

/-- The norm-square oscillation estimate for a real Hilbert-valued curve.
This applies to complex-valued curves via the real inner product on ℂ. -/
theorem intervalTrace_abs_norm_sq_sub_le {f f' : ℝ → E} {l r s t : ℝ}
    (hderiv : ∀ u ∈ Icc l r, HasDerivAt f (f' u) u)
    (hcont' : ContinuousOn f' (Icc l r)) (hs : s ∈ Icc l r) (ht : t ∈ Icc l r) :
    |‖f s‖ ^ 2 - ‖f t‖ ^ 2| ≤ 2 * (∫ u in l..r, ‖f u‖ * ‖f' u‖) := by
  obtain ⟨hd, hc, hG, hb⟩ := norm_sq_trace_data hderiv hcont'
  have h := intervalTrace_abs_sub_le hd hc hG hb hs ht
  rwa [intervalIntegral.integral_const_mul] at h

/-- The same oscillation estimate can use only the interval between
the two sample points. -/
theorem intervalTrace_abs_norm_sq_sub_le_between {f f' : ℝ → E} {l r s t : ℝ}
    (hderiv : ∀ u ∈ Icc l r, HasDerivAt f (f' u) u)
    (hcont' : ContinuousOn f' (Icc l r)) (hs : s ∈ Icc l r) (ht : t ∈ Icc l r) :
    |‖f s‖ ^ 2 - ‖f t‖ ^ 2| ≤ 2 * (∫ u in min s t..max s t, ‖f u‖ * ‖f' u‖) := by
  have hsub : Icc (min s t) (max s t) ⊆ Icc l r := fun _ hu =>
    ⟨(le_min hs.1 ht.1).trans hu.1, hu.2.trans (max_le hs.2 ht.2)⟩
  exact intervalTrace_abs_norm_sq_sub_le (fun u hu => hderiv u (hsub hu)) (hcont'.mono hsub)
    ⟨min_le_left _ _, le_max_left _ _⟩ ⟨min_le_right _ _, le_max_right _ _⟩

/-- Pointwise norm-square trace estimate in terms of the two radial
integrals. It also covers complex-valued curves, with a real parameter. -/
theorem intervalTrace_mul_norm_sq_le {f f' : ℝ → E} {l r s : ℝ}
    (hderiv : ∀ u ∈ Icc l r, HasDerivAt f (f' u) u)
    (hcont' : ContinuousOn f' (Icc l r)) (hs : s ∈ Icc l r) :
    (r - l) * ‖f s‖ ^ 2 ≤ (∫ u in l..r, ‖f u‖ ^ 2) +
      2 * (r - l) * (∫ u in l..r, ‖f u‖ * ‖f' u‖) := by
  obtain ⟨hd, hc, hG, hb⟩ := norm_sq_trace_data hderiv hcont'
  have h := intervalTrace_mul_le hd hc hG hb hs
  rw [intervalIntegral.integral_const_mul] at h
  convert h using 1
  ring

end InverseScattering
