module

public import Mathlib.Analysis.Calculus.Deriv.MeanValue
public import Mathlib.Analysis.Calculus.LocalExtr.Basic
import Mathlib.Tactic.Linarith

/-! # Excluding the intervening minimum when the ordinate is descending -/

public noncomputable section

open Set

set_option autoImplicit false

namespace InverseScattering

/-- A small initial ordinate excess is exhausted on a descending interval.
Throughout that open interval the conjugate abscissa has no local minimum. -/
theorem meridian_ordinate_descends_without_minimum {F : ℝ → ℝ} {H T a η : ℝ}
    (hHT : H < T) (hη : 0 < η) (hgap : F H + H - a < η * (T - H))
    (hc : ContinuousOn F (Icc H T))
    (hd : ∀ t ∈ Ioo H T, HasDerivAt F (deriv F t) t ∧ deriv F t + 1 ≤ -η) :
    F T + T < a ∧ ∀ t ∈ Ioo H T, ¬IsLocalMin (fun h => F h - h) t := by
  obtain ⟨c, hcm, hslope⟩ := exists_hasDerivAt_eq_slope F (deriv F) hHT hc
    (fun t ht => (hd t ht).1)
  have heq := (eq_div_iff (sub_pos.mpr hHT).ne').mp hslope
  have hfall := mul_le_mul_of_nonneg_right (hd c hcm).2 (sub_pos.mpr hHT).le
  constructor
  · nlinarith only [heq, hfall, hgap]
  · intro t ht hmin
    have hzero := hmin.hasDerivAt_eq_zero ((hd t ht).1.fun_sub (hasDerivAt_id' t))
    linarith only [hzero, (hd t ht).2, hη]

/-- At a first ordinate contact the conjugate abscissa is smaller than at every
earlier height, independently of monotonicity on the prefix. -/
theorem meridian_first_ordinate_is_record {F : ℝ → ℝ} {h H a : ℝ}
    (hh : h < H) (hbefore : a < F h + h) (hcontact : F H + H = a) :
    F H - H = a - 2 * H ∧ F H - H < F h - h := by
  constructor <;> linarith

end InverseScattering
