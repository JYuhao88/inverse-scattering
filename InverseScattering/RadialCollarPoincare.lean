module

public import Mathlib.Analysis.InnerProductSpace.Calculus
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.ArctanDeriv
public import Mathlib.Analysis.Real.Pi.Bounds
public import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-! # Sharp two-ended interval and radial collar Poincaré inequalities -/

public section

set_option autoImplicit false

namespace InverseScattering

open MeasureTheory Set Filter
open scoped Interval Topology InnerProductSpace

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

/-- The positive-comparison square identity, with boundary term discharged
by the actual fundamental theorem of calculus. -/
theorem radialCollar_poincare_of_riccati {a b q : ℝ} (hab : a ≤ b)
    {f g : ℝ → E} {h h' : ℝ → ℝ}
    (hfa : f a = 0) (hfb : f b = 0)
    (hf : ∀ x ∈ Icc a b, HasDerivAt f (g x) x) (hg : ContinuousOn g (Icc a b))
    (hh : ∀ x ∈ Icc a b, HasDerivAt h (h' x) x) (hh' : ContinuousOn h' (Icc a b))
    (hRiccati : ∀ x ∈ Icc a b, h' x + h x ^ 2 = -q ^ 2) :
    q ^ 2 * (∫ x in a..b, ‖f x‖ ^ 2) ≤ ∫ x in a..b, ‖g x‖ ^ 2 := by
  have hfc : ContinuousOn f (Icc a b) :=
    fun x hx => (hf x hx).continuousAt.continuousWithinAt
  have hhc : ContinuousOn h (Icc a b) :=
    fun x hx => (hh x hx).continuousAt.continuousWithinAt
  let W := fun x => h' x * ‖f x‖ ^ 2 + h x * (2 * ⟪f x, g x⟫_ℝ)
  let K := fun x => ‖g x - h x • f x‖ ^ 2
  have hWi : IntervalIntegrable W volume a b :=
    ((hh'.mul (hfc.norm.pow 2)).add
      (hhc.mul (continuousOn_const.mul (hfc.inner hg)))).intervalIntegrable_of_Icc hab
  have hKi : IntervalIntegrable K volume a b :=
    ((hg.sub (hhc.smul hfc)).norm.pow 2).intervalIntegrable_of_Icc hab
  have hWint : (∫ x in a..b, W x) = 0 := by
    have hd (x : ℝ) (hx : x ∈ uIcc a b) :
        HasDerivAt (fun t => h t * ‖f t‖ ^ 2) (W x) x := by
      rw [uIcc_of_le hab] at hx
      change HasDerivAt (h * fun t => ‖f t‖ ^ 2) (W x) x
      simpa only [W] using (hh x hx).mul (hf x hx).norm_sq
    rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hd hWi]
    simp [hfa, hfb]
  have hId (x : ℝ) (hx : x ∈ Icc a b) :
      ‖g x‖ ^ 2 - q ^ 2 * ‖f x‖ ^ 2 = W x + K x := by
    dsimp only [W, K]
    rw [norm_sub_sq_real, real_inner_smul_right, real_inner_comm (g x) (f x),
      norm_smul, Real.norm_eq_abs, mul_pow, sq_abs]
    linear_combination -(‖f x‖ ^ 2) * (hRiccati x hx)
  have hgi : IntervalIntegrable (fun x => ‖g x‖ ^ 2) volume a b :=
    (hg.norm.pow 2).intervalIntegrable_of_Icc hab
  have hfi : IntervalIntegrable (fun x => ‖f x‖ ^ 2) volume a b :=
    (hfc.norm.pow 2).intervalIntegrable_of_Icc hab
  have hIntegral : (∫ x in a..b, ‖g x‖ ^ 2 - q ^ 2 * ‖f x‖ ^ 2) =
      ∫ x in a..b, W x + K x :=
    intervalIntegral.integral_congr fun x hx => hId x (by simpa only [uIcc_of_le hab] using hx)
  rw [intervalIntegral.integral_sub hgi (hfi.const_mul _), intervalIntegral.integral_const_mul,
    intervalIntegral.integral_add hWi hKi, hWint, zero_add] at hIntegral
  exact sub_nonneg.mp (hIntegral.trans_ge (intervalIntegral.integral_nonneg hab
    (fun _ _ => sq_nonneg _)))

/-- A positive cosine comparison gives every subcritical test frequency. -/
theorem radialCollar_poincare_of_mul_length_lt_pi {a b q : ℝ} (hab : a ≤ b)
    (hq : 0 ≤ q) (hgap : q * (b - a) < Real.pi) {f g : ℝ → E}
    (hfa : f a = 0) (hfb : f b = 0)
    (hf : ∀ x ∈ Icc a b, HasDerivAt f (g x) x) (hg : ContinuousOn g (Icc a b)) :
    q ^ 2 * (∫ x in a..b, ‖f x‖ ^ 2) ≤ ∫ x in a..b, ‖g x‖ ^ 2 := by
  let mid := (a + b) / 2
  let θ (x : ℝ) := q * (x - mid)
  let h (x : ℝ) := -q * Real.tan (θ x)
  let h' (x : ℝ) := -q ^ 2 * (1 + Real.tan (θ x) ^ 2)
  have hcos (x : ℝ) (hx : x ∈ Icc a b) : Real.cos (θ x) ≠ 0 := by
    have hlo : q * (-(b - a) / 2) ≤ θ x := by
      apply mul_le_mul_of_nonneg_left _ hq
      dsimp only [mid]
      linarith only [hx.1]
    have hhi : θ x ≤ q * ((b - a) / 2) := by
      apply mul_le_mul_of_nonneg_left _ hq
      dsimp only [mid]
      linarith only [hx.2]
    exact (Real.cos_pos_of_mem_Ioo
      ⟨by linarith only [hlo, hgap], by linarith only [hhi, hgap]⟩).ne'
  have hθ (x : ℝ) : HasDerivAt θ q x := by
    simpa only [θ, id_eq, mul_one] using
      ((hasDerivAt_id x).sub_const mid).const_mul q
  have htan (x : ℝ) (hx : x ∈ Icc a b) :
      HasDerivAt (fun t => Real.tan (θ t))
        ((1 + Real.tan (θ x) ^ 2) * q) x := by
    have heq : 1 / Real.cos (θ x) ^ 2 = 1 + Real.tan (θ x) ^ 2 :=
      (div_eq_iff (pow_ne_zero _ (hcos x hx))).2
        (Real.one_add_tan_sq_mul_cos_sq_eq_one (hcos x hx)).symm
    simpa only [heq, Function.comp_def] using
      (Real.hasDerivAt_tan (hcos x hx)).comp x (hθ x)
  have hh (x : ℝ) (hx : x ∈ Icc a b) : HasDerivAt h (h' x) x := by
    apply ((htan x hx).const_mul (-q)).congr_deriv
    dsimp only [h']
    ring
  have htc : ContinuousOn (fun t => Real.tan (θ t)) (Icc a b) :=
    fun x hx => (htan x hx).continuousAt.continuousWithinAt
  have hhc' : ContinuousOn h' (Icc a b) :=
    continuousOn_const.mul (continuousOn_const.add (htc.pow 2))
  exact radialCollar_poincare_of_riccati hab hfa hfb hf hg hh hhc' (fun x _ => by
    dsimp only [h, h']
    ring)

/-- The sharp two-ended Poincaré constant for continuously differentiable
Dirichlet tests, including compactly supported smooth tests. -/
theorem radialCollar_poincare_dirichlet {a b : ℝ} (hab : a < b) {f g : ℝ → E}
    (hfa : f a = 0) (hfb : f b = 0)
    (hf : ∀ x ∈ Icc a b, HasDerivAt f (g x) x) (hg : ContinuousOn g (Icc a b)) :
    (Real.pi / (b - a)) ^ 2 * (∫ x in a..b, ‖f x‖ ^ 2) ≤
      ∫ x in a..b, ‖g x‖ ^ 2 := by
  let q₀ := Real.pi / (b - a)
  have hs : 0 < b - a := sub_pos.mpr hab
  have hq₀ : 0 < q₀ := div_pos Real.pi_pos hs
  have hlim : Tendsto (fun q => q ^ 2 * (∫ x in a..b, ‖f x‖ ^ 2))
      (𝓝[<] q₀) (𝓝 (q₀ ^ 2 * (∫ x in a..b, ‖f x‖ ^ 2))) :=
    ((continuousAt_id.pow 2).mul_const _).continuousWithinAt
  apply le_of_tendsto hlim
  filter_upwards [self_mem_nhdsWithin, mem_nhdsWithin_of_mem_nhds (Ioi_mem_nhds hq₀)]
    with q hlo hhi
  exact radialCollar_poincare_of_mul_length_lt_pi hab.le hhi.le
    ((lt_div_iff₀ hs).1 hlo) hfa hfb hf hg

/-- In three radial dimensions the substitution `w(r) = r • f(r)` exactly
preserves Dirichlet radial energy, with the spherical weight transferred
to the derivative of the original field. -/
theorem radialCollar_weighted_energy {a b : ℝ} (hab : a ≤ b) {f g : ℝ → E}
    (hfa : f a = 0) (hfb : f b = 0)
    (hf : ∀ x ∈ Icc a b, HasDerivAt f (g x) x) (hg : ContinuousOn g (Icc a b)) :
    (∫ x in a..b, ‖x • g x + f x‖ ^ 2) = ∫ x in a..b, x ^ 2 * ‖g x‖ ^ 2 := by
  have hfc : ContinuousOn f (Icc a b) :=
    fun x hx => (hf x hx).continuousAt.continuousWithinAt
  let W := fun x => ‖f x‖ ^ 2 + x * (2 * ⟪f x, g x⟫_ℝ)
  have hWi : IntervalIntegrable W volume a b :=
    ((hfc.norm.pow 2).add
      (continuousOn_id.mul (continuousOn_const.mul (hfc.inner hg)))).intervalIntegrable_of_Icc hab
  have hWint : (∫ x in a..b, W x) = 0 := by
    have hd (x : ℝ) (hx : x ∈ uIcc a b) :
        HasDerivAt (fun t => t * ‖f t‖ ^ 2) (W x) x := by
      rw [uIcc_of_le hab] at hx
      change HasDerivAt (id * fun t => ‖f t‖ ^ 2) (W x) x
      simpa only [W, id_eq, one_mul] using (hasDerivAt_id x).mul (hf x hx).norm_sq
    rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hd hWi]
    simp [hfa, hfb]
  have hId (x : ℝ) : ‖x • g x + f x‖ ^ 2 = x ^ 2 * ‖g x‖ ^ 2 + W x := by
    dsimp only [W]
    rw [norm_add_sq_real, norm_smul, Real.norm_eq_abs, mul_pow, sq_abs,
      real_inner_smul_left, real_inner_comm (g x) (f x)]
    ring
  have hweight : IntervalIntegrable (fun x => x ^ 2 * ‖g x‖ ^ 2) volume a b :=
    ((continuousOn_id.pow 2).mul (hg.norm.pow 2)).intervalIntegrable_of_Icc hab
  simp_rw [hId]
  rw [intervalIntegral.integral_add hweight hWi, hWint, add_zero]

/-- Three-dimensional radial Dirichlet tests have the sharp interval gap
with the natural radial mass and energy weights. -/
theorem radialCollar_weighted_poincare_dirichlet {a b : ℝ} (hab : a < b) {f g : ℝ → E}
    (hfa : f a = 0) (hfb : f b = 0)
    (hf : ∀ x ∈ Icc a b, HasDerivAt f (g x) x) (hg : ContinuousOn g (Icc a b)) :
    (Real.pi / (b - a)) ^ 2 * (∫ x in a..b, x ^ 2 * ‖f x‖ ^ 2) ≤
      ∫ x in a..b, x ^ 2 * ‖g x‖ ^ 2 := by
  have hfc : ContinuousOn f (Icc a b) :=
    fun x hx => (hf x hx).continuousAt.continuousWithinAt
  have hw (x : ℝ) (hx : x ∈ Icc a b) :
      HasDerivAt (fun t => t • f t) (x • g x + f x) x := by
    change HasDerivAt ((id : ℝ → ℝ) • f) (x • g x + f x) x
    simpa only [id_eq, one_smul] using (hasDerivAt_id x).smul (hf x hx)
  have hgw : ContinuousOn (fun x => x • g x + f x) (Icc a b) :=
    (continuousOn_id.smul hg).add hfc
  have h := radialCollar_poincare_dirichlet hab (f := fun t => t • f t)
    (by simp [hfa]) (by simp [hfb]) hw hgw
  rw [radialCollar_weighted_energy hab.le hfa hfb hf hg] at h
  simpa only [norm_smul, Real.norm_eq_abs, mul_pow, sq_abs] using h

/-- A collar of length at most three has weighted Rayleigh quotient
strictly above one whenever its radial mass is positive. -/
theorem radialCollar_weighted_energy_gt_mass_of_length_le_three
    {a b : ℝ} (hab : a < b) (hlen : b - a ≤ 3) {f g : ℝ → E}
    (hfa : f a = 0) (hfb : f b = 0)
    (hf : ∀ x ∈ Icc a b, HasDerivAt f (g x) x) (hg : ContinuousOn g (Icc a b))
    (hmass : 0 < ∫ x in a..b, x ^ 2 * ‖f x‖ ^ 2) :
    (∫ x in a..b, x ^ 2 * ‖f x‖ ^ 2) < ∫ x in a..b, x ^ 2 * ‖g x‖ ^ 2 := by
  have hd : 1 < Real.pi / (b - a) :=
    (lt_div_iff₀ (sub_pos.mpr hab)).2 (by simpa using hlen.trans_lt Real.pi_gt_three)
  have hsq : 1 < (Real.pi / (b - a)) ^ 2 := by
    nlinarith only [hd, sq_nonneg (Real.pi / (b - a) - 1)]
  have hlt := mul_lt_mul_of_pos_right hsq hmass
  exact (by simpa only [one_mul] using hlt :
    (∫ x in a..b, x ^ 2 * ‖f x‖ ^ 2) <
      (Real.pi / (b - a)) ^ 2 * ∫ x in a..b, x ^ 2 * ‖f x‖ ^ 2).trans_le
      (radialCollar_weighted_poincare_dirichlet hab hfa hfb hf hg)

end InverseScattering
