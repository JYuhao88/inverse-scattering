module

public import Mathlib.Basic.Complex.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-! Finite calculations for the two moving curves and the cancellation cost.
No claim on the scattering map or its differentiability is formalized here. -/

public section
set_option autoImplicit false
namespace InverseScattering.MeridianGap

/-- The two conjugate Fourier equations separate both boundary velocities. -/
theorem pairedTrace (A B u v X Y : ℂ) (ha : A ≠ 0) (hb : B ≠ 0) (h : u ≠ v)
    (h₁ : B * Y - A * u * X = 0) (h₂ : B * Y - A * v * X = 0) :
    X = 0 ∧ Y = 0 := by
  have he : (A * (u - v)) * X = 0 := by linear_combination h₂ - h₁
  have hx := (mul_eq_zero.mp he).resolve_left (mul_ne_zero ha (sub_ne_zero.mpr h))
  rw [hx, mul_zero, sub_zero] at h₁
  exact ⟨hx, (mul_eq_zero.mp h₁).resolve_left hb⟩

/-- The constant Fourier equation after using the Wronskian. -/
theorem constantTrace (a b t : ℝ) (ht : b*t = a) (h : a^2 < b^2) :
    b - a*t ≠ 0 := by
  intro he
  have hz : b^2 - a^2 = 0 := by linear_combination b * he + a * ht
  exact (ne_of_gt h) (sub_eq_zero.mp hz)

/-- A nonzero second harmonic splits the two interior modes. -/
theorem splitModes (a b x y : ℝ) (h : 0 < a^2 + b^2)
    (h₁ : a*x + b*y = 0) (h₂ : b*x - a*y = 0) : x = 0 ∧ y = 0 := by
  have hx : (a^2+b^2)*x = 0 := by linear_combination a * h₁ + b * h₂
  have hy : (a^2+b^2)*y = 0 := by linear_combination b * h₁ - a * h₂
  exact ⟨(mul_eq_zero.mp hx).resolve_left (ne_of_gt h),
         (mul_eq_zero.mp hy).resolve_left (ne_of_gt h)⟩

/-- The centered test of a zero-mass tail and a saturating two-cap weight. -/
theorem cost (m t : ℝ) (hm : m < 1) (h : 1 < (1-m)/2*t) :
    2/(1-m) < t ∧ 1 - 1/(1-m) + m/(1-m) = 0 := by
  have hp : 0 < 1-m := sub_pos.mpr hm
  constructor
  · apply (div_lt_iff₀ hp).mpr
    linarith
  · field_simp
    ring

end InverseScattering.MeridianGap
