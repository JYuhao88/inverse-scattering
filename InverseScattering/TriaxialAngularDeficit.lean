module

public import Mathlib.Topology.Algebra.InfiniteSum.Real
import Mathlib.Topology.Algebra.InfiniteSum.ENNReal
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-! # Angular deficit from spectral mass away from low degrees -/

public section

open scoped Topology

set_option autoImplicit false

namespace InverseScattering

/-- The angular kinetic energy perpendicular to the selected azimuthal axis,
on a spherical degree and azimuthal order. -/
@[expose] def angularCasimirDeficit (degree : ℕ) (order : ℤ) : ℝ :=
  (degree : ℝ) * ((degree : ℝ) + 1) - (order : ℝ) ^ 2

/-- The least possible deficit in degree `degree` is attained at the
highest absolute azimuthal order and equals `degree`. -/
theorem angularCasimirDeficit_ge_degree {degree : ℕ} {order : ℤ}
    (hOrder : |order| ≤ (degree : ℤ)) :
    (degree : ℝ) ≤ angularCasimirDeficit degree order := by
  have hBounds := abs_le.mp hOrder
  have hLeft : -(degree : ℝ) ≤ (order : ℝ) := by exact_mod_cast hBounds.1
  have hRight : (order : ℝ) ≤ (degree : ℝ) := by exact_mod_cast hBounds.2
  have hSq : (order : ℝ) ^ 2 ≤ (degree : ℝ) ^ 2 := sq_le_sq' hLeft hRight
  unfold angularCasimirDeficit
  nlinarith only [hSq]

/-- For normalized nonnegative angular weights, omitting mass at most
`ε` below half the eigenlabel still pays `(ℓ/2)(1−ε)` in the angular
Casimir minus the azimuthal square. Degree and order can be read from any
index enumerating the basis. -/
theorem angularCasimirDeficit_tsum_ge_of_low_mass
    {ι : Type*} (degree : ι → ℕ) (order : ι → ℤ) (weight : ι → ℝ)
    (ℓ : ℕ) {ε : ℝ}
    (hOrder : ∀ i, |order i| ≤ (degree i : ℤ)) (hWeight : ∀ i, 0 ≤ weight i)
    (hSummable : Summable weight) (hNormalization : (∑' i, weight i) = 1)
    (hEnergy : Summable (fun i => angularCasimirDeficit (degree i) (order i) * weight i))
    (hLow : (∑' i, if 2 * degree i < ℓ then weight i else 0) ≤ ε) :
    ((ℓ : ℝ) / 2) * (1 - ε) ≤
      ∑' i, angularCasimirDeficit (degree i) (order i) * weight i := by
  let low : ι → ℝ := fun i => if 2 * degree i < ℓ then weight i else 0
  have hLowNonneg (i : ι) : 0 ≤ low i := by
    dsimp [low]
    split_ifs
    · exact hWeight i
    · exact le_rfl
  have hLowLe (i : ι) : low i ≤ weight i := by
    dsimp [low]
    split_ifs
    · exact le_rfl
    · exact hWeight i
  have hLowSummable : Summable low :=
    Summable.of_nonneg_of_le hLowNonneg hLowLe hSummable
  have hTailSummable : Summable (fun i => weight i - low i) := hSummable.sub hLowSummable
  have hHalfNonneg : 0 ≤ (ℓ : ℝ) / 2 := by positivity
  have hPoint (i : ι) :
      ((ℓ : ℝ) / 2) * (weight i - low i) ≤
        angularCasimirDeficit (degree i) (order i) * weight i := by
    have hDef := angularCasimirDeficit_ge_degree (hOrder i)
    dsimp [low]
    split_ifs with hSmall
    · rw [sub_self, mul_zero]
      exact mul_nonneg ((Nat.cast_nonneg _).trans hDef) (hWeight i)
    · have hLarge : (ℓ : ℝ) ≤ 2 * (degree i : ℝ) := by exact_mod_cast (not_lt.mp hSmall)
      have hHalf : (ℓ : ℝ) / 2 ≤ (degree i : ℝ) := by linarith
      rw [sub_zero]
      exact mul_le_mul_of_nonneg_right (hHalf.trans hDef) (hWeight i)
  calc
    _ ≤ ((ℓ : ℝ) / 2) * (1 - ∑' i, low i) :=
      mul_le_mul_of_nonneg_left (sub_le_sub_left hLow 1) hHalfNonneg
    _ = ∑' i, ((ℓ : ℝ) / 2) * (weight i - low i) := by
      rw [tsum_mul_left, hSummable.tsum_sub hLowSummable, hNormalization]
    _ ≤ _ := (hTailSummable.mul_left _).tsum_le_tsum hPoint hEnergy

/-- A form dominating the weighted angular deficit, up to a fixed loss,
has a lower bound linear in the angular label. -/
theorem triaxial_angular_deficit_form_ge_quarter_label
    {ι : Type*} (degree : ι → ℕ) (order : ι → ℤ) (weight : ι → ℝ)
    (ℓ : ℕ) {γ C formValue : ℝ} (hγ : 0 ≤ γ)
    (hOrder : ∀ i, |order i| ≤ (degree i : ℤ)) (hWeight : ∀ i, 0 ≤ weight i)
    (hSummable : Summable weight) (hNormalization : (∑' i, weight i) = 1)
    (hEnergy : Summable (fun i => angularCasimirDeficit (degree i) (order i) * weight i))
    (hLow : (∑' i, if 2 * degree i < ℓ then weight i else 0) ≤ (1 : ℝ) / 2)
    (hForm : γ * (∑' i, angularCasimirDeficit (degree i) (order i) * weight i) - C ≤
      formValue) :
    γ * ((ℓ : ℝ) / 4) - C ≤ formValue := by
  have h := angularCasimirDeficit_tsum_ge_of_low_mass degree order weight ℓ hOrder hWeight
    hSummable hNormalization hEnergy hLow
  have hQuarter : (ℓ : ℝ) / 4 ≤
      ∑' i, angularCasimirDeficit (degree i) (order i) * weight i := by
    linarith only [h]
  exact (sub_le_sub_right (mul_le_mul_of_nonneg_left hQuarter hγ) C).trans hForm

end InverseScattering
