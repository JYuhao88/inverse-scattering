module

public import Mathlib.Analysis.Real.Pi.Bounds
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Scalar estimates for concentration in a relative half-plane

Angular flux, weighted integration by parts, Fourier and outgoing estimates
are inputs. In the first lemma a = 1/r, b = δ/r, P = |p|² and t = p · d. -/

public section
set_option autoImplicit false
namespace InverseScattering.HalfPlaneConcentration

/-- The critical weight leaves a negative term after paying for drift. -/
theorem criticalWeight {a b P t : ℝ} (ha : 4 ≤ a) (hb : 0 ≤ b) (hb' : b ≤ 1)
    (ht : t ^ 2 ≤ P) :
    1 - P + (1 - 2 * t + P) * a ^ 2 / 4 -
      (a ^ 2 + 2 * b * a ^ 2) * (1 - t) / 2 + (1 - a - b * a) ^ 2 / 4 ≤
        -(b * a ^ 2) / 8 + 9 * a ^ 2 * P / 4 := by
  have hp := le_trans (sq_nonneg t) ht
  have hba := mul_nonneg hb (sq_nonneg a)
  have hy : t ≤ 1 / 8 + 2 * P := by
    nlinarith only [ht, sq_nonneg (4 * t - 1)]
  have h0 : 0 ≤ a := by linarith only [ha]
  nlinarith only [ha, hp, mul_nonneg hb h0,
    mul_le_mul_of_nonneg_left hy hba,
    mul_le_mul_of_nonneg_left hb' hba,
    mul_le_mul_of_nonneg_right hb' (mul_nonneg (sq_nonneg a) hp)]

/-- Absorb the term C e M at scale δ² ≥ 2 C e. -/
theorem absorb {M C e δ : ℝ} (hm : 0 ≤ M) (hd : 0 < δ)
    (hscale : 2 * C * e ≤ δ ^ 2)
    (h : M * δ ^ 2 ≤ C * δ ^ 3 + C * e * M) :
    M ≤ 2 * C * δ := by
  apply le_of_mul_le_mul_right _ (show 0 < δ ^ 2 by positivity)
  nlinarith only [h, mul_le_mul_of_nonneg_right hscale hm]

/-- Tangent test with total error at most δ, and Z the longitudinal norm. -/
theorem transverse {Y Z G δ : ℝ} (hz : 0 ≤ Z) (hd : 0 ≤ δ)
    (hen : G + Z ^ 2 ≤ 1)
    (ht : (1 - δ) * (1 + Y ^ 2) ≤ 2 * Z * Y + δ) :
    G ≤ 4 * δ := by
  have h : 1 - 2 * δ ≤ Z := by
    apply le_of_mul_le_mul_right _ (show 0 < 1 + Y ^ 2 by positivity)
    nlinarith only [ht, mul_nonneg hz (sq_nonneg (Y - 1)),
      mul_nonneg hd (sq_nonneg Y)]
  nlinarith only [h, hen, sq_nonneg (Z - 1)]

/-- The L¹ bound on the normalized field and a Fourier lower bound give
the exponent 24/7. The variable t is the sixth root of m. -/
theorem directedVolume {A C B D t m : ℝ} (ha : 0 ≤ A) (hm : 0 ≤ m)
    (hloc : 1 ≤ A * D ^ 4 * m * B) (hb : B ≤ C * t) (ht : t ^ 6 = m) :
    1 ≤ (A * C) ^ 6 * D ^ 24 * m ^ 7 := by
  have h : 1 ≤ A * D ^ 4 * m * (C * t) :=
    hloc.trans (mul_le_mul_of_nonneg_left hb (by positivity))
  calc
    1 = (1 : ℝ) ^ 6 := by ring
    _ ≤ (A * D ^ 4 * m * (C * t)) ^ 6 := pow_le_pow_left₀ zero_le_one h 6
    _ = _ := by rw [← ht]; ring

end InverseScattering.HalfPlaneConcentration
