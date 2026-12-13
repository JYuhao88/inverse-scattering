module

public import Mathlib.LinearAlgebra.Matrix.Adjugate
public import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Fixed-wall differential tests

Column isolation over a commutative operator ring, a finite derivative
rank bound, and algebraic consequences of the two angular rows.
Analytic continuation and the PDE estimates are separate inputs.
-/

public section
set_option autoImplicit false
namespace InverseScattering

open Matrix

/-- For constant coefficient operators (or convolutions) acting on germs,
if every row lies in an invariant subspace, cofactors retain only one
center, modulo that same subspace. This works without an inverse. -/
theorem local_jet_isolation {R E ι : Type*} [CommRing R]
    [AddCommGroup E] [Module R E] [Fintype ι] [DecidableEq ι]
    (A : Matrix ι ι R) (v : ι → E) (W : Submodule R E)
    (h : ∀ i, (∑ j, A i j • v j) ∈ W) (k : ι) :
    A.det • v k ∈ W := by
  have he : ∑ i, A.adjugate k i • (∑ j, A i j • v j) = A.det • v k := by
    calc
      _ = ∑ j, (A.adjugate * A) k j • v j := by
        simp only [Finset.smul_sum, smul_smul, Matrix.mul_apply, Finset.sum_smul]
        rw [Finset.sum_comm]
      _ = _ := by
        rw [Matrix.adjugate_mul]
        simp [Matrix.one_apply, ite_smul]
  rw [← he]
  exact W.sum_mem fun i _ => W.smul_mem _ (h i)

/-- The angular rank reaches r by length r−1 once stagnation at a
proper rank has been ruled out by analytic continuation. -/
theorem local_angular_length (r : ℕ) (hr : 0 < r) (f : ℕ → ℕ)
    (h₀ : 1 ≤ f 0) (hb : ∀ n, f n ≤ r) (hm : Monotone f)
    (hg : ∀ n, f n < r → f n < f (n+1)) : f (r-1) = r := by
  have h : ∀ n : ℕ, n < r → n+1 ≤ f n := by
    intro n
    induction n with
    | zero => exact fun _ => h₀
    | succ n ih =>
      intro hs
      have hi := ih (Nat.lt_of_succ_lt hs)
      by_cases hn : f n < r
      · exact Nat.succ_le_of_lt (lt_of_le_of_lt hi (hg n hn))
      · exact le_trans hs (le_trans (le_of_not_gt hn) (hm (Nat.le_succ n)))
  have he := h (r-1) (Nat.sub_lt hr Nat.one_pos)
  rw [Nat.sub_add_cancel hr] at he
  exact le_antisymm (hb _) he

variable {K : Type*} [Field K]

/-- Once the row with no rotations cancels, the derivative of
the polynomial multiplier in the next row also cancels. -/
theorem local_two_angular_rows (a b u v x y p : K)
    (h : a*x + b*y = 0)
    (hs : (u+p*a)*x + (v+p*b)*y = 0)
    (hw : a*v - b*u ≠ 0) : x = 0 ∧ y = 0 := by
  constructor
  · apply (mul_eq_zero.mp (show (a*v - b*u)*x = 0 from
      by linear_combination (v+b*p) * h - b * hs)).resolve_left hw
  · apply (mul_eq_zero.mp (show (a*v - b*u)*y = 0 from
      by linear_combination a * hs - (u+a*p) * h)).resolve_left hw

/-- Two distinct choices of point evaluation in the same skew
correction force all evaluation differences onto one line. The
quantified scalar on the right may include conjugation. -/
theorem fixed_direction_line {E : Type*} (a b : E → K)
    (u : E) (ha : a u ≠ 0) (c : K)
    (h : ∀ p, a u * b p = c * a p) :
    ∃ z : K, ∀ p, b p = z * a p := by
  refine ⟨c / a u, fun p => ?_⟩
  apply mul_left_cancel₀ ha
  rw [h, ← mul_assoc, mul_div_cancel₀ _ ha]

/-- Three point evaluations on polynomials through degree two cannot
be collinear. Use a linear coordinate separating all three points. -/
theorem fixed_direction_quadratic (x y z t : K)
    (h₁ : z - x = t * (y - x))
    (h₂ : z^2 - x^2 = t * (y^2 - x^2)) : z = x ∨ z = y := by
  have h : (z-x)*(z-y) = 0 := by
    linear_combination h₂ - (x+y) * h₁
  simpa only [sub_eq_zero] using mul_eq_zero.mp h

/-- If the fixed-wall transfer identity cancels modulo the old modes,
an infinite-dimensional response cannot become finite-dimensional
by discarding the companion term. -/
theorem wall_transfer_companion {E H : Type*} [AddCommGroup E] [Module K E]
    (V W : Submodule K E) (f g : H → E)
    (h : ∀ x, f x + g x ∈ V) (hg : ∀ x, g x ∈ W) :
    ∀ x, f x ∈ V ⊔ W := by
  intro x
  have hp : f x + g x ∈ V ⊔ W := (le_sup_left : V ≤ V ⊔ W) (h x)
  have hq : g x ∈ V ⊔ W := (le_sup_right : W ≤ V ⊔ W) (hg x)
  simpa only [add_sub_cancel_right] using (V ⊔ W).sub_mem hp hq

end InverseScattering
