module

public import Mathlib.Analysis.Normed.Module.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # An alternating finite difference for radial traces -/

public noncomputable section

open Set

set_option autoImplicit false

namespace InverseScattering

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- One filtered sample is half the difference of two adjacent samples. -/
@[expose] def alternatingTraceStep (h : ℝ) (f : ℝ → E) (x : ℝ) : E :=
  (1 / 2 : ℝ) • (f x - f (x + h))

/-- The filter leaves an anti-periodic signal unchanged, at every order. -/
theorem alternatingTrace_iterate_of_antiperiodic {h : ℝ} {f : ℝ → E}
    (hf : ∀ x, f (x + h) = -f x) (q : ℕ) :
    (alternatingTraceStep h)^[q] f = f := by
  have hstep : alternatingTraceStep h f = f := by
    funext x
    rw [alternatingTraceStep, hf x, sub_neg_eq_add, ← two_smul ℝ, smul_smul]
    norm_num
  induction q with
  | zero => rfl
  | succ q ih => rw [Function.iterate_succ_apply', ih, hstep]

/-- The iterated filter only uses the (q+1) consecutive samples. If these
are bounded by (M), the filtered value is bounded by the same (M). -/
theorem alternatingTrace_norm_iterate_le {h M : ℝ} {f : ℝ → E} (q : ℕ) (x : ℝ)
    (hf : ∀ j : ℕ, j ≤ q → ‖f (x + (j : ℝ) * h)‖ ≤ M) :
    ‖((alternatingTraceStep h)^[q] f) x‖ ≤ M := by
  induction q generalizing x with
  | zero =>
      simpa using hf 0 le_rfl
  | succ q ih =>
      rw [Function.iterate_succ_apply', alternatingTraceStep, norm_smul]
      have ha := ih x (fun j hj => hf j (hj.trans (Nat.le_succ q)))
      have hb : ‖((alternatingTraceStep h)^[q] f) (x + h)‖ ≤ M := by
        apply ih
        intro j hj
        have harg : x + h + (j : ℝ) * h = x + (↑(j + 1) : ℝ) * h := by
          push_cast
          ring
        rw [harg]
        exact hf (j + 1) (Nat.succ_le_succ hj)
      calc
        _ ≤ ‖(1 / 2 : ℝ)‖ *
            (‖((alternatingTraceStep h)^[q] f) x‖ +
              ‖((alternatingTraceStep h)^[q] f) (x + h)‖) :=
          mul_le_mul_of_nonneg_left (norm_sub_le _ _) (norm_nonneg _)
        _ ≤ M := by rw [Real.norm_of_nonneg (by norm_num : (0 : ℝ) ≤ 1 / 2)]; linarith

/-- A uniform bound on the original interval controls the filtered trace
on the interval shortened by the total displacement of the stencil. -/
theorem alternatingTrace_norm_iterate_le_on_Icc {h l r M : ℝ} {f : ℝ → E}
    (hh : 0 ≤ h) (hf : ∀ x ∈ Icc l r, ‖f x‖ ≤ M) (q : ℕ) :
    ∀ x ∈ Icc l (r - (q : ℝ) * h), ‖((alternatingTraceStep h)^[q] f) x‖ ≤ M := by
  intro x hx
  apply alternatingTrace_norm_iterate_le q x
  intro j hj
  apply hf
  refine ⟨hx.1.trans (le_add_of_nonneg_right (mul_nonneg (Nat.cast_nonneg j) hh)), ?_⟩
  have hjR : (j : ℝ) ≤ (q : ℝ) := Nat.cast_le.mpr hj
  have hmul := mul_le_mul_of_nonneg_right hjR hh
  linarith only [hx.2, hmul]

/-- A complex shift eigenfunction is multiplied by (((1-lambda)/2)^q)
at order (q) of the filter. -/
theorem alternatingTrace_iterate_of_shift_mul {h : ℝ} {f : ℝ → ℂ} {zeta : ℂ}
    (hf : ∀ x, f (x + h) = zeta * f x) (q : ℕ) :
    (alternatingTraceStep h)^[q] f = fun x => ((1 - zeta) / 2) ^ q * f x := by
  induction q with
  | zero => funext x; simp
  | succ q ih =>
      rw [Function.iterate_succ_apply', ih]
      funext x
      simp only [alternatingTraceStep, hf, Complex.real_smul, Complex.ofReal_div,
        Complex.ofReal_one, Complex.ofReal_ofNat, pow_succ]
      ring

/-- The exact complex multiplier on a wave of one real spatial frequency. -/
theorem alternatingTrace_iterate_exp (h m : ℝ) (q : ℕ) :
    (alternatingTraceStep h)^[q] (fun x : ℝ => Complex.exp (Complex.I * ↑(m * x))) =
      fun x => ((1 - Complex.exp (Complex.I * ↑(m * h))) / 2) ^ q *
        Complex.exp (Complex.I * ↑(m * x)) := by
  apply alternatingTrace_iterate_of_shift_mul
  intro x
  rw [show Complex.I * ↑(m * (x + h)) =
    Complex.I * ↑(m * h) + Complex.I * ↑(m * x) by push_cast; ring, Complex.exp_add]

/-- The single-step filter suppresses low frequencies at least linearly
in their phase increment, with exact Lipschitz constant one before division. -/
theorem norm_one_sub_exp_I_mul_le_abs (u : ℝ) :
    ‖1 - Complex.exp (Complex.I * (u : ℂ))‖ ≤ |u| := by
  rw [norm_sub_rev, Complex.norm_exp_I_mul_ofReal_sub_one, Real.norm_eq_abs, abs_mul,
    abs_of_nonneg (by norm_num : (0 : ℝ) ≤ 2)]
  calc
    _ ≤ 2 * |u / 2| := mul_le_mul_of_nonneg_left Real.abs_sin_le_abs (by norm_num)
    _ = |u| := by rw [abs_div, abs_of_nonneg (by norm_num : (0 : ℝ) ≤ 2)]; ring

/-- On a unit plane wave the (q)-fold attenuation is bounded by the
(q)-th power of half its phase increment. -/
theorem alternatingTrace_norm_iterate_exp_le (h m x : ℝ) (q : ℕ) :
    ‖((alternatingTraceStep h)^[q] (fun t : ℝ => Complex.exp (Complex.I * ↑(m * t)))) x‖
      ≤ (|m * h| / 2) ^ q := by
  rw [congrFun (alternatingTrace_iterate_exp h m q) x, norm_mul,
    Complex.norm_exp_I_mul_ofReal, mul_one, norm_pow, norm_div]
  norm_num only [Complex.norm_ofNat]
  have hinc := norm_one_sub_exp_I_mul_le_abs (m * h)
  apply pow_le_pow_left₀ (by positivity)
  exact div_le_div_of_nonneg_right hinc (by norm_num)

end InverseScattering
