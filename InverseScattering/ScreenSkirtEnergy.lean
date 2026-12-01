module

public import InverseScattering.RadialCollarPoincare
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-! # The one-ended radial energy bound for a cylindrical skirt -/

public section

set_option autoImplicit false

namespace InverseScattering

open MeasureTheory Set Filter
open scoped Interval InnerProductSpace Topology

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

/-- A nonpositive logarithmic derivative gives the radial Poincaré estimate with
a zero trace at the outer end and free trace at the inner end. -/
theorem screenSkirt_poincare_of_riccati {a b q : ℝ} (ha : 0 ≤ a) (hab : a ≤ b)
    {f g : ℝ → E} {p p' : ℝ → ℝ}
    (hfb : f b = 0) (hpa : p a = 0)
    (hf : ∀ x ∈ Icc a b, HasDerivAt f (g x) x) (hg : ContinuousOn g (Icc a b))
    (hp : ∀ x ∈ Icc a b, HasDerivAt p (p' x) x) (hp' : ContinuousOn p' (Icc a b))
    (hpnonpos : ∀ x ∈ Icc a b, p x ≤ 0)
    (hriccati : ∀ x ∈ Icc a b, p' x + p x ^ 2 = -q ^ 2) :
    q ^ 2 * (∫ x in a..b, x * ‖f x‖ ^ 2) ≤ ∫ x in a..b, x * ‖g x‖ ^ 2 := by
  have hfc : ContinuousOn f (Icc a b) :=
    fun x hx => (hf x hx).continuousAt.continuousWithinAt
  have hpc : ContinuousOn p (Icc a b) :=
    fun x hx => (hp x hx).continuousAt.continuousWithinAt
  let W := fun x => (p x + x * p' x) * ‖f x‖ ^ 2 + (x * p x) * (2 * ⟪f x, g x⟫_ℝ)
  let K := fun x => x * ‖g x - p x • f x‖ ^ 2 - p x * ‖f x‖ ^ 2
  have hWi : IntervalIntegrable W volume a b :=
    (((hpc.add (continuousOn_id.mul hp')).mul (hfc.norm.pow 2)).add
      ((continuousOn_id.mul hpc).mul
        (continuousOn_const.mul (hfc.inner hg)))).intervalIntegrable_of_Icc hab
  have hKi : IntervalIntegrable K volume a b :=
    ((continuousOn_id.mul ((hg.sub (hpc.smul hfc)).norm.pow 2)).sub
      (hpc.mul (hfc.norm.pow 2))).intervalIntegrable_of_Icc hab
  have hWint : (∫ x in a..b, W x) = 0 := by
    have hd (x : ℝ) (hx : x ∈ uIcc a b) :
        HasDerivAt (fun t => t * p t * ‖f t‖ ^ 2) (W x) x := by
      rw [uIcc_of_le hab] at hx
      change HasDerivAt ((id * p) * fun t => ‖f t‖ ^ 2) (W x) x
      simpa only [W, Pi.mul_apply, id_eq, one_mul] using
        (((hasDerivAt_id x).mul (hp x hx)).mul (hf x hx).norm_sq)
    rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hd hWi]
    simp [hpa, hfb]
  have hId (x : ℝ) (hx : x ∈ Icc a b) :
      x * ‖g x‖ ^ 2 - q ^ 2 * (x * ‖f x‖ ^ 2) = W x + K x := by
    dsimp only [W, K]
    rw [norm_sub_sq_real, real_inner_smul_right, real_inner_comm (g x) (f x),
      norm_smul, Real.norm_eq_abs, mul_pow, sq_abs]
    linear_combination -(x * ‖f x‖ ^ 2) * hriccati x hx
  have hgi : IntervalIntegrable (fun x => x * ‖g x‖ ^ 2) volume a b :=
    (continuousOn_id.mul (hg.norm.pow 2)).intervalIntegrable_of_Icc hab
  have hfi : IntervalIntegrable (fun x => x * ‖f x‖ ^ 2) volume a b :=
    (continuousOn_id.mul (hfc.norm.pow 2)).intervalIntegrable_of_Icc hab
  have hIntegral : (∫ x in a..b, x * ‖g x‖ ^ 2 - q ^ 2 * (x * ‖f x‖ ^ 2)) =
      ∫ x in a..b, W x + K x :=
    intervalIntegral.integral_congr fun x hx => hId x (by simpa only [uIcc_of_le hab] using hx)
  rw [intervalIntegral.integral_sub hgi (hfi.const_mul _), intervalIntegral.integral_const_mul,
    intervalIntegral.integral_add hWi hKi, hWint, zero_add] at hIntegral
  apply sub_nonneg.mp (hIntegral.trans_ge (intervalIntegral.integral_nonneg hab _))
  intro x hx
  exact sub_nonneg.mpr ((mul_nonpos_of_nonpos_of_nonneg (hpnonpos x hx) (sq_nonneg _)).trans
    (mul_nonneg (ha.trans hx.1) (sq_nonneg _)))

/-- The weighted one-ended interval bound for every subcritical frequency. -/
theorem screenSkirt_poincare_of_mul_length_lt_pi_div_two {a b q : ℝ}
    (ha : 0 ≤ a) (hab : a ≤ b) (hq : 0 ≤ q) (hgap : q * (b - a) < Real.pi / 2)
    {f g : ℝ → E} (hfb : f b = 0)
    (hf : ∀ x ∈ Icc a b, HasDerivAt f (g x) x) (hg : ContinuousOn g (Icc a b)) :
    q ^ 2 * (∫ x in a..b, x * ‖f x‖ ^ 2) ≤ ∫ x in a..b, x * ‖g x‖ ^ 2 := by
  let θ (x : ℝ) := q * (x - a)
  let p (x : ℝ) := -q * Real.tan (θ x)
  let p' (x : ℝ) := -q ^ 2 * (1 + Real.tan (θ x) ^ 2)
  have hθlo (x : ℝ) (hx : x ∈ Icc a b) : 0 ≤ θ x :=
    mul_nonneg hq (sub_nonneg.mpr hx.1)
  have hθhi (x : ℝ) (hx : x ∈ Icc a b) : θ x < Real.pi / 2 :=
    (mul_le_mul_of_nonneg_left (sub_le_sub_right hx.2 a) hq).trans_lt hgap
  have hcos (x : ℝ) (hx : x ∈ Icc a b) : 0 < Real.cos (θ x) :=
    Real.cos_pos_of_mem_Ioo
      ⟨(neg_neg_of_pos (half_pos Real.pi_pos)).trans_le (hθlo x hx), hθhi x hx⟩
  have hθ (x : ℝ) : HasDerivAt θ q x := by
    simpa only [θ, id_eq, mul_one] using
      ((hasDerivAt_id x).sub_const a).const_mul q
  have htan (x : ℝ) (hx : x ∈ Icc a b) :
      HasDerivAt (fun t => Real.tan (θ t))
        ((1 + Real.tan (θ x) ^ 2) * q) x := by
    have heq : 1 / Real.cos (θ x) ^ 2 = 1 + Real.tan (θ x) ^ 2 :=
      (div_eq_iff (pow_ne_zero _ (hcos x hx).ne')).2
        (Real.one_add_tan_sq_mul_cos_sq_eq_one (hcos x hx).ne').symm
    simpa only [heq, Function.comp_def] using
      (Real.hasDerivAt_tan (hcos x hx).ne').comp x (hθ x)
  have hp (x : ℝ) (hx : x ∈ Icc a b) : HasDerivAt p (p' x) x := by
    apply ((htan x hx).const_mul (-q)).congr_deriv
    dsimp only [p']
    ring
  have htc : ContinuousOn (fun t => Real.tan (θ t)) (Icc a b) :=
    fun x hx => (htan x hx).continuousAt.continuousWithinAt
  have hpc' : ContinuousOn p' (Icc a b) :=
    continuousOn_const.mul (continuousOn_const.add (htc.pow 2))
  refine screenSkirt_poincare_of_riccati ha hab hfb (by simp [p, θ]) hf hg hp hpc' ?_ ?_
  · intro x hx
    have hs : 0 ≤ Real.sin (θ x) :=
      Real.sin_nonneg_of_nonneg_of_le_pi (hθlo x hx) (by linarith [hθhi x hx, Real.pi_pos])
    exact mul_nonpos_of_nonpos_of_nonneg (neg_nonpos.mpr hq)
      (by rw [Real.tan_eq_sin_div_cos]; exact div_nonneg hs (hcos x hx).le)
  · intro x hx
    dsimp only [p, p']
    ring

/-- The endpoint constant obtained from the positive cosine comparison. -/
theorem screenSkirt_poincare_mixed {a b : ℝ} (ha : 0 ≤ a) (hab : a < b)
    {f g : ℝ → E} (hfb : f b = 0)
    (hf : ∀ x ∈ Icc a b, HasDerivAt f (g x) x) (hg : ContinuousOn g (Icc a b)) :
    ((Real.pi / 2) / (b - a)) ^ 2 * (∫ x in a..b, x * ‖f x‖ ^ 2) ≤
      ∫ x in a..b, x * ‖g x‖ ^ 2 := by
  let q₀ := (Real.pi / 2) / (b - a)
  have hs : 0 < b - a := sub_pos.mpr hab
  have hq₀ : 0 < q₀ := div_pos (half_pos Real.pi_pos) hs
  have hlim : Tendsto (fun q => q ^ 2 * (∫ x in a..b, x * ‖f x‖ ^ 2))
      (𝓝[<] q₀) (𝓝 (q₀ ^ 2 * (∫ x in a..b, x * ‖f x‖ ^ 2))) :=
    ((continuousAt_id.pow 2).mul_const _).continuousWithinAt
  apply le_of_tendsto hlim
  filter_upwards [self_mem_nhdsWithin, mem_nhdsWithin_of_mem_nhds (Ioi_mem_nhds hq₀)]
    with q hlo hhi
  exact screenSkirt_poincare_of_mul_length_lt_pi_div_two ha hab.le hhi.le
    ((lt_div_iff₀ hs).1 hlo) hfb hf hg

end InverseScattering
