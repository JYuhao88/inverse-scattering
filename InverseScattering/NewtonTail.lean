module

public import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-! # Scalar estimates for compactness with distant scatterers

The comparison principles, spherical averaging identities, variational
convergence and geometry are analytical inputs in the accompanying note.
-/

public section
set_option autoImplicit false

namespace InverseScattering

/-- A bounded maximum cannot escape in the normalized blow-up argument. -/
theorem newton_escape_impossible (c θ : ℝ) (ht : 0 ≤ θ)
    (hsmall : (c^2+c+1)*θ < 1) (hmax : 1 ≤ (1+c)*θ) : False := by
  linarith only [hsmall, hmax, mul_nonneg (sq_nonneg c) ht]

/-- Turn the coupled upper bound into strict contraction of the
spherical average of the majorant. -/
theorem newton_tail_strict (A c θ : ℝ) (hc : 0 < c) (ht : 0 ≤ θ)
    (hsmall : (c^2+c+1)*θ < 1) (hA : A ≤ c + (1+c)*A*θ) :
    c*(A*θ) < 1 := by
  have hpos : 0 < 1-(1+c)*θ := by
    linarith only [hsmall, mul_nonneg (sq_nonneg c) ht]
  apply lt_of_not_ge
  intro hb
  have hleft := mul_le_mul_of_nonneg_left hA (mul_nonneg hc.le ht)
  have hright := mul_le_mul_of_nonneg_right hb hpos.le
  linarith only [hleft, hright, hsmall]

/-- The two estimates are the forward and reverse spherical averages. -/
theorem newton_tail_step (c b I J E : ℝ) (hb : 0 ≤ b)
    (hforward : I ≤ c^2*b*J) (hback : J ≤ b*E) :
    I ≤ (c*b)^2*E := by
  calc
    I ≤ c^2*b*J := hforward
    _ ≤ c^2*b*(b*E) :=
      mul_le_mul_of_nonneg_left hback (mul_nonneg (sq_nonneg c) hb)
    _ = (c*b)^2*E := by ring

/-- Squared tail mass of unit vectors after n shells. -/
theorem newton_tail_iterate (E : ℕ → ℝ) (c b : ℝ) (h0 : E 0 ≤ 1)
    (hs : ∀ n, E (n+1) ≤ (c*b)^2 * E n) (n : ℕ) :
    E n ≤ ((c*b)^2)^n := by
  induction n with
  | zero => simpa using h0
  | succ n ih =>
    calc
      E (n+1) ≤ (c*b)^2 * E n := hs n
      _ ≤ (c*b)^2 * ((c*b)^2)^n :=
        mul_le_mul_of_nonneg_left ih (sq_nonneg _)
      _ = ((c*b)^2)^(n+1) := by rw [pow_succ ((c*b)^2) n, mul_comm]

/-- One scalar observation dominates both nonnegative deficits. -/
theorem newton_deficits (C M P : ℝ) (hcore : P ≤ C) (houter : P ≤ M) :
    0 ≤ C+M-2*P ∧ C-P ≤ C+M-2*P ∧ M-P ≤ C+M-2*P := by
  constructor
  · linarith
  constructor <;> linarith

/-- The weight correction in the localized Newton energy, with
P ≤ a ζ and 0 ≤ ζ ≤ 1. -/
theorem newton_weight_correction (P a ζ : ℝ) (hP : 0 ≤ P)
    (ha : a ≤ 1) (hz : 0 ≤ ζ) (h : P ≤ a*ζ) :
    (1-a)*((1-ζ)*P) ≤ a*(ζ-P) := by
  have hh : 0 ≤ (1-a)*ζ*P :=
    mul_nonneg (mul_nonneg (sub_nonneg.mpr ha) hz) hP
  linarith only [h, hh]

end InverseScattering
