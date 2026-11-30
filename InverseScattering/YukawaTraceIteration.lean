module

public import Mathlib.Analysis.InnerProductSpace.Adjoint
public import Mathlib.Topology.MetricSpace.HausdorffDistance
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NoncommRing

/-! # Finite Yukawa trace iteration in a Hilbert space -/

public section

open scoped BigOperators
open Metric

set_option autoImplicit false

namespace InverseScattering

section

variable {𝕜 H : Type*} [RCLike 𝕜] [NormedAddCommGroup H]
  [InnerProductSpace 𝕜 H] [CompleteSpace H]

/-- The first (N) quadratic observations of (v=L\varphi) telescope.
No spectral decomposition or convergence assumption is needed. -/
theorem yukawaTraceIteration_telescope (L : H →L[𝕜] H) (hL : L.adjoint = L)
    (φ : H) (N : ℕ) :
    let B : H →L[𝕜] H := 1 - L ^ 2
    (∑ n ∈ Finset.range N, RCLike.re (inner 𝕜 ((B ^ n) (L φ)) (L φ))) =
      ‖φ‖ ^ 2 - RCLike.re (inner 𝕜 ((B ^ N) φ) φ) := by
  let B : H →L[𝕜] H := 1 - L ^ 2
  change (∑ n ∈ Finset.range N, RCLike.re (inner 𝕜 ((B ^ n) (L φ)) (L φ))) =
    ‖φ‖ ^ 2 - RCLike.re (inner 𝕜 ((B ^ N) φ) φ)
  have hcomm : Commute L B := by
    change L * (1 - L ^ 2) = (1 - L ^ 2) * L
    noncomm_ring
  have hstep (n : ℕ) :
      RCLike.re (inner 𝕜 ((B ^ n) (L φ)) (L φ)) =
        RCLike.re (inner 𝕜 ((B ^ n) φ) φ) -
        RCLike.re (inner 𝕜 ((B ^ (n + 1)) φ) φ) := by
    have hid : L * B ^ n * L = B ^ n - B ^ (n + 1) := by
      calc
        _ = B ^ n * L ^ 2 := by rw [(hcomm.pow_right n).eq, mul_assoc, pow_two]
        _ = B ^ n * (1 - B) := by simp only [B, sub_sub_cancel]
        _ = _ := by rw [pow_succ B n, mul_sub, mul_one]
    have hval := congrArg (fun T : H →L[𝕜] H => T φ) hid
    have hpair := L.adjoint_inner_right ((B ^ n) (L φ)) φ
    rw [hL] at hpair
    rw [hpair]
    change L ((B ^ n) (L φ)) = (B ^ n) φ - (B ^ (n + 1)) φ at hval
    rw [hval, inner_sub_left, map_sub]
  simp_rw [hstep]
  induction N with
  | zero => simp
  | succ N ih =>
    rw [Finset.sum_range_succ, ih]
    ring

end

/-- The finite scalar geometric identity retains the exact nonnegative
spectral error, including at a zero eigenvalue of (L). -/
theorem yukawaTraceIteration_scalar (s : ℝ) (N : ℕ) :
    (∑ n ∈ Finset.range N, (1 - s ^ 2) ^ n * s ^ 2) = 1 - (1 - s ^ 2) ^ N := by
  induction N with
  | zero => simp
  | succ N ih =>
    rw [Finset.sum_range_succ, ih, pow_succ]
    ring

/-- In the scalar spectrum of a contraction, the partial observation
increases with every iteration and never exceeds one. -/
theorem yukawaTraceIteration_scalar_bounds (s : ℝ) (hs : |s| ≤ 1) (N : ℕ) :
    let a (m : ℕ) := ∑ n ∈ Finset.range m, (1 - s ^ 2) ^ n * s ^ 2
    0 ≤ a N ∧ a N ≤ a (N + 1) ∧ a (N + 1) ≤ 1 := by
  dsimp only
  have hs₂ : s ^ 2 ≤ (1 : ℝ) ^ 2 := (sq_le_sq).2 (by simpa using hs)
  have hs₀ : 0 ≤ 1 - s ^ 2 := by linarith
  refine ⟨Finset.sum_nonneg (fun n _ => mul_nonneg (pow_nonneg hs₀ n) (sq_nonneg _)), ?_, ?_⟩
  · rw [Finset.sum_range_succ]
    exact le_add_of_nonneg_right (mul_nonneg (pow_nonneg hs₀ N) (sq_nonneg _))
  · rw [yukawaTraceIteration_scalar]
    exact sub_le_self _ (pow_nonneg hs₀ _)

/-- A trace-distance bound changes by at most the size of the approximation
error in the trace. No closedness of the comparison space is required. -/
theorem yukawaTraceIteration_trace_distance {H : Type*} [NormedAddCommGroup H]
    (T : Set H) (v w : H) : infDist v T - ‖v - w‖ ≤ infDist w T := by
  have h := infDist_le_infDist_add_dist (x := v) (y := w) (s := T)
  rw [dist_eq_norm] at h
  exact sub_le_iff_le_add.mpr h

end InverseScattering
