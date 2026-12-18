module

public import Mathlib.Analysis.Real.Pi.Bounds
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Volume product for a phase half-plane

Scalar part of the transverse/longitudinal Fourier argument. The two estimates
for the projected function, the energy split and Faber--Krahn are inputs. -/

public section
open Real
set_option autoImplicit false
namespace InverseScattering.RelativeHalfPlane

theorem cubeBound (x y : ℝ) (hx : 0 ≤ x) (hy : 0 ≤ y) :
    27 * x * y ^ 2 ≤ (x + 2 * y) ^ 3 := by
  nlinarith only [mul_nonneg (sq_nonneg (x - y))
    (show 0 ≤ x + 8 * y by linarith only [hx, hy])]

/-- Form (6) without division by either energy fraction. The input K is
the squared norm of the projection, rescaled by π / 2. -/
theorem combineProjections {P K S Z B : ℝ} (hp : 0 < P) (hz : 0 < Z)
    (h1 : K ^ 2 ≤ S * B * P)
    (h2 : π ^ 4 * P ^ 3 ≤ 12 * Z * K ^ 2)
    (he : Z ^ 2 ≤ 4 * P * (1 - B)) :
    π ^ 4 * Z ^ 3 ≤ 192 * S * B * (1 - B) ^ 2 := by
  have h : π ^ 4 * P ^ 2 ≤ 12 * Z * S * B := by
    apply le_of_mul_le_mul_right _ hp
    nlinarith only [h2, mul_le_mul_of_nonneg_left h1 hz.le]
  have hsq := mul_self_le_mul_self (sq_nonneg Z) he
  have ht := mul_le_mul_of_nonneg_left hsq (show 0 ≤ π ^ 4 by positivity)
  have hu := mul_le_mul_of_nonneg_right h (sq_nonneg (1 - B))
  apply le_of_mul_le_mul_right _ hz
  nlinarith only [ht, hu]

/-- S is the volume product at unit wave number. The cubed FK inequality
uses V ≥ 2v and v ≥ 129, so 4³/(4v⁴) ≤ 16/129⁴. -/
theorem volumeProduct {P K S Z B : ℝ} (hp : 0 ≤ P)
    (hs : 0 ≤ S) (hb : 0 ≤ B) (hb' : B ≤ 1)
    (h1 : K ^ 2 ≤ S * B * P)
    (h2 : π ^ 4 * P ^ 3 ≤ 12 * Z * K ^ 2)
    (he : Z ^ 2 ≤ 4 * P * (1 - B))
    (hFK : 129 ^ 4 * (1 - Z) ^ 3 ≤ 16 * S ^ 2 * B ^ 3) :
    3.39 < S := by
  by_contra! h
  have hz0 : 1 - Z ≤ 0.009 * B := by
    by_contra! hbad
    have hpow := pow_lt_pow_left₀ hbad (show 0 ≤ 0.009 * B by positivity) (by decide : 3 ≠ 0)
    have hu := mul_le_mul_of_nonneg_right (mul_self_le_mul_self hs h)
      (show 0 ≤ B ^ 3 by positivity)
    nlinarith only [hu, hFK, hpow, show 0 ≤ B ^ 3 by positivity]
  have hz : 0 < Z := by linarith
  have hp' : 0 < P := by
    by_contra! h0
    have hh : P = 0 := le_antisymm h0 hp
    rw [hh] at he
    nlinarith only [he, pow_pos hz 2]
  have hq := combineProjections hp' hz h1 h2 he
  have hb0 : 0 < B * (1 - B) ^ 2 := by
    by_contra! h0
    nlinarith only [hq, mul_nonpos_of_nonneg_of_nonpos hs h0,
      show 0 < π ^ 4 * Z ^ 3 by positivity]
  have hc := cubeBound (0.991 * B) ((1 - B) / 2) (by positivity) (by linarith)
  have hZ : 27 * 0.991 / 4 * (B * (1 - B) ^ 2) ≤ Z ^ 3 := by
    have ht := pow_le_pow_left₀ (show 0 ≤ 1 - 0.009 * B by linarith)
      (show 1 - 0.009 * B ≤ Z by linarith) 3
    nlinarith only [hc, ht]
  have hcst : 192 * S < π ^ 4 * (27 * 0.991 / 4) := by
    have hpi := pow_lt_pow_left₀ Real.pi_gt_d4 (by norm_num) (by decide : 4 ≠ 0)
    linarith only [hpi, h]
  nlinarith only [hq, mul_lt_mul_of_pos_right hcst hb0,
    mul_le_mul_of_nonneg_left hZ (show 0 ≤ π ^ 4 by positivity)]

end InverseScattering.RelativeHalfPlane
