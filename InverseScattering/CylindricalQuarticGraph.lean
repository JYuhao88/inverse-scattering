module

public import Mathlib.Algebra.Polynomial.Coeff
public import Mathlib.Algebra.Polynomial.Derivative
public import Mathlib.Analysis.Complex.Basic
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-! # The fourth-order axial filter on a meridian graph -/

public section

open Polynomial
open scoped Function

noncomputable section

namespace InverseScattering

/-- The radial displacement in a Taylor chart at a stationary point of the radius.
The `j` inputs are derivatives at the graph point, not Taylor coefficients. -/
def cylindricalQuarticRadiusJet (j₂ j₃ j₄ : ℂ) : Polynomial ℂ :=
  C (j₂ / 2) * X ^ 2 + C (j₃ / 6) * X ^ 3 + C (j₄ / 24) * X ^ 4

/-- The four mixed Taylor terms that can affect the graph through order four. -/
def cylindricalQuarticMixedJet (j₂ j₃ j₄ vr vrz vrzz vrr : ℂ) : Polynomial ℂ :=
  let d := cylindricalQuarticRadiusJet j₂ j₃ j₄
  C vr * d + C vrz * d * X + C (vrzz / 2) * d * X ^ 2 + C (vrr / 2) * d ^ 2

/-- Apply derivative coefficients to the factorial-scaled Taylor coefficients.
In polynomial charts this is the constant-coefficient filter evaluated at zero. -/
def cylindricalQuarticJetFilter (A₀ A₁ A₂ A₃ A₄ : ℂ) (P : Polynomial ℂ) : ℂ :=
  A₀ * P.coeff 0 + A₁ * P.coeff 1 + 2 * A₂ * P.coeff 2 +
    6 * A₃ * P.coeff 3 + 24 * A₄ * P.coeff 4

private theorem quartic_eval_derivative_at_zero (P : Polynomial ℂ) (n : ℕ) :
    (derivative^[n] P).eval 0 = (n.factorial : ℂ) * P.coeff n := by
  rw [← coeff_zero_eq_eval_zero, coeff_iterate_derivative, zero_add, Nat.descFactorial_self,
    nsmul_eq_mul]

/-- The coefficient filter is exactly the axial differential filter on a polynomial. -/
theorem cylindricalQuarticJetFilter_eq_derivatives
    (A₀ A₁ A₂ A₃ A₄ : ℂ) (P : Polynomial ℂ) :
    cylindricalQuarticJetFilter A₀ A₁ A₂ A₃ A₄ P =
      A₀ * (derivative^[0] P).eval 0 + A₁ * (derivative^[1] P).eval 0 +
      A₂ * (derivative^[2] P).eval 0 + A₃ * (derivative^[3] P).eval 0 +
      A₄ * (derivative^[4] P).eval 0 := by
  simp only [cylindricalQuarticJetFilter, quartic_eval_derivative_at_zero]
  norm_num [Nat.factorial_succ]
  ring

/-- The exact filtered difference between the graph trace and the straight axial trace. -/
def cylindricalQuarticGraphError (A₂ A₃ A₄ j₂ j₃ j₄ vr vrz vrzz vrr : ℂ) : ℂ :=
  j₂ * (A₂ * vr + 3 * A₃ * vrz + 6 * A₄ * vrzz) +
    j₃ * (A₃ * vr + 4 * A₄ * vrz) + j₄ * A₄ * vr + 3 * j₂ ^ 2 * A₄ * vrr

private theorem cylindricalQuarticMixedJet_mod_X_five (j₂ j₃ j₄ vr vrz vrzz vrr : ℂ) :
    ∃ Q : Polynomial ℂ, cylindricalQuarticMixedJet j₂ j₃ j₄ vr vrz vrzz vrr =
      C (vr * (j₂ / 2)) * X ^ 2 +
      C (vr * (j₃ / 6) + vrz * (j₂ / 2)) * X ^ 3 +
      C (vr * (j₄ / 24) + vrz * (j₃ / 6) + (vrzz / 2) * (j₂ / 2) +
        (vrr / 2) * (j₂ / 2) ^ 2) * X ^ 4 + X ^ 5 * Q := by
  let L := C (j₂ / 2)
  let M := C (j₃ / 6)
  let N := C (j₄ / 24)
  refine ⟨C vrz * N + C (vrzz / 2) * (M + N * X) +
    C (vrr / 2) * (2 * L * M + (M ^ 2 + 2 * L * N) * X +
      2 * M * N * X ^ 2 + N ^ 2 * X ^ 3), ?_⟩
  simp only [L, M, N, cylindricalQuarticMixedJet, cylindricalQuarticRadiusJet, map_add, map_mul,
    map_pow]
  ring

