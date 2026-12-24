module

public import Std

/-! Endpoint cancellation in the divisibility test for Legendre polynomials.
The entries count terms at the lowest possible binary valuation. -/
public section
set_option autoImplicit false
namespace InverseScattering.OddConvolution

def tally (f : Nat → Nat) : Nat → Nat
  | 0 => 0
  | n + 1 => tally f n + f n

theorem shift (f : Nat → Nat) (n : Nat) :
    tally f (n + 1) = f 0 + tally (fun i => f (i + 1)) n := by
  induction n with
  | zero => simp [tally]
  | succ n ih =>
    change tally f (n + 1) + f (n + 1) =
      f 0 + (tally (fun i => f (i + 1)) n + f (n + 1))
    rw [ih, Nat.add_assoc]

theorem reflected (n : Nat) (f : Nat → Nat)
    (h : ∀ i j : Nat, i + j + 1 = n + n → f i = f j) :
    tally f (n + n) % 2 = 0 := by
  induction n generalizing f with
  | zero => rfl
  | succ n ih =>
    have hends := h 0 (n + n + 1) (by omega)
    have hmid := ih (fun i => f (i + 1))
      (by
        intro i j e
        exact h (i + 1) (j + 1) (by omega))
    rw [show n + 1 + (n + 1) = n + n + 1 + 1 by omega,
      tally, shift f (n + n)]
    omega

/-- The coefficient of odd index 2n-1 in the square of the indicator
of the allowed low bits has even multiplicity. -/
theorem upperEndpoint (q n : Nat) (evenQ : q = n + n) (allowed : Nat → Nat) :
    tally (fun i => allowed i * allowed (q - 1 - i)) q % 2 = 0 := by
  subst q
  apply reflected
  intro i j e
  have a : n + n - 1 - i = j := by omega
  have b : n + n - 1 - j = i := by omega
  simp only [a, b, Nat.mul_comm]

/-- In the surviving lower endpoint case the carry-free low bits force
identical remainders for both degrees. -/
theorem lowerEndpoint (q a b u v : Nat)
    (pair : a + b + 1 = q) (inRange : a ≤ u) (bits : u ≤ v)
    (noCarry : q + v - b + (b + b) < q + q) :
    v = a ∧ a = u := by
  omega

end InverseScattering.OddConvolution
