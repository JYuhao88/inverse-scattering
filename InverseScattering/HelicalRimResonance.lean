module

public import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Arithmetic restrictions on a helical rim resonance -/

public section

set_option autoImplicit false

namespace InverseScattering

/-- An irrational coefficient makes the integer coefficient in an affine label unique. -/
theorem irrational_helix_label_eq {α : ℝ} (hα : Irrational α)
    {a₁ a₂ b₁ b₂ : ℤ}
    (h : (a₁ : ℝ) + α * (b₁ : ℝ) = (a₂ : ℝ) + α * (b₂ : ℝ)) :
    b₁ = b₂ := by
  by_contra hne
  have hirr := hα.mul_intCast (sub_ne_zero.mpr hne)
  have heq : α * ((b₁ - b₂ : ℤ) : ℝ) = ((a₂ - a₁ : ℤ) : ℝ) := by
    push_cast
    linarith only [h]
  exact (a₂ - a₁).not_irrational (heq ▸ hirr)

/-- The helical resonance identity at irrational offset fixes the transverse degree,
regardless of the two longitudinal labels. -/
theorem helix_degree_eq_of_irrational_offset {E α : ℝ} (hα : Irrational α)
    {n₁ n₂ ℓ₁ ℓ₂ : ℕ}
    (h₁ : E = (ℓ₁ : ℝ) * (ℓ₁ + 1) + α * ((n₁ + 1 : ℝ) * (n₁ + 3)))
    (h₂ : E = (ℓ₂ : ℝ) * (ℓ₂ + 1) + α * ((n₂ + 1 : ℝ) * (n₂ + 3))) :
    n₁ = n₂ := by
  have hlabel : ((n₁ : ℤ) + 1) * (n₁ + 3) = ((n₂ : ℤ) + 1) * (n₂ + 3) := by
    apply irrational_helix_label_eq hα
      (a₁ := (ℓ₁ : ℤ) * (ℓ₁ + 1)) (a₂ := (ℓ₂ : ℤ) * (ℓ₂ + 1))
    push_cast
    exact h₁.symm.trans h₂
  have hcast : ((n₁ : ℝ) + 1) * (n₁ + 3) = ((n₂ : ℝ) + 1) * (n₂ + 3) := by
    exact_mod_cast hlabel
  have hprod : ((n₁ : ℝ) - (n₂ : ℝ)) * ((n₁ : ℝ) + (n₂ : ℝ) + 4) = 0 := by
    nlinarith only [hcast]
  have hpos : 0 < (n₁ : ℝ) + (n₂ : ℝ) + 4 := by positivity
  exact_mod_cast (sub_eq_zero.mp ((mul_eq_zero.mp hprod).resolve_right hpos.ne'))

/-- The residue class six modulo nine contains no integer square. -/
theorem not_isSquare_of_emod_nine_eq_six {z : ℤ} (hz : z % 9 = 6) :
    ¬ IsSquare z := by
  rintro ⟨r, hr⟩
  let r₀ : ℤ := r % 9
  have hres : (r₀ * r₀) % 9 = 6 := by
    change (r % 9 * (r % 9)) % 9 = 6
    rw [← Int.mul_emod, ← hr, hz]
  have hnonneg : 0 ≤ r₀ := Int.emod_nonneg r (by decide)
  have hlt : r₀ < 9 := Int.emod_lt_of_pos r (by decide)
  interval_cases r₀ <;> norm_num at hres

/-- At zero offset the helical resonance cannot hold for rational curvature-to-torsion
ratio. The integer target is congruent to six modulo nine. -/
theorem rational_helix_square_ne (q : ℚ) (ℓ : ℤ) :
    (3 * q) ^ 2 ≠ (33 + 144 * ℓ * (ℓ + 1) : ℤ) := by
  intro h
  let z : ℤ := 33 + 144 * ℓ * (ℓ + 1)
  have hres : z % 9 = 6 := by
    dsimp [z]
    rw [show 33 + 144 * ℓ * (ℓ + 1) = 33 + 144 * (ℓ * (ℓ + 1)) by ring]
    omega
  have hsq : IsSquare (z : ℚ) := ⟨3 * q, by simpa only [z, pow_two] using h.symm⟩
  exact (not_isSquare_of_emod_nine_eq_six hres) (Rat.isSquare_intCast_iff.mp hsq)

end InverseScattering
