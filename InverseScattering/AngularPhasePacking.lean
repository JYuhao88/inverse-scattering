module

public import Mathlib.Analysis.Normed.Field.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Two shared real measurements and the separation of opposite extrema

The projected vectors can have arbitrary real gains, including zero.
Nondegeneracy refers to the coefficient vectors, not the gains.
The uses of the PDE and the sphere averages are separate analytic steps.
-/

public section

set_option autoImplicit false

namespace InverseScattering

/-- The two projected pressure pairs obey a bilinear relation for any gains. -/
theorem shared_row_phase_det (a b c d e f g h u v s t : ℝ) :
    let x := s * (a * u + b * v)
    let y := s * (c * u + d * v)
    let z := t * (e * u + f * v)
    let w := t * (g * u + h * v)
    (y * a - x * c) * (w * f - z * h) -
      (y * b - x * d) * (w * e - z * g) = 0 := by
  dsimp
  ring

/-- A full-rank first pair and a nonzero second pair guarantee that at least
one coefficient of the bilinear relation is nonzero. -/
theorem shared_row_phase_nonzero (a b c d e f g h : ℝ)
    (hr : a * d - b * c ≠ 0) (hn : ¬(e = 0 ∧ f = 0 ∧ g = 0 ∧ h = 0)) :
    ¬(a * f - b * e = 0 ∧ c * f - d * e = 0 ∧
      a * h - b * g = 0 ∧ c * h - d * g = 0) := by
  rintro ⟨h₁, h₂, h₃, h₄⟩
  have vanish : ∀ p q : ℝ, a * q - b * p = 0 → c * q - d * p = 0 →
      p = 0 ∧ q = 0 := by
    intro p q h₅ h₆
    constructor
    · apply (mul_eq_zero.mp (show (a * d - b * c) * p = 0 from by
        rw [show (a * d - b * c) * p =
          c * (a * q - b * p) - a * (c * q - d * p) by ring, h₅, h₆]
        ring)).resolve_left hr
    · apply (mul_eq_zero.mp (show (a * d - b * c) * q = 0 from by
        rw [show (a * d - b * c) * q =
          d * (a * q - b * p) - b * (c * q - d * p) by ring, h₅, h₆]
        ring)).resolve_left hr
  exact hn ⟨(vanish e f h₁ h₂).1, (vanish e f h₁ h₂).2, vanish g h h₃ h₄⟩

/-- A singular nonzero coefficient pair gives a linear relation instead. -/
theorem shared_row_phase_singular (a b c d : ℝ)
    (hs : a * d - b * c = 0) (hn : ¬(a = 0 ∧ b = 0 ∧ c = 0 ∧ d = 0)) :
    ∃ p q : ℝ, ¬(p = 0 ∧ q = 0) ∧ ∀ u v s : ℝ,
      p * (s * (a * u + b * v)) + q * (s * (c * u + d * v)) = 0 := by
  by_cases hz : a = 0 ∧ c = 0
  · refine ⟨d, -b, ?_, ?_⟩
    · rintro ⟨hd, hb⟩
      exact hn ⟨hz.1, neg_eq_zero.mp hb, hz.2, hd⟩
    · intro u v s
      rw [hz.1, hz.2]
      ring
  · refine ⟨c, -a, ?_, ?_⟩
    · rintro ⟨hc, ha⟩
      exact hz ⟨neg_eq_zero.mp ha, hc⟩
    · intro u v s
      rw [show c * (s * (a * u + b * v)) + -a * (s * (c * u + d * v)) =
        -(a * d - b * c) * s * v by ring, hs]
      ring

/-- At radius 5/4 the lower Taylor estimate for the two ball averages
exceeds the volume of the union at normalized distance at most 36/35.
Here x is the separation divided by the radius. -/
theorem opposite_extrema_distance {x : ℝ} (hx : 0 ≤ x)
    (h : 2 - (5 / 4 : ℝ)^2 / 5 + (5 / 4 : ℝ)^4 / 140 - (5 / 4 : ℝ)^6 / 7560
      ≤ 1 + 3 * x / 4 - x^3 / 16) :
    36 / 35 < x := by
  by_contra! hle
  have hh : 0 ≤ (36 / 35 - x) * (12 - (36 / 35)^2 - (36 / 35) * x - x^2) := by
    apply mul_nonneg (by linarith)
    nlinarith [mul_nonneg hx (sub_nonneg.mpr hle)]
  linarith

end InverseScattering
