module

public import Mathlib.Topology.MetricSpace.HausdorffDimension

/-! # Null sets of shape parameters from lower-dimensional edge charts -/

public section

open MeasureTheory Set
open scoped MeasureTheory ENNReal NNReal Topology

set_option autoImplicit false

namespace InverseScattering

/-- Cover the bad parameters for each edge by countably many sets of uniformly
lower Hausdorff dimension. The combined exceptional set has zero Lebesgue
measure and its complement is dense in the entire parameter space. -/
theorem badShapeParameters_null_dense_of_dimH_cover {m n : ℕ} (hnm : n < m)
    {Edge Chart : Type*} [Finite Edge] [Countable Chart]
    (bad : Edge → Set (Fin m → ℝ)) (patch : Edge → Chart → Set (Fin m → ℝ))
    (hCover : ∀ e, bad e ⊆ ⋃ i, patch e i)
    (hPatch : ∀ e i, dimH (patch e i) ≤ n) :
    volume (⋃ e, bad e) = 0 ∧ Dense (⋃ e, bad e)ᶜ := by
  have hdim : dimH (⋃ e, bad e) ≤ (n : ℝ≥0∞) := by
    rw [dimH_iUnion]
    apply iSup_le
    intro e
    refine (dimH_mono (hCover e)).trans ?_
    rw [dimH_iUnion]
    exact iSup_le (hPatch e)
  have hlt : dimH (⋃ e, bad e) < (m : ℝ≥0∞) :=
    hdim.trans_lt (by exact_mod_cast hnm)
  refine ⟨?_, dense_compl_of_dimH_lt_finrank ?_⟩
  · have hv : (μH[(m : ℝ)] : Measure (Fin m → ℝ)) = volume := by
      simpa only [Fintype.card_fin] using (hausdorffMeasure_pi_real (ι := Fin m))
    rw [← hv]
    exact hausdorffMeasure_of_dimH_lt (d := (m : ℝ≥0)) (by simpa using hlt)
  · simpa only [Module.finrank_fin_fun] using hlt

/-- Differentiable parametrizations from a lower-dimensional Euclidean space
give null exceptional sets for a finite family of path edges. A family of
\(C^1\) local charts is an instance of these hypotheses. -/
theorem badShapeParameters_null_dense_of_differentiable_cover {m n : ℕ} (hnm : n < m)
    {Edge Chart : Type*} [Finite Edge] [Countable Chart]
    (bad : Edge → Set (Fin m → ℝ))
    (domain : Edge → Chart → Set (Fin n → ℝ))
    (param : Edge → Chart → (Fin n → ℝ) → (Fin m → ℝ))
    (hCover : ∀ e, bad e ⊆ ⋃ i, param e i '' domain e i)
    (hParam : ∀ e i, DifferentiableOn ℝ (param e i) (domain e i)) :
    volume (⋃ e, bad e) = 0 ∧ Dense (⋃ e, bad e)ᶜ := by
  refine badShapeParameters_null_dense_of_dimH_cover hnm bad
    (fun e i => param e i '' domain e i) hCover (fun e i => ?_)
  exact ((hParam e i).dimH_image_le.trans (dimH_mono (subset_univ _))).trans_eq
    (Real.dimH_univ_pi_fin n)

/-- Lipschitz parametrizations on arbitrary chart domains also suffice. -/
theorem badShapeParameters_null_dense_of_lipschitz_cover {m n : ℕ} (hnm : n < m)
    {Edge Chart : Type*} [Finite Edge] [Countable Chart]
    (bad : Edge → Set (Fin m → ℝ))
    (domain : Edge → Chart → Set (Fin n → ℝ))
    (param : Edge → Chart → (Fin n → ℝ) → (Fin m → ℝ))
    (hCover : ∀ e, bad e ⊆ ⋃ i, param e i '' domain e i)
    (hParam : ∀ e i, ∃ L : ℝ≥0, LipschitzOnWith L (param e i) (domain e i)) :
    volume (⋃ e, bad e) = 0 ∧ Dense (⋃ e, bad e)ᶜ := by
  refine badShapeParameters_null_dense_of_dimH_cover hnm bad
    (fun e i => param e i '' domain e i) hCover (fun e i => ?_)
  obtain ⟨_, hL⟩ := hParam e i
  exact (hL.dimH_image_le.trans (dimH_mono (subset_univ _))).trans_eq
    (Real.dimH_univ_pi_fin n)

end InverseScattering
