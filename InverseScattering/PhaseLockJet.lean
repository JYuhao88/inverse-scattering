module

public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.Ring

/-! # Moving endpoints and the fourth coefficient on a cylindrical patch

These identities use the endpoint equations, their singularity and the
separated coefficients as inputs. They do not prove that such a chart or
a connected chain of common zeros exists for a physical scatterer. -/

public section
set_option autoImplicit false

namespace InverseScattering

/-- A consistent singular pair locks the next derivative and the corrected
tangential derivative. The low and high first derivatives must be nonzero. -/
theorem phase_lock_endpoint {P H v β x y hi lo : ℂ} (hp : P ≠ 0) (hh : H ≠ 0)
    (rowF : H * v + x * β = P)
    (rowW : H * hi * v + y * β = P * lo)
    (sing : H * y - H * hi * x = 0) :
    hi = lo ∧ y = x * hi := by
  have hy : y = x * hi := by
    apply mul_left_cancel₀ hh
    rw [sub_eq_zero.mp sing]
    ring
  refine ⟨mul_left_cancel₀ hp ?_, hy⟩
  calc
    P * hi = (H * v + x * β) * hi := by rw [rowF]
    _ = H * hi * v + y * β := by rw [hy]; ring
    _ = P * lo := rowW

/-- The square bracket at order two in the differentiated equation.
The primes refer to the fixed reflected coordinate, independent of s. -/
theorem phase_lock_coefficient {l a aS aSS r' r'S r'SS : ℂ} (J Js J' k rS : ℂ)
    (hl : l ≠ 0) (ha : a = r' / (2 * l))
    (hs : aS = r'S / (2 * l) - J * a)
    (hss : aSS = r'SS / (2 * l) - J * r'S / l + (J ^ 2 - Js) * a) :
    (2 * a * J ^ 2 + rS * J' / l + 4 * aS * J + aSS - k ^ 2 * a)
      - a * (Js + J ^ 2 + k ^ 2) =
    (r'SS + 2 * J * r'S + 2 * J' * rS) / (2 * l)
      - 2 * a * (Js + J ^ 2 + k ^ 2) := by
  rw [hs, hss, ha]
  field_simp
  ring

/-- Vanishing of the two separated terms forces the longitudinal equation.
Here l represents λ and lSS its second derivative. -/
theorem phase_lock_longitudinal {l lSS a aS aSS r' r'S r'SS J Js J' k rS : ℂ}
    (hl : l ≠ 0) (ha : a = r' / (2 * l)) (ha0 : a ≠ 0)
    (hs : aS = r'S / (2 * l) - J * a)
    (hss : aSS = r'SS / (2 * l) - J * r'S / l + (J ^ 2 - Js) * a)
    (hj : lSS = (Js + J ^ 2) * l)
    (hw : r'SS + 2 * J * r'S + 2 * J' * rS = 0)
    (hb : (2 * a * J ^ 2 + rS * J' / l + 4 * aS * J + aSS - k ^ 2 * a)
      - a * (Js + J ^ 2 + k ^ 2) = 0) :
    lSS + k ^ 2 * l = 0 := by
  rw [phase_lock_coefficient J Js J' k rS hl ha hs hss, hw, zero_div] at hb
  have h := (mul_eq_zero.mp ((sub_eq_zero.mp hb).symm : (2 * a) *
      (Js + J ^ 2 + k ^ 2) = 0)).resolve_left (mul_ne_zero two_ne_zero ha0)
  rw [hj, ← add_mul, h, zero_mul]

end InverseScattering
