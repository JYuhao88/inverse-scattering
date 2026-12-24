module

public import Mathlib.Basic.Complex.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! Pointwise tests for a two-component energy defect and for the normal
derivative on a limiting interface. The measure limits are analytic inputs. -/
public section
set_option autoImplicit false
namespace InverseScattering.PhaseDefect

theorem proportional (a b c d : ℝ) (hn : 0 < a^2 + b^2)
    (h : ∀ x y : ℝ, 0 ≤ (a*x+b*y)*(c*x+d*y)) :
    ∃ t : ℝ, 0 ≤ t ∧ c = t*a ∧ d = t*b := by
  have hdet : a*d-b*c = 0 := by
    have htest := h (d+b) (-(c+a))
    nlinarith only [htest, sq_nonneg (a*d-b*c)]
  have hdot : 0 ≤ c*a+d*b :=
    nonneg_of_mul_nonneg_right (h a b) (by nlinarith)
  refine ⟨(c*a+d*b)/(a^2+b^2), div_nonneg hdot hn.le, ?_, ?_⟩
  · field_simp
    nlinarith only [congrArg (fun t : ℝ => b*t) hdet]
  · field_simp
    nlinarith only [congrArg (fun t : ℝ => a*t) hdet]

theorem slope (a b c d : ℝ) (hn : 0 < a^2 + b^2)
    (h : ∀ x y : ℝ, a*x+b*y ≤ max 0 (c*x+d*y)) :
    ∃ t : ℝ, 1 ≤ t ∧ c = t*a ∧ d = t*b := by
  have aux : ∀ x y : ℝ, 0 < a*x+b*y → a*x+b*y ≤ c*x+d*y := by
    intro x y hx
    exact (le_max_iff.mp (h x y)).resolve_left (not_le.mpr hx)
  have prod : ∀ x y : ℝ, 0 ≤ (a*x+b*y)*(c*x+d*y) := by
    intro x y
    rcases lt_trichotomy (a*x+b*y) 0 with hl|he|hg
    · have h' := aux (-x) (-y) (by linarith)
      exact mul_nonneg_of_nonpos_of_nonpos hl.le (by linarith)
    · rw [he, zero_mul]
    · exact mul_nonneg hg.le (hg.le.trans (aux x y hg))
  obtain ⟨t, _, ht, hu⟩ := proportional a b c d hn prod
  refine ⟨t, ?_, ht, hu⟩
  have h' := aux a b (by nlinarith)
  rw [ht, hu] at h'
  by_contra! ht'
  nlinarith only [h', mul_pos (sub_pos.mpr ht') hn]

end InverseScattering.PhaseDefect
