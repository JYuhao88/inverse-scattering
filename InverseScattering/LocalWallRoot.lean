module

public import Mathlib.Analysis.Complex.SqrtDeriv
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith

/-! # The square-root branch on a wall semicircle close to its tangent model -/

public section

set_option autoImplicit false

namespace InverseScattering

/-- Relative error below one puts the complex distance ratio in the right half-plane. -/
theorem wall_ratio_re_pos {q m : ℂ} (h : ‖q - m‖ < ‖m‖) :
    0 < (q / m).re := by
  have hm : m ≠ 0 := by
    intro hz
    simp [hz] at h
    exact (norm_nonneg q).not_gt h
  have he : ‖q / m - 1‖ < 1 := by
    rw [← div_self hm, ← sub_div, norm_div, div_lt_one (norm_pos_iff.mpr hm)]
    exact h
  have hb := Complex.re_le_norm (1 - q / m)
  rw [norm_sub_rev] at hb
  simp only [Complex.sub_re, Complex.one_re] at hb
  linarith

private theorem complex_sqrt_sq (z : ℂ) : z.sqrt ^ 2 = z := by
  by_cases hz : z = 0
  · simp [hz]
  rw [sqrt_eq_exp hz, pow_two, ← Complex.exp_add, add_halves, Complex.exp_log hz]

/-- The tangent comparison explicitly lifts the square root through the upper semicircle.
The signed factor is the chart coordinate, while the ratio uses a single continuous branch. -/
theorem wall_root_lift_of_tangent_bound {X : Type*} [TopologicalSpace X]
    (s q : X → ℂ) (hs : Continuous s) (hq : Continuous q)
    (herr : ∀ t, ‖q t - s t ^ 2‖ < ‖s t ^ 2‖) :
    Continuous (fun t => s t * (q t / s t ^ 2).sqrt) ∧
      ∀ t, (s t * (q t / s t ^ 2).sqrt) ^ 2 = q t := by
  have hne (t : X) : s t ^ 2 ≠ 0 := by
    intro hz
    have h := herr t
    simp [hz] at h
    exact (norm_nonneg _).not_gt h
  have hc : Continuous (fun t => q t / s t ^ 2) := hq.div (hs.pow 2) hne
  have hroot : Continuous (fun t => (q t / s t ^ 2).sqrt) := by
    apply continuous_iff_continuousAt.mpr
    intro t
    change ContinuousAt (Complex.sqrt ∘ (fun x => q x / s x ^ 2)) t
    apply ContinuousAt.comp (f := fun x => q x / s x ^ 2) (g := Complex.sqrt)
    · exact Complex.continuousAt_sqrt (Or.inl (wall_ratio_re_pos (herr t)).le)
    · exact hc.continuousAt
  refine ⟨hs.mul hroot, ?_⟩
  intro t
  rw [mul_pow, complex_sqrt_sq, mul_div_cancel₀ _ (hne t)]

/-- At the opposite real chart endpoints the lifted values have opposite signs,
even when the two real squared distances have different sizes. -/
theorem wall_root_real_endpoint_signs {a u v : ℝ} (ha : 0 < a)
    (hu : 0 < u) (hv : 0 < v) :
    0 < ((a : ℂ) * (u : ℂ).sqrt).re ∧
      ((-(a : ℂ)) * (v : ℂ).sqrt).re < 0 := by
  simp only [Complex.mul_re, Complex.ofReal_re, Complex.ofReal_im, Complex.neg_re,
    Complex.neg_im, neg_zero, zero_mul, sub_zero, Complex.re_sqrt_ofReal]
  constructor
  · positivity
  · exact mul_neg_of_neg_of_pos (neg_lt_zero.mpr ha) (by positivity)

end InverseScattering
