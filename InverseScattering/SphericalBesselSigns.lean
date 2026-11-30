module

public import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Signs of the regular spherical Bessel power series on a bounded band

After its positive leading factor is removed, the regular mode of degree
`l` has terms `(-s)^n / Dₙ`, with `s = b²/2` and `D = 2l+3` (DLMF 10.53.1).
The seventh partial polynomial gives a strict lower bound large enough to
certify all degrees at least four, as well as the low-degree transition.
-/

public section

open Filter Finset Topology

set_option autoImplicit false

namespace InverseScattering

private def besselSeriesDenominator (D : ℝ) : ℕ → ℝ
  | 0 => 1
  | n+1 => ((n:ℝ)+1) * (D+2*n) * besselSeriesDenominator D n

private theorem besselSeriesDenominator_pos {D : ℝ} (hD : 0 < D) (n : ℕ) :
    0 < besselSeriesDenominator D n := by
  induction n with
  | zero => simp [besselSeriesDenominator]
  | succ n ih => dsimp [besselSeriesDenominator]; positivity

private noncomputable def regularBesselTerm (D s : ℝ) (n : ℕ) : ℝ :=
  (-s)^n / besselSeriesDenominator D n

private theorem regularBesselTerm_succ (D s : ℝ) (n : ℕ) :
    regularBesselTerm D s (n+1) = (-s / (((n:ℝ)+1)*(D+2*n))) * regularBesselTerm D s n := by
  simp only [regularBesselTerm, besselSeriesDenominator, pow_succ, div_eq_mul_inv, mul_inv_rev]
  ring

/-- DLMF's regular spherical Bessel series after division by its leading
factor b^l/(2l+1)!!. -/
noncomputable def regularSphericalSeries (D s : ℝ) : ℝ :=
  ∑' n, regularBesselTerm D s n

private theorem summable_regularBesselTerm {D s : ℝ} (hD : 7 ≤ D) (hs : 0 ≤ s)
    (hS : s ≤ 41/2) : Summable (regularBesselTerm D s) := by
  refine summable_of_ratio_norm_eventually_le (r := (1/2:ℝ)) (by norm_num) ?_
  filter_upwards [eventually_ge_atTop 8] with n hn
  have hn' : (8:ℝ) ≤ n := by exact_mod_cast hn
  have hpos : 0 < ((n:ℝ)+1)*(D+2*n) := by nlinarith
  rw [regularBesselTerm_succ, norm_mul, Real.norm_eq_abs, abs_div, abs_neg,
    abs_of_nonneg hs, abs_of_pos hpos]
  apply mul_le_mul_of_nonneg_right _ (norm_nonneg _)
  apply (div_le_iff₀ hpos).mpr
  nlinarith [mul_le_mul_of_nonneg_left hD (by positivity : 0 ≤ (n:ℝ)+1)]

/-- This recurrence is the partial sum through degree n multiplied by its
positive denominator. It leaves a polynomial suitable for an exact sign check. -/
private def scaledBesselPartial (D s : ℝ) : ℕ → ℝ
  | 0 => 1
  | n+1 => ((n:ℝ)+1)*(D+2*n)*scaledBesselPartial D s n + (-s)^(n+1)

