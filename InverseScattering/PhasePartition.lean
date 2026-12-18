module

public import InverseScattering.ScreenMultiplicity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp

/-! # Two adjacent quadrants and a half circle

The angular push-forward identity and the PDE estimates are inputs.
All masses below are squared L² norms, except the first moment M.
-/

public section

set_option autoImplicit false
namespace InverseScattering.PhasePartition

/-- Either sign of a balanced sine has second moment at least 1/6. -/
theorem oneSide (A B M : ℝ) (hB : 0 < B) (hm : B ≤ M)
    (hs : 1/2 ≤ A+B) (hc : (A+B)*M^2 ≤ A*B) :
    (A+B)*B ≤ A ∧ 1/6 ≤ A := by
  have h : (A+B)*B ≤ A := by
    apply le_of_mul_le_mul_right _ hB
    nlinarith only [hc, mul_le_mul_of_nonneg_left
      (show B^2 ≤ M^2 by nlinarith) (show 0 ≤ A+B by linarith)]
  exact ⟨h, by nlinarith only [h, hs, mul_le_mul_of_nonneg_right hs hB.le]⟩

/-- On each pair of opposite quadrants keep the one of larger mass. -/
theorem adjacent (A B M p q : ℝ)
    (ha : 0 < A) (hb : 0 < B) (hma : A ≤ M) (hmb : B ≤ M)
    (hs : 1/2 ≤ A+B) (hc : (A+B)*M^2 ≤ A*B)
    (hp : A ≤ 2*p) (hq : B ≤ 2*q) :
    1/12 ≤ p ∧ 1/12 ≤ q ∧ 1/p + 1/q ≤ 18 := by
  obtain ⟨h1,h2⟩ := oneSide A B M hb hmb hs hc
  obtain ⟨h3,h4⟩ := oneSide B A M ha hma (by linarith) (by nlinarith)
  have ab : B ≤ 2*A := by nlinarith only [h1, mul_le_mul_of_nonneg_right hs hb.le]
  have ba : A ≤ 2*B := by nlinarith only [h3, mul_le_mul_of_nonneg_right hs ha.le]
  have prod : A+B ≤ 9*A*B := by
    nlinarith only [mul_nonneg (sub_nonneg.mpr ab) (sub_nonneg.mpr ba),
      mul_le_mul_of_nonneg_right hs (show 0 ≤ A+B by linarith)]
  have pp : 0 < p := by linarith
  have qq : 0 < q := by linarith
  refine ⟨by linarith, by linarith, ?_⟩
  have t : 2/A + 2/B ≤ 18 := by
    field_simp
    nlinarith only [prod]
  have ap : 1/p ≤ 2/A := (div_le_div_iff₀ pp ha).mpr (by linarith)
  have bq : 1/q ≤ 2/B := (div_le_div_iff₀ qq hb).mpr (by linarith)
  exact le_trans (add_le_add ap bq) t

/-- The cut-off identity controls the total mass after selecting a sign. -/
theorem collar (b N s inner outD L δ : ℝ)
    (hd : 0 < δ) (signMass : b^2*N ≤ s)
    (split : s ≤ inner + outD)
    (energy : δ*inner ≤ L^2*outD) :
    b^2*N ≤ (1+L^2/δ)*outD := by
  have hi : inner ≤ L^2/δ*outD := by
    rw [div_mul_eq_mul_div, le_div_iff₀ hd]
    linarith
  linarith only [signMass,split,hi]

end InverseScattering.PhasePartition
