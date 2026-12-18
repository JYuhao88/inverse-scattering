module

public import Mathlib.MeasureTheory.Integral.IntervalIntegral.AbsolutelyContinuousFun
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Arctan
import Mathlib.MeasureTheory.Integral.IntervalIntegral.LebesgueDifferentiationThm
import Mathlib.Analysis.SpecialFunctions.Trigonometric.ArctanDeriv
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # A weighted square identity on a line segment

The phase field satisfies a Riccati equation almost everywhere. The boundary term
is explicit, so the argument works for absolutely continuous real slices before
imposing their zero endpoint values. -/

public section

open MeasureTheory Set Real

set_option autoImplicit false

namespace InverseScattering.PhaseLine

variable {u h r : ℝ → ℝ} {l t a b : ℝ}

/-- For positive frequency the equation itself implies integrability of the weight. -/
theorem weight_integrable (ha : 0 < a) (hh : AbsolutelyContinuousOnInterval h l t)
    (hode : ∀ᵐ x, x ∈ uIcc l t → deriv h x = -r x * (a ^ 2 + h x ^ 2)) :
    IntervalIntegrable r volume l t := by
  have hn (x : ℝ) : a ^ 2 + h x ^ 2 ≠ 0 :=
    (add_pos_of_pos_of_nonneg (sq_pos_of_pos ha) (sq_nonneg _)).ne'
  have hc : ContinuousOn (fun x => (a ^ 2 + h x ^ 2)⁻¹) (uIcc l t) :=
    (continuousOn_const.add (hh.continuousOn.pow 2)).inv₀ fun x _ => hn x
  apply (hh.intervalIntegrable_deriv.neg.mul_continuousOn hc).congr_ae
  rw [Filter.EventuallyEq, ae_restrict_iff' measurableSet_uIoc]
  filter_upwards [hode] with x hx hx'
  change -deriv h x * (a ^ 2 + h x ^ 2)⁻¹ = r x
  rw [hx (uIoc_subset_uIcc hx'), neg_mul (r x), neg_neg, mul_assoc, mul_inv_cancel₀ (hn x),
    mul_one]

/-- Exact identity with the endpoint contribution of the derivative of h u². -/
theorem square_identity (ha : 0 < a) (hu : AbsolutelyContinuousOnInterval u l t)
    (hD : IntervalIntegrable (fun x => deriv u x ^ 2) volume l t)
    (hh : AbsolutelyContinuousOnInterval h l t)
    (hode : ∀ᵐ x, x ∈ uIcc l t → deriv h x = -r x * (a ^ 2 + h x ^ 2)) :
    (∫ x in l..t, deriv u x ^ 2 + (b ^ 2 - (a ^ 2 + b ^ 2) * r x) * u x ^ 2) -
        (h t * u t ^ 2 - h l * u l ^ 2) =
      ∫ x in l..t, (deriv u x - h x * u x) ^ 2 +
        (1 - r x) * (b ^ 2 - h x ^ 2) * u x ^ 2 := by
  have hr := weight_integrable ha hh hode
  have hv : IntervalIntegrable (fun x => b ^ 2 - (a ^ 2 + b ^ 2) * r x) volume l t :=
    intervalIntegrable_const.sub (hr.const_mul _)
  have he : IntervalIntegrable
      (fun x => deriv u x ^ 2 + (b ^ 2 - (a ^ 2 + b ^ 2) * r x) * u x ^ 2) volume l t :=
    hD.add (hv.mul_continuousOn (hu.continuousOn.pow 2))
  have hg := hh.fun_mul (hu.fun_mul hu)
  rw [sq (u t), sq (u l), ← hg.integral_deriv_eq_sub,
    ← intervalIntegral.integral_sub he hg.intervalIntegrable_deriv]
  apply intervalIntegral.integral_congr_ae
  filter_upwards [hu.ae_differentiableAt, hh.ae_differentiableAt, hode] with x ux hx ox hx'
  have hm := uIoc_subset_uIcc hx'
  have du := (ux hm).hasDerivAt
  rw [((hx hm).hasDerivAt.fun_mul (du.fun_mul du)).deriv, ox hm]
  ring

/-- The Dirichlet quadratic form is nonnegative. Only the upper bound on the
weight is needed once the bounded phase field is available. -/
theorem energy_nonneg (hlt : l ≤ t) (ha : 0 < a)
    (hu : AbsolutelyContinuousOnInterval u l t) (hl : u l = 0) (ht : u t = 0)
    (hD : IntervalIntegrable (fun x => deriv u x ^ 2) volume l t)
    (hh : AbsolutelyContinuousOnInterval h l t)
    (hb : ∀ x ∈ uIcc l t, |h x| ≤ b)
    (hr : ∀ᵐ x, x ∈ uIcc l t → r x ≤ 1)
    (hode : ∀ᵐ x, x ∈ uIcc l t → deriv h x = -r x * (a ^ 2 + h x ^ 2)) :
    0 ≤ ∫ x in l..t, deriv u x ^ 2 + (b ^ 2 - (a ^ 2 + b ^ 2) * r x) * u x ^ 2 := by
  have hid := square_identity (b := b) ha hu hD hh hode
  simp only [hl, ht, zero_pow (by decide : 2 ≠ 0), mul_zero, sub_zero] at hid
  rw [hid]
  apply intervalIntegral.integral_nonneg_of_ae_restrict hlt
  rw [Filter.EventuallyLE, ae_restrict_iff' measurableSet_Icc]
  filter_upwards [hr] with x rx hx
  have hm := Icc_subset_uIcc hx
  have hhx : h x ^ 2 ≤ b ^ 2 := sq_le_sq.mpr ((hb x hm).trans (le_abs_self _))
  exact add_nonneg (sq_nonneg _)
    (mul_nonneg (mul_nonneg (sub_nonneg.mpr (rx hm)) (sub_nonneg.mpr hhx)) (sq_nonneg _))

private theorem phase_mem {z : ℝ} (hz : z ∈ Icc (-(arctan (b / a))) (arctan (b / a))) :
    z ∈ Ioo (-(π / 2)) (π / 2) :=
  ⟨(neg_lt_neg (arctan_lt_pi_div_two _)).trans_le hz.1,
    hz.2.trans_lt (arctan_lt_pi_div_two _)⟩

/-- The phase bound keeps the tangent below the prescribed amplitude. -/
theorem tan_bound {z : ℝ} (ha : 0 < a)
    (hz : z ∈ Icc (-(arctan (b / a))) (arctan (b / a))) : |(-a) * tan z| ≤ b := by
  have ht : tan z ≤ b / a := (strictMonoOn_tan.monotoneOn
    (phase_mem hz) (arctan_mem_Ioo _) hz.2).trans_eq (tan_arctan _)
  have hn : -z ∈ Icc (-(arctan (b / a))) (arctan (b / a)) :=
    ⟨neg_le_neg hz.2, neg_le.mp hz.1⟩
  have hs : tan (-z) ≤ b / a := (strictMonoOn_tan.monotoneOn
    (phase_mem hn) (arctan_mem_Ioo _) hn.2).trans_eq (tan_arctan _)
  rw [tan_neg] at hs
  rw [abs_mul, abs_neg, abs_of_pos ha, mul_comm]
  exact (le_div_iff₀ ha).mp (abs_le.mpr ⟨neg_le.mp hs, ht⟩)

/-- A bounded mass of a weight between zero and one gives the Dirichlet estimate
directly, via the tangent of the centered cumulative mass. -/
theorem energy_nonneg_of_mass (hlt : l ≤ t) (ha : 0 < a)
    (hu : AbsolutelyContinuousOnInterval u l t) (hl : u l = 0) (ht : u t = 0)
    (hD : IntervalIntegrable (fun x => deriv u x ^ 2) volume l t)
    (hi : IntervalIntegrable r volume l t)
    (hr : ∀ᵐ x, x ∈ uIcc l t → r x ∈ Icc (0 : ℝ) 1)
    (hm : a * (∫ x in l..t, r x) / 2 ≤ arctan (b / a)) :
    0 ≤ ∫ x in l..t, deriv u x ^ 2 + (b ^ 2 - (a ^ 2 + b ^ 2) * r x) * u x ^ 2 := by
  let R (x : ℝ) := ∫ y in l..x, r y
  let z (x : ℝ) := a * (R x - R t / 2)
  let J := Icc (-(arctan (b / a))) (arctan (b / a))
  change a * R t / 2 ≤ arctan (b / a) at hm
  have hr0 : 0 ≤ᵐ[volume.restrict (Ioc l t)] r := by
    rw [Filter.EventuallyLE, ae_restrict_iff' measurableSet_Ioc]
    filter_upwards [hr] with x hx hx'
    exact (hx (Icc_subset_uIcc (Ioc_subset_Icc_self hx'))).1
  have hz : MapsTo z (uIcc l t) J := by
    intro x hx
    rw [uIcc_of_le hlt] at hx
    have h1 : 0 ≤ R x := by
      apply intervalIntegral.integral_nonneg_of_ae_restrict hx.1
      rw [Filter.EventuallyLE, ae_restrict_iff' measurableSet_Icc]
      filter_upwards [hr] with y hy hy'
      exact (hy (Icc_subset_uIcc ⟨hy'.1, hy'.2.trans hx.2⟩)).1
    have h2 : R x ≤ R t := intervalIntegral.integral_mono_interval le_rfl hx.1 hx.2 hr0 hi
    change a * (R x - R t / 2) ∈ Icc _ _
    constructor
    · linarith only [hm, mul_nonneg ha.le h1]
    · linarith only [hm, mul_le_mul_of_nonneg_left h2 ha.le]
  have hc : ContDiffOn ℝ 1 tan J :=
    fun _ hx => (contDiffAt_tan.mpr (cos_pos_of_mem_Ioo (phase_mem hx)).ne').contDiffWithinAt
  obtain ⟨_, hLip⟩ := hc.exists_lipschitzOnWith one_ne_zero (convex_Icc _ _) isCompact_Icc
  have hR : AbsolutelyContinuousOnInterval R l t :=
    hi.absolutelyContinuousOnInterval_intervalIntegral (c := l) (by simp)
  have hcst : AbsolutelyContinuousOnInterval (fun _ => R t / 2) l t :=
    contDiffOn_const.absolutelyContinuousOnInterval
  have hzAC : AbsolutelyContinuousOnInterval z l t := (hR.sub hcst).const_mul a
  have hh : AbsolutelyContinuousOnInterval (fun x => (-a) * tan (z x)) l t :=
    (hLip.comp_absolutelyContinuousOnInterval hz hzAC).const_mul (-a)
  refine energy_nonneg hlt ha hu hl ht hD hh (fun _ hx => tan_bound ha (hz hx)) ?_ ?_
  · filter_upwards [hr] with x hx hx'
    exact (hx hx').2
  filter_upwards [hi.ae_hasDerivAt_integral] with x dx hx
  have dz : HasDerivAt z (a * r x) x :=
    ((dx hx l (by simp)).sub_const (R t / 2)).const_mul a
  have hcos := (cos_pos_of_mem_Ioo (phase_mem (hz hx))).ne'
  have dt : HasDerivAt (fun y => (-a) * tan (z y))
      ((-a) * (1 / cos (z x) ^ 2 * (a * r x))) x :=
    ((hasDerivAt_tan hcos).comp x dz).const_mul (-a)
  rw [dt.deriv, one_div, ← inv_one_add_tan_sq hcos, inv_inv]
  ring

end InverseScattering.PhaseLine
