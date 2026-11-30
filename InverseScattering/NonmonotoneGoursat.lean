module

public import Mathlib.Analysis.Complex.Basic
public import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Analysis.Normed.Group.FunctionSeries
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Volterra iteration along a nonmonotone curved wall -/

public noncomputable section

open Set MeasureTheory Filter
open scoped Interval

set_option autoImplicit false

namespace InverseScattering

/-- The signed curved-wall integral. The horizontal interval runs forward,
while the vertical limits may occur in either order. -/
@[expose] def nonmonotoneGoursat (K : ℝ → ℝ → ℂ) (w : ℝ → ℝ) (a : ℝ)
    (f : ℝ → ℝ → ℂ) (h y : ℝ) : ℂ :=
  ∫ t in w h..y, ∫ s in a..h, K s t * f s t

/-- The horizontal Volterra order alone gives factorial decay of the iterates.
The wall is only required to take its values in the fixed vertical interval. -/
theorem norm_iterate_nonmonotoneGoursat_le
    {K f : ℝ → ℝ → ℂ} {w : ℝ → ℝ} {a b L U B M : ℝ}
    (hLU : L ≤ U) (hB : 0 ≤ B) (hM : 0 ≤ M)
    (hw : MapsTo w (Icc a b) (Icc L U))
    (hK : ∀ s ∈ Icc a b, ∀ t ∈ Icc L U, ‖K s t‖ ≤ B)
    (hf : ∀ s ∈ Icc a b, ∀ t ∈ Icc L U, ‖f s t‖ ≤ M) :
    ∀ n : ℕ, ∀ h ∈ Icc a b, ∀ y ∈ Icc L U,
      ‖((nonmonotoneGoursat K w a)^[n] f) h y‖ ≤
        M * (B * (U - L) * (h - a)) ^ n / (n.factorial : ℝ) := by
  let D := B * (U - L)
  have hD : 0 ≤ D := mul_nonneg hB (sub_nonneg.mpr hLU)
  intro n
  induction n with
  | zero =>
    intro h hh y hy
    simpa using hf h hh y hy
  | succ n ih =>
    intro h hh y hy
    let A : ℝ := B * M * D ^ n / (n.factorial : ℝ)
    have hA : 0 ≤ A := div_nonneg (mul_nonneg (mul_nonneg hB hM) (pow_nonneg hD _))
      (Nat.cast_nonneg _)
    have hinner (t : ℝ) (ht : t ∈ Icc L U) :
        ‖∫ s in a..h, K s t * ((nonmonotoneGoursat K w a)^[n] f) s t‖ ≤
          A * ((h - a) ^ (n + 1) / (n + 1 : ℝ)) := by
      have hcont : Continuous (fun s : ℝ => A * (s - a) ^ n) := by fun_prop
      calc
        _ ≤ ∫ s in a..h, A * (s - a) ^ n := by
          refine intervalIntegral.norm_integral_le_of_norm_le hh.1
            (Eventually.of_forall fun s hs => ?_) (hcont.intervalIntegrable _ _)
          have hs' : s ∈ Icc a b := ⟨hs.1.le, hs.2.trans hh.2⟩
          rw [norm_mul]
          calc
            _ ≤ B * (M * (D * (s - a)) ^ n / (n.factorial : ℝ)) :=
              mul_le_mul (hK s hs' t ht) (ih s hs' t ht) (norm_nonneg _) hB
            _ = _ := by unfold A; rw [mul_pow]; ring
        _ = _ := by
          rw [intervalIntegral.integral_const_mul, intervalIntegral.integral_comp_sub_right (f := fun s : ℝ => s ^ n),
            integral_pow, sub_self, zero_pow (Nat.succ_ne_zero n), sub_zero]
    have hw' := hw hh
    have hspan : |y - w h| ≤ U - L := by
      rw [abs_le]
      constructor <;> linarith only [hy.1, hy.2, hw'.1, hw'.2]
    have hfac : 0 < (n.factorial : ℝ) := Nat.cast_pos.mpr (Nat.factorial_pos _)
    have hn : 0 < (n : ℝ) + 1 := by positivity
    rw [Function.iterate_succ_apply', nonmonotoneGoursat]
    calc
      _ ≤ (A * ((h - a) ^ (n + 1) / (n + 1 : ℝ))) * |y - w h| :=
        intervalIntegral.norm_integral_le_of_norm_le_const fun t ht =>
          hinner t (uIcc_subset_Icc hw' hy (uIoc_subset_uIcc ht))
      _ ≤ (A * ((h - a) ^ (n + 1) / (n + 1 : ℝ))) * (U - L) :=
        mul_le_mul_of_nonneg_left hspan
          (mul_nonneg hA (div_nonneg (pow_nonneg (sub_nonneg.mpr hh.1) _) hn.le))
      _ = _ := by
        unfold A D
        rw [Nat.factorial_succ, Nat.cast_mul, Nat.cast_succ,
          mul_pow (B * (U - L)) (h - a), pow_succ (B * (U - L))]
        field_simp [hfac.ne', hn.ne']

/-- The resulting Neumann series converges uniformly on the real rectangle.
This estimate does not require monotonicity or continuity of the ordinate. -/
theorem tendstoUniformlyOn_nonmonotoneGoursat_series
    {K f : ℝ → ℝ → ℂ} {w : ℝ → ℝ} {a b L U B M : ℝ}
    (hLU : L ≤ U) (hB : 0 ≤ B) (hM : 0 ≤ M)
    (hw : MapsTo w (Icc a b) (Icc L U))
    (hK : ∀ s ∈ Icc a b, ∀ t ∈ Icc L U, ‖K s t‖ ≤ B)
    (hf : ∀ s ∈ Icc a b, ∀ t ∈ Icc L U, ‖f s t‖ ≤ M) :
    TendstoUniformlyOn
      (fun N : ℕ => fun p : ℝ × ℝ =>
        ∑ n ∈ Finset.range N, ((nonmonotoneGoursat K w a)^[n] f) p.1 p.2)
      (fun p : ℝ × ℝ => ∑' n, ((nonmonotoneGoursat K w a)^[n] f) p.1 p.2)
      atTop (Icc a b ×ˢ Icc L U) := by
  let R := B * (U - L) * (b - a)
  have hs : Summable (fun n : ℕ => M * (R ^ n / (n.factorial : ℝ))) :=
    (Real.summable_pow_div_factorial R).mul_left M
  apply tendstoUniformlyOn_tsum_nat hs
  intro n p hp
  refine (norm_iterate_nonmonotoneGoursat_le hLU hB hM hw hK hf n p.1 hp.1 p.2 hp.2).trans ?_
  rw [mul_div_assoc]
  apply mul_le_mul_of_nonneg_left _ hM
  apply div_le_div_of_nonneg_right _ (Nat.cast_nonneg _)
  exact pow_le_pow_left₀ (mul_nonneg (mul_nonneg hB (sub_nonneg.mpr hLU)) (sub_nonneg.mpr hp.1.1))
    (mul_le_mul_of_nonneg_left (sub_le_sub_right hp.1.2 _) (mul_nonneg hB (sub_nonneg.mpr hLU))) _

end InverseScattering
