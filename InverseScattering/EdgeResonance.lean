module

public import Mathlib.Data.Int.Basic
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-! Arithmetic of the first resonant angular coefficient at one exposed edge point.
The computation of that coefficient from the Helmholtz jets is a paper argument. -/

public section
set_option autoImplicit false
namespace InverseScattering.EdgeResonance

theorem projectedEquation {q l m : ℤ}
    (eq : (m + 2) * (m + 1) * (l + 1) =
      m * (m - 1) * (l + q - 1)) :
    (q - 2) * m * (m - 1) = (4 * m + 2) * (l + 1) := by
  linear_combination -eq

theorem classify {q j m : ℤ} (hq : 3 ≤ q) (hj : 1 ≤ j) (hm : 0 ≤ m)
    (eq : (q - 2) * m * (m - 1) = (4 * m + 2) * (j * q + 1)) :
    (q = 13 ∧ j = 3 ∧ m = 16) ∨ (q = 37 ∧ j = 2 ∧ m = 10) := by
  have hm' : 2 ≤ m := by
    have hp : 0 < (4 * m + 2) * (j * q + 1) :=
      mul_pos (by omega) (add_pos (mul_pos (by omega) (by omega)) (by omega))
    rw [← eq] at hp
    by_contra! h
    interval_cases m <;> norm_num at hp
  set t := 2 * m + 1 with ht
  set c := t - 4 - 8 * j with hc
  set e := 2 * t - c * q with he
  have ht' : 5 ≤ t := by omega
  have hprod : t * e = 3 * (q - 2) := by
    rw [he, hc, ht]
    linear_combination -4 * eq
  have he' : 1 ≤ e := by
    by_contra! h
    have : t * e ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (by omega) (by omega)
    omega
  have hc' : 1 ≤ c := by
    have hsmall : e < q := by nlinarith only [ht', he', hprod, hq]
    by_contra! h
    have hneg : c ≤ -1 := by omega
    have hle : c * q ≤ -q := by nlinarith only [hneg, hq]
    omega
  have hbound : (6 - c * e) * q = e^2 + 12 := by
    linear_combination -2 * hprod - e * he
  have hce : c * e ≤ 5 := by
    by_contra! h
    have hbad : (6 - c * e) * q ≤ 0 :=
      mul_nonpos_of_nonpos_of_nonneg (by omega) (by omega)
    nlinarith only [hbad, hbound, sq_nonneg e]
  have hc5 : c ≤ 5 := by nlinarith only [hc', he', hce]
  have he5 : e ≤ 5 := by nlinarith only [hc', he', hce]
  interval_cases c <;> interval_cases e <;> omega

end InverseScattering.EdgeResonance
