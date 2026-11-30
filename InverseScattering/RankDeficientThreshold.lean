module

public import Mathlib.Analysis.InnerProductSpace.Basic
public import Mathlib.Analysis.Real.Pi.Bounds
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Spectral counts and a tilted commutator estimate -/

public section

open scoped InnerProductSpace

set_option autoImplicit false

namespace InverseScattering

/-- Either standing rank defect forces six even outer eigenvalues at or below
the matched frequency, given the shell and interface counts. -/
theorem outer_count_ge_six_of_standing_rank_defect
    {rI mI rS mS rO mO b : ℕ}
    (hrS : 3 ≤ rS) (hmS : 2 ≤ mS)
    (hbase : rS + mS ≤ rO) (hbudget : rI + rS + mI + b ≤ rO)
    (hdefect : 1 ≤ mO ∨ (1 ≤ rI + mI ∧ 2 ≤ b)) :
    6 ≤ rO + mO := by
  rcases hdefect with ho | ⟨hi, hb⟩ <;> omega

/-- At a cutoff below the sixth even outer mode, the strict parity and
interface counts force exact double in both parities and the listed counts. -/
theorem low_window_parity_counts
    {rMinus mMinus rPlus mPlus rInner mInner rOuter mOuter b : ℕ}
    (hrMinus : 1 ≤ rMinus) (hmMinus : 2 ≤ mMinus) (hmPlus : 2 ≤ mPlus)
    (hParity : rMinus + mMinus ≤ rPlus)
    (hbase : rPlus + mPlus ≤ rOuter) (hwindow : rOuter + mOuter ≤ 5)
    (hbudget : rInner + rPlus + mInner + b ≤ rOuter) (hRank : 2 ≤ b) :
    rMinus = 1 ∧ mMinus = 2 ∧ rPlus = 3 ∧ mPlus = 2 ∧
      rInner + mInner = 0 ∧ rOuter = 5 ∧ mOuter = 0 := by omega

/-- At an odd sine zero, the spherical Bessel recurrence starts from
(j_0=0,j_1=1/x). This pair recurrence retains the next two values. -/
@[expose] noncomputable def oddSineZeroBesselPair (x : ℝ) : ℕ → ℝ × ℝ
  | 0 => (0, 1 / x)
  | n + 1 =>
      let prev := oddSineZeroBesselPair x n
      (prev.2, (2 * (n : ℝ) + 3) / x * prev.2 - prev.1)

theorem oddSineZeroBessel_four_and_six {x : ℝ} (hx : x ≠ 0) :
    (oddSineZeroBesselPair x 4).1 = (105 - 10 * x ^ 2) / x ^ 4 ∧
      (oddSineZeroBesselPair x 6).1 = 21 * (x ^ 4 - 60 * x ^ 2 + 495) / x ^ 6 := by
  constructor <;> norm_num [oddSineZeroBesselPair] <;> field_simp <;> ring

/-- The signs used at the sixth even ball root (x=3pi). -/
theorem oddSineZeroBessel_four_neg_six_pos {x : ℝ} (hx : 9 < x) :
    (oddSineZeroBesselPair x 4).1 < 0 ∧ 0 < (oddSineZeroBesselPair x 6).1 := by
  have hxp : 0 < x := by linarith
  have hsq : 81 < x ^ 2 := by nlinarith
  obtain ⟨hfour, hsix⟩ := oddSineZeroBessel_four_and_six hxp.ne'
  rw [hfour, hsix]
  constructor
  · exact div_neg_of_neg_of_pos (by linarith) (pow_pos hxp _)
  · apply div_pos _ (pow_pos hxp _)
    apply mul_pos (by norm_num)
    have hm : 0 < x ^ 2 * (x ^ 2 - 60) := mul_pos (pow_pos hxp _) (by linarith)
    nlinarith

theorem oddSineZeroBessel_four_neg_six_pos_three_pi :
    (oddSineZeroBesselPair (3 * Real.pi) 4).1 < 0 ∧
      0 < (oddSineZeroBesselPair (3 * Real.pi) 6).1 :=
  oddSineZeroBessel_four_neg_six_pos (by linarith [Real.pi_gt_three])

/-- The Euclidean norm of a real-plus-imaginary tilt of a complex scalar. -/
theorem tilted_complex_pairing_le (z : ℂ) (α : ℝ) :
    z.re + α * z.im ≤ Real.sqrt (1 + α ^ 2) * ‖z‖ := by
  apply le_of_sq_le_sq _ (by positivity)
  rw [mul_pow, Real.sq_sqrt (by positivity), Complex.sq_norm, Complex.normSq_apply]
  nlinarith [sq_nonneg (α * z.re - z.im)]

/-- A coercive boundary tilt gives the norm lower bound on the second
illumination output. The relative factorization supplies the tested pairing. -/
theorem second_illumination_norm_lower
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E]
    {r s : E} {α β d : ℝ} (hs : s ≠ 0)
    (hcoercive : β * d ^ 2 / (4 * Real.pi) ≤
      (⟪r, s⟫_ℂ).re + α * (⟪r, s⟫_ℂ).im) :
    β * d ^ 2 / (4 * Real.pi * Real.sqrt (1 + α ^ 2) * ‖s‖) ≤ ‖r‖ := by
  have hden : 0 < Real.sqrt (1 + α ^ 2) * ‖s‖ :=
    mul_pos (Real.sqrt_pos.2 (by positivity)) (norm_pos_iff.mpr hs)
  rw [mul_assoc, ← div_div, div_le_iff₀ hden]
  calc
    _ ≤ (⟪r, s⟫_ℂ).re + α * (⟪r, s⟫_ℂ).im := hcoercive
    _ ≤ Real.sqrt (1 + α ^ 2) * ‖⟪r, s⟫_ℂ‖ := tilted_complex_pairing_le _ _
    _ ≤ Real.sqrt (1 + α ^ 2) * (‖r‖ * ‖s‖) :=
      mul_le_mul_of_nonneg_left (norm_inner_le_norm r s) (Real.sqrt_nonneg _)
    _ = ‖r‖ * (Real.sqrt (1 + α ^ 2) * ‖s‖) := by ring

end InverseScattering
