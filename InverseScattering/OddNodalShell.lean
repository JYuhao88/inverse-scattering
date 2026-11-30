module

public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Sinc
import Mathlib.Analysis.Calculus.Deriv.MeanValue

/-! # Uniform radial zeros for a corrected odd standing wave -/

public section

set_option autoImplicit false

open Set

namespace InverseScattering

/-- Division of `sin (t * μ)` by `μ` with the continuous value at the equator. -/
noncomputable def oddSineFactor (t μ : ℝ) : ℝ :=
  t * Real.sinc (t * μ)

theorem sin_eq_mul_oddSineFactor (t μ : ℝ) : Real.sin (t * μ) = μ * oddSineFactor t μ := by
  by_cases h : t * μ = 0
  · rw [oddSineFactor, h, Real.sin_zero, Real.sinc_zero, mul_one, mul_comm μ t, h]
  · rw [oddSineFactor, Real.sinc_of_ne_zero h, ← mul_assoc, mul_comm μ t,
      ← mul_div_assoc, mul_div_cancel_left₀ _ h]

@[simp] theorem oddSineFactor_equator (t : ℝ) : oddSineFactor t 0 = t := by
  simp [oddSineFactor]

@[simp] theorem oddSineFactor_neg (t μ : ℝ) : oddSineFactor t (-μ) = oddSineFactor t μ := by
  simp [oddSineFactor]

theorem continuous_oddSineFactor (μ : ℝ) : Continuous fun t => oddSineFactor t μ :=
  continuous_id.mul (Real.continuous_sinc.comp (continuous_id.mul continuous_const))

theorem abs_oddSineFactor_le (t μ : ℝ) : |oddSineFactor t μ| ≤ |t| := by
  rw [oddSineFactor, abs_mul]
  exact mul_le_of_le_one_right (abs_nonneg _) (Real.abs_sinc_le_one _)

