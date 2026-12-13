module

public import Mathlib.Analysis.Normed.Operator.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Quantitative port separation by a common phase test

Two observations suffice algebraically. One controls the common direction
of the moments and one detects an exterior component transverse to it.
All PDE estimates and the existence of the tests remain hypotheses.
-/

public section

set_option autoImplicit false

namespace InverseScattering

/-- Eliminate the unknown gain between two observations. The left factor is
positive as soon as the transfer error is below the displayed threshold. -/
theorem port_phase_margin {β η C ε A R : ℝ}
    (hη : 0 ≤ η) (hC : 0 ≤ C) (hε : 0 ≤ ε) (hβε : ε ≤ β)
    (hsize : β * A ≤ C + R + ε * A)
    (hangle : η ≤ R + ε * A) :
    ((β - ε) * η - ε * C) * (1 + A) ≤ (β + η + C) * R := by
  have h₁ := mul_le_mul_of_nonneg_left hsize hε
  have h₂ := mul_le_mul_of_nonneg_left hangle (sub_nonneg.mpr hβε)
  have h₃ := mul_le_mul_of_nonneg_left hsize hη
  have h₄ := mul_le_mul_of_nonneg_left hangle hC
  linarith only [h₁, h₂, h₃, h₄]

/-- A constant test and any real functional that kills the trial direction
give a residual bound uniform in the relative weights of all other tests. -/
theorem port_common_line_separation {E ι : Type*}
    [NormedAddCommGroup E] [NormedSpace ℝ E]
    (x y : ι → E) (s : ι → ℝ) (i j : ι) (b : E) (L : E →L[ℝ] ℝ)
    {β η C ε A R : ℝ}
    (hη : 0 ≤ η) (hC : 0 ≤ C) (hε : 0 ≤ ε) (hβε : ε ≤ β)
    (hA : 0 ≤ A) (hβ : β ≤ ‖b‖) (hi : s i = A) (hx : ‖x i‖ ≤ C)
    (hL : ‖L‖ ≤ 1) (hb : L b = 0) (hj : η ≤ ‖L (x j)‖)
    (hfit : ∀ l, ‖x l - y l‖ ≤ R)
    (hline : ∀ l, ‖y l - s l • b‖ ≤ ε * A) :
    ((β - ε) * η - ε * C) * (1 + A) ≤ (β + η + C) * R := by
  have hsum (l : ι) : ‖x l - s l • b‖ ≤ R + ε * A :=
    by simpa only [sub_add_sub_cancel] using
         (norm_add_le (x l - y l) (y l - s l • b)).trans (add_le_add (hfit l) (hline l))
  apply port_phase_margin hη hC hε hβε
  · calc
      β * A ≤ ‖b‖ * A := mul_le_mul_of_nonneg_right hβ hA
      _ = ‖s i • b‖ := by rw [hi, norm_smul, Real.norm_eq_abs, abs_of_nonneg hA, mul_comm]
      _ ≤ ‖x i‖ + ‖x i - s i • b‖ := by
        simpa only [sub_sub_cancel] using norm_sub_le (x i) (x i - s i • b)
      _ ≤ C + (R + ε * A) := add_le_add hx (hsum i)
      _ = _ := (add_assoc _ _ _).symm
  · calc
      η ≤ ‖L (x j)‖ := hj
      _ = ‖L (x j - s j • b)‖ := by rw [map_sub, map_smul, hb, smul_zero, sub_zero]
      _ ≤ ‖L‖ * ‖x j - s j • b‖ := L.le_opNorm _
      _ ≤ 1 * ‖x j - s j • b‖ := mul_le_mul_of_nonneg_right hL (norm_nonneg _)
      _ ≤ R + ε * A := by rw [one_mul]; exact hsum j

end InverseScattering
