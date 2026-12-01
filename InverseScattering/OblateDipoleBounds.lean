module

public import Mathlib.Analysis.Real.Pi.Bounds
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-! # Scalar margins for the oblate free-core dipole band -/

public section

set_option autoImplicit false

namespace InverseScattering

/-- The two transverse dipoles have the same normalized anisotropic energy. -/
theorem oblateDipole_transverseFactor :
    (4 / (11 / 10) ^ 2 + (11 / 10) ^ 4) / 5 = (5771561 / 6050000 : ℝ) ∧
      (5771561 / 6050000 : ℝ) < (49 / 50) ^ 2 := by
  constructor <;> norm_num

/-- The normalized ground and transverse energies both lie strictly below the
lower edge of the band. The Bessel root lower bound is the input `hκ`. -/
theorem oblateDipole_trialEnergies_lt {κ x : ℝ}
    (hκ : 4 * Real.pi / 3 < κ) (hx : (49 / 50) * κ ≤ x) :
    Real.pi ^ 2 * ((2 / (11 / 10) ^ 2 + (11 / 10) ^ 4) / 3) < x ^ 2 ∧
      κ ^ 2 * ((4 / (11 / 10) ^ 2 + (11 / 10) ^ 4) / 5) < x ^ 2 := by
  have hκPos : 0 < κ := by linarith only [hκ, Real.pi_pos]
  have hπScaled : (49 / 50 * (4 / 3)) * Real.pi < (49 / 50) * κ := by
    linarith only [hκ]
  have hSq {u v : ℝ} (hu : 0 < u) (huv : u < v) : u ^ 2 < v ^ 2 :=
    pow_lt_pow_left₀ huv hu.le (by decide)
  have hSqBand : ((49 / 50) * κ) ^ 2 ≤ x ^ 2 :=
    pow_le_pow_left₀ (mul_nonneg (by norm_num) hκPos.le) hx 2
  have hGroundFactor :
      (2 / (11 / 10) ^ 2 + (11 / 10) ^ 4) / 3 < ((49 / 50 * (4 / 3)) : ℝ) ^ 2 := by
    norm_num
  have hGround := mul_lt_mul_of_pos_left hGroundFactor (pow_pos Real.pi_pos 2)
  have hTransverse :
      (4 / (11 / 10) ^ 2 + (11 / 10) ^ 4) / 5 < ((49 / 50) : ℝ) ^ 2 :=
    oblateDipole_transverseFactor.1.trans_lt oblateDipole_transverseFactor.2
  have hDipole := mul_lt_mul_of_pos_left hTransverse (pow_pos hκPos 2)
  have hPositive : 0 < (49 / 50 * (4 / 3)) * Real.pi :=
    mul_pos (by norm_num) Real.pi_pos
  constructor
  · calc
      _ < Real.pi ^ 2 * (49 / 50 * (4 / 3)) ^ 2 := hGround
      _ = ((49 / 50 * (4 / 3)) * Real.pi) ^ 2 := by ring
      _ < ((49 / 50) * κ) ^ 2 := hSq hPositive hπScaled
      _ ≤ _ := hSqBand
  · calc
      _ < κ ^ 2 * (49 / 50) ^ 2 := hDipole
      _ = ((49 / 50) * κ) ^ 2 := by ring
      _ ≤ _ := hSqBand

/-- On the entire band the frequency in the enclosing ball lies above the
first dipole and below the rational cutoff for the next distinct level. -/
theorem oblateDipole_enclosingBand {κ x : ℝ}
    (hκ₁ : 4 * Real.pi / 3 < κ) (hκ₂ : κ < 3 * Real.pi / 2)
    (hx₁ : (49 / 50) * κ ≤ x) (hx₂ : x ≤ (101 / 100) * κ) :
    κ < (9 / 8) * x ∧ (9 / 8) * x < 23 / 4 := by
  have hκPos : 0 < κ := by linarith only [hκ₁, Real.pi_pos]
  have hPi : Real.pi < 22 / 7 := by linarith only [Real.pi_lt_d4]
  constructor
  · linarith only [hκPos, hx₁]
  · linarith only [hPi, hκ₂, hx₂]

end InverseScattering
