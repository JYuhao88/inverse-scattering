module

public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Tactic.Ring

/-! # Outgoing and incoming phases cannot cancel on a tail -/

public section

open Filter Topology

set_option autoImplicit false

namespace InverseScattering

/-- A sum of outgoing and incoming phases at positive frequency tends to
zero at infinity only when both coefficients are zero. Sample at a full
period and at a quarter-period shift. -/
theorem twoPhase_coefficients_eq_zero_of_tendsto_zero {γ : ℝ} {A B : ℂ} (hγ : 0 < γ)
    (h : Tendsto (fun r : ℝ => A * Complex.exp ((γ * r : ℝ) * Complex.I) +
      B * Complex.exp ((-(γ * r) : ℝ) * Complex.I)) atTop (𝓝 0)) :
    A = 0 ∧ B = 0 := by
  let step : ℝ := (2 * Real.pi) / γ
  let shift : ℝ := (Real.pi / 2) / γ
  let p (n : ℕ) : ℝ := (n : ℝ) * step
  let q (n : ℕ) : ℝ := p n + shift
  have hstep : γ * step = 2 * Real.pi :=
    (mul_comm _ _).trans (div_mul_cancel₀ _ hγ.ne')
  have hshift : γ * shift = Real.pi / 2 :=
    (mul_comm _ _).trans (div_mul_cancel₀ _ hγ.ne')
  have hp : Tendsto p atTop atTop :=
    tendsto_natCast_atTop_atTop.atTop_mul_const (div_pos (mul_pos two_pos Real.pi_pos) hγ)
  have hq : Tendsto q atTop atTop := tendsto_atTop_add_const_right _ shift hp
  have hpPos (n : ℕ) : Complex.exp ((γ * p n : ℝ) * Complex.I) = 1 := by
    have harg : γ * p n = (n : ℝ) * (2 * Real.pi) := by
      change γ * ((n : ℝ) * step) = _
      rw [mul_left_comm, hstep]
    rw [harg]
    simpa only [Complex.ofReal_mul, Complex.ofReal_natCast, Complex.ofReal_ofNat, mul_assoc]
      using Complex.exp_nat_mul_two_pi_mul_I n
  have hpNeg (n : ℕ) : Complex.exp ((-(γ * p n) : ℝ) * Complex.I) = 1 := by
    rw [Complex.ofReal_neg, neg_mul, Complex.exp_neg, hpPos, inv_one]
  have hqPos (n : ℕ) : Complex.exp ((γ * q n : ℝ) * Complex.I) = Complex.I := by
    have harg : γ * q n = γ * p n + Real.pi / 2 := by
      change γ * (p n + shift) = _
      rw [mul_add, hshift]
    simp only [harg, Complex.ofReal_add, add_mul, Complex.exp_add, hpPos, one_mul,
      Complex.ofReal_div, Complex.ofReal_ofNat, Complex.exp_pi_div_two_mul_I]
  have hqNeg (n : ℕ) : Complex.exp ((-(γ * q n) : ℝ) * Complex.I) = -Complex.I := by
    rw [Complex.ofReal_neg, neg_mul, Complex.exp_neg, hqPos, Complex.inv_I]
  have hplus : Tendsto (fun _ : ℕ => A + B) atTop (𝓝 0) := by
    apply (h.comp hp).congr
    intro n
    simp only [Function.comp_apply, hpPos, hpNeg, mul_one]
  have hminus : Tendsto (fun _ : ℕ => (A - B) * Complex.I) atTop (𝓝 0) := by
    apply (h.comp hq).congr
    intro n
    simp only [Function.comp_apply, hqPos, hqNeg, mul_neg, sub_eq_add_neg, add_mul, neg_mul]
  have hsumZero : A + B = 0 := tendsto_nhds_unique tendsto_const_nhds hplus
  have hprodZero : (A - B) * Complex.I = 0 := tendsto_nhds_unique tendsto_const_nhds hminus
  have hab : A = B := sub_eq_zero.mp ((mul_eq_zero.mp hprodZero).resolve_right Complex.I_ne_zero)
  rw [hab, ← two_mul, mul_eq_zero] at hsumZero
  have hb : B = 0 := hsumZero.resolve_left two_ne_zero
  exact ⟨hab.trans hb, hb⟩

/-- A nonzero incoming coefficient prevents weighted decay of the field. -/
theorem not_tendsto_weighted_zero_of_incoming_coefficient
    {γ : ℝ} {A B : ℂ} {u : ℝ → ℂ} (hγ : 0 < γ) (hB : B ≠ 0)
    (h : Tendsto (fun r : ℝ => (r : ℂ) * u r - A * Complex.exp ((γ * r : ℝ) * Complex.I) -
      B * Complex.exp ((-(γ * r) : ℝ) * Complex.I)) atTop (𝓝 0)) :
    ¬ Tendsto (fun r : ℝ => (r : ℂ) * u r) atTop (𝓝 0) := by
  intro hu
  have hsum := hu.sub h
  rw [sub_zero] at hsum
  exact hB (twoPhase_coefficients_eq_zero_of_tendsto_zero hγ
    (hsum.congr fun r => by ring)).2

/-- A field with a nonzero incoming coefficient cannot vanish at all
sufficiently large radii. -/
theorem not_eventually_zero_of_incoming_coefficient
    {γ : ℝ} {A B : ℂ} {u : ℝ → ℂ} (hγ : 0 < γ) (hB : B ≠ 0)
    (h : Tendsto (fun r : ℝ => (r : ℂ) * u r - A * Complex.exp ((γ * r : ℝ) * Complex.I) -
      B * Complex.exp ((-(γ * r) : ℝ) * Complex.I)) atTop (𝓝 0)) :
    ¬ (∀ᶠ r in atTop, u r = 0) := by
  intro hu
  apply not_tendsto_weighted_zero_of_incoming_coefficient hγ hB h
  apply tendsto_const_nhds.congr'
  filter_upwards [hu] with r hr
  rw [hr, mul_zero]

end InverseScattering
