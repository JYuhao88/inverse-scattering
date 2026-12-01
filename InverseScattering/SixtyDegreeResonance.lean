module

public import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-! # The two-degree obstruction at the sixty-degree quartic rim -/

@[expose] public section

namespace InverseScattering

/-- The seventh order residual is positive at the physical root R > 1. -/
theorem sixtyDegree_quarticDefect_pos {R : ℝ} (hR : 1 < R) :
    0 < 1560 * R ^ 5 - 1323 * R ^ 3 + 177 * R := by
  have hR' : 0 < R := by linarith
  have hsq : 1 ≤ R ^ 2 := by
    simpa only [one_pow] using (sq_le_sq₀ (by norm_num) hR'.le).2 hR.le
  have hdiff : 0 ≤ R ^ 2 * (R ^ 2 - 1) :=
    mul_nonneg (sq_nonneg _) (sub_nonneg.mpr hsq)
  have hcoeff : 0 < 1560 * R ^ 4 - 1323 * R ^ 2 + 177 := by nlinarith only [hdiff, hsq]
  nlinarith only [mul_pos hR' hcoeff]

/-- Subtracting the two equal scalar resonance equations and using one of
them gives the Vieta identities for the shifted degree variable. -/
theorem sixtyDegree_pairedRoots_vieta {L D E J X Y : ℝ}
    (hXY : X ≠ Y)
    (hX : L * (X - 1) * (X - 4) = D / 32 * (X - 4) + E / 10 * (X - 1) - J)
    (hY : L * (Y - 1) * (Y - 4) = D / 32 * (Y - 4) + E / 10 * (Y - 1) - J) :
    L * (X + Y - 5) = D / 32 + E / 10 ∧
      L * (X * Y - 4) = D / 8 + E / 10 + J := by
  have hfactor : (X - Y) * (L * (X + Y - 5) - (D / 32 + E / 10)) = 0 := by
    nlinarith only [hX, hY]
  have hsum : L * (X + Y - 5) = D / 32 + E / 10 :=
    sub_eq_zero.mp ((mul_eq_zero.mp hfactor).resolve_left (sub_ne_zero.mpr hXY))
  have hm := congrArg (fun z : ℝ => z * X) hsum
  exact ⟨hsum, by nlinarith only [hX, hm]⟩

/-- The coefficient of R⁴ in the eliminated product, as a polynomial
in the rational sum of the squared shifted degrees. -/
def sixtyDegreeProductRow (S : ℚ) : ℚ :=
  (91041828659616 / 1206836820556249) * S ^ 2 +
    (8234840724396560 / 1206836820556249) * S -
    (95435067741949887861168 / 2811527915234814939083)

theorem sixtyDegree_productRow_pos {S : ℚ} (hS : 6 ≤ S) :
    0 < sixtyDegreeProductRow S := by
  have hS0 : 0 ≤ S := by linarith
  have hq : 0 ≤ (91041828659616 / 1206836820556249 : ℚ) * S ^ 2 :=
    mul_nonneg (by norm_num) (sq_nonneg S)
  have hl : 6 * S ≤ (8234840724396560 / 1206836820556249 : ℚ) * S :=
    mul_le_mul_of_nonneg_right (by norm_num) hS0
  have hc : (95435067741949887861168 / 2811527915234814939083 : ℚ) < 35 :=
    by norm_num
  unfold sixtyDegreeProductRow
  linarith

/-- If 1, R² and R⁴ are independent over the rationals, the positive
coefficient of R⁴ makes the eliminated product irrational. The basis
condition records exactly the part of independence used by the proof. -/
theorem sixtyDegree_no_rational_product {R : ℝ} {S p c₀ c₂ : ℚ}
    (hS : 6 ≤ S)
    (hBasis : ∀ a b c : ℚ, (a : ℝ) + (b : ℝ) * R ^ 2 + (c : ℝ) * R ^ 4 = 0 → c = 0)
    (hProduct : (p : ℝ) = (c₀ : ℝ) + (c₂ : ℝ) * R ^ 2 +
      (sixtyDegreeProductRow S : ℝ) * R ^ 4) : False := by
  have hZero : sixtyDegreeProductRow S = 0 := by
    apply hBasis (c₀ - p) c₂ (sixtyDegreeProductRow S)
    push_cast
    linarith only [hProduct]
  exact (sixtyDegree_productRow_pos hS).ne' hZero

end InverseScattering
