module

public import Mathlib.Basic.Complex.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! Algebra for two adjacent Fourier modes of one oblique plane wave.
The recurrence and the asymptotic estimates are external inputs. -/

public section
set_option autoImplicit false
namespace InverseScattering.NeighborModes

def energy (t a b : ℝ) : ℝ := a^2+b^2-2*t*a*b

theorem lower (t a b : ℝ) (ht : 0 ≤ t) (hu : t ≤ 1/2) :
    (a^2+b^2)/2 ≤ energy t a b := by
  unfold energy
  nlinarith [mul_nonneg ht (sq_nonneg (a-b)),
    mul_nonneg (sub_nonneg.mpr hu) (add_nonneg (sq_nonneg a) (sq_nonneg b))]

theorem step (t h a b : ℝ) :
    energy (t+h) b (2*(t+h)*b-a) = energy t a b - 2*h*a*b := by
  unfold energy
  ring

theorem bounds (t h a b : ℝ) (ht : 0 ≤ t) (hu : t ≤ 1/2) (hh : 0 ≤ h) :
    (1-2*h)*energy t a b ≤ energy (t+h) b (2*(t+h)*b-a) ∧
    energy (t+h) b (2*(t+h)*b-a) ≤ (1+2*h)*energy t a b := by
  rw [step]
  have le₁ : a*b ≤ energy t a b := by nlinarith [lower t a b ht hu, sq_nonneg (a-b)]
  have le₂ : -a*b ≤ energy t a b := by nlinarith [lower t a b ht hu, sq_nonneg (a+b)]
  constructor
  · nlinarith [mul_le_mul_of_nonneg_left le₁ hh]
  · nlinarith [mul_le_mul_of_nonneg_left le₂ hh]

theorem determinant (t h a b : ℝ) :
    a*(a-(t+h)*b)-b*(t*a-b) =
      (energy t a b + energy (t+h) b (2*(t+h)*b-a))/2 := by
  unfold energy
  ring

end InverseScattering.NeighborModes
