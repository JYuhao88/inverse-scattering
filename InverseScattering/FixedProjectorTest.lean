module

public import Mathlib.Analysis.InnerProductSpace.Projection.Submodule
public import Mathlib.Analysis.Real.Sqrt
import Mathlib.Tactic.Ring

/-! # Bounded pressure probes with a signed trace weight -/

public section

open scoped InnerProductSpace

set_option autoImplicit false

namespace InverseScattering

/-- If `w` represents a real probe in the positive Gram form of the shell
mode space, its Gram energy is the smallest admissible capacity. The proof
uses the squared norm of the Gram-orthogonal residual. -/
theorem sharp_probe_capacity_of_gram_representative
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    (R : E →ₗ[ℝ] E) (probe : E → ℝ) (w : E) (C : ℝ)
    (hSym : ∀ u v, ⟪R u, v⟫_ℝ = ⟪R v, u⟫_ℝ)
    (hPos : ∀ v, 0 ≤ ⟪R v, v⟫_ℝ) (hw : 0 < ⟪R w, w⟫_ℝ)
    (hRep : ∀ v, probe v = ⟪R w, v⟫_ℝ) :
    (∀ v, probe v ^ 2 ≤ C * ⟪R v, v⟫_ℝ) ↔ ⟪R w, w⟫_ℝ ≤ C := by
  constructor
  · intro h
    exact le_of_mul_le_mul_right (by simpa only [hRep w, pow_two] using h w) hw
  · intro h v
    let A := ⟪R w, w⟫_ℝ
    let B := ⟪R w, v⟫_ℝ
    have hExpand :
        ⟪R (A • v - B • w), A • v - B • w⟫_ℝ = A * (A * ⟪R v, v⟫_ℝ - B ^ 2) := by
      simp only [map_sub, map_smul, inner_sub_left, inner_sub_right, real_inner_smul_left,
        real_inner_smul_right, hSym v w]
      dsimp only [A, B]
      ring
    have hProduct := hPos (A • v - B • w)
    rw [hExpand] at hProduct
    have hBound : B ^ 2 ≤ A * ⟪R v, v⟫_ℝ := by
      by_contra! hlt
      exact (not_lt_of_ge hProduct) (mul_neg_of_pos_of_neg hw (sub_neg.mpr hlt))
    rw [hRep v]
    exact hBound.trans (mul_le_mul_of_nonneg_right h (hPos v))

/-- The quadratic form of a signed boundary weight is stable in the ordinary
Hilbert norm. The operator need not be positive on the whole space. -/
theorem norm_signedTrace_sub_le
    {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H]
    (W : H →L[ℝ] H) (g t : H) :
    ‖⟪W t, t⟫_ℝ - ⟪W g, g⟫_ℝ‖ ≤ ‖W‖ * (‖g‖ + ‖t‖) * ‖g - t‖ := by
  have hExpand :
      ⟪W t, t⟫_ℝ - ⟪W g, g⟫_ℝ = ⟪W t, t - g⟫_ℝ + ⟪W (t - g), g⟫_ℝ := by
    rw [inner_sub_right, map_sub, inner_sub_left]
    ring
  rw [hExpand]
  calc
    ‖⟪W t, t - g⟫_ℝ + ⟪W (t - g), g⟫_ℝ‖
        ≤ ‖⟪W t, t - g⟫_ℝ‖ + ‖⟪W (t - g), g⟫_ℝ‖ := norm_add_le _ _
    _ ≤ ‖W t‖ * ‖t - g‖ + ‖W (t - g)‖ * ‖g‖ :=
      add_le_add (norm_inner_le_norm _ _) (norm_inner_le_norm _ _)
    _ ≤ (‖W‖ * ‖t‖) * ‖t - g‖ + (‖W‖ * ‖t - g‖) * ‖g‖ :=
      add_le_add (mul_le_mul_of_nonneg_right (W.le_opNorm t) (norm_nonneg _))
        (mul_le_mul_of_nonneg_right (W.le_opNorm (t - g)) (norm_nonneg _))
    _ = ‖W‖ * (‖g‖ + ‖t‖) * ‖g - t‖ := by
      rw [norm_sub_rev t g]
      ring

