module

public import Mathlib.Topology.MetricSpace.Lipschitz
import Mathlib.Topology.Order.IntermediateValue
public import Mathlib.Analysis.Calculus.FDeriv.Congr
import Mathlib.Analysis.Calculus.FDeriv.Const
import Mathlib.Analysis.Calculus.LocalExtr.Basic
public import Mathlib.Analysis.Calculus.Rademacher

/-! # Restriction by zero across an arbitrary nodal boundary -/

public section

open Set Filter MeasureTheory Measure
open scoped Topology NNReal

set_option autoImplicit false

namespace InverseScattering

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F]

private theorem exists_frontier_with_dist_le {C : Set E} (hC : IsOpen C)
    {x y : E} (hx : x ∈ C) (hy : y ∉ C) : ∃ z ∈ frontier C, dist x z ≤ dist x y := by
  by_cases hClosure : y ∈ closure C
  · exact ⟨y, hC.frontier_eq.symm ▸ ⟨hClosure, hy⟩, le_rfl⟩
  let γ (t : ℝ) := x + t • (y - x)
  have hγ : Continuous γ := continuous_const.add (continuous_id.smul continuous_const)
  have hCross : ∃ t ∈ Icc (0 : ℝ) 1, γ t ∈ frontier C := by
    by_contra! hNo
    have hCover : Icc (0 : ℝ) 1 ⊆ γ ⁻¹' C ∪ γ ⁻¹' (closure C)ᶜ := by
      intro t ht
      by_cases htC : γ t ∈ C
      · exact Or.inl htC
      · exact Or.inr (fun htCl => hNo t ht (hC.frontier_eq.symm ▸ ⟨htCl, htC⟩))
    obtain ⟨t, _, hin, hout⟩ := isPreconnected_Icc (γ ⁻¹' C) (γ ⁻¹' (closure C)ᶜ)
      (hC.preimage hγ) (isClosed_closure.isOpen_compl.preimage hγ) hCover
      ⟨0, ⟨le_rfl, zero_le_one⟩, by simpa [γ] using hx⟩
      ⟨1, ⟨zero_le_one, le_rfl⟩, by simpa [γ] using hClosure⟩
    exact hout (subset_closure hin)
  obtain ⟨t, ht, hFrontier⟩ := hCross
  have hDist : dist x (γ t) = t * dist x y := by
    rw [dist_comm x (γ t), dist_comm x y]
    simp only [dist_eq_norm, γ, add_sub_cancel_left, norm_smul, Real.norm_of_nonneg ht.1]
  exact ⟨γ t, hFrontier, hDist.le.trans (mul_le_of_le_one_left dist_nonneg ht.2)⟩

/-- If a Lipschitz field vanishes on the frontier of an open set, restricting
it to the set and extending by zero preserves the Lipschitz constant. The
frontier is not required to have measure zero or to be smooth. -/
theorem lipschitzWith_indicator_of_eq_zero_on_frontier
    {C : Set E} (hC : IsOpen C) {W : E → F} {L : ℝ≥0}
    (hW : LipschitzWith L W) (hZero : EqOn W 0 (frontier C)) :
    LipschitzWith L (C.indicator W) := by
  classical
  apply LipschitzWith.of_dist_le_mul
  have hMixed {x y : E} (hx : x ∈ C) (hy : y ∉ C) :
      dist (C.indicator W x) (C.indicator W y) ≤ L * dist x y := by
    obtain ⟨z, hz, hDist⟩ := exists_frontier_with_dist_le hC hx hy
    have hZ : W z = 0 := hZero hz
    rw [indicator_of_mem hx, indicator_of_notMem hy, ← hZ]
    exact (hW.dist_le_mul x z).trans (mul_le_mul_of_nonneg_left hDist L.coe_nonneg)
  intro x y
  by_cases hx : x ∈ C <;> by_cases hy : y ∈ C
  · simpa only [indicator_of_mem hx, indicator_of_mem hy] using hW.dist_le_mul x y
  · exact hMixed hx hy
  · simpa only [dist_comm] using hMixed hy hx
  · simp only [indicator_of_notMem hx, indicator_of_notMem hy, dist_self]
    exact mul_nonneg L.coe_nonneg dist_nonneg

variable [NormedSpace ℝ F]

/-- Inside the open set, ordinary derivatives are unchanged by restriction. -/
theorem fderiv_indicator_of_mem {C : Set E} (hC : IsOpen C) (W : E → F)
    {x : E} (hx : x ∈ C) : fderiv ℝ (C.indicator W) x = fderiv ℝ W x := by
  classical
  apply Filter.EventuallyEq.fderiv_eq
  filter_upwards [hC.eventually_mem hx] with y hy
  exact indicator_of_mem hy W

/-- Outside the closed set, the zero extension has zero derivative. -/
theorem fderiv_indicator_of_notMem_closure {C : Set E} (W : E → F)
    {x : E} (hx : x ∉ closure C) : fderiv ℝ (C.indicator W) x = 0 := by
  classical
  have hEq : C.indicator W =ᶠ[𝓝 x] fun _ => (0 : F) := by
    filter_upwards [isClosed_closure.isOpen_compl.eventually_mem (show x ∈ (closure C)ᶜ from hx)]
      with y hy
    exact indicator_of_notMem (fun hc => hy (subset_closure hc)) W
  rw [hEq.fderiv_eq, fderiv_const_apply]

