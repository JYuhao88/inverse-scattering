module

public import Mathlib.Analysis.Calculus.Deriv.MeanValue
public import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.Calculus.Deriv.Comp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # No cancellation between frequency detuning and angular residual -/

public section

open Set

set_option autoImplicit false

namespace InverseScattering

variable {A E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- A fixed real functional that annihilates the reference angular slice
detects frequency detuning with a uniform lower bound. -/
theorem frequencyAngle_signed_frequency_bound
    {F D : ℝ → A → E} {J : Set ℝ} {S : Set A} {ref c : ℝ}
    (L : E →L[ℝ] ℝ) (hJ : Convex ℝ J) (hRef : ref ∈ J)
    (hZero : ∀ d ∈ S, L (F ref d) = 0)
    (hDeriv : ∀ d ∈ S, ∀ freq ∈ J, HasDerivAt (fun t => F t d) (D freq d) freq)
    (hSigned : ∀ d ∈ S, ∀ freq ∈ J, c ≤ L (D freq d))
    {freq : ℝ} (hFreq : freq ∈ J) {d : A} (hd : d ∈ S) :
    c * |freq - ref| ≤ |L (F freq d)| := by
  let g : ℝ → ℝ := fun t => L (F t d)
  have hg : ∀ t ∈ J, HasDerivAt g (L (D t d)) t :=
    fun t ht => L.hasFDerivAt.comp_hasDerivAt t (hDeriv d hd t ht)
  have hSlope := hJ.mul_sub_le_image_sub_of_le_deriv
    (fun t ht => (hg t ht).continuousAt.continuousWithinAt)
    (fun t ht => (hg t (interior_subset ht)).differentiableAt.differentiableWithinAt)
    (fun t ht => by rw [(hg t (interior_subset ht)).deriv]; exact hSigned d hd t (interior_subset ht))
  have hg₀ : g ref = 0 := hZero d hd
  change c * |freq - ref| ≤ |g freq|
  rcases le_total ref freq with h | h
  · rw [abs_of_nonneg (sub_nonneg.mpr h)]
    have hs := hSlope ref hRef freq hFreq h
    rw [hg₀, sub_zero] at hs
    exact hs.trans (le_abs_self _)
  · rw [abs_of_nonpos (sub_nonpos.mpr h), neg_sub]
    have hs := hSlope freq hFreq ref hRef h
    rw [hg₀, zero_sub] at hs
    exact hs.trans (neg_le_abs _)

/-- Explicit two-sided bounds on the detuned measurement in terms of the
frequency distance and the angular residual at the reference frequency.
The assumptions are uniform on a convex frequency band and any set of
angles, with no regularity assumption on the choice of angle. -/
theorem frequencyAngle_norm_separation
    {F D : ℝ → A → E} {J : Set ℝ} {S : Set A} {ref c C : ℝ}
    (L : E →L[ℝ] ℝ) (hc : 0 < c) (hC : 0 ≤ C)
    (hJ : Convex ℝ J) (hRef : ref ∈ J)
    (hZero : ∀ d ∈ S, L (F ref d) = 0)
    (hDeriv : ∀ d ∈ S, ∀ freq ∈ J, HasDerivAt (fun t => F t d) (D freq d) freq)
    (hSigned : ∀ d ∈ S, ∀ freq ∈ J, c ≤ L (D freq d))
    (hBound : ∀ d ∈ S, ∀ freq ∈ J, ‖D freq d‖ ≤ C)
    {freq : ℝ} (hFreq : freq ∈ J) {d : A} (hd : d ∈ S) :
    |freq - ref| + ‖F ref d‖ ≤ (1 + (1 + C) * (‖L‖ / c)) * ‖F freq d‖ ∧
      ‖F freq d‖ ≤ C * |freq - ref| + ‖F ref d‖ := by
  have hSlope := frequencyAngle_signed_frequency_bound L hJ hRef hZero hDeriv hSigned hFreq hd
  have hOp := L.le_opNorm (F freq d)
  rw [Real.norm_eq_abs] at hOp
  have hFrequency : |freq - ref| ≤ (‖L‖ / c) * ‖F freq d‖ := by
    rw [div_mul_eq_mul_div, le_div_iff₀ hc]
    exact mul_comm c _ ▸ hSlope.trans hOp
  have hLip : ‖F freq d - F ref d‖ ≤ C * |freq - ref| := by
    rw [← Real.norm_eq_abs]
    exact Convex.norm_image_sub_le_of_norm_hasDerivWithin_le
      (fun t ht => (hDeriv d hd t ht).hasDerivWithinAt) (hBound d hd) hJ hRef hFreq
  have hBase : ‖F ref d‖ ≤ ‖F freq d‖ + C * |freq - ref| := by
    calc
      ‖F ref d‖ ≤ ‖F freq d‖ + ‖F ref d - F freq d‖ :=
        norm_le_norm_add_norm_sub' (F ref d) (F freq d)
      _ = ‖F freq d‖ + ‖F freq d - F ref d‖ := by rw [norm_sub_rev (F ref d)]
      _ ≤ _ := by linarith only [hLip]
  have hC1 : 0 ≤ 1 + C := by linarith only [hC]
  constructor
  · calc
      _ ≤ ‖F freq d‖ + (1 + C) * |freq - ref| := by linarith only [hBase]
      _ ≤ ‖F freq d‖ + (1 + C) * ((‖L‖ / c) * ‖F freq d‖) :=
        by linarith only [mul_le_mul_of_nonneg_left hFrequency hC1]
      _ = _ := by ring
  · calc
      ‖F freq d‖ ≤ ‖F ref d‖ + ‖F freq d - F ref d‖ := norm_le_norm_add_norm_sub' _ _
      _ ≤ _ := by linarith only [hLip]

end InverseScattering
