module

public import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
public import Mathlib.Analysis.SpecialFunctions.Exponential
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Exponential Volterra estimates on monotone Schwarz triangles -/

public noncomputable section

set_option autoImplicit false

namespace InverseScattering

open MeasureTheory Set Filter
open scoped Nat

/-- The Schwarz triangle's envelope, with positive exponential rate in height. -/
@[expose] def schwarzTriangleWeight (σ : ℝ → ℝ) (lam α x y : ℝ) : ℝ :=
  Real.sqrt (1 + y) * Real.exp (α * y + (lam - α) * σ x)

/-- Iterated Volterra integrals retain the moving lower edge of the triangle.
For an equation integrated from `x₀` to `x`, absorb the orientation into `K`. -/
@[expose] def schwarzWeightedTriangleTerm (σ : ℝ → ℝ) (x₀ : ℝ)
    (K f : ℝ → ℝ → ℂ) : ℕ → ℝ → ℝ → ℂ
  | 0, x, y => f x y
  | n + 1, x, y =>
    ∫ s in x..x₀, ∫ t in σ x..y, K s t * schwarzWeightedTriangleTerm σ x₀ K f n s t

theorem schwarzTriangleWeight_le_mul_exp {σ : ℝ → ℝ} {lam α x y s t : ℝ}
    (hαlam : α ≤ lam) (hσ : σ s ≤ σ x) (ht : t ≤ y) :
    schwarzTriangleWeight σ lam α s t ≤
      schwarzTriangleWeight σ lam α x y * Real.exp (-α * (y - t)) := by
  unfold schwarzTriangleWeight
  rw [mul_assoc, ← Real.exp_add]
  apply mul_le_mul (Real.sqrt_le_sqrt (by linarith)) _ (Real.exp_pos _).le (Real.sqrt_nonneg _)
  apply Real.exp_le_exp.mpr
  have h := mul_le_mul_of_nonneg_left hσ (sub_nonneg.mpr hαlam)
  linarith only [h]

theorem schwarzTriangleWeight_ratio_le {σ : ℝ → ℝ} {lam α x y s t : ℝ}
    (hαlam : α ≤ lam) (hσ : σ s ≤ σ x) (ht : t ≤ y) (hy : 0 ≤ y) :
    schwarzTriangleWeight σ lam α s t / schwarzTriangleWeight σ lam α x y ≤
      Real.exp (-α * (y - t)) := by
  have hp : 0 < schwarzTriangleWeight σ lam α x y := by
    unfold schwarzTriangleWeight
    positivity
  exact (div_le_iff₀ hp).2 (by
    rw [mul_comm]
    exact schwarzTriangleWeight_le_mul_exp hαlam hσ ht)

private theorem integral_schwarz_exp_le {α b y : ℝ} (hα : 0 < α) :
    (∫ t in b..y, Real.exp (-α * (y - t))) ≤ 1 / α := by
  simp_rw [show ∀ t : ℝ, -α * (y - t) = α * t - α * y by intro t; ring]
  rw [intervalIntegral.integral_comp_mul_sub Real.exp hα.ne' (α * y), sub_self,
    integral_exp, Real.exp_zero, smul_eq_mul, one_div]
  nth_rw 2 [← mul_one α⁻¹]
  exact mul_le_mul_of_nonneg_left (sub_le_self _ (Real.exp_pos _).le) (by positivity)

private theorem integral_schwarz_width_pow (x x₀ : ℝ) (n : ℕ) :
    (∫ s in x..x₀, (x₀ - s) ^ n) = (x₀ - x) ^ (n + 1) / (↑n + 1) := by
  rw [intervalIntegral.integral_comp_sub_left (fun u : ℝ => u ^ n) x₀, sub_self,
    integral_pow, zero_pow (Nat.succ_ne_zero n), sub_zero]