/-- Any polynomial representatives of the two Taylor jets give the same
quartic chain rule when terms of order five or higher are discarded. -/
theorem cylindricalQuarticJetFilter_sub_of_graph
    (A₀ A₁ A₂ A₃ A₄ j₂ j₃ j₄ vr vrz vrzz vrr : ℂ)
    (axial graph remainder : Polynomial ℂ)
    (h : graph = axial + cylindricalQuarticMixedJet j₂ j₃ j₄ vr vrz vrzz vrr +
      X ^ 5 * remainder) :
    cylindricalQuarticJetFilter A₀ A₁ A₂ A₃ A₄ graph -
      cylindricalQuarticJetFilter A₀ A₁ A₂ A₃ A₄ axial =
        cylindricalQuarticGraphError A₂ A₃ A₄ j₂ j₃ j₄ vr vrz vrzz vrr := by
  obtain ⟨Q, hQ⟩ := cylindricalQuarticMixedJet_mod_X_five j₂ j₃ j₄ vr vrz vrzz vrr
  rw [h, hQ]
  norm_num only [cylindricalQuarticJetFilter, cylindricalQuarticGraphError,
    coeff_add, coeff_C_mul_X_pow, coeff_X_pow_mul', ite_true, ite_false]
  ring

/-- Substitute a radial Taylor representative with an arbitrary order-five remainder.
The graph filter is also unaffected by the order-five terms of the composed field. -/
theorem cylindricalQuarticJetFilter_sub_of_substitution
    (A₀ A₁ A₂ A₃ A₄ j₂ j₃ j₄ vr vrz vrzz vrr : ℂ)
    (axial radius radiusRemainder fieldRemainder : Polynomial ℂ)
    (hRadius : radius = cylindricalQuarticRadiusJet j₂ j₃ j₄ + X ^ 5 * radiusRemainder) :
    cylindricalQuarticJetFilter A₀ A₁ A₂ A₃ A₄
      (axial + C vr * radius + C vrz * radius * X + C (vrzz / 2) * radius * X ^ 2 +
        C (vrr / 2) * radius ^ 2 + X ^ 5 * fieldRemainder) -
      cylindricalQuarticJetFilter A₀ A₁ A₂ A₃ A₄ axial =
        cylindricalQuarticGraphError A₂ A₃ A₄ j₂ j₃ j₄ vr vrz vrzz vrr := by
  let d := cylindricalQuarticRadiusJet j₂ j₃ j₄
  let Q := C vr * radiusRemainder + C vrz * radiusRemainder * X +
    C (vrzz / 2) * radiusRemainder * X ^ 2 +
    C (vrr / 2) * (2 * d * radiusRemainder + X ^ 5 * radiusRemainder ^ 2) + fieldRemainder
  apply cylindricalQuarticJetFilter_sub_of_graph A₀ A₁ A₂ A₃ A₄
    j₂ j₃ j₄ vr vrz vrzz vrr axial _ Q
  rw [hRadius]
  unfold cylindricalQuarticMixedJet Q d
  ring

/-- The magnitude of the chain error is controlled by the three radial
graph derivatives and the four relevant field derivatives. -/
theorem cylindricalQuarticGraphError_norm_le
    (A₂ A₃ A₄ j₂ j₃ j₄ vr vrz vrzz vrr : ℂ) :
    ‖cylindricalQuarticGraphError A₂ A₃ A₄ j₂ j₃ j₄ vr vrz vrzz vrr‖ ≤
      ‖j₂‖ * (‖A₂‖ * ‖vr‖ + 3 * ‖A₃‖ * ‖vrz‖ + 6 * ‖A₄‖ * ‖vrzz‖) +
      ‖j₃‖ * (‖A₃‖ * ‖vr‖ + 4 * ‖A₄‖ * ‖vrz‖) +
      ‖j₄‖ * ‖A₄‖ * ‖vr‖ + 3 * ‖j₂‖ ^ 2 * ‖A₄‖ * ‖vrr‖ := by
  have h₂ : ‖A₂ * vr + 3 * A₃ * vrz + 6 * A₄ * vrzz‖ ≤
      ‖A₂‖ * ‖vr‖ + 3 * ‖A₃‖ * ‖vrz‖ + 6 * ‖A₄‖ * ‖vrzz‖ := by
    calc
      _ ≤ ‖A₂ * vr‖ + ‖3 * A₃ * vrz‖ + ‖6 * A₄ * vrzz‖ :=
        (norm_add_le _ _).trans (add_le_add (norm_add_le _ _) le_rfl)
      _ = _ := by simp
  have h₃ : ‖A₃ * vr + 4 * A₄ * vrz‖ ≤ ‖A₃‖ * ‖vr‖ + 4 * ‖A₄‖ * ‖vrz‖ := by
    simpa [norm_mul] using norm_add_le (A₃ * vr) (4 * A₄ * vrz)
  unfold cylindricalQuarticGraphError
  refine (norm_add_le _ _).trans (add_le_add ?_ ?_)
  · refine (norm_add_le _ _).trans (add_le_add ?_ ?_)
    · refine (norm_add_le _ _).trans (add_le_add ?_ ?_)
      · rw [norm_mul]
        exact mul_le_mul_of_nonneg_left h₂ (norm_nonneg _)
      · rw [norm_mul]
        exact mul_le_mul_of_nonneg_left h₃ (norm_nonneg _)
    · simp
  · simp [norm_pow]

end InverseScattering
