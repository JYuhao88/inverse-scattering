module

public import Mathlib.Algebra.Group.Hom.Basic
public import Mathlib.Basic.Real.Basic
public import Mathlib.Logic.Function.Iterate
import Mathlib.Order.Monotone.Basic

/-! # Branch return under a conjugated involution

The real observation can be evaluation at a point followed by a phase rotation
and taking real part. The analytic continuation and the nonzero entire term
are hypotheses of the algebraic argument.
-/
public section
set_option autoImplicit false

namespace InverseScattering.BranchReturn

variable {V : Type*} [AddCommGroup V]

/-- The displacement is the sum of a branch and its radial return. -/
theorem displacement (J g r : V →+ V) (T E : V)
    (inv : r (g T) = T) (base : J T = -T)
    (branch : J (g T) = E - g T) (fixedR : r E = E) (fixedJ : J E = E) :
    J (r (J (g T))) = T + E := by
  rw [branch, map_sub, fixedR, inv, map_sub, fixedJ, base, sub_neg_eq_add, add_comm]

/-- One positive reading of the displacement separates every forward iterate. -/
theorem infiniteOrbit (D : V →+ V) (T E : V) (read : V →+ ℝ)
    (step : D T = T + E) (fixed : D E = E) (positive : 0 < read E) :
    Function.Injective (fun n : ℕ => D^[n] T) := by
  have next (n : ℕ) : D^[n+1] T = D^[n] T + E := by
    induction n with
    | zero => exact step
    | succ n ih =>
      rw [Function.iterate_succ_apply' D (n+1), ih, map_add, fixed,
        ← Function.iterate_succ_apply' D n, ih]
  have inc : StrictMono (fun n : ℕ => read (D^[n] T)) := by
    apply strictMono_nat_of_lt_succ
    intro n
    change read (D^[n] T) < read (D^[n+1] T)
    rw [next, map_add]
    exact lt_add_of_pos_right _ positive
  intro m n h
  exact inc.injective (congrArg read h)

/-- Trivial action of the full twist forces commutation with the cluster loop. -/
theorem fullTwist {X : Type*} (J a : X → X) (inv : Function.Involutive J)
    (twist : ∀ x, J (a (J x)) = a x) :
    Function.Commute J a := by
  intro x
  have h := twist (J x)
  rw [inv x] at h
  exact h

/-- A central return cannot produce a nonzero entire displacement. -/
theorem obstruction (J g : V →+ V) (T E : V) (base : J T = -T)
    (branch : J (g T) = E - g T) (nz : E ≠ 0)
    (central : Function.Commute J g) : False := by
  have h : E - g T = -g T := by
    rw [← branch, central T, base, map_neg]
  apply nz
  calc
    E = (E - g T) + g T := (sub_add_cancel _ _).symm
    _ = 0 := by rw [h, neg_add_cancel]

end InverseScattering.BranchReturn
