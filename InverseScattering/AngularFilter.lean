module

public import Mathlib.Data.Nat.Choose.Bounds
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith

/-! # Angular projection and homogeneous jets

The numerator is the eigenvalue of the polynomial in the rotation
Casimir before dividing by N! (N+1)!. The PDE identities and analytic
bounds on the angular coefficients enter separately.
-/

public section
set_option autoImplicit false
open Module
namespace InverseScattering

/-- Index r denotes the positive harmonic degree r+1. -/
def angularFilterNumerator (r : ℕ) : ℕ → ℤ
  | 0 => 1
  | n+1 => (((n : ℤ)+1)*(n+2) - ((r : ℤ)+1)*(r+2)) * angularFilterNumerator r n

theorem angularFilter_product (r n : ℕ) :
    angularFilterNumerator r n =
      (-1 : ℤ)^n * (r.descFactorial n : ℤ) * ((r+3).ascFactorial n : ℤ) := by
  induction n with
  | zero => simp [angularFilterNumerator]
  | succ n ih =>
    rw [angularFilterNumerator, ih, Nat.descFactorial_succ, Nat.ascFactorial_succ]
    by_cases h : n ≤ r
    · push_cast [Nat.cast_sub h]
      ring
    · rw [Nat.descFactorial_eq_zero_iff_lt.mpr (lt_of_not_ge h)]
      simp

theorem angularFilter_kill (r n : ℕ) (hr : r < n) :
    angularFilterNumerator r n = 0 := by
  rw [angularFilter_product, Nat.descFactorial_eq_zero_iff_lt.mpr hr]
  simp

/-- Uniform estimate before the positive denominator is cancelled. -/
theorem angularFilter_tail (r n : ℕ) (hn : n ≤ r) :
    (angularFilterNumerator r n).natAbs ≤
      n.factorial * (n+1).factorial * 8^(r+1) := by
  rw [angularFilter_product]
  simp only [Int.natAbs_mul, Int.natAbs_pow, Int.natAbs_neg, Int.natAbs_one,
    one_pow, one_mul, Int.natAbs_natCast]
  rw [Nat.descFactorial_eq_factorial_mul_choose,
      Nat.ascFactorial_eq_factorial_mul_choose']
  have hp : r.choose n * (r+3+n-1).choose n ≤ 8^(r+1) := by
    refine (Nat.mul_le_mul (Nat.choose_le_two_pow _ _) (Nat.choose_le_two_pow _ _)).trans ?_
    rw [← pow_add, show (8 : ℕ) = 2^3 by decide, ← pow_mul]
    exact Nat.pow_le_pow_right (by decide) (by omega)
  calc
    _ = n.factorial * n.factorial * (r.choose n * (r+3+n-1).choose n) := by ring
    _ ≤ _ := Nat.mul_le_mul (Nat.mul_le_mul_left _ (Nat.factorial_le (by omega))) hp

/-- The integral term disappears after combining two skew tests. -/
theorem angularFilter_cancel {K : Type*} [Field K]
    (a b u w g h r s : K) (hu : u = g*r+s*a) (hw : w = h*r+s*b) :
    b*u-a*w = r*(b*g-a*h) := by
  rw [hu, hw]
  ring

/-- An order-j jet with a nonzero coefficient in the kernel cannot
carry the rank-three derivative term from order j-1 through that jet. -/
theorem adjacentJet_descent {K A B C : Type*} [Field K]
    [AddCommGroup A] [Module K A] [Module.Finite K A]
    [AddCommGroup B] [Module K B] [Module.Finite K B]
    [AddCommGroup C] [Module K C]
    (J : A →ₗ[K] C) (D : B →ₗ[K] A) (hA : finrank K A ≤ 3)
    (hB : finrank K B = 3) (c : A) (hc : c ≠ 0) (hk : J c = 0) :
    ¬ Function.Injective (J.comp D) := by
  intro hinj
  have hp : 0 < finrank K (LinearMap.ker J) :=
    Module.finrank_pos_iff_exists_ne_zero.mpr
      ⟨⟨c,hk⟩,fun h => hc (congrArg Subtype.val h)⟩
  have hle : LinearMap.range (J.comp D) ≤ LinearMap.range J := by
    rintro _ ⟨v,rfl⟩
    exact ⟨D v,rfl⟩
  have h := Submodule.finrank_mono hle
  rw [LinearMap.finrank_range_of_inj hinj, hB] at h
  have := J.finrank_range_add_finrank_ker
  omega

/-- Degree surplus for the Wronskian argument, with integer degrees. -/
theorem axisWronskian_surplus (N L : ℤ) (h : (L+1)*(L-2) < 2*N) :
    (L-1)*(2*N-L+2) < 2*L*(N-L+2) := by
  linarith only [h]

end InverseScattering
