module

public import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-! # Mass separation at a screened equilibrium center

The two potential costs, the square completion used inside a chamber,
and an explicit quantitative consequence of the three mass estimates.
The estimates themselves are hypotheses here.
-/

public section
open scoped InnerProductSpace
set_option autoImplicit false
namespace InverseScattering

/-- a and b separate the two cross pairings against the same center. -/
theorem chamber_screen_cost {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    (D X : E) :
    (‖D‖^2 - ⟪D, X⟫_ℝ) + (‖X‖^2 - ⟪D, X⟫_ℝ) = ‖D - X‖^2 := by
  rw [norm_sub_sq_real]
  ring

/-- The pointwise square completion for the test f²/(w+ρ), with
a=f/(w+ρ), u=∇f and v=∇w. -/
theorem chamber_picones_bound {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    (u v : E) (a : ℝ) :
    2*a*⟪u,v⟫_ℝ - a^2*‖v‖^2 ≤ ‖u‖^2 := by
  have h := sq_nonneg ‖u - a • v‖
  rw [norm_sub_sq_real, real_inner_smul_right, norm_smul, mul_pow,
    Real.norm_eq_abs, sq_abs] at h
  linarith

/-- A strict concentration threshold after inserting s=δ/K².
x is the normalized two-thirds power in the inner mass estimate. -/
theorem chamber_scale_inner (K A x : ℝ)
    (h : x^3 = K^6*(K^2*A)^2) :
    x^3 = (K^5*A)^2 := by
  rw [h]
  ring

/-- The two terms from the gradient estimate after t=δ/K.
The fixed powers of δ are absorbed in the constants. -/
theorem chamber_scale_outer (K B : ℝ) :
    K*(K^2*B+K^8*B^3) = K^3*B+(K^3*B)^3 := by
  ring

/-- Quantitative contradiction for a normalized chamber mode.
A and B here are the already scaled costs K^5 a and K^3 b. -/
theorem chamber_mass_separation (A B x C : ℝ) (hC : 1 ≤ C)
    (ha : 0 ≤ A) (hb : 0 ≤ B) (hx : x^3 ≤ A^2)
    (hm : 1 ≤ 1/2 + C*(x+B+B^3)) :
    1 ≤ (8*C)^3*(A+B) := by
  by_contra! hs
  have hc : 0 < C := by linarith
  have hd : 1 ≤ 8*C := by linarith
  have he : 8*C ≤ (8*C)^3 := by
    have h₁ := mul_le_mul_of_nonneg_left hd (show 0 ≤ 8*C by linarith)
    have h₂ := mul_le_mul_of_nonneg_left hd (sq_nonneg (8*C))
    linarith
  have hf := mul_le_mul_of_nonneg_right he (add_nonneg ha hb)
  have ht := mul_le_mul_of_nonneg_right hd (add_nonneg ha hb)
  have hA : A ≤ 1 := by linarith
  have hB : B ≤ 1 := by linarith
  have ha₂ : A^2 ≤ A := by nlinarith
  have hb₃ : B^3 ≤ B := by
    have hb₂ : B^2 ≤ B := by nlinarith
    nlinarith [mul_le_mul_of_nonneg_left hb₂ hb]
  have hx₃ : (8*C*x)^3 < 1 := by
    rw [mul_pow]
    exact lt_of_le_of_lt (mul_le_mul_of_nonneg_left
      (hx.trans (ha₂.trans (le_add_of_nonneg_right hb))) (by positivity)) hs
  have hxx : 8*C*x < 1 := by
    by_contra! h
    have hp := pow_le_pow_left₀ (by norm_num : (0:ℝ) ≤ 1) h 3
    linarith
  linarith [mul_nonneg hc.le ha, mul_le_mul_of_nonneg_left hb₃ hc.le]

end InverseScattering
