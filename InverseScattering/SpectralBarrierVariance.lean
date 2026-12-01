module

public import Mathlib.MeasureTheory.Integral.Bochner.Basic
public import Mathlib.MeasureTheory.Measure.Typeclasses.Probability
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Kato–Temple bounds for a probability spectral measure -/

public section

set_option autoImplicit false

namespace InverseScattering

open Filter MeasureTheory Set

private theorem spectral_product_integral {P : Measure ℝ} [IsProbabilityMeasure P]
    {m : ℝ} (hmean : (∫ x : ℝ, x ∂P) = m)
    (hsq : Integrable (fun x : ℝ => x ^ 2) P) (a b : ℝ) :
    (∫ x : ℝ, (x - a) * (x - b) ∂P) =
      (∫ x : ℝ, (x - m) ^ 2 ∂P) + (m - a) * (m - b) := by
  have hx : Integrable (fun x : ℝ => x) P := by
    apply (hsq.add (integrable_const 1)).mono' (measurable_id.aestronglyMeasurable)
    filter_upwards with x
    change ‖x‖ ≤ x ^ 2 + 1
    rw [Real.norm_eq_abs]
    exact abs_le.2 ⟨by nlinarith [sq_nonneg (x + 1)], by nlinarith [sq_nonneg (x - 1)]⟩
  have hcenter : Integrable (fun x : ℝ => x - m) P := hx.sub (integrable_const m)
  have hvar : Integrable (fun x : ℝ => (x - m) ^ 2) P := by
    convert (hsq.sub (hx.const_mul (2 * m))).add (integrable_const (m ^ 2)) using 1
    ext x
    change (x - m) ^ 2 = x ^ 2 - 2 * m * x + m ^ 2
    ring
  have hcenter_mean : (∫ x : ℝ, x - m ∂P) = 0 := by
    rw [integral_sub hx (integrable_const m), hmean]
    simp
  have heq (x : ℝ) : (x - a) * (x - b) =
      (x - m) ^ 2 + (2 * m - a - b) * (x - m) + (m - a) * (m - b) := by ring
  calc
    _ = ∫ x : ℝ, ((x - m) ^ 2 + (2 * m - a - b) * (x - m)) + (m - a) * (m - b) ∂P :=
      integral_congr_ae (Eventually.of_forall heq)
    _ = _ := by
      have hmterm : Integrable (fun x : ℝ => (2 * m - a - b) * (x - m)) P :=
        hcenter.const_mul (2 * m - a - b)
      have hsum : Integrable (fun x : ℝ => (x - m) ^ 2 + (2 * m - a - b) * (x - m)) P :=
        hvar.add hmterm
      rw [integral_add hsum (integrable_const ((m - a) * (m - b))),
        integral_add hvar hmterm, integral_const_mul, hcenter_mean]
      simp

/-- If a probability spectral measure has at most one value in an open
barrier interval containing its mean, each barrier controls one side of the
error in the mean. The support restriction is expressed almost everywhere. -/
theorem spectral_barrier_variance_bounds {P : Measure ℝ} [IsProbabilityMeasure P]
    {m lower upper eigenvalue : ℝ}
    (hmean : (∫ x : ℝ, x ∂P) = m)
    (hsq : Integrable (fun x : ℝ => x ^ 2) P)
    (hl : lower < m) (hu : m < upper)
    (hel : lower < eigenvalue) (heu : eigenvalue < upper)
    (hs : ∀ᵐ x ∂P, x ≤ lower ∨ x = eigenvalue ∨ upper ≤ x) :
    eigenvalue - m ≤ (∫ x : ℝ, (x - m) ^ 2 ∂P) / (m - lower) ∧
      m - eigenvalue ≤ (∫ x : ℝ, (x - m) ^ 2 ∂P) / (upper - m) := by
  have hleft : 0 ≤ ∫ x : ℝ, (x - eigenvalue) * (x - lower) ∂P := by
    apply integral_nonneg_of_ae
    filter_upwards [hs] with x hx
    rcases hx with hx | rfl | hx
    · exact mul_nonneg_of_nonpos_of_nonpos (by linarith) (by linarith)
    · simp
    · exact mul_nonneg (by linarith) (by linarith)
  have hright : 0 ≤ ∫ x : ℝ, (x - eigenvalue) * (x - upper) ∂P := by
    apply integral_nonneg_of_ae
    filter_upwards [hs] with x hx
    rcases hx with hx | rfl | hx
    · exact mul_nonneg_of_nonpos_of_nonpos (by linarith) (by linarith)
    · simp
    · exact mul_nonneg (by linarith) (by linarith)
  rw [spectral_product_integral hmean hsq] at hleft hright
  constructor
  · apply (le_div_iff₀ (sub_pos.mpr hl)).2
    linarith only [hleft, show (eigenvalue - m) * (m - lower) =
      -((m - eigenvalue) * (m - lower)) by ring]
  · apply (le_div_iff₀ (sub_pos.mpr hu)).2
    linarith only [hright, show (m - eigenvalue) * (upper - m) =
      -((m - eigenvalue) * (m - upper)) by ring]

/-- Symmetric Kato–Temple bound in terms of the centered second moment. -/
theorem spectral_barrier_variance_abs_bound {P : Measure ℝ} [IsProbabilityMeasure P]
    {m b eigenvalue : ℝ}
    (hmean : (∫ x : ℝ, x ∂P) = m)
    (hsq : Integrable (fun x : ℝ => x ^ 2) P)
    (hb : 0 < b) (hel : m - b < eigenvalue) (heu : eigenvalue < m + b)
    (hs : ∀ᵐ x ∂P, x ≤ m - b ∨ x = eigenvalue ∨ m + b ≤ x) :
    |m - eigenvalue| ≤ (∫ x : ℝ, (x - m) ^ 2 ∂P) / b := by
  obtain ⟨hl, hu⟩ := spectral_barrier_variance_bounds hmean hsq
    (show m - b < m by linarith) (show m < m + b by linarith) hel heu hs
  rw [show m - (m - b) = b by ring] at hl
  rw [show m + b - m = b by ring] at hu
  exact abs_le.2 ⟨by linarith, hu⟩

end InverseScattering
