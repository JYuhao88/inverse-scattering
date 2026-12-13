module

public import Mathlib.Basic.Real.Basic
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

/-! # Affine relations of two Helmholtz layers

The characteristic quadratic divides every two-row minor when a column
is free modulo Helmholtz. Three independent relations make all these
minors zero. The last lemma is the scalar rigidity used for a quantitative
version of the shifted test.
-/

public section
set_option autoImplicit false
namespace InverseScattering

/-- The coefficients of the three minors vanish. Here the larger field
can be the fraction field of the full polynomial ring before quotienting. -/
theorem affine_three_minors {K F : Type*} [Field K] [Field F]
    (i : K →+* F) (p q r u v w H : F) (a b c : K)
    (hind : ∀ x y z : K, i x * p + i y * q + i z * r = 0 → x = 0 ∧ y = 0 ∧ z = 0)
    (hn : H ≠ 0)
    (ha : q * w - r * v = i a * H)
    (hb : r * u - p * w = i b * H)
    (hc : p * v - q * u = i c * H) :
    a = 0 ∧ b = 0 ∧ c = 0 := by
  apply hind
  apply (mul_eq_zero.mp (show (i a * p + i b * q + i c * r) * H = 0 from
    by linear_combination -p * ha - q * hb - r * hc)).resolve_right hn

variable {K ι : Type*} [Field K]

/-- A nonzero gradient of the determinant rules out a common zero of
the two rows. The inputs are values and one directional derivative. -/
theorem affine_nonsingular_minor (a b c d a' b' c' d' : K)
    (h : a' * d + a * d' - b' * c - b * c' ≠ 0) :
    ¬ (a = 0 ∧ b = 0 ∧ c = 0 ∧ d = 0) := by
  rintro ⟨rfl, rfl, rfl, rfl⟩
  apply h
  simp

/-- When the shifted first derivatives are related, commuting two
derivatives gives the three quadratic equations below. Their exact
kernel consists only of scalar endomorphisms. -/
theorem shifted_wedge_scalar [Nontrivial ι]
    (C : (ι → K) →ₗ[K] (ι → K))
    (h : ∀ (x : ι → K) (i j : ι), x i * C x j - x j * C x i = 0) :
    ∃ a : K, ∀ x : ι → K, C x = a • x := by
  classical
  obtain ⟨i, j, hij⟩ := exists_pair_ne ι
  let e : ι → ι → K := fun k l => if l = k then 1 else 0
  have aux (k l : ι) (hne : l ≠ k) (x : ι → K) : C x l = C (e k) k * x l := by
    have he := h (e k) k l
    have hek : e k k = 1 := by simp [e]
    have hel : e k l = 0 := by simp [e, hne]
    rw [hek, hel, one_mul, zero_mul, sub_zero] at he
    have hs := h (x + e k) k l
    rw [map_add, Pi.add_apply, Pi.add_apply, Pi.add_apply, Pi.add_apply,
      hek, hel, he] at hs
    linear_combination hs - h x k l
  have hdiag : C (e j) j = C (e i) i := by
    simpa only [show e j j = 1 from by simp [e], mul_one] using aux i j hij.symm (e j)
  refine ⟨C (e i) i, fun x => ?_⟩
  funext l
  change C x l = C (e i) i * x l
  by_cases hl : l = i
  · subst l
    rw [← hdiag]
    exact aux j i hij x
  · exact aux i l hl x

/-- A nonzero real row and its transform under a complex structure
are independent, without needing the full row space as input. -/
theorem physical_frame_det (x y u v a b c d : ℝ) (h : x ≠ 0 ∨ y ≠ 0)
    (hx : x*a + y*c = u) (hy : x*b + y*d = v)
    (hu : u*a + v*c = -x) (hv : u*b + v*d = -y) :
    x*v - y*u ≠ 0 := by
  intro hdet
  rcases h with hx0 | hy0
  · have he : x^2 + u^2 = 0 := by
      linear_combination x * hu - u * hx - c * hdet
    nlinarith [sq_pos_of_ne_zero hx0, sq_nonneg u]
  · have he : y^2 + v^2 = 0 := by
      linear_combination y * hv - v * hy + b * hdet
    nlinarith [sq_pos_of_ne_zero hy0, sq_nonneg v]

/-- Recovery of each column from two rows. Apply to differences of
two candidate matrices agreeing on a nonzero row and its image. -/
theorem physical_frame_column (x y u v a b : K) (h : x*v - y*u ≠ 0)
    (h₁ : x*a + y*b = 0) (h₂ : u*a + v*b = 0) :
    a = 0 ∧ b = 0 := by
  constructor
  · apply (mul_eq_zero.mp (show (x*v - y*u)*a = 0 from
      by linear_combination v * h₁ - y * h₂)).resolve_left h
  · apply (mul_eq_zero.mp (show (x*v - y*u)*b = 0 from
      by linear_combination x * h₂ - u * h₁)).resolve_left h

end InverseScattering