theorem hasDerivAt_oddSineFactor (t μ : ℝ) :
    HasDerivAt (fun r => oddSineFactor r μ) (Real.cos (t * μ)) t := by
  by_cases hμ : μ = 0
  · simpa [hμ] using hasDerivAt_id' t
  · have heq : (fun r => oddSineFactor r μ) = fun r => Real.sin (r * μ) / μ := by
      funext r
      apply (eq_div_iff hμ).mpr
      simpa only [mul_comm] using (sin_eq_mul_oddSineFactor r μ).symm
    rw [heq]
    have harg : HasDerivAt (fun r : ℝ => r * μ) μ t := by
      simpa using (hasDerivAt_id' t).mul_const μ
    have hsin := ((Real.hasDerivAt_sin (t * μ)).comp t harg).div_const μ
    simpa only [Function.comp_def, mul_div_cancel_right₀ _ hμ] using hsin

/-- The divided corrected incident field, with the smooth radial term supplied
by the caller. In the odd Nodal shell construction it is the spherical `j₁`. -/
noncomputable def oddNodalReduced (radial : ℝ → ℝ) (ε μ t : ℝ) : ℝ :=
  radial t + ε * oddSineFactor t μ

theorem oddNodal_field_factorization (radial : ℝ → ℝ) (ε μ t : ℝ) :
    μ * radial t + ε * Real.sin (t * μ) = μ * oddNodalReduced radial ε μ t := by
  rw [sin_eq_mul_oddSineFactor, oddNodalReduced]
  ring

private theorem oriented_oddNodal_bounds
    (radial : ℝ → ℝ) {a b ε σ : ℝ} (μ : ℝ) (ha : 0 ≤ a) (hab : a < b)
    (hσ : |σ| = 1) (hleft : σ * radial a < -(|ε| * b))
    (hright : |ε| * b < σ * radial b) :
    σ * oddNodalReduced radial ε μ a < 0 ∧ 0 < σ * oddNodalReduced radial ε μ b := by
  have hbound (t : ℝ) (ht : t ∈ Icc a b) : |σ * (ε * oddSineFactor t μ)| ≤ |ε| * b := by
    rw [abs_mul, hσ, one_mul, abs_mul]
    apply mul_le_mul_of_nonneg_left _ (abs_nonneg _)
    exact (abs_oddSineFactor_le t μ).trans
      (by rw [abs_of_nonneg (ha.trans ht.1)]; exact ht.2)
  have hba := (abs_le.mp (hbound a (left_mem_Icc.mpr hab.le))).2
  have hbb := (abs_le.mp (hbound b (right_mem_Icc.mpr hab.le))).1
  simp only [oddNodalReduced, mul_add]
  constructor <;> linarith

/-- The endpoint margin `|ε| * b` works simultaneously at every latitude,
including the equator and both poles. The root is a zero of the divided field. -/
theorem exists_oddNodalReduced_zero
    (radial : ℝ → ℝ) {a b ε σ : ℝ} (ha : 0 ≤ a) (hab : a < b)
    (hσ : |σ| = 1) (hcont : ContinuousOn radial (Icc a b))
    (hleft : σ * radial a < -(|ε| * b)) (hright : |ε| * b < σ * radial b)
    (μ : ℝ) : ∃ t ∈ Ioo a b, oddNodalReduced radial ε μ t = 0 := by
  let f t := σ * oddNodalReduced radial ε μ t
  have hf : ContinuousOn f (Icc a b) :=
    continuousOn_const.mul (hcont.add (continuousOn_const.mul
      (continuous_oddSineFactor μ).continuousOn))
  obtain ⟨hl, hr⟩ := oriented_oddNodal_bounds radial μ ha hab hσ hleft hright
  obtain ⟨t, ht, htzero⟩ := intermediate_value_Ioo hab.le hf (show 0 ∈ Ioo (f a) (f b) from ⟨hl, hr⟩)
  have hσ₀ : σ ≠ 0 := by intro h; simp [h] at hσ
  exact ⟨t, ht, (mul_eq_zero.mp htzero).resolve_left hσ₀⟩

/-- A derivative bound larger than the perturbation gives a unique divided
zero in the interval. The sign `σ` allows either orientation of the crossing. -/
theorem existsUnique_oddNodalReduced_zero
    (radial : ℝ → ℝ) {a b ε σ : ℝ} (ha : 0 ≤ a) (hab : a < b)
    (hσ : |σ| = 1) (hcont : ContinuousOn radial (Icc a b))
    (hleft : σ * radial a < -(|ε| * b)) (hright : |ε| * b < σ * radial b)
    (hdiff : ∀ t ∈ Ioo a b, DifferentiableAt ℝ radial t)
    (hderiv : ∀ t ∈ Ioo a b, |ε| < σ * deriv radial t)
    (μ : ℝ) : ∃! t, t ∈ Ioo a b ∧ oddNodalReduced radial ε μ t = 0 := by
  let f t := σ * oddNodalReduced radial ε μ t
  have hf : ContinuousOn f (Icc a b) :=
    continuousOn_const.mul (hcont.add (continuousOn_const.mul
      (continuous_oddSineFactor μ).continuousOn))
  have hmono : StrictMonoOn f (Icc a b) := by
    apply strictMonoOn_of_deriv_pos (convex_Icc a b) hf
    intro t ht
    rw [interior_Icc] at ht
    have hfd : HasDerivAt f (σ * (deriv radial t + ε * Real.cos (t * μ))) t :=
      (((hdiff t ht).hasDerivAt).add ((hasDerivAt_oddSineFactor t μ).const_mul ε)).const_mul σ
    have herror : |σ * (ε * Real.cos (t * μ))| ≤ |ε| := by
      rw [abs_mul, hσ, one_mul, abs_mul]
      exact mul_le_of_le_one_right (abs_nonneg _) (Real.abs_cos_le_one _)
    rw [hfd.deriv, mul_add]
    linarith [(abs_le.mp herror).1, hderiv t ht]
  obtain ⟨t, ht, hz⟩ := exists_oddNodalReduced_zero radial ha hab hσ hcont hleft hright μ
  refine ⟨t, ⟨ht, hz⟩, fun s hs => ?_⟩
  apply hmono.injOn (Ioo_subset_Icc_self hs.1) (Ioo_subset_Icc_self ht)
  simp only [f, hs.2, hz]

/-- Explicit spherical `j₁` profile on positive radii. -/
noncomputable def oddNodalJOne (t : ℝ) : ℝ :=
  (Real.sin t - t * Real.cos t) / t ^ 2

private theorem continuousOn_oddNodalJOne {a b : ℝ} (ha : 0 < a) :
    ContinuousOn oddNodalJOne (Icc a b) := by
  unfold oddNodalJOne
  exact (Real.continuous_sin.sub (continuous_id.mul Real.continuous_cos)).continuousOn.div
    ((continuous_id.pow 2).continuousOn) (fun t ht => pow_ne_zero _ (ha.trans_le ht.1).ne')

/-- The actual corrected degree-one standing wave has two separated radial
zeros at every latitude for all sufficiently small real perturbations.
The equator is included via zeros of the divided profile. -/
theorem exists_oddNodalJOne_two_radial_zeros :
    ∃ η : ℝ, 0 < η ∧ ∀ ε : ℝ, |ε| < η → ∀ μ : ℝ,
      ∃ s ∈ Ioo Real.pi (Real.pi + Real.pi / 2),
        ∃ t ∈ Ioo (Real.pi + Real.pi) (Real.pi + Real.pi + Real.pi / 2),
          s < t ∧ oddNodalReduced oddNodalJOne ε μ s = 0 ∧
            oddNodalReduced oddNodalJOne ε μ t = 0 := by
  let a := Real.pi
  let b := Real.pi + Real.pi / 2
  let c := Real.pi + Real.pi
  let d := Real.pi + Real.pi + Real.pi / 2
  have ha : 0 < a := Real.pi_pos
  have hab : a < b := by dsimp [a, b]; linarith [Real.pi_pos]
  have hbc : b < c := by dsimp [b, c]; linarith [Real.pi_pos]
  have hcd : c < d := by dsimp [c, d]; linarith [Real.pi_pos]
  have hb : 0 < b := ha.trans hab
  have hc : 0 < c := hb.trans hbc
  have hd : 0 < d := hc.trans hcd
  have hja : 0 < oddNodalJOne a := by
    simp [a, oddNodalJOne]
    positivity
  have hjb : oddNodalJOne b < 0 := by
    simp [b, oddNodalJOne, Real.sin_add, Real.cos_add]
    exact div_neg_of_neg_of_pos (by norm_num) (by positivity)
  have hjc : oddNodalJOne c < 0 := by
    simp [c, oddNodalJOne, Real.sin_add, Real.cos_add]
    exact div_neg_of_neg_of_pos (by linarith [Real.pi_pos]) (by positivity)
  have hjd : 0 < oddNodalJOne d := by
    simp [d, oddNodalJOne, Real.sin_add, Real.cos_add]
    positivity
  let gap := min (oddNodalJOne a) (min (-oddNodalJOne b)
    (min (-oddNodalJOne c) (oddNodalJOne d)))
  have hgap : 0 < gap := lt_min hja (lt_min (neg_pos.mpr hjb) (lt_min (neg_pos.mpr hjc) hjd))
  refine ⟨gap / d, div_pos hgap hd, fun ε hε μ => ?_⟩
  have hsmall : |ε| * d < gap := (lt_div_iff₀ hd).mp hε
  have hsmall_b : |ε| * b < gap :=
    (mul_le_mul_of_nonneg_left (hbc.le.trans hcd.le) (abs_nonneg _)).trans_lt hsmall
  have hga : gap ≤ oddNodalJOne a := min_le_left _ _
  have hgb : gap ≤ -oddNodalJOne b := (min_le_right _ _).trans (min_le_left _ _)
  have hgc : gap ≤ -oddNodalJOne c :=
    (min_le_right _ _).trans ((min_le_right _ _).trans (min_le_left _ _))
  have hgd : gap ≤ oddNodalJOne d :=
    (min_le_right _ _).trans ((min_le_right _ _).trans (min_le_right _ _))
  obtain ⟨s, hs, hsz⟩ :=
    exists_oddNodalReduced_zero oddNodalJOne ha.le hab (σ := -1)
      (by norm_num) (continuousOn_oddNodalJOne ha)
      (by linarith) (by linarith) μ
  obtain ⟨t, ht, htz⟩ :=
    exists_oddNodalReduced_zero oddNodalJOne hc.le hcd (σ := 1)
      (by norm_num) (continuousOn_oddNodalJOne hc)
      (by linarith) (by linarith) μ
  exact ⟨s, hs, t, ht, hs.2.trans (hbc.trans ht.1), hsz, htz⟩

end InverseScattering
