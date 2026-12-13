module

public import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Screened energy and transfer to an ambient domain

The screened equations, support conditions and compactness on the
truncation ball are analytic inputs. All pairings use a real Hilbert
structure, so tests may also be applied to the two real parts separately.
-/

public section

open scoped InnerProductSpace Topology
open Filter
set_option autoImplicit false
namespace InverseScattering

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

/-- Two nonnegative mutual losses account for the whole squared distance.
The screened measures in this normalization include the factor 4π. -/
theorem screened_overlap_budget (u v : E) (A B : ℝ)
    (hA : A = ‖u‖^2 - ⟪u,v⟫_ℝ) (hB : B = ‖v‖^2 - ⟪v,u⟫_ℝ) :
    A + B = ‖u - v‖^2 := by
  rw [hA, hB, norm_sub_sq_real, real_inner_comm v u]
  ring

/-- Complex cross integrals in the reciprocity identity. -/
theorem screened_reciprocal_estimate {F : Type*} [NormedAddCommGroup F]
    (u v : E) (a b : F) (C : ℝ)
    (ha : ‖a‖ ≤ C * (‖u‖^2 - ⟪u,v⟫_ℝ))
    (hb : ‖b‖ ≤ C * (‖v‖^2 - ⟪v,u⟫_ℝ)) :
    ‖a - b‖ ≤ C * ‖u - v‖^2 := by
  have h := screened_overlap_budget u v _ _ rfl rfl
  rw [← h, mul_add]
  exact (norm_sub_le a b).trans (add_le_add ha hb)

/-- The norm defect can be positive at a soft effective limit even when
the pairing against the limiting potential converges. -/
theorem screened_energy_defect (u : ℕ → E) (v : E) (mass : ℝ)
    (hn : Tendsto (fun i => ‖u i‖^2) atTop (𝓝 mass))
    (hp : Tendsto (fun i => ⟪u i,v⟫_ℝ) atTop (𝓝 (‖v‖^2))) :
    Tendsto (fun i => ‖u i - v‖^2) atTop (𝓝 (mass - ‖v‖^2)) := by
  have h : Tendsto (fun i => ‖u i‖^2 - 2 * ⟪u i,v⟫_ℝ + ‖v‖^2)
      atTop (𝓝 (mass - 2 * ‖v‖^2 + ‖v‖^2)) :=
    (hn.sub (tendsto_const_nhds.mul hp)).add tendsto_const_nhds
  rw [show mass - 2 * ‖v‖^2 + ‖v‖^2 = mass - ‖v‖^2 by ring] at h
  simpa only [norm_sub_sq_real] using h

/-- Estimate for a varying zero-trace test paired with a screened
potential. At a hard limit this forces the limit to vanish in the solid. -/
theorem screened_moving_test (u v z : E) (B : ℝ)
    (hz : ‖z‖ ≤ B) (ho : ⟪u,z⟫_ℝ = 0) :
    |⟪v,z⟫_ℝ| ≤ ‖v-u‖ * B := by
  have h := abs_real_inner_le_norm (v-u) z
  rw [inner_sub_left, ho, sub_zero] at h
  exact h.trans (mul_le_mul_of_nonneg_left hz (norm_nonneg _))

/-- A disjoint selection of limit chambers bounds the surviving count. -/
theorem nodal_transfer_count {m n : ℕ} (f : Fin m → Fin n)
    (h : ∀ i j, i ≠ j → f i ≠ f j) : m ≤ n := by
  have hf : Function.Injective f := by
    intro i j hij
    by_contra hn
    exact h i j hn hij
  simpa using Fintype.card_le_of_injective f hf

end InverseScattering
