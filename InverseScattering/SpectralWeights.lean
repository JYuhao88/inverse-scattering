module

public import Mathlib.Topology.Algebra.InfiniteSum.Real

/-! # The equality case of a spectral Rayleigh bound -/

public section

open scoped Topology

set_option autoImplicit false

namespace InverseScattering

/-- A vanishing sum of nonnegative shifted spectral terms forces all weight
onto the reference eigenvalue. The index type can be a restricted set of modes. -/
theorem shiftedSpectralSum_eq_zero_iff
    {ι : Type*} {eigenvalue weight : ι → ℝ} {threshold : ℝ}
    (hEigenvalue : ∀ i, threshold ≤ eigenvalue i) (hWeight : ∀ i, 0 ≤ weight i)
    (hSummable : Summable (fun i => (eigenvalue i - threshold) * weight i)) :
    (∑' i, (eigenvalue i - threshold) * weight i) = 0 ↔
      ∀ i, threshold < eigenvalue i → weight i = 0 := by
  constructor
  · intro hZero i hi
    have hTerm : (eigenvalue i - threshold) * weight i ≤ 0 := by
      rw [← hZero]
      exact hSummable.le_tsum i (fun j _ => mul_nonneg (sub_nonneg.mpr (hEigenvalue j)) (hWeight j))
    exact (nonpos_of_mul_nonpos_right hTerm (sub_pos.mpr hi)).antisymm (hWeight i)
  · intro hSupport
    have hTerm i : (eigenvalue i - threshold) * weight i = 0 := by
      rcases (hEigenvalue i).lt_or_eq with hi | hi
      · rw [hSupport i hi, mul_zero]
      · rw [← hi, sub_self, zero_mul]
    simp [hTerm]

/-- Equality of the total spectral energy with the threshold times the total
weight holds exactly when every strictly higher mode has zero weight. -/
theorem spectralEnergy_eq_iff
    {ι : Type*} {eigenvalue weight : ι → ℝ} {threshold : ℝ}
    (hEigenvalue : ∀ i, threshold ≤ eigenvalue i) (hWeight : ∀ i, 0 ≤ weight i)
    (hMass : Summable weight) (hEnergy : Summable (fun i => eigenvalue i * weight i)) :
    (∑' i, eigenvalue i * weight i) = threshold * (∑' i, weight i) ↔
      ∀ i, threshold < eigenvalue i → weight i = 0 := by
  have hShifted : (∑' i, (eigenvalue i - threshold) * weight i) =
      (∑' i, eigenvalue i * weight i) - threshold * (∑' i, weight i) := by
    simp_rw [sub_mul]
    rw [hEnergy.tsum_sub (hMass.mul_left threshold), tsum_mul_left]
  rw [← sub_eq_zero, ← hShifted]
  exact shiftedSpectralSum_eq_zero_iff hEigenvalue hWeight
    (by simpa only [sub_mul] using hEnergy.sub (hMass.mul_left threshold))

/-- In the real coefficient expansion, equality of the spectral Rayleigh bound
forces each coefficient above the threshold to vanish. -/
theorem spectralCoefficients_eq_zero_iff_energy_eq
    {ι : Type*} {eigenvalue coefficient : ι → ℝ} {threshold : ℝ}
    (hEigenvalue : ∀ i, threshold ≤ eigenvalue i)
    (hMass : Summable (fun i => coefficient i ^ 2))
    (hEnergy : Summable (fun i => eigenvalue i * coefficient i ^ 2)) :
    (∀ i, threshold < eigenvalue i → coefficient i = 0) ↔
      (∑' i, eigenvalue i * coefficient i ^ 2) = threshold * (∑' i, coefficient i ^ 2) := by
  simpa only [sq_eq_zero_iff] using
    (spectralEnergy_eq_iff hEigenvalue (fun i => sq_nonneg (coefficient i)) hMass hEnergy).symm

end InverseScattering
