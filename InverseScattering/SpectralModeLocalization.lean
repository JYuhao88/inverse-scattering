module

public import Mathlib.Analysis.InnerProductSpace.Projection.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Energy cost of omitting part of a normalized spectral mode -/

public noncomputable section

open scoped InnerProductSpace

set_option autoImplicit false

namespace InverseScattering

variable {𝕜 E : Type*} [RCLike 𝕜] [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]

/-- The loss of squared overlap with a unit mode is bounded below by the
mass of its omitted part, times the squared norm of the trial vector. -/
theorem modeOverlap_sq_le_of_orthogonalLocalization {φ inside outside w : E}
    (hunit : ‖φ‖ = 1) (hsplit : φ = inside + outside)
    (horth : ⟪inside, outside⟫_𝕜 = 0) (hsupport : ⟪outside, w⟫_𝕜 = 0) :
    ‖⟪φ, w⟫_𝕜‖ ^ 2 ≤ (1 - ‖outside‖ ^ 2) * ‖w‖ ^ 2 := by
  have hmass : ‖inside‖ ^ 2 = 1 - ‖outside‖ ^ 2 := by
    have h := norm_add_sq_eq_norm_sq_add_norm_sq_of_inner_eq_zero inside outside horth
    rw [← hsplit, hunit, one_mul] at h
    linarith
  have hCS : ‖⟪φ, w⟫_𝕜‖ ≤ ‖inside‖ * ‖w‖ := by
    rw [hsplit, inner_add_left, hsupport, add_zero]
    exact norm_inner_le_norm inside w
  calc
    _ ≤ (‖inside‖ * ‖w‖) ^ 2 := pow_le_pow_left₀ (norm_nonneg _) hCS _
    _ = _ := by rw [mul_pow, hmass]

/-- For a unit low mode, the energy gap to the next mode charges the
squared mass of the low mode omitted by localization. The assumed
spectral lower bound is the input supplied by a variational trial. -/
theorem spectralEnergy_ge_of_orthogonalLocalization {φ inside outside w : E}
    {lowEval nextEval energy : ℝ} (hgap : lowEval ≤ nextEval)
    (hunit : ‖φ‖ = 1) (hsplit : φ = inside + outside)
    (horth : ⟪inside, outside⟫_𝕜 = 0) (hsupport : ⟪outside, w⟫_𝕜 = 0)
    (henergy : lowEval * ‖⟪φ, w⟫_𝕜‖ ^ 2 + nextEval * (‖w‖ ^ 2 - ‖⟪φ, w⟫_𝕜‖ ^ 2) ≤ energy) :
    (lowEval + (nextEval - lowEval) * ‖outside‖ ^ 2) * ‖w‖ ^ 2 ≤ energy := by
  have h := modeOverlap_sq_le_of_orthogonalLocalization hunit hsplit horth hsupport
  calc
    _ = nextEval * ‖w‖ ^ 2 - (nextEval - lowEval) * ((1 - ‖outside‖ ^ 2) * ‖w‖ ^ 2) := by ring
    _ ≤ nextEval * ‖w‖ ^ 2 - (nextEval - lowEval) * ‖⟪φ, w⟫_𝕜‖ ^ 2 :=
      sub_le_sub_left (mul_le_mul_of_nonneg_left h (sub_nonneg.mpr hgap)) _
    _ = lowEval * ‖⟪φ, w⟫_𝕜‖ ^ 2 + nextEval * (‖w‖ ^ 2 - ‖⟪φ, w⟫_𝕜‖ ^ 2) := by ring
    _ ≤ energy := henergy

/-- If the trial has unit norm and belongs to a support submodule, the
spectral ceiling is at least the low mode energy plus the gap times its
mass in the orthogonal complement of that submodule. -/
theorem spectralCeiling_ge_of_supported_unit (S : Submodule 𝕜 E) [S.HasOrthogonalProjection]
    {φ w : E} {lowEval nextEval ceiling : ℝ} (hgap : lowEval ≤ nextEval)
    (hunit : ‖φ‖ = 1) (htrial : ‖w‖ = 1) (hw : w ∈ S)
    (henergy : lowEval * ‖⟪φ, w⟫_𝕜‖ ^ 2 + nextEval * (1 - ‖⟪φ, w⟫_𝕜‖ ^ 2) ≤ ceiling) :
    lowEval + (nextEval - lowEval) * ‖Sᗮ.starProjection φ‖ ^ 2 ≤ ceiling := by
  have houtside : ⟪Sᗮ.starProjection φ, w⟫_𝕜 = 0 := by
    rw [S.starProjection_orthogonal_val]
    exact S.starProjection_inner_eq_zero φ w hw
  have horth : ⟪S.starProjection φ, Sᗮ.starProjection φ⟫_𝕜 = 0 :=
    (S.mem_orthogonal _).mp (Sᗮ.starProjection_apply_mem φ) _ (S.starProjection_apply_mem φ)
  have henergy' : lowEval * ‖⟪φ, w⟫_𝕜‖ ^ 2 + nextEval * (‖w‖ ^ 2 - ‖⟪φ, w⟫_𝕜‖ ^ 2) ≤ ceiling := by
    simpa only [htrial, one_pow] using henergy
  simpa only [htrial, one_pow, mul_one] using
    spectralEnergy_ge_of_orthogonalLocalization hgap hunit
      (S.starProjection_add_starProjection_orthogonal φ).symm horth houtside henergy'

end InverseScattering
