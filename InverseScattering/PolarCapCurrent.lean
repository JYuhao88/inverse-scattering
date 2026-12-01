module

public import Mathlib.Analysis.Complex.Basic
public import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # The leading current profile on an axisymmetric pole cap -/

public section

set_option autoImplicit false

open MeasureTheory Filter Set Topology
open scoped ComplexConjugate

namespace InverseScattering

/-- The normalized current profile in the scaled area variable. -/
@[expose] noncomputable def polarCapCurrentProfile (p m : ℕ) (v : ℝ) : ℝ :=
  v ^ (p - 1) * (1 - v ^ m) ^ 2 * ((p : ℝ) - (p + 3 * (m : ℝ)) * v ^ m)

/-- This polynomial is an exact flux primitive for every finite pole
flatness order `m` and wall phase order `p`. -/
theorem hasDerivAt_polarCapCurrentPrimitive {p m : ℕ} (hp : 0 < p) (hm : 0 < m)
    (v : ℝ) : HasDerivAt (fun x : ℝ => x ^ p * (1 - x ^ m) ^ 3)
      (polarCapCurrentProfile p m v) v := by
  have hpD := (hasDerivAt_id' v).pow p
  have hmD := (hasDerivAt_id' v).pow m
  have h := hpD.mul ((hmD.const_sub 1).pow 3)
  have hpPow : v ^ p = v ^ (p - 1) * v := by
    conv_lhs => rw [← Nat.sub_add_cancel (Nat.succ_le_of_lt hp), pow_succ]
  have hmPow : v ^ m = v ^ (m - 1) * v := by
    conv_lhs => rw [← Nat.sub_add_cancel (Nat.succ_le_of_lt hm), pow_succ]
  convert h using 1
  simp only [polarCapCurrentProfile, Pi.pow_apply, Nat.cast_ofNat, Nat.reduceSub, mul_one]
  rw [hpPow, hmPow]
  ring

/-- The cumulative flux is explicit for any upper endpoint. -/
theorem integral_polarCapCurrentProfile {p m : ℕ} (hp : 0 < p) (hm : 0 < m) (v : ℝ) :
    (∫ x in (0 : ℝ)..v, polarCapCurrentProfile p m x) = v ^ p * (1 - v ^ m) ^ 3 := by
  have hc : Continuous (polarCapCurrentProfile p m) := by
    unfold polarCapCurrentProfile
    exact ((continuous_id.pow _).mul ((continuous_const.sub (continuous_id.pow _)).pow _)).mul
      (continuous_const.sub (continuous_const.mul (continuous_id.pow _)))
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt
    (fun x _ => hasDerivAt_polarCapCurrentPrimitive hp hm x) (hc.intervalIntegrable 0 v)]
  simp [zero_pow hp.ne']

/-- Positive and negative leading flux balance across the full cap. -/
theorem integral_polarCapCurrentProfile_full_eq_zero {p m : ℕ} (hp : 0 < p) (hm : 0 < m) :
    (∫ x in (0 : ℝ)..1, polarCapCurrentProfile p m x) = 0 := by
  rw [integral_polarCapCurrentProfile hp hm]
  norm_num

/-- The current reversal occurs at the stated area fraction. -/
theorem polarCapCurrentProfile_pos_iff {p m : ℕ} (hp : 0 < p) (hm : 0 < m)
    {v : ℝ} (hv : 0 < v) (hv' : v < 1) :
    0 < polarCapCurrentProfile p m v ↔ v ^ m < (p : ℝ) / (p + 3 * (m : ℝ)) := by
  have hvPow : v ^ m < 1 := pow_lt_one₀ hv.le hv' hm.ne'
  have hpos : 0 < v ^ (p - 1) * (1 - v ^ m) ^ 2 :=
    mul_pos (pow_pos hv _) (pow_pos (sub_pos.mpr hvPow) _)
  have hden : (0 : ℝ) < p + 3 * (m : ℝ) := by positivity
  unfold polarCapCurrentProfile
  rw [mul_pos_iff_of_pos_left hpos, sub_pos, lt_div_iff₀ hden, mul_comm (v ^ m)]

/-- The normal current for the cubic Taylor polynomial at a Dirichlet wall.
The quadratic normal coefficient is a real multiple of the Neumann trace. -/
theorem im_cubic_wallCurrent (r a : ℝ) (g q : ℂ) :
    (conj ((r : ℂ) * g + (a * r ^ 2 : ℝ) * g + (r ^ 3 / 6 : ℝ) * q) *
      (g + (2 * a * r : ℝ) * g + (r ^ 2 / 2 : ℝ) * q)).im =
      (r ^ 3 / 3 + a * r ^ 4 / 6) * (conj g * q).im := by
  simp only [Complex.mul_im, Complex.mul_re, Complex.conj_re, Complex.conj_im, Complex.add_re,
    Complex.add_im, Complex.ofReal_re, Complex.ofReal_im, zero_mul, add_zero, sub_zero]
  ring

/-- A nonzero odd leading term forces opposite signs on both sides. The
signed product records both one-sided signs in a single punctured limit. -/
theorem eventually_signed_current_pos_of_odd_order {f : ℝ → ℝ} {b c : ℝ} {n : ℕ}
    (hn : Odd n) (hc : c ≠ 0)
    (h : Tendsto (fun t => f (b + t) / t ^ n) (𝓝[≠] (0 : ℝ)) (𝓝 c)) :
    ∀ᶠ t in 𝓝[≠] (0 : ℝ), 0 < c * t * f (b + t) := by
  have hLimit : Tendsto (fun t => c * (f (b + t) / t ^ n)) (𝓝[≠] (0 : ℝ)) (𝓝 (c * c)) :=
    tendsto_const_nhds.mul h
  have hpos := hLimit.eventually (eventually_gt_nhds (mul_self_pos.mpr hc))
  filter_upwards [hpos, self_mem_nhdsWithin (a := (0 : ℝ)) (s := {0}ᶜ)] with t ht htz
  have ht0 : t ≠ 0 := by simpa using htz
  have hpow := (hn.add_odd odd_one).pow_pos ht0
  have hprod := mul_pos ht hpow
  convert hprod using 1
  have hcancel := div_mul_cancel₀ (f (b + t)) (pow_ne_zero n ht0)
  rw [pow_succ, ← mul_assoc, mul_assoc c (f (b + t) / t ^ n) (t ^ n), hcancel]
  ring

end InverseScattering
