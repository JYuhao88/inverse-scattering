module

public import Mathlib.Basic.Real.Basic
public import Mathlib.SetTheory.Cardinal.Finite
import Mathlib.Data.Fintype.Option
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Scalar and finite steps in the support plane tests

Jet invariance, label separation and the trace comparison come
from separate analytic arguments.
-/

public section
set_option autoImplicit false

namespace InverseScattering.PlaneCount

/-- A nonzero leading form invariant in a direction cannot have a
zero hyperplane transverse to that direction. -/
theorem tangent {X V : Type*} [Zero V]
    (height : X → ℝ) (P : X → V) (shift : X → ℝ → X) (slope : ℝ)
    (hline : ∀ x t, height (shift x t) = height x + t * slope)
    (hinv : ∀ x t, P (shift x t) = P x)
    (hzero : ∀ x, height x = 0 → P x = 0)
    (hnz : ∃ x, P x ≠ 0) : slope = 0 := by
  by_contra h
  obtain ⟨x, hx⟩ := hnz
  have hz : height (shift x (-height x / slope)) = 0 := by
    rw [hline, div_mul_cancel₀ _ h, add_neg_cancel]
  exact hx ((hinv x _).symm.trans (hzero _ hz))

/-- A label records a cell or a top component. The empty label can
occur for at most one object at the carrier height. -/
theorem withException {D B : Type*} [Fintype B] (tag : D → Option B)
    (hempty : ∀ i j, tag i = none → tag j = none → i = j)
    (hcell : ∀ i j b, tag i = some b → tag j = some b → i = j) :
    Finite D ∧ Nat.card D ≤ Fintype.card B + 1 := by
  have hi : Function.Injective tag := by
    intro i j h
    cases ht : tag i with
    | none => exact hempty i j ht (h.symm.trans ht)
    | some b => exact hcell i j b ht (h.symm.trans ht)
  exact ⟨Finite.of_injective tag hi, by
    simpa only [Nat.card_eq_fintype_card, Fintype.card_option] using
      Nat.card_le_card_of_injective tag hi⟩

/-- The all-phase strict comparison gives a strict determinant test. -/
theorem phaseDet (a b c : ℝ)
    (h : ∀ x y : ℝ, x ≠ 0 ∨ y ≠ 0 →
      0 < a*x^2 + 2*b*x*y + c*y^2) :
    0 < a ∧ b^2 < a*c := by
  have ha : 0 < a := by simpa using h 1 0 (Or.inl one_ne_zero)
  have hp := h (-b) a (Or.inr ha.ne')
  refine ⟨ha, ?_⟩
  by_contra! hle
  have hm := mul_le_mul_of_nonneg_left hle ha.le
  linarith

/-- The test is sharp for two real phases. -/
theorem allPhases (a b c : ℝ) (ha : 0 < a) (hd : b^2 < a*c)
    (x y : ℝ) (hne : x ≠ 0 ∨ y ≠ 0) :
    0 < a*x^2 + 2*b*x*y + c*y^2 := by
  by_cases hy : y = 0
  · subst y
    have hx := hne.resolve_right (fun h => h rfl)
    simpa using mul_pos ha (sq_pos_of_ne_zero hx)
  have hp := mul_pos (sub_pos.mpr hd) (sq_pos_of_ne_zero hy)
  by_contra! hle
  have hm := mul_nonpos_of_nonneg_of_nonpos ha.le hle
  linarith [sq_nonneg (a*x + b*y)]

end InverseScattering.PlaneCount
