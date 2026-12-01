module

public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
public import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-! # Monotonicity of the even and odd cone-tilt envelopes -/

public noncomputable section

set_option autoImplicit false

namespace InverseScattering

open Set

/-- The even tilt envelope, expressed as a ratio on its pole-free intervals. -/
@[expose] def coneTiltEven (k z : ℝ) : ℝ :=
  z * (Real.sin (k * z) / Real.cos (k * z))

/-- The odd tilt envelope, expressed as a ratio on its pole-free intervals. -/
@[expose] def coneTiltOdd (k z : ℝ) : ℝ :=
  -(z * (Real.cos (k * z) / Real.sin (k * z)))

private theorem coneTilt_argument_pos {x : ℝ} (hx : 0 < x) :
    0 < x + Real.sin x * Real.cos x ∧ 0 < x - Real.sin x * Real.cos x := by
  have hx2 : 0 < 2 * x := by linarith
  have h := Real.abs_sin_lt_abs hx2.ne'
  rw [abs_of_pos hx2, Real.sin_two_mul] at h
  obtain ⟨hn, hp⟩ := abs_lt.mp h
  constructor <;> linarith only [hn, hp]

theorem hasDerivAt_coneTiltEven {k z : ℝ} (hp : Real.cos (k * z) ≠ 0) :
    HasDerivAt (coneTiltEven k)
      ((k * z + Real.sin (k * z) * Real.cos (k * z)) / Real.cos (k * z) ^ 2) z := by
  have harg : HasDerivAt (fun t : ℝ => k * t) k z := by
    simpa using (hasDerivAt_id z).const_mul k
  have hsin := (Real.hasDerivAt_sin (k * z)).comp z harg
  have hcos := (Real.hasDerivAt_cos (k * z)).comp z harg
  refine ((hasDerivAt_id z).mul (hsin.div hcos hp)).congr_deriv ?_
  simp only [Function.comp_apply, id_eq, one_mul, Pi.div_apply]
  have htrig := Real.sin_sq_add_cos_sq (k * z)
  field_simp
  linear_combination (k * z) * htrig

theorem hasDerivAt_coneTiltOdd {k z : ℝ} (hp : Real.sin (k * z) ≠ 0) :
    HasDerivAt (coneTiltOdd k)
      ((k * z - Real.sin (k * z) * Real.cos (k * z)) / Real.sin (k * z) ^ 2) z := by
  have harg : HasDerivAt (fun t : ℝ => k * t) k z := by
    simpa using (hasDerivAt_id z).const_mul k
  have hsin := (Real.hasDerivAt_sin (k * z)).comp z harg
  have hcos := (Real.hasDerivAt_cos (k * z)).comp z harg
  refine (((hasDerivAt_id z).mul (hcos.div hsin hp)).neg).congr_deriv ?_
  simp only [Function.comp_apply, id_eq, one_mul, Pi.div_apply]
  have htrig := Real.sin_sq_add_cos_sq (k * z)
  field_simp
  linear_combination (k * z) * htrig

/-- The even envelope is strictly increasing on every positive convex
interval avoiding the cosine poles, including any of its endpoints. -/
theorem strictMonoOn_coneTiltEven {k : ℝ} (hk : 0 < k) {J : Set ℝ} (hJ : Convex ℝ J)
    (hpos : ∀ z ∈ J, 0 < z) (hp : ∀ z ∈ J, Real.cos (k * z) ≠ 0) :
    StrictMonoOn (coneTiltEven k) J := by
  apply strictMonoOn_of_deriv_pos hJ
  · exact fun z hz => (hasDerivAt_coneTiltEven (hp z hz)).continuousAt.continuousWithinAt
  · intro z hz
    have hmem := interior_subset hz
    rw [(hasDerivAt_coneTiltEven (hp z hmem)).deriv]
    exact div_pos (coneTilt_argument_pos (mul_pos hk (hpos z hmem))).1
      (sq_pos_of_ne_zero (hp z hmem))

/-- The odd envelope is strictly increasing on every positive convex
interval avoiding the sine poles, including any of its endpoints. -/
theorem strictMonoOn_coneTiltOdd {k : ℝ} (hk : 0 < k) {J : Set ℝ} (hJ : Convex ℝ J)
    (hpos : ∀ z ∈ J, 0 < z) (hp : ∀ z ∈ J, Real.sin (k * z) ≠ 0) :
    StrictMonoOn (coneTiltOdd k) J := by
  apply strictMonoOn_of_deriv_pos hJ
  · exact fun z hz => (hasDerivAt_coneTiltOdd (hp z hz)).continuousAt.continuousWithinAt
  · intro z hz
    have hmem := interior_subset hz
    rw [(hasDerivAt_coneTiltOdd (hp z hmem)).deriv]
    exact div_pos (coneTilt_argument_pos (mul_pos hk (hpos z hmem))).2
      (sq_pos_of_ne_zero (hp z hmem))

/-- A strictly increasing envelope, normalized to zero at the upper
axis point, cannot take a squared-radius value at any height below it. -/
theorem coneTilt_sq_ne_of_strictMonoOn {G : ℝ → ℝ} {J : Set ℝ} (hG : StrictMonoOn G J)
    {top z ρ : ℝ} (htop : top ∈ J) (hz : z ∈ J) (hlt : z < top) (hzero : G top = 0) :
    ρ ^ 2 ≠ G z := by
  have hneg := hG hz htop hlt
  rw [hzero] at hneg
  exact ne_of_gt (hneg.trans_le (sq_nonneg ρ))

/-- Positive affine changes of either envelope (including the physical
factor `2 / k²` multiplying `a + k * F z`) preserve the axis obstruction. -/
theorem coneTilt_sq_ne_of_affine_envelope {G : ℝ → ℝ} {J : Set ℝ}
    (hG : StrictMonoOn G J) {a b c top z ρ : ℝ} (hb : 0 < b) (hc : 0 < c)
    (htop : top ∈ J) (hz : z ∈ J) (hlt : z < top) (hzero : c * (a + b * G top) = 0) :
    ρ ^ 2 ≠ c * (a + b * G z) := by
  have hmono : StrictMonoOn (fun t => c * (a + b * G t)) J := by
    intro x hx y hy hxy
    exact mul_lt_mul_of_pos_left (add_lt_add_right (mul_lt_mul_of_pos_left (hG hx hy hxy) hb) a) hc
  exact coneTilt_sq_ne_of_strictMonoOn hmono htop hz hlt hzero

end InverseScattering