/-- The exponential height weight makes each vertical integration cost at most
`1 / α`. The horizontal ordering then gives one factorial. -/
theorem norm_schwarzWeightedTriangleTerm_le
    {σ : ℝ → ℝ} {K f : ℝ → ℝ → ℂ} {a x₀ lam α B C : ℝ}
    (hα : 0 < α) (hαlam : α ≤ lam) (hB : 0 ≤ B) (hC : 0 ≤ C)
    (hσ : AntitoneOn σ (Ioc a x₀))
    (hK : ∀ x ∈ Ioc a x₀, ∀ y, σ x ≤ y → ‖K x y‖ ≤ B)
    (hf : ∀ x ∈ Ioc a x₀, ∀ y, σ x ≤ y → ‖f x y‖ ≤ C * schwarzTriangleWeight σ lam α x y)
    (n : ℕ) (x : ℝ) (hx : x ∈ Ioc a x₀) (y : ℝ) (hy : σ x ≤ y) :
    ‖schwarzWeightedTriangleTerm σ x₀ K f n x y‖ ≤
      (C * schwarzTriangleWeight σ lam α x y) * ((B / α) * (x₀ - x)) ^ n / ↑(n !) := by
  induction n generalizing x y with
  | zero =>
    simpa [schwarzWeightedTriangleTerm] using hf x hx y hy
  | succ n ih =>
    let N := schwarzTriangleWeight σ lam α x y
    let D := B * (C * N * (B / α) ^ n / ↑(n !))
    have hD : 0 ≤ D := by unfold D N schwarzTriangleWeight; positivity
    have hinner (s : ℝ) (hs : s ∈ Icc x x₀) :
        ‖∫ t in σ x..y, K s t * schwarzWeightedTriangleTerm σ x₀ K f n s t‖ ≤
          (D / α) * (x₀ - s) ^ n := by
      have hs' : s ∈ Ioc a x₀ := ⟨hx.1.trans_le hs.1, hs.2⟩
      have hsσ : σ s ≤ σ x := hσ hx hs' hs.1
      have hmajor (t : ℝ) (ht : t ∈ Icc (σ x) y) :
          ‖K s t * schwarzWeightedTriangleTerm σ x₀ K f n s t‖ ≤
            (D * (x₀ - s) ^ n) * Real.exp (-α * (y - t)) := by
        have ht' := hsσ.trans ht.1
        have hnonneg : 0 ≤ C * ((B / α) * (x₀ - s)) ^ n / (↑(n !) : ℝ) := by
          have : 0 ≤ x₀ - s := sub_nonneg.mpr hs.2
          positivity
        calc
          _ ≤ B * ((C * schwarzTriangleWeight σ lam α s t) *
              ((B / α) * (x₀ - s)) ^ n / ↑(n !)) := by
            rw [norm_mul]
            exact mul_le_mul (hK s hs' t ht') (ih s hs' t ht') (norm_nonneg _) hB
          _ = B * ((C * ((B / α) * (x₀ - s)) ^ n / ↑(n !)) *
              schwarzTriangleWeight σ lam α s t) := by ring
          _ ≤ B * ((C * ((B / α) * (x₀ - s)) ^ n / ↑(n !)) *
              (N * Real.exp (-α * (y - t)))) :=
            mul_le_mul_of_nonneg_left
              (mul_le_mul_of_nonneg_left (schwarzTriangleWeight_le_mul_exp hαlam hsσ ht.2) hnonneg)
              hB
          _ = _ := by dsimp [D]; rw [mul_pow]; ring
      have hcont : Continuous
          (fun t : ℝ => (D * (x₀ - s) ^ n) * Real.exp (-α * (y - t))) := by fun_prop
      have hcoef : 0 ≤ D * (x₀ - s) ^ n :=
        mul_nonneg hD (pow_nonneg (sub_nonneg.mpr hs.2) n)
      calc
        _ ≤ ∫ t in σ x..y, (D * (x₀ - s) ^ n) * Real.exp (-α * (y - t)) :=
          intervalIntegral.norm_integral_le_of_norm_le hy
            (Eventually.of_forall fun t ht => hmajor t (Ioc_subset_Icc_self ht))
            (hcont.intervalIntegrable _ _)
        _ ≤ (D * (x₀ - s) ^ n) * (1 / α) := by
          rw [intervalIntegral.integral_const_mul]
          exact mul_le_mul_of_nonneg_left (integral_schwarz_exp_le hα) hcoef
        _ = _ := by ring
    have hcont : Continuous (fun s : ℝ => (D / α) * (x₀ - s) ^ n) := by fun_prop
    rw [schwarzWeightedTriangleTerm]
    calc
      _ ≤ ∫ s in x..x₀, (D / α) * (x₀ - s) ^ n :=
        intervalIntegral.norm_integral_le_of_norm_le hx.2
          (Eventually.of_forall fun s hs => hinner s (Ioc_subset_Icc_self hs))
          (hcont.intervalIntegrable _ _)
      _ = (D / α) * ((x₀ - x) ^ (n + 1) / (↑n + 1)) := by
        rw [intervalIntegral.integral_const_mul, integral_schwarz_width_pow]
      _ = _ := by
        have hfact : (↑(n !) : ℝ) ≠ 0 := by positivity
        have hn : (↑n + 1 : ℝ) ≠ 0 := by positivity
        rw [mul_pow, pow_succ (B / α), Nat.factorial_succ, Nat.cast_mul, Nat.cast_succ]
        dsimp [D, N]
        field_simp [hα.ne']

/-- The actual integral iterates are summable and obey the weighted
exponential majorant pointwise throughout the triangle. -/
theorem summable_and_norm_tsum_schwarzWeightedTriangleTerm_le
    {σ : ℝ → ℝ} {K f : ℝ → ℝ → ℂ} {a x₀ lam α B C : ℝ}
    (hα : 0 < α) (hαlam : α ≤ lam) (hB : 0 ≤ B) (hC : 0 ≤ C)
    (hσ : AntitoneOn σ (Ioc a x₀))
    (hK : ∀ x ∈ Ioc a x₀, ∀ y, σ x ≤ y → ‖K x y‖ ≤ B)
    (hf : ∀ x ∈ Ioc a x₀, ∀ y, σ x ≤ y → ‖f x y‖ ≤ C * schwarzTriangleWeight σ lam α x y)
    (x : ℝ) (hx : x ∈ Ioc a x₀) (y : ℝ) (hy : σ x ≤ y) :
    Summable (fun n => schwarzWeightedTriangleTerm σ x₀ K f n x y) ∧
      ‖∑' n : ℕ, schwarzWeightedTriangleTerm σ x₀ K f n x y‖ ≤
        C * schwarzTriangleWeight σ lam α x y * Real.exp ((B / α) * (x₀ - x)) := by
  let c := C * schwarzTriangleWeight σ lam α x y
  let u := (B / α) * (x₀ - x)
  have hs := (Real.summable_pow_div_factorial u).mul_left c
  have hn (n : ℕ) : ‖schwarzWeightedTriangleTerm σ x₀ K f n x y‖ ≤ c * (u ^ n / ↑(n !)) := by
    rw [← mul_div_assoc]
    exact norm_schwarzWeightedTriangleTerm_le hα hαlam hB hC hσ hK hf n x hx y hy
  refine ⟨hs.of_norm_bounded hn, tsum_of_norm_bounded ?_ hn⟩
  have he : HasSum (fun n : ℕ => u ^ n / ↑(n !)) (Real.exp u) := by
    rw [Real.exp_eq_exp_ℝ, NormedSpace.exp_eq_tsum_div]
    exact (Real.summable_pow_div_factorial u).hasSum
  exact he.mul_left c

/-- For the sum of the Volterra iterates, the normalized envelope has the
explicit exponential decay in height above the moving lower wall. -/
theorem norm_tsum_schwarzWeightedTriangleTerm_div_le
    {σ : ℝ → ℝ} {K f : ℝ → ℝ → ℂ} {a x₀ lam α B C : ℝ}
    (hα : 0 < α) (hαlam : α ≤ lam) (hB : 0 ≤ B) (hC : 0 ≤ C)
    (hσ : AntitoneOn σ (Ioc a x₀))
    (hK : ∀ x ∈ Ioc a x₀, ∀ y, σ x ≤ y → ‖K x y‖ ≤ B)
    (hf : ∀ x ∈ Ioc a x₀, ∀ y, σ x ≤ y → ‖f x y‖ ≤ C * schwarzTriangleWeight σ lam α x y)
    (x : ℝ) (hx : x ∈ Ioc a x₀) (y : ℝ) (hy : σ x ≤ y) (hy₀ : 0 ≤ y) :
    ‖∑' n : ℕ, schwarzWeightedTriangleTerm σ x₀ K f n x y‖ /
        (Real.sqrt (1 + y) * Real.exp (lam * y)) ≤
      C * Real.exp ((B / α) * (x₀ - a)) * Real.exp (-(lam - α) * (y - σ x)) := by
  let scale := Real.sqrt (1 + y) * Real.exp (lam * y)
  have hp : 0 < scale := by unfold scale; positivity
  have hweight : schwarzTriangleWeight σ lam α x y =
      scale * Real.exp (-(lam - α) * (y - σ x)) := by
    unfold schwarzTriangleWeight scale
    rw [mul_assoc, ← Real.exp_add]
    congr 2
    ring
  have hwidth : Real.exp ((B / α) * (x₀ - x)) ≤ Real.exp ((B / α) * (x₀ - a)) := by
    apply Real.exp_le_exp.mpr
    exact mul_le_mul_of_nonneg_left (sub_le_sub_left hx.1.le x₀) (div_nonneg hB hα.le)
  apply (div_le_iff₀ hp).2
  calc
    _ ≤ C * schwarzTriangleWeight σ lam α x y * Real.exp ((B / α) * (x₀ - x)) :=
      (summable_and_norm_tsum_schwarzWeightedTriangleTerm_le
        hα hαlam hB hC hσ hK hf x hx y hy).2
    _ ≤ C * schwarzTriangleWeight σ lam α x y * Real.exp ((B / α) * (x₀ - a)) :=
      mul_le_mul_of_nonneg_left hwidth (by unfold schwarzTriangleWeight; positivity)
    _ = _ := by rw [hweight]; ring

end InverseScattering
