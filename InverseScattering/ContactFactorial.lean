module

public import Mathlib.Data.Nat.Factorial.Basic
public import Mathlib.Algebra.BigOperators.Group.List.Defs
import Mathlib.Tactic.Ring

/-! Factorial products after differentiating the regularized contact integrals.
The variables in the multi-factor estimate are the derivative orders minus one. -/

public section
set_option autoImplicit false
namespace InverseScattering.ContactFactorial
open scoped Nat

theorem merge (a x y : ℕ) : (a + x)! * (a + y)! ≤ a ! * (a + x + y)! := by
  induction y with
  | zero => simp [Nat.mul_comm]
  | succ y ih =>
    rw [← Nat.add_assoc, ← Nat.add_assoc, Nat.factorial_succ, Nat.factorial_succ]
    calc
      _ = (a + y + 1) * ((a + x)! * (a + y)!) := by ring
      _ ≤ (a + x + y + 1) * (a ! * (a + x + y)!) :=
        Nat.mul_le_mul (by omega) ih
      _ = _ := by ring

def mass (a : ℕ) : List ℕ → ℕ
  | [] => 1
  | y :: ys => (a + y)! * mass a ys

theorem many (a x : ℕ) (xs : List ℕ) :
    (a + x)! * mass a xs ≤ (a !) ^ xs.length * (a + x + xs.sum)! := by
  induction xs generalizing x with
  | nil => simp [mass]
  | cons y ys ih =>
    rw [mass, List.length_cons, List.sum_cons]
    calc
      _ = ((a + x)! * (a + y)!) * mass a ys := by ring
      _ ≤ (a ! * (a + x + y)!) * mass a ys :=
        Nat.mul_le_mul_right _ (merge a x y)
      _ = a ! * ((a + (x + y))! * mass a ys) := by rw [Nat.add_assoc a x y, Nat.mul_assoc]
      _ ≤ a ! * ((a !) ^ ys.length * (a + (x + y) + ys.sum)!) :=
        Nat.mul_le_mul_left _ (ih (x + y))
      _ = _ := by rw [show a + (x + y) + ys.sum = a + x + (y + ys.sum) by omega, pow_succ]; ring

theorem manyShifted (x : ℕ) (xs : List ℕ) :
    (2 + x)! * mass 2 xs ≤ 2 ^ xs.length * (2 + x + xs.sum)! := many 2 x xs

theorem twoShifted (x y : ℕ) :
    (3 + x)! * (3 + y)! ≤ 6 * (3 + x + y)! := merge 3 x y

end InverseScattering.ContactFactorial
