module

public import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
public import Mathlib.Analysis.SpecialFunctions.Exponential
public import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Data.Nat.Choose.Central
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Double-ordered Volterra iteration bounds -/

public noncomputable section

set_option autoImplicit false

namespace InverseScattering

open MeasureTheory Set Filter Topology
open scoped Nat

/-- Iterating the characteristic-coordinate kernel integrates over both
ordered coordinates. The kernel may depend on the endpoint and the integration variables. -/
@[expose] def schwarzVolterraTerm (K : ℝ → ℝ → ℝ → ℝ → ℂ) (f : ℝ → ℝ → ℂ) :
    ℕ → ℝ → ℝ → ℂ
  | 0, x, y => f x y
  | n + 1, x, y =>
    ∫ s in 0..x, ∫ t in 0..y, K x y s t * schwarzVolterraTerm K f n s t

private theorem integral_zero_to_pow (x : ℝ) (n : ℕ) :
    (∫ s in 0..x, s ^ n) = x ^ (n + 1) / (↑n + 1) := by
  rw [integral_pow, zero_pow (Nat.succ_ne_zero n), sub_zero]

private theorem norm_double_intervalIntegral_le_monomial
    {F : ℝ → ℝ → ℂ} {C x y : ℝ} (n : ℕ) (hx : 0 ≤ x) (hy : 0 ≤ y)
    (h : ∀ s ∈ Icc 0 x, ∀ t ∈ Icc 0 y, ‖F s t‖ ≤ C * s ^ n * t ^ n) :
    ‖∫ s in 0..x, ∫ t in 0..y, F s t‖ ≤
      C * (x ^ (n + 1) / (↑n + 1)) * (y ^ (n + 1) / (↑n + 1)) := by
  have hinner (s : ℝ) (hs : s ∈ Icc 0 x) :
      ‖∫ t in 0..y, F s t‖ ≤ C * s ^ n * (y ^ (n + 1) / (↑n + 1)) := by
    have hBound : Continuous (fun t : ℝ => C * s ^ n * t ^ n) :=
      continuous_const.mul (continuous_id.pow n)
    calc
      _ ≤ ∫ t in 0..y, C * s ^ n * t ^ n :=
        intervalIntegral.norm_integral_le_of_norm_le hy
          (Eventually.of_forall fun t ht => h s hs t (Ioc_subset_Icc_self ht))
          (hBound.intervalIntegrable _ _)
      _ = _ := by rw [intervalIntegral.integral_const_mul, integral_zero_to_pow]
  have hBound : Continuous (fun s : ℝ => (C * (y ^ (n + 1) / (↑n + 1))) * s ^ n) :=
    continuous_const.mul (continuous_id.pow n)
  calc
    _ ≤ ∫ s in 0..x, (C * (y ^ (n + 1) / (↑n + 1))) * s ^ n :=
      intervalIntegral.norm_integral_le_of_norm_le hx
        (Eventually.of_forall fun s hs => by
          simpa only [mul_right_comm C] using hinner s (Ioc_subset_Icc_self hs))
        (hBound.intervalIntegrable _ _)
    _ = _ := by rw [intervalIntegral.integral_const_mul, integral_zero_to_pow]; ring

