module

public import Mathlib.Analysis.Complex.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-! # Algebra for two oscillatory factors in a single plane wave

The analytic inputs, algebraic independence of the two oscillations, and the
specialization and extension of coefficient fields are separate arguments.
-/

public section
set_option autoImplicit false
namespace InverseScattering.PhaseFiber

variable {K : Type*} [Field K]

/-- The product of the two incident factors is one. -/
theorem incident_product (p q s t : K) (hp : p * q = 1) :
    (q + t) * s + (p + s) * t = (p + s) * (q + t) + s * t - 1 := by
  linear_combination -hp

/-- Factoring the discriminant before specializing the two total fields. -/
theorem branch_points (u v w : K) :
    (u * v + w ^ 2 - 1) ^ 2 - 4 * u * v * w ^ 2 =
      (u * v - (1 + w) ^ 2) * (u * v - (1 - w) ^ 2) := by
  ring

/-- A second affine relation through both distinct points is proportional
to the first one. No division by its constant term is necessary. -/
theorem two_points (u v d a b c x y z t : K)
    (h₁ : v * x + u * y = d) (h₂ : v * z + u * t = d)
    (g₁ : a * x + b * y + c = 0) (g₂ : a * z + b * t + c = 0)
    (hne : x ≠ z) :
    u * a = v * b ∧ d * a = -(v * c) ∧ d * b = -(u * c) := by
  have h : (u * a - v * b) * (x - z) = 0 := by
    linear_combination u * g₁ - u * g₂ - b * h₁ + b * h₂
  have h₀ := (mul_eq_zero.mp h).resolve_right (sub_ne_zero.mpr hne)
  refine ⟨sub_eq_zero.mp h₀, ?_, ?_⟩
  · linear_combination v * g₁ - a * h₁ + y * h₀
  · linear_combination u * g₁ - b * h₁ - x * h₀

/-- The sum of two conjugates, with denominators cleared. -/
theorem trace_numerator (u v d a b x y z t : K)
    (hx : v * (x + z) = d) (hy : u * (y + t) = d) :
    u * v * ((a * x + b * y) + (a * z + b * t)) =
      d * (u * a + v * b) := by
  linear_combination (u * a) * hx + (v * b) * hy

end InverseScattering.PhaseFiber
