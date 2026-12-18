module

public import Mathlib.Analysis.Complex.Basic
public import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
public import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Tactic.Ring

/-! Determinants of paired period matrices. The integral representation and
the polynomial division giving the column equations are analytic inputs. -/

public section
set_option autoImplicit false
namespace InverseScattering.PeriodProduct

open Finset Matrix
variable {ι : Type*} [DecidableEq ι] [Fintype ι]

theorem columnRule (A : ℂ → Matrix ι ι ℂ) (B : Matrix ι ι ℂ) (x : ℂ)
    (h : ∀ i j, HasDerivAt (fun z => A z i j) (∑ k, B k j * A x i k) x) :
    HasDerivAt (fun z => (A z).det) ((∑ j, B j j) * (A x).det) x := by
  let C : ι → ι → ℂ := fun j i => ∑ k, B k j * A x i k
  let M := fun j => (A x).updateCol j (C j)
  have hcol (j : ι) : (M j).det = B j j * (A x).det :=
    Matrix.det_updateCol_sum (A x) j (fun k => B k j)
  have term (σ : Equiv.Perm ι) (j : ι) :
      (∏ i ∈ univ.erase j, A x (σ i) i) • C j (σ j) = ∏ i, M j (σ i) i := by
    rw [← Finset.prod_erase_mul _ _ (Finset.mem_univ j), smul_eq_mul]
    congr 1
    · exact Finset.prod_congr rfl fun i hi =>
        (Matrix.updateCol_ne (Finset.mem_erase.mp hi).1).symm
    · exact Matrix.updateCol_self.symm
  have derivTerm (σ : Equiv.Perm ι) :=
    (HasDerivAt.fun_finsetProd (u := univ)
      (f := fun j z => A z (σ j) j) (f' := fun j => C j (σ j))
      (fun j _ => h (σ j) j)).const_mul ((Equiv.Perm.sign σ : ℤ) : ℂ)
  have hd := HasDerivAt.fun_sum (u := univ) (fun σ _ => derivTerm σ)
  simp only [term, Finset.mul_sum] at hd
  rw [Finset.sum_comm] at hd
  rw [Finset.sum_mul, show (∑ j, B j j * (A x).det) = ∑ j, (M j).det from
    Finset.sum_congr rfl fun j _ => (hcol j).symm]
  simp only [Matrix.det_apply']
  exact hd

/-- No invertibility hypothesis on either matrix. -/
theorem paired (A D B E : ℂ → Matrix ι ι ℂ)
    (ha : ∀ x i j, HasDerivAt (fun z => A z i j) (∑ k, B x k j * A x i k) x)
    (hd : ∀ x i j, HasDerivAt (fun z => D z i j) (∑ k, E x k j * D x i k) x)
    (hc : ∀ x j, B x j j + E x j j = 0) (x y : ℂ) :
    (A x).det * (D x).det = (A y).det * (D y).det := by
  have h (t : ℂ) : HasDerivAt (fun z => (A z).det * (D z).det) 0 t := by
    have one := (columnRule A (B t) t (ha t)).mul (columnRule D (E t) t (hd t))
    have hz : (∑ j, B t j j) + (∑ j, E t j j) = 0 := by
      rw [← Finset.sum_add_distrib]
      simp [hc]
    convert one using 1
    calc
      0 = ((∑ j, B t j j) + (∑ j, E t j j)) * (A t).det * (D t).det := by rw [hz, zero_mul, zero_mul]
      _ = _ := by ring
  exact is_const_of_deriv_eq_zero (fun z => (h z).differentiableAt)
    (fun z => (h z).deriv) x y

end InverseScattering.PeriodProduct