/-- On a nonnegative rectangle the `n`th Volterra iterate has two
factorials in the denominator. -/
theorem norm_schwarzVolterraTerm_le {K : ℝ → ℝ → ℝ → ℝ → ℂ} {f : ℝ → ℝ → ℂ}
    {B M X Y : ℝ} (hB : 0 ≤ B)
    (hK : ∀ x ∈ Icc 0 X, ∀ y ∈ Icc 0 Y, ∀ s ∈ Icc 0 x, ∀ t ∈ Icc 0 y,
      ‖K x y s t‖ ≤ B)
    (hf : ∀ x ∈ Icc 0 X, ∀ y ∈ Icc 0 Y, ‖f x y‖ ≤ M)
    (n : ℕ) (x : ℝ) (hx : x ∈ Icc 0 X) (y : ℝ) (hy : y ∈ Icc 0 Y) :
    ‖schwarzVolterraTerm K f n x y‖ ≤ M * (B * x * y) ^ n / (↑(n !) : ℝ) ^ 2 := by
  have hBound : ∀ n : ℕ, ∀ x ∈ Icc (0 : ℝ) X, ∀ y ∈ Icc (0 : ℝ) Y,
      ‖schwarzVolterraTerm K f n x y‖ ≤ (M * B ^ n / (↑(n !) : ℝ) ^ 2) * x ^ n * y ^ n := by
    intro n
    induction n with
    | zero =>
      intro x hx y hy
      simpa [schwarzVolterraTerm] using hf x hx y hy
    | succ n ih =>
      intro x hx y hy
      have hn : (↑(n !) : ℝ) ≠ 0 := by positivity
      have hsuc : (↑n + 1 : ℝ) ≠ 0 := by positivity
      rw [schwarzVolterraTerm]
      calc
        _ ≤ (B * (M * B ^ n / (↑(n !) : ℝ) ^ 2)) * (x ^ (n + 1) / (↑n + 1)) *
            (y ^ (n + 1) / (↑n + 1)) := by
          apply norm_double_intervalIntegral_le_monomial n hx.1 hy.1
          intro s hs t ht
          rw [norm_mul]
          calc
            _ ≤ B * ((M * B ^ n / (↑(n !) : ℝ) ^ 2) * s ^ n * t ^ n) :=
              mul_le_mul (hK x hx y hy s hs t ht)
                (ih s ⟨hs.1, hs.2.trans hx.2⟩ t ⟨ht.1, ht.2.trans hy.2⟩)
                (norm_nonneg _) hB
            _ = _ := by ring
        _ = _ := by
          rw [Nat.factorial_succ, Nat.cast_mul, Nat.cast_succ, pow_succ B]
          field_simp
  calc
    _ ≤ _ := hBound n x hx y hy
    _ = _ := by rw [mul_pow, mul_pow]; ring

private theorem factorial_square_term_le_exp_even_term {a : ℝ} (ha : 0 ≤ a) (n : ℕ) :
    a ^ n / (↑(n !) : ℝ) ^ 2 ≤ (2 * Real.sqrt a) ^ (2 * n) / ↑((2 * n) !) := by
  have hpow : (2 * Real.sqrt a) ^ (2 * n) = (4 : ℝ) ^ n * a ^ n := by
    rw [pow_mul, mul_pow, Real.sq_sqrt ha, mul_pow]
    norm_num
  have hchoose : (↑(Nat.centralBinom n) : ℝ) ≤ (4 : ℝ) ^ n := by
    exact_mod_cast Nat.centralBinom_le_four_pow n
  have hfac : (↑((2 * n) !) : ℝ) = ↑(Nat.centralBinom n) * (↑(n !) : ℝ) ^ 2 := by
    rw [Nat.centralBinom_eq_two_mul_choose, pow_two, ← mul_assoc]
    exact_mod_cast (by simpa [two_mul] using (Nat.add_choose_mul_factorial_mul_factorial n n).symm :
      (2 * n) ! = (2 * n).choose n * n ! * n !)
  apply (div_le_div_iff₀ (by positivity) (by positivity)).2
  rw [hpow, hfac]
  calc
    _ = (↑(Nat.centralBinom n) : ℝ) * (a ^ n * (↑(n !) : ℝ) ^ 2) := by ring
    _ ≤ (4 : ℝ) ^ n * (a ^ n * (↑(n !) : ℝ) ^ 2) :=
      mul_le_mul_of_nonneg_right hchoose (by positivity)
    _ = _ := by ring

private theorem twice_nat_injective : Function.Injective (fun n : ℕ => 2 * n) :=
  fun _ _ h => Nat.mul_left_cancel (by decide) h

theorem summable_pow_div_factorial_sq {a : ℝ} (ha : 0 ≤ a) :
    Summable (fun n : ℕ => a ^ n / (↑(n !) : ℝ) ^ 2) := by
  have hExp := (Real.summable_pow_div_factorial (2 * Real.sqrt a)).comp_injective twice_nat_injective
  exact Summable.of_nonneg_of_le (fun n => by positivity)
    (factorial_square_term_le_exp_even_term ha) hExp

