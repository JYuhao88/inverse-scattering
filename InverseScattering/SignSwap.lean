module

public import Mathlib.Topology.Order.IntermediateValue
public import Mathlib.Analysis.Complex.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Interchanging the two signs of a field

A continuous pair of low Rayleigh test functions on a half turn swaps
at the endpoints. In a two-dimensional spectral projection this forces
a combination with zero coordinates. Disjoint support makes the energy
defect diagonal so this combination cannot be above the threshold.
-/

public section
open Set
set_option autoImplicit false

namespace InverseScattering

theorem sign_swap_zero (f : ℝ → ℝ) (hf : Continuous f)
    (hs : f 1 = -f 0) : ∃ t ∈ Icc (0 : ℝ) 1, f t = 0 := by
  rcases le_total (f 0) 0 with h | h
  · exact intermediate_value_Icc (by norm_num : (0 : ℝ) ≤ 1) hf.continuousOn
      (show (0 : ℝ) ∈ Icc (f 0) (f 1) from ⟨h, by linarith⟩)
  · obtain ⟨t, ht, he⟩ := intermediate_value_Icc (by norm_num : (0 : ℝ) ≤ 1)
      hf.neg.continuousOn (show (0 : ℝ) ∈ Icc (-f 0) (-f 1) from
        ⟨by linarith, by linarith⟩)
    exact ⟨t, ht, neg_eq_zero.mp he⟩

theorem sign_swap_kernel {p q r s : ℝ} (h : p * s - r * q = 0) :
    ∃ x y : ℝ, (x ≠ 0 ∨ y ≠ 0) ∧ x*p + y*r = 0 ∧ x*q + y*s = 0 := by
  by_cases hp : p = 0
  · by_cases hr : r = 0
    · by_cases hq : q = 0
      · exact ⟨1, 0, Or.inl one_ne_zero, by simp [hp], by simp [hq]⟩
      · exact ⟨s, -q, Or.inr (neg_ne_zero.mpr hq), by simp [hp, hr], by ring⟩
    · exact ⟨-r, p, Or.inl (neg_ne_zero.mpr hr), by ring, by linarith⟩
  · exact ⟨-r, p, Or.inr hp, by ring, by linarith⟩

theorem sign_swap_defect {x y A B : ℝ} (hn : x ≠ 0 ∨ y ≠ 0)
    (ha : A < 0) (hb : B < 0) : x^2*A + y^2*B < 0 := by
  rcases hn with h | h
  · exact add_neg_of_neg_of_nonpos (mul_neg_of_pos_of_neg (sq_pos_of_ne_zero h) ha)
      (mul_nonpos_of_nonneg_of_nonpos (sq_nonneg _) hb.le)
  · exact add_neg_of_nonpos_of_neg (mul_nonpos_of_nonneg_of_nonpos (sq_nonneg _) ha.le)
      (mul_neg_of_pos_of_neg (sq_pos_of_ne_zero h) hb)

/-- Two real spectral coordinates cannot certify nonnegative excess
energy on their common kernel throughout the interchange. The functions
A and B measure energy minus threshold times mass of each sign. -/
theorem sign_swap_obstruction (p q r s A B : ℝ → ℝ)
    (hp : Continuous p) (hq : Continuous q) (hr : Continuous r) (hs : Continuous s)
    (ep : p 1 = r 0) (eq : q 1 = s 0) (er : r 1 = p 0) (es : s 1 = q 0)
    (low : ∀ t ∈ Icc (0 : ℝ) 1, A t < 0 ∧ B t < 0)
    (high : ∀ t ∈ Icc (0 : ℝ) 1, ∀ x y : ℝ, x*p t + y*r t = 0 →
        x*q t + y*s t = 0 → 0 ≤ x^2*A t + y^2*B t) : False := by
  obtain ⟨t, ht, hd⟩ := sign_swap_zero (fun t => p t * s t - r t * q t)
    ((hp.mul hs).sub (hr.mul hq)) (by simp only [ep, eq, er, es]; ring)
  obtain ⟨x, y, hn, h₁, h₂⟩ := sign_swap_kernel hd
  exact (sign_swap_defect hn (low t ht).1 (low t ht).2).not_ge (high t ht x y h₁ h₂)

end InverseScattering
