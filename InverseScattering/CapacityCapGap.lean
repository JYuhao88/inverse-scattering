module

public import Mathlib.Analysis.InnerProductSpace.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Capacity decrease from a cap-supported tent trial -/

public noncomputable section

open scoped InnerProductSpace

set_option autoImplicit false

namespace InverseScattering

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

/-- Energy of the optimal tent subtraction, in the convention that the
capacity of a ball is its radius. The three energy inputs can be the
inner products of the actual weak gradients. -/
theorem normalizedEnergy_capTent_sub (base tent : E) {R δ : ℝ}
    (hR : 0 < R) (hδ : 0 ≤ δ)
    (hbase : ‖base‖ ^ 2 = 4 * Real.pi * R)
    (hcross : ⟪base, tent⟫_ℝ = Real.pi * δ ^ 2 / (3 * R))
    (htent : ‖tent‖ ^ 2 = 4 * Real.pi * δ / 3) :
    ‖base - (δ / (4 * R)) • tent‖ ^ 2 / (4 * Real.pi) =
      R - δ ^ 3 / (48 * R ^ 2) := by
  have ht : 0 ≤ δ / (4 * R) := div_nonneg hδ (by positivity)
  rw [norm_sub_sq_real, real_inner_smul_right, norm_smul, Real.norm_eq_abs,
    abs_of_nonneg ht, mul_pow, hbase, hcross, htent]
  field_simp [hR.ne', Real.pi_ne_zero]
  ring

/-- If each nonnegative subtraction in the tent family is admissible,
the selected trial gives a quantitative upper bound for capacity. -/
theorem capacity_le_sub_of_capTent_trials (base tent : E) {R δ capacity : ℝ}
    (hR : 0 < R) (hδ : 0 ≤ δ)
    (hbase : ‖base‖ ^ 2 = 4 * Real.pi * R)
    (hcross : ⟪base, tent⟫_ℝ = Real.pi * δ ^ 2 / (3 * R))
    (htent : ‖tent‖ ^ 2 = 4 * Real.pi * δ / 3)
    (htrial : ∀ t : ℝ, 0 ≤ t → capacity ≤ ‖base - t • tent‖ ^ 2 / (4 * Real.pi)) :
    capacity ≤ R - δ ^ 3 / (48 * R ^ 2) := by
  rw [← normalizedEnergy_capTent_sub base tent hR hδ hbase hcross htent]
  exact htrial _ (div_nonneg hδ (by positivity))

/-- A radius squeeze at scale a retains a uniform capacity separation
when the radius error is small enough relative to the cap depth. -/
theorem capacityGap_ge_of_capTent_squeeze {a ε δ capInner capOuter : ℝ}
    (ha : 0 < a) (hε : 0 ≤ ε) (hεa : ε ≤ a) (hδ : 0 ≤ δ)
    (hsmall : ε ≤ δ ^ 3 / (768 * a ^ 2))
    (hinner : capInner ≤ a + ε - δ ^ 3 / (48 * (a + ε) ^ 2))
    (houter : a - ε ≤ capOuter) :
    δ ^ 3 / (384 * a ^ 2) ≤ capOuter - capInner := by
  have hrad : 0 < a + ε := by linarith
  have hrad' : a + ε ≤ 2 * a := by linarith
  have hsq := pow_le_pow_left₀ hrad.le hrad' 2
  have hden : 48 * (a + ε) ^ 2 ≤ 192 * a ^ 2 := by nlinarith
  have hlower : δ ^ 3 / (192 * a ^ 2) ≤ δ ^ 3 / (48 * (a + ε) ^ 2) :=
    div_le_div_of_nonneg_left (pow_nonneg hδ _) (by positivity) hden
  have hscale : δ ^ 3 / (192 * a ^ 2) = 4 * (δ ^ 3 / (768 * a ^ 2)) := by
    field_simp [ha.ne']
    ring
  have hhalf : δ ^ 3 / (384 * a ^ 2) = 2 * (δ ^ 3 / (768 * a ^ 2)) := by
    field_simp [ha.ne']
    ring
  rw [hscale] at hlower
  rw [hhalf]
  linarith

end InverseScattering
