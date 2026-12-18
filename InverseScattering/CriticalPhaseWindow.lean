module

public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith

/-! # A real phase surviving the low mode constraints

The analytic estimates for the Helmholtz defect, local volume
and growth through the wall enter as inequalities.
-/

public section
set_option autoImplicit false

namespace InverseScattering.CriticalPhaseWindow

variable {E W Y : Type*} [AddCommGroup E] [Module ℝ E] [Module.Finite ℝ E]
  [AddCommGroup W] [Module ℝ W] [Module.Finite ℝ W]
  [AddCommGroup Y] [Module ℝ Y] [Module.Finite ℝ Y]

/-- If the chamber trials alone have no kernel, a deficit of fewer
than dim W low modes leaves a nonzero incident phase. -/
theorem survivingPhase (L : E × W →ₗ[ℝ] Y)
    (hl : Module.finrank ℝ Y < Module.finrank ℝ E + Module.finrank ℝ W)
    (h0 : ∀ x : E, L (x, 0) = 0 → x = 0) :
    ∃ (x : E) (w : W), w ≠ 0 ∧ L (x, w) = 0 := by
  have hr := L.finrank_range_add_finrank_ker
  rw [Module.finrank_prod] at hr
  have hle : Module.finrank ℝ (LinearMap.range L) ≤ Module.finrank ℝ Y :=
    Submodule.finrank_le _
  obtain ⟨z, hz⟩ := Module.finrank_pos_iff_exists_ne_zero.mp
    (show 0 < Module.finrank ℝ (LinearMap.ker L) by omega)
  obtain ⟨⟨x, w⟩, hw⟩ := z
  change L (x, w) = 0 at hw
  refine ⟨x, w, ?_, hw⟩
  intro he
  subst w
  have hx := h0 x hw
  apply hz
  apply Subtype.ext
  exact Prod.ext hx rfl

/-- On a radial interval whose endpoints have zero trace, the
integrated error pays for the entire length. -/
theorem intervalCost (b len jump err : ℝ) (hb : 0 ≤ b)
    (hl : 0 < len) (hj : b * len ≤ jump)
    (hcs : jump ^ 2 ≤ len * err) : b ^ 2 * len ≤ err := by
  have hs := pow_le_pow_left₀ (mul_nonneg hb hl.le) hj 2
  apply le_of_mul_le_mul_left _ hl
  nlinarith only [hs, hcs]

/-- The energy estimate, the local fraction bound and the growth
inequality force a logarithmic bound on the surviving phase. -/
theorem growthCost (M B t D V L C : ℝ) (hM : 0 < M) (hC : 0 ≤ C)
    (hE : D ≤ B * M + t * M ^ 2) (hV : V * M ^ 2 ≤ C * D)
    (hL : 1 ≤ V * L ^ 2) :
    M ≤ C * (B + t * M) * L ^ 2 := by
  have hv : V * M ^ 2 ≤ C * (B * M + t * M ^ 2) :=
    hV.trans (mul_le_mul_of_nonneg_left hE hC)
  have h1 := mul_le_mul_of_nonneg_right hv (sq_nonneg L)
  have h2 := mul_le_mul_of_nonneg_right hL (sq_nonneg M)
  apply le_of_mul_le_mul_left _ hM
  nlinarith only [h1, h2]

theorem absorbThickness (M B t L C : ℝ) (hM : 0 ≤ M)
    (h : M ≤ C * (B + t * M) * L ^ 2)
    (ht : 2 * C * t * L ^ 2 ≤ 1) :
    M ≤ 2 * C * B * L ^ 2 := by
  have h1 := mul_le_mul_of_nonneg_right ht hM
  nlinarith only [h, h1]

end InverseScattering.CriticalPhaseWindow
