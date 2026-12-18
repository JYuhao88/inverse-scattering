module

public import InverseScattering.OneSidedCurrent
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # The nonpositive plane and a third trial column

L and R are the two low spectral coefficients. A trial w may be the
absolute value of a real solution. The PDE energy bound is an input.
-/

public section
set_option autoImplicit false

namespace InverseScattering.TwoHiddenModes

variable {V : Type*} [AddCommGroup V] [Module ℝ V]

/-- A nonpositive plane already uses both low directions. -/
theorem spanForced (Q : V → ℝ) (L R : V →ₗ[ℝ] ℝ)
    (gap : ∀ z : V, L z = 0 → R z = 0 → Q z ≤ 0 → z = 0)
    (u v w : V)
    (hind : ∀ a b : ℝ, a • u + b • v = 0 → a = 0 ∧ b = 0)
    (trial : ∀ a b c : ℝ, Q (a • u + b • v + c • w) ≤ 0) :
    ∃ a b : ℝ, w = a • u + b • v := by
  have inj : ∀ a b : ℝ, a * L u + b * L v = 0 →
      a * R u + b * R v = 0 → a = 0 ∧ b = 0 := by
    intro a b hl hr
    apply hind
    apply gap
    · simpa only [map_add, map_smul, smul_eq_mul] using hl
    · simpa only [map_add, map_smul, smul_eq_mul] using hr
    · simpa using trial a b 0
  have hd : L u * R v - L v * R u ≠ 0 := by
    intro hz
    have h₁ := inj (L v) (-L u) (by ring) (by linarith)
    have h₂ := inj (R v) (-R u) (by linarith) (by ring)
    have bad := inj 0 1 (by simp [h₁.1]) (by simp [h₂.1])
    exact one_ne_zero bad.2
  let a := (L w * R v - L v * R w) / (L u * R v - L v * R u)
  let b := (L u * R w - L w * R u) / (L u * R v - L v * R u)
  refine ⟨a, b, ?_⟩
  have hz : a • u + b • v + (-1 : ℝ) • w = 0 := by
    apply gap
    · simp only [map_add, map_smul, smul_eq_mul, a, b]
      rw [div_mul_eq_mul_div, div_mul_eq_mul_div, ← add_div, neg_one_mul,
        ← sub_eq_add_neg, sub_eq_zero, div_eq_iff hd]
      ring
    · simp only [map_add, map_smul, smul_eq_mul, a, b]
      rw [div_mul_eq_mul_div, div_mul_eq_mul_div, ← add_div, neg_one_mul,
        ← sub_eq_add_neg, sub_eq_zero, div_eq_iff hd]
      ring
    · exact trial a b (-1)
  exact (sub_eq_zero.mp (by simpa [sub_eq_add_neg] using hz :
    a • u + b • v - w = 0)).symm

/-- A shear makes the two images orthogonal before normalization. -/
theorem shear (a b c d : ℝ) (h : c^2 + d^2 ≠ 0) :
    let t := (a*c+b*d)/(c^2+d^2)
    (a-t*c)*c+(b-t*d)*d = 0 := by
  dsimp
  field_simp
  ring

/-- Both disjoint tests are neutral at the second threshold. -/
theorem bothNeutral (q r a b : ℝ) (ha : 0 < a) (hb : 0 < b)
    (hq : q ≤ 0) (hr : r ≤ 0) (h : 0 ≤ a^2*q+b^2*r) :
    q = 0 ∧ r = 0 := by
  have ap := sq_pos_of_pos ha
  have bp := sq_pos_of_pos hb
  have aq := mul_nonpos_of_nonneg_of_nonpos ap.le hq
  have br := mul_nonpos_of_nonneg_of_nonpos bp.le hr
  constructor
  · by_contra hne
    have hn := mul_neg_of_pos_of_neg ap (lt_of_le_of_ne hq hne)
    linarith
  · by_contra hne
    have hn := mul_neg_of_pos_of_neg bp (lt_of_le_of_ne hr hne)
    linarith

end InverseScattering.TwoHiddenModes
