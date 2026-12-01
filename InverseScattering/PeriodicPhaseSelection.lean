module

public import Mathlib.MeasureTheory.Measure.Haar.Unique
public import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
import Mathlib.MeasureTheory.Group.Measure
import Mathlib.Tactic.Linarith

/-! # Selecting a shifted family of planes away from measured zero heights -/

public section

open MeasureTheory Set

set_option autoImplicit false

namespace InverseScattering

/-- A Lebesgue-null set of positive heights can be avoided by both reflected
families of shifted periodic levels, while choosing the shift in any prescribed
nonempty real interval. -/
theorem exists_shift_avoiding_reflected_periodic_null_heights
    {Z : Set ℝ} (hZ : volume Z = 0) {a b : ℝ} (hab : a < b) (p : ℝ) :
    ∃ θ ∈ Ioo a b, ∀ n : ℤ,
      θ + (n : ℝ) * p ∉ Z ∧ -θ + (n : ℝ) * p ∉ Z := by
  let F (n : ℤ) : Set ℝ := (fun t : ℝ => t + (n : ℝ) * p) ⁻¹' Z
  let R (n : ℤ) : Set ℝ := (fun t : ℝ => -t + (n : ℝ) * p) ⁻¹' Z
  have hF (n : ℤ) : volume (F n) = 0 := by
    exact ((measurePreserving_add_right (volume : Measure ℝ) ((n : ℝ) * p)).measure_preimage
      (NullMeasurableSet.of_null hZ)).trans hZ
  have hR (n : ℤ) : volume (R n) = 0 := by
    have h := (measurePreserving_add_right (volume : Measure ℝ) ((n : ℝ) * p)).comp
      (Measure.measurePreserving_neg (volume : Measure ℝ))
    exact (h.measure_preimage (NullMeasurableSet.of_null hZ)).trans hZ
  have hNull : volume ((⋃ n, F n) ∪ ⋃ n, R n) = 0 :=
    measure_union_null (measure_iUnion_null hF) (measure_iUnion_null hR)
  have hNot : ¬ Ioo a b ⊆ (⋃ n, F n) ∪ ⋃ n, R n := by
    intro h
    have hn := (measure_mono h).trans_eq hNull
    rw [Real.volume_Ioo] at hn
    exact (not_le_of_gt (ENNReal.ofReal_pos.mpr (sub_pos.mpr hab))) hn
  obtain ⟨θ, hθ, hθAvoid⟩ := not_subset.mp hNot
  refine ⟨θ, hθ, fun n => ⟨?_, ?_⟩⟩
  · exact fun h => hθAvoid (Or.inl (mem_iUnion.mpr ⟨n, h⟩))
  · exact fun h => hθAvoid (Or.inr (mem_iUnion.mpr ⟨n, h⟩))

end InverseScattering