/-- Comparing to the even terms of the ordinary exponential series bounds the
entire double Volterra majorant by \`exp (2 * sqrt a)\`. -/
theorem tsum_pow_div_factorial_sq_le_exp {a : ℝ} (ha : 0 ≤ a) :
    (∑' n : ℕ, a ^ n / (↑(n !) : ℝ) ^ 2) ≤ Real.exp (2 * Real.sqrt a) := by
  rw [Real.exp_eq_exp_ℝ, NormedSpace.exp_eq_tsum_div]
  exact Summable.tsum_le_tsum_of_inj (fun n : ℕ => 2 * n) twice_nat_injective
    (fun j _ => by positivity) (factorial_square_term_le_exp_even_term ha)
    (summable_pow_div_factorial_sq ha) (Real.summable_pow_div_factorial _)

/-- The sum of the Volterra iterates has the exponential estimate with a
square-root exponent. -/
theorem norm_tsum_schwarzVolterraTerm_le {K : ℝ → ℝ → ℝ → ℝ → ℂ} {f : ℝ → ℝ → ℂ}
    {B M X Y : ℝ} (hB : 0 ≤ B) (hM : 0 ≤ M)
    (hK : ∀ x ∈ Icc 0 X, ∀ y ∈ Icc 0 Y, ∀ s ∈ Icc 0 x, ∀ t ∈ Icc 0 y,
      ‖K x y s t‖ ≤ B)
    (hf : ∀ x ∈ Icc 0 X, ∀ y ∈ Icc 0 Y, ‖f x y‖ ≤ M)
    (x : ℝ) (hx : x ∈ Icc 0 X) (y : ℝ) (hy : y ∈ Icc 0 Y) :
    ‖∑' n : ℕ, schwarzVolterraTerm K f n x y‖ ≤ M * Real.exp (2 * Real.sqrt (B * x * y)) := by
  have ha : 0 ≤ B * x * y := by exact mul_nonneg (mul_nonneg hB hx.1) hy.1
  have hb := summable_pow_div_factorial_sq ha
  have hbound (n : ℕ) : ‖schwarzVolterraTerm K f n x y‖ ≤
      M * ((B * x * y) ^ n / (↑(n !) : ℝ) ^ 2) := by
    rw [← mul_div_assoc]
    exact norm_schwarzVolterraTerm_le hB hK hf n x hx y hy
  calc
    _ ≤ ∑' n : ℕ, M * ((B * x * y) ^ n / (↑(n !) : ℝ) ^ 2) :=
      tsum_of_norm_bounded (hb.mul_left M).hasSum hbound
    _ = M * (∑' n : ℕ, (B * x * y) ^ n / (↑(n !) : ℝ) ^ 2) := hb.tsum_mul_left M
    _ ≤ _ := mul_le_mul_of_nonneg_left (tsum_pow_div_factorial_sq_le_exp ha) hM

/-- A square-root exponent loss is negligible if the height gap dominates
the square root of the observation height. -/
theorem tendsto_normalized_schwarzVolterra_of_height_gap {ι : Type*} {l : Filter ι}
    {Y H : ι → ℝ} {f : ι → ℂ} {k C : ℝ} (hk : 0 < k)
    (hY : Tendsto Y l atTop)
    (hgap : Tendsto (fun j => (Y j - H j) / Real.sqrt (Y j)) l atTop)
    (hf : ∀ᶠ j in l, ‖f j‖ ≤ Real.exp ((k / 2) * H j + C * Real.sqrt (Y j))) :
    Tendsto (fun j => ‖f j‖ / Real.exp ((k / 2) * Y j)) l (𝓝 0) := by
  have hk₂ : 0 < k / 2 := by positivity
  have hsqrt := Real.tendsto_sqrt_atTop.comp hY
  let exponent := fun j => (k / 2) * H j + C * Real.sqrt (Y j) - (k / 2) * Y j
  have hExp : Tendsto exponent l atBot := by
    refine tendsto_atBot.mpr fun b => ?_
    filter_upwards [hgap.eventually (eventually_ge_atTop ((C + 1) / (k / 2))),
      hY.eventually (eventually_gt_atTop (0 : ℝ)),
      hsqrt.eventually (eventually_ge_atTop (-b))] with j hj hYj hbj
    have hgapj := (le_div_iff₀ (Real.sqrt_pos.2 hYj)).1 hj
    have hscaled := mul_le_mul_of_nonneg_left hgapj hk₂.le
    have hcancel :
        (k / 2) * ((C + 1) / (k / 2) * Real.sqrt (Y j)) = (C + 1) * Real.sqrt (Y j) := by
      field_simp
    rw [hcancel] at hscaled
    change -b ≤ Real.sqrt (Y j) at hbj
    dsimp [exponent]
    calc
      _ = (C + 1) * Real.sqrt (Y j) - (k / 2) * (Y j - H j) - Real.sqrt (Y j) := by ring
      _ ≤ b := by linarith only [hscaled, hbj]
  refine squeeze_zero' (Eventually.of_forall fun j => by positivity) ?_
    (Real.tendsto_exp_atBot.comp hExp)
  filter_upwards [hf] with j hj
  calc
    _ ≤ Real.exp ((k / 2) * H j + C * Real.sqrt (Y j)) / Real.exp ((k / 2) * Y j) :=
      div_le_div_of_nonneg_right hj (Real.exp_pos _).le
    _ = _ := (Real.exp_sub _ _).symm

/-- A wave of at least the target exponential modulus cannot be canceled
eventually by a source term in the preceding regime. -/
theorem eventually_schwarzVolterra_add_ne_zero {ι : Type*} {l : Filter ι}
    {Y H : ι → ℝ} {f g : ι → ℂ} {k C : ℝ} (hk : 0 < k)
    (hY : Tendsto Y l atTop)
    (hgap : Tendsto (fun j => (Y j - H j) / Real.sqrt (Y j)) l atTop)
    (hf : ∀ᶠ j in l, ‖f j‖ ≤ Real.exp ((k / 2) * H j + C * Real.sqrt (Y j)))
    (hg : ∀ᶠ j in l, Real.exp ((k / 2) * Y j) ≤ ‖g j‖) :
    ∀ᶠ j in l, g j + f j ≠ 0 := by
  have hlimit := tendsto_normalized_schwarzVolterra_of_height_gap hk hY hgap hf
  filter_upwards [hlimit.eventually (Iio_mem_nhds (by norm_num : (0 : ℝ) < 1)), hg] with j h jg
  have hlt : ‖f j‖ < Real.exp ((k / 2) * Y j) := by
    have h' := (div_lt_iff₀ (Real.exp_pos ((k / 2) * Y j))).1 h
    simpa only [one_mul] using h'
  intro he
  have hEq : g j = -f j := eq_neg_of_add_eq_zero_left he
  rw [hEq, norm_neg] at jg
  exact (not_le_of_gt hlt) jg

/-- On rectangles of fixed horizontal width and growing vertical height,
the bounded-kernel Volterra series cannot cancel an incident wave at the
larger height if the source heights have the required square-root gap. -/
theorem eventually_incident_add_schwarzVolterra_series_ne_zero {ι : Type*} {l : Filter ι}
    {Y H : ι → ℝ} {g : ι → ℂ}
    {K : ι → ℝ → ℝ → ℝ → ℝ → ℂ} {f : ι → ℝ → ℝ → ℂ} {k B X : ℝ}
    (hk : 0 < k) (hB : 0 ≤ B) (hX : 0 ≤ X)
    (hY : Tendsto Y l atTop)
    (hgap : Tendsto (fun j => (Y j - H j) / Real.sqrt (Y j)) l atTop)
    (hK : ∀ᶠ j in l, ∀ x ∈ Icc 0 X, ∀ y ∈ Icc 0 (Y j),
      ∀ s ∈ Icc 0 x, ∀ t ∈ Icc 0 y, ‖K j x y s t‖ ≤ B)
    (hf : ∀ᶠ j in l, ∀ x ∈ Icc 0 X, ∀ y ∈ Icc 0 (Y j),
      ‖f j x y‖ ≤ Real.exp ((k / 2) * H j))
    (hg : ∀ᶠ j in l, Real.exp ((k / 2) * Y j) ≤ ‖g j‖) :
    ∀ᶠ j in l, g j + (∑' n : ℕ, schwarzVolterraTerm (K j) (f j) n X (Y j)) ≠ 0 := by
  apply eventually_schwarzVolterra_add_ne_zero (C := 2 * Real.sqrt (B * X)) hk hY hgap _ hg
  filter_upwards [hK, hf, hY.eventually (eventually_ge_atTop (0 : ℝ))] with j hjK hjf hjY
  calc
    _ ≤ Real.exp ((k / 2) * H j) * Real.exp (2 * Real.sqrt (B * X * Y j)) :=
      norm_tsum_schwarzVolterraTerm_le hB (Real.exp_pos _).le hjK hjf
        X ⟨hX, le_rfl⟩ (Y j) ⟨hjY, le_rfl⟩
    _ = _ := by rw [← Real.exp_add, Real.sqrt_mul (mul_nonneg hB hX), mul_assoc]

end InverseScattering
