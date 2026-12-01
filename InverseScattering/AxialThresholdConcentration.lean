module

public import Mathlib.Topology.Algebra.InfiniteSum.Real
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Concentration near an isolated axial spectral threshold -/

public section

open scoped Topology

set_option autoImplicit false

namespace InverseScattering

/-- The sign of the real coefficient realizes the nearest unit choice of
the distinguished real mode. -/
theorem exists_unit_sign_sq_error (a : ℝ) :
    ∃ s : ℝ, (s = 1 ∨ s = -1) ∧ (a - s) ^ 2 = (1 - |a|) ^ 2 := by
  rcases le_total 0 a with ha | ha
  · refine ⟨1, Or.inl rfl, ?_⟩
    rw [abs_of_nonneg ha]
    ring
  · refine ⟨-1, Or.inr rfl, ?_⟩
    rw [abs_of_nonpos ha]
    ring

/-- Normalized real spectral coefficients with a gap above the distinguished
mode are close in energy to one of its two unit signs. The result uses the
full summable spectral tail, with no truncation assumption. -/
theorem axial_threshold_energy_error_le
    {ι : Type*} {lam3 lam4 τ a : ℝ} {level coefficient : ι → ℝ}
    (hlam3 : 0 < lam3) (hGap : lam3 < lam4)
    (hLevel : ∀ i, lam4 ≤ level i)
    (hMass : Summable (fun i => coefficient i ^ 2))
    (hTailEnergy : Summable (fun i => level i * coefficient i ^ 2))
    (hUnit : a ^ 2 + ∑' i, coefficient i ^ 2 = 1)
    (hExcess : (∑' i, (level i - lam3) * coefficient i ^ 2) ≤ τ) :
    lam3 * (1 - |a|) ^ 2 + (∑' i, level i * coefficient i ^ 2) ≤
      ((lam3 + lam4) / (lam4 - lam3)) * τ := by
  let mass : ℝ := ∑' i, coefficient i ^ 2
  let excess : ℝ := ∑' i, (level i - lam3) * coefficient i ^ 2
  have hNorm : a ^ 2 + mass = 1 := hUnit
  have hMassNonneg : 0 ≤ mass := tsum_nonneg (fun i => sq_nonneg (coefficient i))
  have ha : |a| ≤ 1 := by
    have haSq : |a| ^ 2 ≤ (1 : ℝ) ^ 2 := by
      rw [sq_abs]
      nlinarith only [hNorm, hMassNonneg]
    exact (sq_le_sq₀ (abs_nonneg _) zero_le_one).1 haSq
  have hSign : (1 - |a|) ^ 2 ≤ mass := by
    nlinarith only [hNorm, sq_abs a, mul_nonneg (abs_nonneg a) (sub_nonneg.mpr ha)]
  have hSumShifted :
      Summable (fun i => (level i - lam3) * coefficient i ^ 2) := by
    simpa only [sub_mul] using hTailEnergy.sub (hMass.mul_left lam3)
  have hGapMass : (lam4 - lam3) * mass ≤ excess := by
    dsimp [mass, excess]
    rw [← tsum_mul_left]
    exact (hMass.mul_left (lam4 - lam3)).tsum_le_tsum
      (fun i => mul_le_mul_of_nonneg_right (sub_le_sub_right (hLevel i) lam3) (sq_nonneg _))
      hSumShifted
  have hMassLe : mass ≤ τ / (lam4 - lam3) := by
    apply (le_div_iff₀ (sub_pos.mpr hGap)).2
    rw [mul_comm]
    exact hGapMass.trans hExcess
  have hTail : (∑' i, level i * coefficient i ^ 2) = excess + lam3 * mass := by
    have hShifted : excess = (∑' i, level i * coefficient i ^ 2) - lam3 * mass := by
      dsimp only [excess, mass]
      simp_rw [sub_mul]
      rw [hTailEnergy.tsum_sub (hMass.mul_left lam3), tsum_mul_left]
    exact eq_add_of_sub_eq hShifted.symm
  calc
    _ ≤ lam3 * mass + (excess + lam3 * mass) := by
      rw [hTail]
      exact add_le_add (mul_le_mul_of_nonneg_left hSign hlam3.le) le_rfl
    _ = excess + (2 * lam3) * mass := by ring
    _ ≤ τ + (2 * lam3) * (τ / (lam4 - lam3)) :=
      add_le_add hExcess (mul_le_mul_of_nonneg_left hMassLe (by positivity))
    _ = _ := by field_simp; ring

/-- The energy bound is achieved by a comparison with an actual signed unit
distinguished mode, also when its coefficient is zero. -/
theorem exists_sign_axial_threshold_energy_error_le
    {ι : Type*} {lam3 lam4 τ a : ℝ} {level coefficient : ι → ℝ}
    (hlam3 : 0 < lam3) (hGap : lam3 < lam4)
    (hLevel : ∀ i, lam4 ≤ level i)
    (hMass : Summable (fun i => coefficient i ^ 2))
    (hTailEnergy : Summable (fun i => level i * coefficient i ^ 2))
    (hUnit : a ^ 2 + ∑' i, coefficient i ^ 2 = 1)
    (hExcess : (∑' i, (level i - lam3) * coefficient i ^ 2) ≤ τ) :
    ∃ s : ℝ, (s = 1 ∨ s = -1) ∧
      lam3 * (a - s) ^ 2 + (∑' i, level i * coefficient i ^ 2) ≤
        ((lam3 + lam4) / (lam4 - lam3)) * τ := by
  obtain ⟨s, hs, hError⟩ := exists_unit_sign_sq_error a
  exact ⟨s, hs, hError.symm ▸
    axial_threshold_energy_error_le hlam3 hGap hLevel hMass hTailEnergy hUnit hExcess⟩

/-- If the squared modal energy error also bounds a capacity weighted by
the square of a nonzero core lower amplitude, spectral excess gives the
explicit capacity budget. -/
theorem axial_threshold_capacity_le
    {ι : Type*} {lam3 lam4 τ a η cap : ℝ} {level coefficient : ι → ℝ}
    (hlam3 : 0 < lam3) (hGap : lam3 < lam4) (hη : η ≠ 0)
    (hLevel : ∀ i, lam4 ≤ level i)
    (hMass : Summable (fun i => coefficient i ^ 2))
    (hTailEnergy : Summable (fun i => level i * coefficient i ^ 2))
    (hUnit : a ^ 2 + ∑' i, coefficient i ^ 2 = 1)
    (hExcess : (∑' i, (level i - lam3) * coefficient i ^ 2) ≤ τ)
    (hCapacity : η ^ 2 * cap ≤ lam3 * (1 - |a|) ^ 2 +
      (∑' i, level i * coefficient i ^ 2)) :
    cap ≤ (((lam3 + lam4) / (lam4 - lam3)) * τ) / η ^ 2 := by
  apply (le_div_iff₀ (sq_pos_of_ne_zero hη)).2
  rw [mul_comm]
  exact hCapacity.trans (axial_threshold_energy_error_le hlam3 hGap hLevel hMass
    hTailEnergy hUnit hExcess)

end InverseScattering