/-- A capacity bound for a probe on the exact trace space yields a
quantitative upper bound on that probe in terms of the ordinary trace
residual. The signed weight may take both signs outside the trace space. -/
theorem norm_probe_le_of_signedTrace_projection_residual
    {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H]
    (T : Submodule ℝ H) [T.HasOrthogonalProjection]
    (W : H →L[ℝ] H) (g φ : H) {C : ℝ} (hC : 0 ≤ C)
    (hProbe : ∀ t ∈ T, ‖⟪φ, t⟫_ℝ‖ ^ 2 ≤ C * ⟪W t, t⟫_ℝ) :
    ‖⟪φ, g⟫_ℝ‖ ≤ ‖φ‖ * ‖g - T.starProjection g‖ +
      Real.sqrt (C * (⟪W g, g⟫_ℝ + 2 * ‖W‖ * ‖g‖ * ‖g - T.starProjection g‖)) := by
  let t := T.starProjection g
  have ht : t ∈ T := T.starProjection_apply_mem _
  have htnorm : ‖t‖ ≤ ‖g‖ := T.norm_starProjection_apply_le _
  have hTwo : ‖g‖ + ‖t‖ ≤ 2 * ‖g‖ := by
    calc
      ‖g‖ + ‖t‖ ≤ ‖g‖ + ‖g‖ := add_le_add (le_refl _) htnorm
      _ = 2 * ‖g‖ := by ring
  have hQuad : ⟪W t, t⟫_ℝ ≤ ⟪W g, g⟫_ℝ + 2 * ‖W‖ * ‖g‖ * ‖g - t‖ := by
    rw [← sub_le_iff_le_add']
    calc
      ⟪W t, t⟫_ℝ - ⟪W g, g⟫_ℝ ≤ ‖⟪W t, t⟫_ℝ - ⟪W g, g⟫_ℝ‖ := by
        rw [Real.norm_eq_abs]
        exact le_abs_self _
      _ ≤ ‖W‖ * (‖g‖ + ‖t‖) * ‖g - t‖ := norm_signedTrace_sub_le W g t
      _ ≤ ‖W‖ * (2 * ‖g‖) * ‖g - t‖ :=
        mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hTwo (norm_nonneg _))
          (norm_nonneg _)
      _ = 2 * ‖W‖ * ‖g‖ * ‖g - t‖ := by ring
  have hBound :
      ‖⟪φ, t⟫_ℝ‖ ≤ Real.sqrt (C * (⟪W g, g⟫_ℝ + 2 * ‖W‖ * ‖g‖ * ‖g - t‖)) :=
    Real.le_sqrt_of_sq_le ((hProbe t ht).trans (mul_le_mul_of_nonneg_left hQuad hC))
  change ‖⟪φ, g⟫_ℝ‖ ≤ _ + Real.sqrt (C * (⟪W g, g⟫_ℝ + 2 * ‖W‖ * ‖g‖ * ‖g - t‖))
  calc
    ‖⟪φ, g⟫_ℝ‖ = ‖⟪φ, g - t⟫_ℝ + ⟪φ, t⟫_ℝ‖ := by
      rw [← inner_add_right, sub_add_cancel]
    _ ≤ ‖⟪φ, g - t⟫_ℝ‖ + ‖⟪φ, t⟫_ℝ‖ := norm_add_le _ _
    _ ≤ _ := add_le_add (norm_inner_le_norm _ _) hBound

/-- A strict signed-capacity violation certifies that the measured trace is
outside the exact shell trace space. -/
theorem not_mem_of_signedTrace_probe
    {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H]
    {T : Submodule ℝ H} (W : H →L[ℝ] H) {g φ : H} {C : ℝ}
    (hProbe : ∀ t ∈ T, ‖⟪φ, t⟫_ℝ‖ ^ 2 ≤ C * ⟪W t, t⟫_ℝ)
    (hViolation : C * ⟪W g, g⟫_ℝ < ‖⟪φ, g⟫_ℝ‖ ^ 2) :
    g ∉ T :=
  fun hg => (not_lt_of_ge (hProbe g hg)) hViolation

end InverseScattering