/-- At a zero of a map, differentiability of its norm gives zero
derivative of the map itself. -/
theorem hasFDerivAt_zero_of_differentiableAt_norm_of_eq_zero
    {W : E → F} {x : E} (hZero : W x = 0)
    (hx : DifferentiableAt ℝ (fun y => ‖W y‖) x) : HasFDerivAt W (0 : E →L[ℝ] F) x := by
  have hMin : IsLocalMin (fun y => ‖W y‖) x :=
    Filter.Eventually.of_forall (fun y => by simpa only [hZero, norm_zero] using norm_nonneg (W y))
  have hNormDeriv : HasFDerivAt (fun y => ‖W y‖) (0 : E →L[ℝ] ℝ) x := by
    simpa only [hMin.fderiv_eq_zero] using hx.hasFDerivAt
  have hNormLittleO := hasFDerivAt_iff_isLittleO_nhds_zero.mp hNormDeriv
  refine hasFDerivAt_iff_isLittleO_nhds_zero.mpr (Asymptotics.isLittleO_iff.mpr ?_)
  intro ε hε
  filter_upwards [Asymptotics.isLittleO_iff.mp hNormLittleO hε] with y hy
  simpa only [hZero, norm_zero, zero_apply, sub_zero, norm_norm] using hy

/-- A Lipschitz map has zero Fréchet derivative almost everywhere on its
zero set. Rademacher's theorem is used only on its scalar norm. -/
theorem ae_fderiv_eq_zero_on_zero_set_of_lipschitzWith
    [FiniteDimensional ℝ E] [MeasurableSpace E] [BorelSpace E]
    (μ : Measure E) [IsAddHaarMeasure μ] {W : E → F} {L : ℝ≥0}
    (hW : LipschitzWith L W) : ∀ᵐ x ∂μ, W x = 0 → fderiv ℝ W x = 0 := by
  have hNorm : LipschitzWith L (fun x => ‖W x‖) := by
    simpa only [one_mul, Function.comp_def] using lipschitzWith_one_norm.comp hW
  filter_upwards [hNorm.ae_differentiableAt (μ := μ)] with x hx hZero
  exact (hasFDerivAt_zero_of_differentiableAt_norm_of_eq_zero hZero hx).fderiv

/-- The almost-everywhere derivative of the zero extension is the zero
extension of the original derivative, even for a frontier of positive
measure. -/
theorem ae_fderiv_indicator_of_eq_zero_on_frontier
    [FiniteDimensional ℝ E] [MeasurableSpace E] [BorelSpace E]
    (μ : Measure E) [IsAddHaarMeasure μ]
    {C : Set E} (hC : IsOpen C) {W : E → F} {L : ℝ≥0}
    (hW : LipschitzWith L W) (hZero : EqOn W 0 (frontier C)) :
    ∀ᵐ x ∂μ, fderiv ℝ (C.indicator W) x = C.indicator (fderiv ℝ W) x := by
  classical
  have hLip := lipschitzWith_indicator_of_eq_zero_on_frontier hC hW hZero
  filter_upwards [ae_fderiv_eq_zero_on_zero_set_of_lipschitzWith μ hLip] with x hx
  by_cases hMem : x ∈ C
  · rw [indicator_of_mem hMem, fderiv_indicator_of_mem hC W hMem]
  · rw [indicator_of_notMem hMem, hx (indicator_of_notMem hMem W)]

/-- Weak integration by parts for a real component of the zero extension.
The test may be any compactly supported Lipschitz function. -/
theorem integral_indicator_fderiv_mul_eq_neg
    [FiniteDimensional ℝ E] [MeasurableSpace E] [BorelSpace E]
    (μ : Measure E) [IsAddHaarMeasure μ]
    {C : Set E} (hC : IsOpen C) {W g : E → ℝ} {L M : ℝ≥0}
    (hW : LipschitzWith L W) (hZero : EqOn W 0 (frontier C))
    (hg : LipschitzWith M g) (hCompact : HasCompactSupport g) (v : E) :
    (∫ x, C.indicator (fun y => fderiv ℝ W y v) x * g x ∂μ) =
      -(∫ x, fderiv ℝ g x v * C.indicator W x ∂μ) := by
  classical
  have hLip := lipschitzWith_indicator_of_eq_zero_on_frontier hC hW hZero
  calc
    _ = ∫ x, lineDeriv ℝ (C.indicator W) x v * g x ∂μ := by
      apply integral_congr_ae
      filter_upwards [hLip.ae_differentiableAt (μ := μ),
        ae_fderiv_indicator_of_eq_zero_on_frontier μ hC hW hZero] with x hDiff hFormula
      rw [hDiff.lineDeriv_eq_fderiv, hFormula]
      by_cases hx : x ∈ C <;> simp [hx]
    _ = ∫ x, lineDeriv ℝ g x (-v) * C.indicator W x ∂μ :=
      hLip.integral_lineDeriv_mul_eq hg hCompact v
    _ = _ := by
      rw [← integral_neg]
      apply integral_congr_ae
      filter_upwards [hg.ae_differentiableAt (μ := μ)] with x hx
      rw [hx.lineDeriv_eq_fderiv, map_neg, neg_mul]

end InverseScattering
