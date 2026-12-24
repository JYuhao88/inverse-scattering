module

public import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! Scalar steps of the thin layer estimate. The differential inequalities
and the comparison of physical Cauchy data are separate hypotheses. -/

public section
set_option autoImplicit false

namespace InverseScattering.ThinLayerModes

/-- In the conjugated principal term the derivative of Q along W
is 2 L^4 p^3 q^2 + L^3 p^3 d. Here p is the exponential weight,
d the derivative of q along Z and j the divergence of Z. -/
theorem potentialGain (L p q d j K : ℝ) (hL : 0 ≤ L) (hp : 0 ≤ p)
    (margin : (K - j) * q - d ≤ L * q ^ 2) :
    L ^ 4 * p ^ 3 * q ^ 2 ≤
      2 * L ^ 4 * p ^ 3 * q ^ 2 + L ^ 3 * p ^ 3 * d -
        (L ^ 2 * p * q + K * L * p - (L ^ 2 * p * q + L * p * j)) *
        (L ^ 2 * p ^ 2 * q) := by
  have ht := mul_le_mul_of_nonneg_left margin
    (mul_nonneg (pow_nonneg hL 3) (pow_nonneg hp 3))
  linarith only [ht]

/-- Low mode size f, upper mode size z, dual norm r. The coupling
alpha only needs to be small after it occurs twice. -/
theorem absorbModes (f z r C T alpha beta : ℝ)
    (hf : 0 ≤ f) (hT : 0 ≤ T) (ha : 0 ≤ alpha)
    (upper : z ≤ C * (r + alpha * f))
    (lower : f ≤ T * (r + beta * f + alpha * z))
    (gap : 2 * T * (beta + C * alpha ^ 2) ≤ 1) :
    f ≤ 2 * T * (1 + alpha * C) * r := by
  have h₁ := mul_le_mul_of_nonneg_left upper (mul_nonneg hT ha)
  have h₂ := mul_le_mul_of_nonneg_right gap hf
  linarith only [h₁, h₂, lower]

end InverseScattering.ThinLayerModes
