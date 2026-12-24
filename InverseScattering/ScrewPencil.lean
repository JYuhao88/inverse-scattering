module

public import InverseScattering.TranslationOrbit
public import Mathlib.LinearAlgebra.Matrix.Trace

/-! Finite algebra for the screw pencil and the rotation test.
The choice of generators and the PDE realization are external hypotheses. -/

public section

set_option autoImplicit false

namespace InverseScattering.ScrewPencil

variable {F V : Type*} [Field F] [AddCommGroup V] [Module F V]

/-- Read coefficients from highest to lowest power of the pitch parameter.
There is no nilpotent part at zero for the rotation generator. -/
theorem coefficients (A R : Module.End F V) (f : ℕ → V) (n : ℕ)
    (comm : ∀ x, R (A x) = A (R x))
    (regular : ∀ x, R (R x) = 0 → R x = 0)
    (top : R (f 0) = 0) (step : ∀ j < n, R (f (j+1)) = -A (f j))
    (last : A (f n) = 0) :
    ∀ j ≤ n, R (f j) = 0 ∧ A (f j) = 0 := by
  have zero : ∀ j ≤ n, R (f j) = 0 := by
    intro j hj
    induction j with
    | zero => exact top
    | succ j ih =>
      apply regular
      rw [step j hj, map_neg, comm, ih (Nat.le_of_succ_le hj), map_zero, neg_zero]
  intro j hj
  refine ⟨zero j hj, ?_⟩
  rcases hj.eq_or_lt with h | h
  · exact h.symm ▸ last
  · have w := zero (j+1) h
    rw [step j h, neg_eq_zero] at w
    exact w

/-- A single rotation sequence suffices if no nonzero invariant space fits. -/
theorem oneAxis (R : Module.End F V) (x : V)
    (K : Submodule F V) [FiniteDimensional F K]
    (avoid : ∀ L : Submodule F V, L ≤ K → (∀ y ∈ L, R y ∈ L) → L = ⊥)
    (rows : ∀ j ≤ Module.finrank F K, (R ^ j) x ∈ K) : x = 0 := by
  obtain ⟨L, hL, hx, hi⟩ := TranslationOrbit.invariant_core R x _ K le_rfl rows
  rw [avoid L hL hi] at hx
  simpa using hx

/-- The localized commutator cannot act by a nonzero scalar in finite dimension. -/
theorem commutator {ι : Type*} [Fintype ι] [DecidableEq ι] [Nonempty ι]
    [CharZero F] (Z R : Matrix ι ι F) (u : F)
    (h : Z * R - R * Z = u • (1 : Matrix ι ι F)) : u = 0 := by
  have eq := congrArg Matrix.trace h
  rw [Matrix.trace_sub, Matrix.trace_mul_comm Z R, sub_self,
    Matrix.trace_smul, Matrix.trace_one, smul_eq_mul] at eq
  exact (mul_eq_zero.mp eq.symm).resolve_right (Nat.cast_ne_zero.mpr Fintype.card_ne_zero)

end InverseScattering.ScrewPencil
