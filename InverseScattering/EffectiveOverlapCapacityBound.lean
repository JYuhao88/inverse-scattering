module

public import Mathlib.Analysis.Real.Sqrt

/-!
# Scalar bounds for the effective overlap capacity test

The inputs compare the dimensionless charge energy and the supremum of the
two physical discrepancy fields. The conclusion bounds the normalized
scattered mass with both the charge and the bounded pocket contributions.
-/

@[expose] public section

namespace InverseScattering

/-- The heat-semigroup and coercivity bounds jointly control both unknowns. -/
theorem effectiveOverlap_heatEnergy_bounds {Z M : ℝ}
    (hZ : 0 ≤ Z) (hM : 0 ≤ M)
    (hEnergy : Z ^ 2 ≤ (47 / 10) * Z + (183 / 10) * M ^ 2)
    (hHeat : M ≤ 7 / 5 + (61 / 500) * Z + M / 1000) :
    Z < 19 ∧ M < 15 / 4 := by
  have hM' : M ≤ 141 / 100 + (123 / 1000) * Z := by
    linarith
  have hZ' : Z < 19 := by
    by_contra! hLarge
    have hMLin : M ≤ ((141 / 100) / 19 + 123 / 1000) * Z := by
      linarith
    have hMSq : M ^ 2 ≤ (((141 / 100) / 19 + 123 / 1000) * Z) ^ 2 :=
      (sq_le_sq₀ hM (by positivity)).2 hMLin
    have hZSq : (47 / 10) * Z ≤ ((47 / 10) / 19) * Z ^ 2 := by
      calc
        (47 / 10) * Z = ((47 / 10) / 19) * (19 * Z) := by ring
        _ ≤ ((47 / 10) / 19) * Z ^ 2 := by
          rw [pow_two]
          gcongr
    have hBound : Z ^ 2 ≤ (((47 / 10) / 19) +
        (183 / 10) * ((141 / 100) / 19 + 123 / 1000) ^ 2) * Z ^ 2 := by
      nlinarith [hMSq, hZSq]
    have hCoeff : ((47 / 10 : ℝ) / 19) +
        (183 / 10) * ((141 / 100) / 19 + 123 / 1000) ^ 2 < 1 := by norm_num
    have hPos : 0 < Z ^ 2 := by positivity
    exact (not_lt_of_ge hBound) (by
      simpa only [one_mul] using mul_lt_mul_of_pos_right hCoeff hPos)
  exact ⟨hZ', by linarith⟩

/-- The two contributions sum to less than the chamber lower cutoff at
dimensionless effective capacity at most one tenth. -/
theorem effectiveOverlap_normalizedMass_lt_cutoff {β Z M mass : ℝ}
    (hβ : 0 ≤ β) (hSmall : β ≤ 1 / 10) (hZ : 0 ≤ Z) (hM : 0 ≤ M)
    (hEnergy : Z ^ 2 ≤ (47 / 10) * Z + (183 / 10) * M ^ 2)
    (hHeat : M ≤ 7 / 5 + (61 / 500) * Z + M / 1000)
    (hMass : mass ≤ (271 / 100) * β * Z * (31 / 250) +
      M * β * Real.sqrt β * (16 / 125)) :
    mass < 1 / Real.sqrt 2 := by
  obtain ⟨hZ', hM'⟩ := effectiveOverlap_heatEnergy_bounds hZ hM hEnergy hHeat
  have hSqrt : Real.sqrt β ≤ 8 / 25 :=
    (Real.sqrt_le_iff).2 ⟨by norm_num, by linarith⟩
  have hNum : mass < 2 / 3 := by
    calc
      mass ≤ (271 / 100) * β * Z * (31 / 250) +
        M * β * Real.sqrt β * (16 / 125) := hMass
      _ ≤ (271 / 100 : ℝ) * (1 / 10) * 19 * (31 / 250) +
        (15 / 4) * (1 / 10) * (8 / 25) * (16 / 125) := by gcongr
      _ < 2 / 3 := by norm_num
  have hSqrtTwo : Real.sqrt 2 < 3 / 2 :=
    (Real.sqrt_lt (by norm_num : (0 : ℝ) ≤ 2) (by norm_num)).mpr (by norm_num)
  have hDenPos : (0 : ℝ) < Real.sqrt 2 := by positivity
  apply hNum.trans
  rw [lt_div_iff₀ hDenPos]
  linarith

end InverseScattering
