module

public import Mathlib.NumberTheory.Padics.PadicVal.Basic
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum

/-!
# The circular cone coefficient never vanishes

After the angular-mode test forces L = 4l + 3, set l = 2h, h > 0.
The two first coefficients sum to -h(8 + 15h). All subsequent terms
divided by h have positive 3-adic valuation.
-/

public section
set_option autoImplicit false
namespace InverseScattering

/-- The odd factorial denominator consumes at most the threes of the power. -/
theorem cone_power_integral (v : ℕ) :
    0 ≤ padicValRat 3 ((-6 : ℚ)^v / (Nat.factorial (2*v+1) : ℚ)) := by
  have h := sub_one_mul_padicValNat_factorial_lt_of_ne_zero 3
    (show 2*v+1 ≠ 0 by omega)
  have h₆ : padicValRat 3 (-6) = 1 := by
    rw [padicValRat.neg, show (6 : ℚ) = ((3 * 2 : ℕ) : ℚ) by norm_num,
        padicValRat.of_nat, padicValNat.mul (by decide) (by decide),
        padicValNat_self, padicValNat.eq_zero_of_not_dvd (by decide : ¬ 3 ∣ 2)]
    norm_num
  have hf : (Nat.factorial (2*v+1) : ℚ) ≠ 0 := by
    exact_mod_cast (Nat.factorial_ne_zero _)
  rw [padicValRat.div (pow_ne_zero _ (by norm_num)) hf,
      padicValRat.pow, h₆, mul_one, padicValRat.of_nat]
  omega

/-- Coefficient of the odd harmonic mode at height sqrt(3/2), with its
common height factor removed. -/
def circularConeTerm (h v : ℕ) : ℚ :=
  ((-6 : ℚ)^v / (Nat.factorial (2*v+1) : ℚ)) *
    ((3*h+1).descFactorial v : ℚ) * ((5*h+1).descFactorial v : ℚ)

private def coneTailFactor (h i : ℕ) : ℕ :=
  15*h * (3*h+1) * (5*h+1) *
    (3*h+1-2).descFactorial i * (5*h+1-2).descFactorial i

private def coneTail (h i : ℕ) : ℚ :=
  ((-6 : ℚ)^(i+2) / (Nat.factorial (2*(i+2)+1) : ℚ)) * (coneTailFactor h i : ℚ)

private theorem cone_tail_split (h i : ℕ) :
    circularConeTerm h (i+2) = (h : ℚ) * coneTail h i := by
  have hd (n : ℕ) :
      (n+1).descFactorial (i+2) = (n+1-2).descFactorial i * (n*(n+1)) := by
    rw [← Nat.descFactorial_mul_descFactorial (show 2 ≤ i+2 by omega)]
    simp [Nat.descFactorial_succ]
  unfold circularConeTerm coneTail coneTailFactor
  rw [hd (3*h), hd (5*h)]
  simp only [Nat.cast_mul]
  ring

private theorem cone_tail_positive {h i : ℕ} (hh : 0 < h) (hi : i < 3*h) :
    0 < padicValRat 3 (coneTail h i) := by
  have ha : 0 < (3*h+1-2).descFactorial i := Nat.descFactorial_pos.mpr (by omega)
  have hb : 0 < (5*h+1-2).descFactorial i := Nat.descFactorial_pos.mpr (by omega)
  have hf : coneTailFactor h i ≠ 0 := by unfold coneTailFactor; positivity
  have hq : (coneTailFactor h i : ℚ) ≠ 0 := by exact_mod_cast hf
  have hd : 3 ∣ coneTailFactor h i := by
    unfold coneTailFactor
    repeat' apply dvd_mul_of_dvd_left
    decide
  have hv := one_le_padicValNat_of_dvd hf hd
  have hn : (Nat.factorial (2*(i+2)+1) : ℚ) ≠ 0 := by
    exact_mod_cast (Nat.factorial_ne_zero _)
  unfold coneTail
  rw [padicValRat.mul (div_ne_zero (pow_ne_zero _ (by norm_num)) hn) hq,
      padicValRat.of_nat]
  have := cone_power_integral (i+2)
  omega

/-- Entire finite sum including the leading pair and every remaining term. -/
theorem circular_cone_sum_ne_zero {h : ℕ} (hh : 0 < h) :
    (∑ v ∈ Finset.range (3*h+2), circularConeTerm h v) ≠ 0 := by
  intro he
  have h₀ : circularConeTerm h 0 = 1 := by simp [circularConeTerm]
  have h₁ : circularConeTerm h 1 = -((3*(h:ℚ)+1) * (5*h+1)) := by
    norm_num [circularConeTerm, Nat.factorial]
    ring
  rw [Finset.sum_range_succ', Finset.sum_range_succ', h₀, h₁] at he
  simp_rw [cone_tail_split] at he
  rw [← Finset.mul_sum] at he
  have ht : (∑ i ∈ Finset.range (3*h), coneTail h i) = ((8 + 15*h : ℕ) : ℚ) := by
    apply mul_left_cancel₀ (show (h : ℚ) ≠ 0 by positivity)
    push_cast
    linear_combination he
  have hn : (∑ i ∈ Finset.range (3*h), coneTail h i) ≠ 0 := by rw [ht]; positivity
  have hv := padicValRat.sum_pos_of_pos (p := 3) (fun i hi => cone_tail_positive hh hi) hn
  rw [ht, padicValRat.of_nat, padicValNat.eq_zero_of_not_dvd
    (show ¬ 3 ∣ 8 + 15*h by omega)] at hv
  omega

end InverseScattering
