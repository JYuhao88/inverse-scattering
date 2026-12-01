module

public import Mathlib.Analysis.InnerProductSpace.Adjoint
public import Mathlib.Analysis.InnerProductSpace.Projection.Basic
public import Mathlib.Topology.MetricSpace.HausdorffDistance
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # A pressure witness against a shell trace space -/

public section

open Metric Set

set_option autoImplicit false

namespace InverseScattering

section

variable {𝕜 H : Type*} [RCLike 𝕜] [NormedAddCommGroup H] [InnerProductSpace 𝕜 H]

/-- A compression with zero diagonal parity blocks is controlled by either
mixed block. Here the two mixed bounds are stated directly on a pair. -/
theorem axialTransfer_offDiagonal_pressure_bound (A : H →L[𝕜] H)
    {e o : H} {β : ℝ} (hβ : 0 ≤ β) (horth : inner 𝕜 e o = 0)
    (hee : inner 𝕜 e (A e) = 0) (hoo : inner 𝕜 o (A o) = 0)
    (heo : ‖inner 𝕜 e (A o)‖ ≤ β * ‖e‖ * ‖o‖)
    (hoe : ‖inner 𝕜 o (A e)‖ ≤ β * ‖e‖ * ‖o‖) :
    ‖inner 𝕜 (e + o) (A (e + o))‖ ≤ β * ‖e + o‖ ^ 2 := by
  have hp := norm_add_sq_eq_norm_sq_add_norm_sq_of_inner_eq_zero e o horth
  simp only [← pow_two] at hp
  rw [map_add, inner_add_left, inner_add_right, inner_add_right, hee, hoo, zero_add, add_zero, hp]
  exact (norm_add_le _ _).trans (by
    nlinarith only [heo, hoe, mul_nonneg hβ (sq_nonneg (‖e‖ - ‖o‖))])

/-- Replacing a measured trace by a smaller projected trace changes either
its Hermitian or its conjugation-twisted quadratic pressure by a controlled
error. The map J may be the identity or pointwise complex conjugation. -/
theorem axialTransfer_pressure_bound_of_projection (A : H →L[𝕜] H)
    (J : H → H) (hJ : Isometry J) (hJ₀ : J 0 = 0) {g t : H} {β : ℝ}
    (hβ : 0 ≤ β) (ht : ‖t‖ ≤ ‖g‖)
    (hmode : ‖inner 𝕜 (J t) (A t)‖ ≤ β * ‖t‖ ^ 2) :
    ‖inner 𝕜 (J g) (A g)‖ ≤ β * ‖g‖ ^ 2 + 2 * ‖A‖ * ‖g‖ * ‖g - t‖ := by
  have hnorm (x : H) : ‖J x‖ = ‖x‖ := by
    simpa [dist_eq_norm, hJ₀] using hJ.dist_eq x 0
  have hdiff : ‖J g - J t‖ = ‖g - t‖ := by
    simpa only [dist_eq_norm] using hJ.dist_eq g t
  have hid : inner 𝕜 (J g) (A g) =
      inner 𝕜 (J t) (A t) + inner 𝕜 (J g - J t) (A g) + inner 𝕜 (J t) (A (g - t)) := by
    rw [map_sub, inner_sub_left, inner_sub_right]
    ring
  have hfirst : ‖inner 𝕜 (J g - J t) (A g)‖ ≤ ‖g - t‖ * (‖A‖ * ‖g‖) := by
    rw [← hdiff]
    exact (norm_inner_le_norm _ _).trans (mul_le_mul_of_nonneg_left (A.le_opNorm _) (norm_nonneg _))
  have hsecond : ‖inner 𝕜 (J t) (A (g - t))‖ ≤ ‖g‖ * (‖A‖ * ‖g - t‖) := by
    apply (norm_inner_le_norm _ _).trans
    rw [hnorm]
    exact mul_le_mul ht (A.le_opNorm _) (norm_nonneg _) (norm_nonneg _)
  have hsmall : β * ‖t‖ ^ 2 ≤ β * ‖g‖ ^ 2 :=
    mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (norm_nonneg _) ht 2) hβ
  rw [hid]
  calc
    _ ≤ ‖inner 𝕜 (J t) (A t) + inner 𝕜 (J g - J t) (A g)‖ +
        ‖inner 𝕜 (J t) (A (g - t))‖ := norm_add_le _ _
    _ ≤ ‖inner 𝕜 (J t) (A t)‖ + ‖inner 𝕜 (J g - J t) (A g)‖ +
        ‖inner 𝕜 (J t) (A (g - t))‖ := add_le_add (norm_add_le _ _) le_rfl
    _ ≤ _ := by linarith only [hmode, hsmall, hfirst, hsecond]

/-- A pressure exceeding the compressed cap yields a lower bound on the
actual metric distance to the trace subspace. -/
theorem axialTransfer_pressure_dist_lower (T : Submodule 𝕜 H) [CompleteSpace T]
    (A : H →L[𝕜] H) (J : H → H) (hJ : Isometry J) (hJ₀ : J 0 = 0)
    (g : H) {β : ℝ} (hβ : 0 ≤ β) (hden : 0 < 2 * ‖A‖ * ‖g‖)
    (hmode : ∀ t ∈ T, ‖inner 𝕜 (J t) (A t)‖ ≤ β * ‖t‖ ^ 2) :
    max (‖inner 𝕜 (J g) (A g)‖ - β * ‖g‖ ^ 2) 0 / (2 * ‖A‖ * ‖g‖) ≤
      infDist g (T : Set H) := by
  have hp := axialTransfer_pressure_bound_of_projection A J hJ hJ₀ hβ
    (T.norm_starProjection_apply_le g) (hmode _ (T.starProjection_apply_mem g))
  rw [← dist_eq_norm, T.dist_starProjection_eq_infDist] at hp
  apply (div_le_iff₀ hden).2
  rw [max_le_iff]
  constructor
  · linarith only [hp]
  · exact mul_nonneg infDist_nonneg hden.le

end

/-- The bilinear and Hermitian mixed measurements recover all four
real pressure pairings of the two complex quadratures. -/
theorem axialTransfer_mixed_entries (a b c d : ℝ) :
    let Q : ℂ := ⟨a - d, b + c⟩
    let H : ℂ := ⟨a + d, c - b⟩
    (Q.re + H.re) / 2 = a ∧ (Q.im - H.im) / 2 = b ∧
      (Q.im + H.im) / 2 = c ∧ (H.re - Q.re) / 2 = d := by
  dsimp only
  exact ⟨by ring, by ring, by ring, by ring⟩

end InverseScattering
