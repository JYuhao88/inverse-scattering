module

public import Mathlib.RingTheory.PowerSeries.NoZeroDivisors
public import Mathlib.Basic.Complex.Basic

/-! The formal secant argument for rigid differential operators.
The two symbol identities and the first-order Taylor data are inputs. -/

public section
set_option autoImplicit false
namespace InverseScattering.NullSecant
open PowerSeries

/-- The symbol along a formal secant can vanish to any finite order. -/
theorem phaseConstant {F : Type*} [Field F] {a b u v : PowerSeries F}
    (hb : b ≠ 0) (atBase : a + b * u = 0) (atEnd : a + b * v = 0) :
    v = u := by
  apply mul_left_cancel₀ hb
  exact add_left_cancel (atEnd.trans atBase.symm)

/-- The first-order coefficient is the complex null directional derivative
times a common nonzero factor. Both real tangential components must vanish. -/
theorem tangentialZero {a b v : PowerSeries ℂ} {z c : ℂ} {x y : ℝ}
    (hb : b ≠ 0) (hc : c ≠ 0)
    (atBase : a + b * C z = 0) (atEnd : a + b * v = 0)
    (first : coeff 1 v = c * ((x : ℂ) + (y : ℂ) * Complex.I)) :
    x = 0 ∧ y = 0 := by
  have hv := phaseConstant hb atBase atEnd
  rw [hv, coeff_C_of_ne_zero (by decide : (1 : ℕ) ≠ 0)] at first
  have h := (mul_eq_zero.mp first.symm).resolve_left hc
  exact ⟨by simpa using congrArg Complex.re h, by simpa using congrArg Complex.im h⟩

/-- With normal graph Hessian entries l, m, n, the normal component
of the secant has nonzero first derivative at a nonumbilic point. -/
theorem nonflat {l m n : ℝ} {w : ℂ}
    (nonumbilic : l ≠ n ∨ m ≠ 0)
    (jet : 2 * w = ((l : ℂ) - (n : ℂ)) + 2 * (m : ℂ) * Complex.I) :
    w ≠ 0 := by
  intro hw
  rw [hw, mul_zero] at jet
  have hr : 0 = l - n := by simpa using congrArg Complex.re jet
  have hi : 0 = 2 * m := by simpa using congrArg Complex.im jet
  rcases nonumbilic with h | h
  · exact h (sub_eq_zero.mp hr.symm)
  · exact h ((mul_eq_zero.mp hi.symm).resolve_left two_ne_zero)

end InverseScattering.NullSecant
