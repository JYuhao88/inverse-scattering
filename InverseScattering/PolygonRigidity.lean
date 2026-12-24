module

public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Algebra.Order.BigOperators.Group.Finset

/-! Round 1519. The edge indexed by (x,s) ends at (p s) x.
The alternating-cycle identity has already been expressed by
vertex potentials a and b. No connectedness is needed. -/

public section
set_option autoImplicit false
namespace InverseScattering.PolygonRigidity

open Finset

variable {V S : Type*} [Fintype V] [Fintype S]

theorem realEdges (p : S → Equiv.Perm V) (w : V → S → ℝ) (a b : V → ℝ)
    (he : ∀ x s, w x s = a x + b (p s x))
    (hl : ∀ x, ∑ s, w x s = 0)
    (hr : ∀ y, ∑ s, w ((p s).symm y) s = 0) :
    ∀ x s, w x s = 0 := by
  have h : ∑ x, ∑ s, (w x s)^2 = 0 := by
    calc
      _ = ∑ x, ∑ s, (w x s * a x + w x s * b (p s x)) := by
        refine sum_congr rfl fun x _ => sum_congr rfl fun s _ => ?_
        rw [sq, ← mul_add, ← he]
      _ = ∑ x, ∑ s, w x s * b (p s x) := by
        simp only [sum_add_distrib, ← sum_mul, hl, zero_mul, zero_add]
      _ = ∑ y, ∑ s, w ((p s).symm y) s * b y := by
        conv_lhs => rw [sum_comm]
        conv_rhs => rw [sum_comm]
        refine sum_congr rfl fun s _ => ?_
        simpa only [Equiv.symm_apply_apply] using
          Equiv.sum_comp (p s) (fun y => w ((p s).symm y) s * b y)
      _ = 0 := by simp only [← sum_mul, hr, zero_mul, sum_const_zero]
  intro x s
  have h₁ := (sum_eq_zero_iff_of_nonneg
    (fun x _ => sum_nonneg (fun s _ => sq_nonneg (w x s)))).mp h x (mem_univ x)
  have h₂ := (sum_eq_zero_iff_of_nonneg
    (fun s _ => sq_nonneg (w x s))).mp h₁ s (mem_univ s)
  exact sq_eq_zero_iff.mp h₂

theorem complexEdges (p : S → Equiv.Perm V) (w : V → S → ℂ) (a b : V → ℂ)
    (he : ∀ x s, w x s = a x + b (p s x))
    (hl : ∀ x, ∑ s, w x s = 0)
    (hr : ∀ y, ∑ s, w ((p s).symm y) s = 0) :
    ∀ x s, w x s = 0 := by
  intro x s
  apply Complex.ext
  · exact realEdges p (fun i j => (w i j).re) (fun i => (a i).re)
      (fun i => (b i).re) (by intro i j; simp only [he, Complex.add_re])
      (by intro i; rw [← Complex.re_sum, hl, Complex.zero_re])
      (by intro i; rw [← Complex.re_sum, hr, Complex.zero_re]) x s
  · exact realEdges p (fun i j => (w i j).im) (fun i => (a i).im)
      (fun i => (b i).im) (by intro i j; simp only [he, Complex.add_im])
      (by intro i; rw [← Complex.im_sum, hl, Complex.zero_im])
      (by intro i; rw [← Complex.im_sum, hr, Complex.zero_im]) x s

theorem offsets (p : S → Equiv.Perm V) (x₀ : V)
    (t a b : V → ℂ) (c z : S → ℂ)
    (ht : t x₀ ≠ 0)
    (hp : ∀ y s, t ((p s).symm y) = t y * z s)
    (hv : ∀ x s, t x * c s = a x + b (p s x))
    (h₀ : ∑ s, c s = 0) (h₁ : ∑ s, z s * c s = 0) :
    ∀ s, c s = 0 := by
  have h := complexEdges p (fun x s => t x * c s) a b hv
    (by intro x; rw [← mul_sum, h₀, mul_zero])
    (by intro y; simp only [hp, mul_assoc, ← mul_sum, h₁, mul_zero])
  intro s
  exact (mul_eq_zero.mp (h x₀ s)).resolve_left ht

end InverseScattering.PolygonRigidity
