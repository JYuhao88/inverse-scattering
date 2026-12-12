module

public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.Ring.Action.Basic
public import Mathlib.Data.Nat.Factorial.Basic
public import Mathlib.Data.Nat.Choose.Sum
import Mathlib.Tactic.Ring

/-!
# Taylor cancellations in the inward disk formula

In the algebra of analytic germs at a graph point, f is the graph height
minus its value at the point. L acts as the tangential operator -Δ-k².
The first commutator C=[L,f] satisfies [C,f]=2r, r=-∇f·∇f.
The calculation below only needs the two commutator identities.
-/

public section

set_option autoImplicit false

namespace InverseScattering

variable {A : Type*} [CommRing A]

/-- Collect a Taylor diagonal before applying a linear differential operator. -/
theorem diskGraph_binomial (B g a : A) (j : ℕ) :
    (∑ n ∈ Finset.range (j + 1),
      B * g ^ n * (-a) ^ (j - n) * (j.choose n : A)) = B * (g - a) ^ j := by
  rw [sub_eq_add_neg, add_pow, Finset.mul_sum]
  exact Finset.sum_congr rfl (fun n _ => by ring)

/-- Tangential Helmholtz operator, in an algebra with two partial derivatives. -/
def diskGraph_op (D E : A →+ A) (K B : A) : A :=
  -(D (D B) + E (E B) + K * B)

/-- The two product rules suffice to establish both commutator identities. -/
theorem diskGraph_commutators (D E : A →+ A) (K f : A)
    (hd : ∀ x y, D (x * y) = D x * y + x * D y)
    (he : ∀ x y, E (x * y) = E x * y + x * E y) :
    ∃ C : A → A,
      (∀ x, diskGraph_op D E K (f * x) = f * diskGraph_op D E K x + C x) ∧
      (∀ x, C (f * x) = f * C x + 2 * (-(D f ^ 2 + E f ^ 2)) * x) := by
  refine ⟨fun x => -(D (D f) + E (E f)) * x - 2 * (D f * D x + E f * E x), ?_, ?_⟩
  · intro x
    simp only [diskGraph_op, hd, he, map_add]
    ring
  · intro x
    simp only [hd, he]
    ring

variable {f r : A} {L C : A → A}

/-- The commutator with multiplication by f^n. -/
theorem diskGraph_first (hc : ∀ x, C (f * x) = f * C x + 2 * r * x)
    (B : A) (n : ℕ) :
    C (f ^ (n + 1) * B) =
      f ^ (n + 1) * C B + 2 * (n + 1 : A) * f ^ n * r * B := by
  induction n with
  | zero => simp [hc]
  | succ n ih =>
    rw [pow_succ' f (n + 1), mul_assoc f, hc, ih, Nat.cast_succ, pow_succ]
    ring

/-- Exact second order product rule for at least two vanishing factors. -/
theorem diskGraph_second (hl : ∀ x, L (f * x) = f * L x + C x)
    (hc : ∀ x, C (f * x) = f * C x + 2 * r * x) (B : A) (n : ℕ) :
    L (f ^ (n + 2) * B) = f ^ n *
      (f ^ 2 * L B + (n + 2 : A) * f * C B +
        (n + 2 : A) * (n + 1 : A) * r * B) := by
  induction n with
  | zero =>
    rw [show f ^ (0 + 2) * B = f * (f * B) by ring, hl, hl, hc]
    simp
    ring
  | succ n ih =>
    rw [pow_succ' f (n + 2), mul_assoc f, hl, ih, diskGraph_first hc B (n + 1)]
    push_cast
    simp only [pow_succ]
    ring

/-- The coefficient surviving after l applications is (2l)! r^l.
No infinite Taylor series is assumed in this finite identity. -/
theorem diskGraph_leading (hl : ∀ x, L (f * x) = f * L x + C x)
    (hc : ∀ x, C (f * x) = f * C x + 2 * r * x)
    {R : Type*} [CommRing R] (ev : A →+* R) (hf : ev f = 0)
    (l : ℕ) (B : A) :
    ev (L^[l] (f ^ (2 * l) * B)) =
      ((2 * l).factorial : R) * (ev r) ^ l * ev B := by
  induction l generalizing B with
  | zero => simp
  | succ l ih =>
    rw [Nat.mul_succ, Function.iterate_succ_apply, diskGraph_second hl hc, ih,
      Nat.factorial_succ (2 * l + 1), Nat.factorial_succ (2 * l)]
    simp only [map_add, map_mul, map_pow, map_natCast, map_one, map_ofNat, hf, zero_pow (by decide : 2 ≠ 0),
      Nat.cast_mul, Nat.cast_succ, pow_succ (ev r)]
    ring

/-- The graph value cancels on every odd Taylor diagonal. -/
theorem diskGraph_vanish (hl : ∀ x, L (f * x) = f * L x + C x)
    (hc : ∀ x, C (f * x) = f * C x + 2 * r * x)
    {R : Type*} [CommRing R] (ev : A →+* R) (hf : ev f = 0)
    (l : ℕ) (B : A) :
    ev (L^[l] (f ^ (2 * l + 1) * B)) = 0 := by
  rw [pow_succ, mul_assoc, diskGraph_leading hl hc ev hf, map_mul, hf, zero_mul, mul_zero]

end InverseScattering
