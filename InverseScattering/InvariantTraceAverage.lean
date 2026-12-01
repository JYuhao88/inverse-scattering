module

public import Mathlib.Analysis.Normed.Operator.LinearIsometry
public import Mathlib.Analysis.Normed.Module.Basic

public import Mathlib.Topology.MetricSpace.HausdorffDistance

/-! # A finite-group witness for trace distance -/

public section

open scoped BigOperators

set_option autoImplicit false

namespace InverseScattering

variable {G H : Type*} [Group G] [Fintype G]
    [NormedAddCommGroup H] [NormedSpace ℝ H]

/-- Average the isometric images of a trace over a finite group. -/
noncomputable def invariantTraceAverage (U : G → H →ₗᵢ[ℝ] H) (v : H) : H :=
  ((Fintype.card G : ℝ)⁻¹) • ∑ a : G, U a v

/-- The finite average is fixed by each group element of the action. -/
theorem invariantTraceAverage_fixed (U : G → H →ₗᵢ[ℝ] H)
    (hmul : ∀ a b : G, ∀ v : H, U a (U b v) = U (a * b) v)
    (a : G) (v : H) :
    U a (invariantTraceAverage U v) = invariantTraceAverage U v := by
  unfold invariantTraceAverage
  rw [map_smul, map_sum]
  simp_rw [hmul]
  congr 1
  exact Equiv.sum_comp (Equiv.mulLeft a) (fun b : G => U b v)

/-- The average is a contraction. -/
theorem norm_invariantTraceAverage_le (U : G → H →ₗᵢ[ℝ] H) (v : H) :
    ‖invariantTraceAverage U v‖ ≤ ‖v‖ := by
  have hc : (0 : ℝ) < Fintype.card G :=
    Nat.cast_pos.mpr Fintype.card_pos
  calc
    ‖invariantTraceAverage U v‖ =
        ((Fintype.card G : ℝ)⁻¹) * ‖∑ a : G, U a v‖ := by
      rw [invariantTraceAverage, norm_smul, Real.norm_eq_abs, abs_of_pos (inv_pos.mpr hc)]
    _ ≤ ((Fintype.card G : ℝ)⁻¹) * ∑ a : G, ‖U a v‖ :=
      mul_le_mul_of_nonneg_left (norm_sum_le _ _) (inv_nonneg.mpr hc.le)
    _ = ‖v‖ := by
      simp only [LinearIsometry.norm_map, Finset.sum_const, Finset.card_univ, nsmul_eq_mul]
      rw [← mul_assoc, inv_mul_cancel₀ hc.ne', one_mul]

/-- If the attainable traces have zero average, the size of the prescribed
average is a lower bound on distance to the entire attainable set. -/
theorem norm_invariantTraceAverage_le_infDist
    (U : G → H →ₗᵢ[ℝ] H) (T : Set H) (hT : T.Nonempty)
    (hzero : ∀ t ∈ T, invariantTraceAverage U t = 0) (v : H) :
    ‖invariantTraceAverage U v‖ ≤ Metric.infDist v T := by
  refine (Metric.le_infDist hT).2 ?_
  intro t ht
  have hsub : invariantTraceAverage U (v - t) =
      invariantTraceAverage U v - invariantTraceAverage U t := by
    simp only [invariantTraceAverage, map_sub, Finset.sum_sub_distrib, smul_sub]
  rw [hzero t ht, sub_zero] at hsub
  rw [dist_eq_norm, ← hsub]
  exact norm_invariantTraceAverage_le U (v - t)

/-- An invariant real subspace with no nonzero fixed vectors contributes no
average to the trace, so the observed average bounds the fitting error. -/
theorem norm_invariantTraceAverage_le_infDist_of_no_fixed
    (U : G → H →ₗᵢ[ℝ] H)
    (hmul : ∀ a b : G, ∀ v : H, U a (U b v) = U (a * b) v)
    (T : Submodule ℝ H) (hstable : ∀ a : G, ∀ t ∈ T, U a t ∈ T)
    (hfixed : ∀ t ∈ T, (∀ a : G, U a t = t) → t = 0) (v : H) :
    ‖invariantTraceAverage U v‖ ≤ Metric.infDist v (T : Set H) := by
  refine norm_invariantTraceAverage_le_infDist U T ⟨0, T.zero_mem⟩ ?_ v
  intro t ht
  apply hfixed (invariantTraceAverage U t)
  · exact T.smul_mem _ (T.sum_mem fun a _ => hstable a t ht)
  · exact fun a => invariantTraceAverage_fixed U hmul a t

end InverseScattering
