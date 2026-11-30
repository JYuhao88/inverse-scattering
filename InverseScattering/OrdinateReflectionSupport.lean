module

public import Mathlib.Data.Nat.ModEq
public import Mathlib.Data.Nat.GCD.Basic

/-! # Primitivity of the reflected support at an ordinate contact -/

public section

open Set

set_option autoImplicit false

namespace InverseScattering

/-- Suppose every occupied vertical index either gives residue zero or
has a matching occupied horizontal index. If the vertical indices are
jointly primitive with the vertical degree, the horizontal indices are
jointly primitive with the horizontal degree. -/
theorem ordinateReflectionSupport_primitive
    {A B : Set ℕ} {d J L : ℕ} (hJd : J ∣ d) (hJL : Nat.Coprime J L)
    (hA : ∀ q : ℕ, q ∣ d → (∀ a ∈ A, q ∣ a) → q = 1)
    (hCancel : ∀ a ∈ A, L * a ≡ 0 [MOD J] ∨ ∃ b ∈ B, b ≡ L * a [MOD J]) :
    ∀ q : ℕ, q ∣ J → (∀ b ∈ B, q ∣ b) → q = 1 := by
  intro q hqJ hqB
  apply hA q (hqJ.trans hJd)
  intro a ha
  apply (Nat.Coprime.of_dvd_left hqJ hJL).dvd_of_dvd_mul_left
  apply Nat.modEq_zero_iff_dvd.mp
  rcases hCancel a ha with h₀ | ⟨b, hb, hba⟩
  · exact h₀.of_dvd hqJ
  · exact ((hba.of_dvd hqJ).symm).trans (hqB b hb).modEq_zero_nat

/-- For the first ordinate contact, the reduced quotient degrees satisfy
the divisibility and coprimality hypotheses of the support argument. -/
theorem ordinateReflectionSupport_primitive_of_contact
    {A B : Set ℕ} {m d : ℕ} (hm : 0 < m)
    (hA : ∀ q : ℕ, q ∣ d → (∀ a ∈ A, q ∣ a) → q = 1)
    (hCancel : ∀ a ∈ A,
      (m / m.gcd d) * a ≡ 0 [MOD d / m.gcd d] ∨
        ∃ b ∈ B, b ≡ (m / m.gcd d) * a [MOD d / m.gcd d]) :
    ∀ q : ℕ, q ∣ d / m.gcd d → (∀ b ∈ B, q ∣ b) → q = 1 := by
  have hg := Nat.gcd_pos_of_pos_left d hm
  have hJd : d / m.gcd d ∣ d :=
    ⟨m.gcd d, (Nat.div_mul_cancel (Nat.gcd_dvd_right m d)).symm⟩
  have hJL : Nat.Coprime (d / m.gcd d) (m / m.gcd d) :=
    (Nat.coprime_div_gcd_div_gcd hg).symm
  exact ordinateReflectionSupport_primitive hJd hJL hA hCancel

end InverseScattering
