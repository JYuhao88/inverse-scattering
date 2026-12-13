module

public import Mathlib.Basic.Complex.Basic
public import Mathlib.Data.Matrix.Block
public import Mathlib.LinearAlgebra.Matrix.ConjTranspose
import Mathlib.Tactic.Abel

/-! # Hermitian lifting and the two spin components of a boundary pencil

The PDE supplies a left inverse of E and self-adjointness of E X after
projection away from the simultaneous Dirichlet kernel. These lemmas
separate that input from the finite-dimensional argument. -/

public section
set_option autoImplicit false
open Matrix
open scoped Matrix

namespace InverseScattering

variable {m n : Type*} [Fintype n]

/-- A Hermitian product with injective left factor gives a Hermitian lift. -/
theorem pencil_hermitian_lift [Fintype m] [DecidableEq n]
    (E : Matrix m n ℂ) (X L : Matrix n m ℂ)
    (left : L * E = 1) (symm : (E * X)ᴴ = E * X) :
    ∃ Z : Matrix n n ℂ, Zᴴ = Z ∧ X = Z * Eᴴ := by
  have fix : L * (E * X) = X := by rw [← Matrix.mul_assoc, left, Matrix.one_mul]
  have adj : (E * X) * Lᴴ = Xᴴ := by
    simpa only [Matrix.conjTranspose_mul, Matrix.conjTranspose_conjTranspose]
      using (congrArg (fun A => A * Lᴴ) symm).symm.trans
        (by simpa only [Matrix.conjTranspose_mul] using congrArg Matrix.conjTranspose fix)
  refine ⟨L * (E * X) * Lᴴ, ?_, ?_⟩
  · rw [Matrix.conjTranspose_mul, Matrix.conjTranspose_conjTranspose,
      Matrix.conjTranspose_mul, symm, ← Matrix.mul_assoc]
  · rw [Matrix.mul_assoc L (E * X) Lᴴ, adj, Matrix.mul_assoc,
      ← Matrix.conjTranspose_mul, symm, fix]

/-- Twice the three Pauli coefficients, in the order x, y, z. -/
theorem pencil_spin_trace (A B C D : Matrix n n ℂ) (X Y Z : Matrix n m ℂ)
    (tr : (A * Z + B * (X + Complex.I • Y)) +
      (C * (X - Complex.I • Y) + D * (-Z)) = 0) :
    (B + C) * X + (Complex.I • (B - C)) * Y + (A - D) * Z = 0 := by
  rw [← tr]
  simp only [Matrix.add_mul, Matrix.sub_mul, Matrix.mul_add, Matrix.mul_sub,
    Matrix.smul_mul, Matrix.mul_smul, Matrix.mul_neg, smul_sub]
  abel

/-- The absence of a Hermitian divergence relation forces a scalar
matrix on the spin factor. X,Y,Z here represent the adjoint derivatives. -/
theorem pencil_spin_collapse (X Y Z : Matrix n m ℂ)
    (rigid : ∀ U V W : Matrix n n ℂ, Uᴴ = U → Vᴴ = V → Wᴴ = W →
      U * X + V * Y + W * Z = 0 → U = 0 ∧ V = 0 ∧ W = 0)
    (A B C D : Matrix n n ℂ)
    (herm : (fromBlocks A B C D)ᴴ = fromBlocks A B C D)
    (tr : (A * Z + B * (X + Complex.I • Y)) +
      (C * (X - Complex.I • Y) + D * (-Z)) = 0) :
    Aᴴ = A ∧ B = 0 ∧ C = 0 ∧ A = D := by
  rw [Matrix.fromBlocks_conjTranspose, Matrix.fromBlocks_inj] at herm
  obtain ⟨ha, hc, hb, hd⟩ := herm
  have hv : (Complex.I • (B - C))ᴴ = Complex.I • (B - C) := by
    rw [Matrix.conjTranspose_smul, Matrix.conjTranspose_sub, hb, hc,
      Complex.star_def, Complex.conj_I, neg_smul, ← smul_neg, neg_sub]
  obtain ⟨hu, hv0, hw⟩ := rigid _ _ _
    (by rw [Matrix.conjTranspose_add, hb, hc, add_comm]) hv
    (by rw [Matrix.conjTranspose_sub, ha, hd]) (pencil_spin_trace A B C D X Y Z tr)
  have eq : B = C := by
    ext i j
    have h : Complex.I * (B i j - C i j) = 0 :=
      congrArg (fun T : Matrix n n ℂ => T i j) hv0
    exact sub_eq_zero.mp ((mul_eq_zero.mp h).resolve_left Complex.I_ne_zero)
  rw [eq] at hu
  have cz : C = 0 := by
    ext i j
    have h : C i j + C i j = 0 := congrArg (fun T : Matrix n n ℂ => T i j) hu
    exact (mul_eq_zero.mp ((two_mul (C i j)).trans h)).resolve_left two_ne_zero
  exact ⟨ha, eq.trans cz, cz, sub_eq_zero.mp hw⟩

/-- The projected PDE identity E B = J (1 - D²) supplies the Hermitian
product needed by the lift. The spectral sign of 1 - D² is immaterial. -/
theorem pencil_projected_lift {l : Type*} [Fintype l] [DecidableEq l]
    [Fintype m] [DecidableEq n]
    (E : Matrix m n ℂ) (L : Matrix n m ℂ) (B : Matrix n l ℂ)
    (J : Matrix m l ℂ) (D : Matrix l l ℂ)
    (left : L * E = 1) (symm : Dᴴ = D) (proj : E * B = J * (1 - D * D)) :
    ∃ Z : Matrix n n ℂ, Zᴴ = Z ∧ B * Jᴴ = Z * Eᴴ := by
  apply pencil_hermitian_lift E _ L left
  rw [← Matrix.mul_assoc, proj]
  simp only [Matrix.conjTranspose_mul, Matrix.conjTranspose_conjTranspose,
    Matrix.conjTranspose_sub, Matrix.conjTranspose_one, symm, Matrix.mul_assoc]

end InverseScattering