private theorem scaledBesselPartial_eq {D : ℝ} (hD : 0 < D) (s : ℝ) (n : ℕ) :
    scaledBesselPartial D s n = besselSeriesDenominator D n *
      ∑ j ∈ range (n+1), regularBesselTerm D s j := by
  induction n with
  | zero => simp [scaledBesselPartial, regularBesselTerm, besselSeriesDenominator]
  | succ n ih =>
    rw [sum_range_succ, scaledBesselPartial, ih, mul_add (besselSeriesDenominator D (n+1))]
    have hterm : besselSeriesDenominator D (n+1) * regularBesselTerm D s (n+1) = (-s)^(n+1) :=
      by unfold regularBesselTerm; field_simp [(besselSeriesDenominator_pos hD _).ne']
    rw [hterm, besselSeriesDenominator]
    ring

private theorem regularSphericalSeries_pos_of_seventh {D s : ℝ} (hD : 7 ≤ D) (hs : 0 ≤ s)
    (hS : s ≤ 41 / 2) (hPoly : 0 < scaledBesselPartial D s 7) :
    0 < regularSphericalSeries D s := by
  let a := regularBesselTerm D s
  have hMono : Monotone (fun n : ℕ => ∑ j ∈ range (8+2*n), a j) := by
    apply monotone_nat_of_le_succ
    intro n
    let m : ℕ := 8+2*n
    have hm : (8:ℝ) ≤ m := by exact_mod_cast (show 8 ≤ m by dsimp [m]; omega)
    have hDen : 0 < ((m:ℝ)+1)*(D+2*m) := by nlinarith
    have ha : 0 ≤ a m := by
      have he : Even m := ⟨4+n, by dsimp [m]; omega⟩
      exact div_nonneg (he.pow_nonneg _) (besselSeriesDenominator_pos (by linarith) _).le
    have hRatio : s / (((m:ℝ)+1)*(D+2*m)) ≤ 1 := by
      apply (div_le_iff₀ hDen).mpr
      nlinarith [mul_le_mul_of_nonneg_left hD (by positivity : 0 ≤ (m:ℝ)+1)]
    change (∑ j ∈ range m, a j) ≤ ∑ j ∈ range (8+2*(n+1)), a j
    rw [show 8+2*(n+1) = m+1+1 by dsimp [m]; omega, sum_range_succ, sum_range_succ]
    have hNext : a (m+1) = -(s / (((m:ℝ)+1)*(D+2*m))) * a m := by
      simpa only [neg_div] using regularBesselTerm_succ D s m
    rw [hNext]
    linarith [mul_le_mul_of_nonneg_right hRatio ha]
  have hLim := (summable_regularBesselTerm hD hs hS).hasSum.tendsto_sum_nat.comp
    (tendsto_atTop_mono (f := id) (g := fun n : ℕ => 8+2*n) (fun n => by dsimp; omega) tendsto_id)
  have hBound := hMono.ge_of_tendsto hLim 0
  rw [scaledBesselPartial_eq (by linarith : 0 < D)] at hPoly
  have hpos := (mul_pos_iff_of_pos_left (besselSeriesDenominator_pos (by linarith : 0 < D) 7)).mp hPoly
  exact hpos.trans_le (by simpa [a, regularSphericalSeries] using hBound)

set_option maxRecDepth 1600 in
set_option maxHeartbeats 1200000 in
/-- Every angular degree l≥4 has a positive regular coefficient whenever
b²/2≤41/2. The proof checks the seventh Taylor polynomial in the nonnegative
variables D−11 and 41/2−s. -/
theorem regularSphericalSeries_pos_high {D s : ℝ} (hD : 11 ≤ D) (hs : 0 ≤ s)
    (hS : s ≤ 41/2) : 0 < regularSphericalSeries D s := by
  apply regularSphericalSeries_pos_of_seventh (by linarith) hs hS
  let y := D-11
  let z := 41/2-s
  have hy : 0 ≤ y := sub_nonneg.mpr hD
  have hz : 0 ≤ z := sub_nonneg.mpr hS
  rw [show D = 11+y by dsimp [y]; ring, show s = 41/2-z by dsimp [z]; ring]
  norm_num [scaledBesselPartial]
  ring_nf
  positivity

set_option maxRecDepth 1600 in
/-- The degree-two coefficient is positive up to b=17/3. -/
theorem regularSphericalSeries_pos_quadrupole {s : ℝ} (hs : 0 ≤ s)
    (hS : s ≤ 289/18) : 0 < regularSphericalSeries 7 s := by
  apply regularSphericalSeries_pos_of_seventh (by norm_num) hs (by linarith)
  let z := 289/18-s
  have hz : 0 ≤ z := sub_nonneg.mpr hS
  rw [show s = 289/18-z by dsimp [z]; ring]
  norm_num [scaledBesselPartial]
  ring_nf
  positivity

end InverseScattering
