module

public import Mathlib.Algebra.Module.Equiv.Basic
public import Mathlib.Data.Fin.VecNotation
public import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # The five controls for the simultaneous annulus resonance -/

public noncomputable section

set_option autoImplicit false

namespace InverseScattering

/-- The controls are the four outer shape coefficients in order
`2,24,11,13`, followed by the change of inner radius. The rows are
the two parity splittings, the two off-diagonal entries, and the
even diagonal difference. -/
@[expose] def annulusTuningJacobian (d₁ d₁₂ slope : ℝ) :
    (Fin 5 → ℝ) →ₗ[ℝ] (Fin 5 → ℝ) where
  toFun x := ![-d₁ ^ 2 * x 0, -d₁₂ ^ 2 * x 1,
    -(d₁ * d₁₂ / 2) * (x 2 + x 3), -(d₁ * d₁₂ / 2) * (x 2 - x 3),
    -(d₁ ^ 2 / 2) * x 0 + (d₁₂ ^ 2 / 2) * x 1 + slope * x 4]
  map_add' x y := by
    ext i
    fin_cases i <;> simp [Pi.add_apply] <;> ring
  map_smul' c x := by
    ext i
    fin_cases i <;> simp [Pi.smul_apply, smul_eq_mul] <;> ring

/-- The actual Hadamard control matrix is a real linear isomorphism.
The hypotheses are precisely the two nonzero outer radial normal
derivatives and the transverse planar crossing slope. -/
@[expose] def annulusTuningLinearEquiv (d₁ d₁₂ slope : ℝ)
    (hd₁ : d₁ ≠ 0) (hd₁₂ : d₁₂ ≠ 0) (hs : slope ≠ 0) :
    (Fin 5 → ℝ) ≃ₗ[ℝ] (Fin 5 → ℝ) where
  __ := annulusTuningJacobian d₁ d₁₂ slope
  invFun y := ![-y 0 / d₁ ^ 2, -y 1 / d₁₂ ^ 2, -(y 2 + y 3) / (d₁ * d₁₂),
    -(y 2 - y 3) / (d₁ * d₁₂), (y 4 - (y 0 - y 1) / 2) / slope]
  left_inv x := by
    ext i
    fin_cases i <;> simp [annulusTuningJacobian] <;> field_simp [hd₁, hd₁₂, hs] <;> ring
  right_inv y := by
    ext i
    fin_cases i <;> simp [annulusTuningJacobian] <;> field_simp [hd₁, hd₁₂, hs] <;> ring

/-- The Jacobian is bijective in the original ordering of controls and rows. -/
theorem annulusTuningJacobian_bijective {d₁ d₁₂ slope : ℝ}
    (hd₁ : d₁ ≠ 0) (hd₁₂ : d₁₂ ≠ 0) (hs : slope ≠ 0) :
    Function.Bijective (annulusTuningJacobian d₁ d₁₂ slope) :=
  (annulusTuningLinearEquiv d₁ d₁₂ slope hd₁ hd₁₂ hs).bijective

/-- The explicit comparison of centrifugal potentials makes the rescaled
crossing transverse throughout the range `1/2 ≤ t ≤ 3/4`, since then
the rescaled inner radius `s = t/(1-t)` is at least one. -/
theorem annulusTuning_rescaled_slope_bound_pos {s : ℝ} (hs : 1 ≤ s) :
    0 < 2 * ((575 / 4) / (s + 1) ^ 3 - (3 / 4) / s ^ 3) := by
  have hs₀ : 0 < s := zero_lt_one.trans_le hs
  have hcube : (s + 1) ^ 3 ≤ 8 * s ^ 3 := calc
    _ ≤ (2 * s) ^ 3 := pow_le_pow_left₀ (by positivity) (by linarith) _
    _ = _ := by ring
  have hcomp : (3 / 4 : ℝ) / s ^ 3 < (575 / 4) / (s + 1) ^ 3 := by
    apply (div_lt_div_iff₀ (by positivity) (by positivity)).mpr
    nlinarith [mul_le_mul_of_nonneg_left hcube (show 0 ≤ (3 / 4 : ℝ) by norm_num),
      pow_pos hs₀ 3]
  exact mul_pos (by norm_num) (sub_pos.mpr hcomp)

end InverseScattering
