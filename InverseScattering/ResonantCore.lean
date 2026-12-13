module

public import Mathlib.Analysis.InnerProductSpace.Projection.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Energy after removing a resonant subspace

These Hilbert space and scalar steps are independent of the geometry.
The trace, compactness, and outgoing layer results are paper arguments.
-/

public section
open scoped InnerProductSpace
set_option autoImplicit false

namespace InverseScattering

/-- Real part of the weak energy paired with the removed modes.
The sign of the defect includes the case of a null mode. -/
theorem resonant_core_split {E : Type*} [AddCommGroup E] [Module ℝ E]
    (B : E →ₗ[ℝ] E →ₗ[ℝ] ℝ) (u a : E)
    (h : B u a = 0) (h' : B a u = 0) (ha : B a a ≤ 0) :
    B (u - a) (u - a) + (-B a a) = B u u ∧ 0 ≤ -B a a := by
  refine ⟨?_, neg_nonneg.mpr ha⟩
  simp only [map_sub, LinearMap.sub_apply, h, h']
  ring

/-- Cutting a vector orthogonal to the low eigenspace only puts the
cutoff error back in that space. -/
theorem resonant_cutoff_leak {𝕜 E : Type*} [RCLike 𝕜]
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    (P : Submodule 𝕜 E) [P.HasOrthogonalProjection] (v y : E)
    (h : P.starProjection v = 0) :
    ‖P.starProjection y‖ ^ 2 ≤ ‖y - v‖ ^ 2 := by
  let x := y - v
  have ho : ⟪P.starProjection x, x - P.starProjection x⟫_𝕜 = 0 :=
    Submodule.inner_right_of_mem_orthogonal
      (P.orthogonalProjectionOnto x).property
      (Submodule.sub_starProjection_mem_orthogonal (K := P) x)
  have hp := norm_add_sq_eq_norm_sq_add_norm_sq_of_inner_eq_zero _ _ ho
  rw [add_sub_cancel] at hp
  have he : P.starProjection x = P.starProjection y := by
    simp only [x, map_sub, h, sub_zero]
  rw [← he]
  change ‖P.starProjection x‖ ^ 2 ≤ ‖x‖ ^ 2
  simp only [← pow_two] at hp
  linarith only [hp, sq_nonneg ‖x - P.starProjection x‖]

/-- Quantitative remainder before sending the collar errors to zero. -/
theorem resonant_core_mass (k2 gap m defect energy leak err : ℝ)
    (hg : 0 < gap) (hd : 0 ≤ defect)
    (hupper : energy + defect ≤ k2 * m + err)
    (hlower : (k2 + gap) * (m - leak) ≤ energy) :
    m ≤ (err + (k2 + gap) * leak) / gap := by
  apply (le_div_iff₀ hg).mpr
  linarith only [hd, hupper, hlower]

/-- A positive spectral separation from above suffices in the limit. -/
theorem resonant_core_vanish (k2 gap m defect energy : ℝ)
    (hg : 0 < gap) (hm : 0 ≤ m) (hd : 0 ≤ defect)
    (hu : energy + defect ≤ k2 * m)
    (hl : (k2 + gap) * m ≤ energy) :
    m = 0 ∧ defect = 0 := by
  have hmg : m * gap ≤ 0 := by linarith only [hu, hl, hd]
  have h0 : m = 0 := le_antisymm (le_of_mul_le_mul_right
    (by simpa only [zero_mul] using hmg : m * gap ≤ 0 * gap) hg) hm
  rw [h0, mul_zero] at hu hl
  exact ⟨h0, by linarith only [hu, hl, hd]⟩

/-- Energy estimate for the exponentially weighted outer cutoff. -/
theorem trapped_cutoff_absorb (gap a m strip : ℝ)
    (ha : 2 * a ^ 2 < gap) (h : gap * m ≤ strip + 2 * a ^ 2 * m) :
    m ≤ strip / (gap - 2 * a ^ 2) := by
  apply (le_div_iff₀ (sub_pos.mpr ha)).mpr
  linarith only [h]

/-- A uniform point-difference witness excludes a constant reading. -/
theorem trapped_oscillation {ι : Type*} [Fintype ι]
    (a p q : ι → ℝ) (c : ℝ)
    (ha : ∀ i, 0 ≤ a i) (hs : ∑ i, a i ≤ 1)
    (hc : c ≤ ∑ i, a i * (p i - q i)) (hc' : 0 < c) :
    ∃ i, c ≤ p i - q i := by
  by_contra hn
  have hlt : ∀ i, p i - q i < c := fun i => lt_of_not_ge (fun h => hn ⟨i, h⟩)
  by_cases hz : ∀ i, a i = 0
  · simp only [hz, zero_mul, Finset.sum_const_zero] at hc
    exact hc'.not_ge hc
  have hex : ∃ i, a i ≠ 0 := Classical.byContradiction fun h =>
    hz (fun i => Classical.byContradiction fun hi => h ⟨i, hi⟩)
  obtain ⟨j, hj⟩ := hex
  have ht : (∑ i, a i * (p i - q i)) < ∑ i, a i * c :=
    Finset.sum_lt_sum
      (fun i _ => mul_le_mul_of_nonneg_left (hlt i).le (ha i))
      ⟨j, Finset.mem_univ j, mul_lt_mul_of_pos_left (hlt j) (lt_of_le_of_ne (ha j) (Ne.symm hj))⟩
  rw [← Finset.sum_mul] at ht
  exact (lt_irrefl c) (lt_of_le_of_lt hc (lt_of_lt_of_le ht
    (by simpa using mul_le_mul_of_nonneg_right hs hc'.le)))

end InverseScattering
