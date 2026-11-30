module

public import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-! # Minimum energy for prescribed common probe values -/

public noncomputable section

open scoped InnerProductSpace

set_option autoImplicit false

namespace InverseScattering

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

/-- The sharp lower bound and its unique attaining vector when two real
Hilbert probes prescribe the same value. No completeness assumption is
needed. The determinant hypothesis is stated explicitly. -/
theorem equalProbeEnergy_minimum (g₁ g₂ : E) (c : ℝ)
    (hdet : 0 < ‖g₁‖ ^ 2 * ‖g₂‖ ^ 2 - ⟪g₁, g₂⟫_ℝ ^ 2) :
    let Δ := ‖g₁‖ ^ 2 * ‖g₂‖ ^ 2 - ⟪g₁, g₂⟫_ℝ ^ 2
    let M := (‖g₁‖ ^ 2 + ‖g₂‖ ^ 2 - 2 * ⟪g₁, g₂⟫_ℝ) * c ^ 2
    (∀ y : E, ⟪g₁, y⟫_ℝ = c → ⟪g₂, y⟫_ℝ = c → M ≤ Δ * ‖y‖ ^ 2) ∧
      ∃! y : E, (⟪g₁, y⟫_ℝ = c ∧ ⟪g₂, y⟫_ℝ = c) ∧ Δ * ‖y‖ ^ 2 = M := by
  intro Δ M
  have hd : Δ ≠ 0 := hdet.ne'
  let a := c * (‖g₂‖ ^ 2 - ⟪g₁, g₂⟫_ℝ) / Δ
  let b := c * (‖g₁‖ ^ 2 - ⟪g₁, g₂⟫_ℝ) / Δ
  let z := a • g₁ + b • g₂
  have h₁ : ⟪g₁, z⟫_ℝ = c := by
    simp only [z, a, b, inner_add_right, real_inner_smul_right, real_inner_self_eq_norm_sq]
    field_simp [hd]
    dsimp [Δ]
    ring
  have h₂ : ⟪g₂, z⟫_ℝ = c := by
    simp only [z, a, b, inner_add_right, real_inner_smul_right, real_inner_self_eq_norm_sq,
      real_inner_comm g₁ g₂]
    field_simp [hd]
    dsimp [Δ]
    ring
  have hz : ‖z‖ ^ 2 = a * c + b * c := by
    rw [← real_inner_self_eq_norm_sq]
    calc
      ⟪z, z⟫_ℝ = ⟪a • g₁ + b • g₂, z⟫_ℝ := rfl
      _ = a * c + b * c := by rw [inner_add_left, real_inner_smul_left,
        real_inner_smul_left, h₁, h₂]
  have henergy : Δ * ‖z‖ ^ 2 = M := by
    rw [hz]
    dsimp only [a, b, M]
    field_simp [hd]
    ring
  have hdiff (y : E) (h₁y : ⟪g₁, y⟫_ℝ = c) (h₂y : ⟪g₂, y⟫_ℝ = c) :
      Δ * ‖y - z‖ ^ 2 = Δ * ‖y‖ ^ 2 - M := by
    have hyz : ⟪y, z⟫_ℝ = a * c + b * c := by
      rw [real_inner_comm z y]
      calc
        ⟪z, y⟫_ℝ = ⟪a • g₁ + b • g₂, y⟫_ℝ := rfl
        _ = a * c + b * c := by rw [inner_add_left, real_inner_smul_left,
          real_inner_smul_left, h₁y, h₂y]
    rw [norm_sub_sq_real, hyz, ← hz, ← henergy]
    ring
  refine ⟨?_, ⟨z, ⟨⟨h₁, h₂⟩, henergy⟩, ?_⟩⟩
  · intro y h₁y h₂y
    rw [← sub_nonneg, ← hdiff y h₁y h₂y]
    exact mul_nonneg hdet.le (sq_nonneg _)
  · intro y hy
    obtain ⟨⟨h₁y, h₂y⟩, hy⟩ := hy
    have h := hdiff y h₁y h₂y
    rw [hy, sub_self] at h
    exact sub_eq_zero.mp (norm_eq_zero.mp (sq_eq_zero_iff.mp ((mul_eq_zero.mp h).resolve_left hd)))

end InverseScattering
