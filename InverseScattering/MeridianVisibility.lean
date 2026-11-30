module

public import Mathlib.Analysis.Normed.Module.Basic
public import Mathlib.Data.Fintype.Card
public import Mathlib.LinearAlgebra.AffineSpace.AffineMap
import Mathlib.Tactic.Linarith

/-! # Visibility from two meridional waist sections -/

public noncomputable section

set_option autoImplicit false

namespace InverseScattering

/-- The transverse projection of a line, parametrized by height, is determined by
its values at two distinct heights. The formula also applies outside their interval. -/
theorem affine_height_extrapolation {E : Type*} [AddCommGroup E] [Module ℝ E]
    (f : ℝ →ᵃ[ℝ] E) {earlier near far : ℝ} (hfar : near < far) :
    let t := (near - earlier) / (far - near)
    f earlier = (1 + t) • f near + (-t) • f far := by
  dsimp only
  set t := (near - earlier) / (far - near)
  have hmul : t * (far - near) = near - earlier :=
    div_mul_cancel₀ _ (sub_ne_zero.mpr hfar.ne')
  have hline : AffineMap.lineMap near far (-t) = earlier := by
    rw [AffineMap.lineMap_apply_ring']
    linarith only [hmul]
  calc
    f earlier = f (AffineMap.lineMap near far (-t)) := congrArg f hline.symm
    _ = (1 + t) • f near + (-t) • f far := by
      rw [f.apply_lineMap, AffineMap.lineMap_apply_module, sub_neg_eq_add]

/-- If both cuts of a line lie within radius `δ`, the earlier point lies within
radius `δ(1+2t)`, where `t` is its distance to the nearer cut in units of the
distance between the cuts. -/
theorem norm_affine_height_le_of_two_waists {E : Type*}
    [NormedAddCommGroup E] [NormedSpace ℝ E] (f : ℝ →ᵃ[ℝ] E)
    {earlier near far δ : ℝ} (hearlier : earlier ≤ near) (hfar : near < far)
    (hnearNorm : ‖f near‖ ≤ δ) (hfarNorm : ‖f far‖ ≤ δ) :
    ‖f earlier‖ ≤ δ * (1 + 2 * ((near - earlier) / (far - near))) := by
  let t := (near - earlier) / (far - near)
  have ht : 0 ≤ t := div_nonneg (sub_nonneg.mpr hearlier) (sub_pos.mpr hfar).le
  have ht1 : 0 ≤ 1 + t := add_nonneg zero_le_one ht
  calc
    ‖f earlier‖ = ‖(1 + t) • f near + (-t) • f far‖ := by
      rw [affine_height_extrapolation f hfar]
    _ ≤ ‖(1 + t) • f near‖ + ‖(-t) • f far‖ := norm_add_le _ _
    _ = (1 + t) * ‖f near‖ + t * ‖f far‖ := by
      simp only [norm_smul, Real.norm_eq_abs, abs_neg, abs_of_nonneg ht, abs_of_nonneg ht1]
    _ ≤ (1 + t) * δ + t * δ :=
      add_le_add (mul_le_mul_of_nonneg_left hnearNorm ht1) (mul_le_mul_of_nonneg_left hfarNorm ht)
    _ = δ * (1 + 2 * t) := by ring

/-- A point at most five quarters of a waist spacing before the nearer waist
has transverse radius at most three and a half times the common waist bound. -/
theorem norm_affine_height_le_seven_halves_of_two_waists {E : Type*}
    [NormedAddCommGroup E] [NormedSpace ℝ E] (f : ℝ →ᵃ[ℝ] E)
    {earlier near far δ : ℝ} (hearlier : earlier ≤ near) (hfar : near < far)
    (hratio : (near - earlier) / (far - near) ≤ 5 / 4)
    (hnearNorm : ‖f near‖ ≤ δ) (hfarNorm : ‖f far‖ ≤ δ) :
    ‖f earlier‖ ≤ (7 / 2) * δ := by
  have hδ : 0 ≤ δ := (norm_nonneg _).trans hnearNorm
  have hfactor : 1 + 2 * ((near - earlier) / (far - near)) ≤ 7 / 2 := by linarith
  calc
    ‖f earlier‖ ≤ δ * (1 + 2 * ((near - earlier) / (far - near))) :=
      norm_affine_height_le_of_two_waists f hearlier hfar hnearNorm hfarNorm
    _ ≤ δ * (7 / 2) := mul_le_mul_of_nonneg_left hfactor hδ
    _ = (7 / 2) * δ := mul_comm _ _

/-- Pairwise disjoint guard-height sets force different guards for different marks.
The sets may in particular be disjoint intervals of admissible guard heights. -/
theorem card_le_guards_of_pairwise_disjoint_heights {ι G : Type*} [Fintype ι]
    (guards : Finset G) (height : G → ℝ) (allowed : ι → Set ℝ)
    (hdisjoint : Pairwise (fun i j => Disjoint (allowed i) (allowed j)))
    (hhits : ∀ i, ∃ g ∈ guards, height g ∈ allowed i) :
    Fintype.card ι ≤ guards.card := by
  classical
  choose pick hpickGuard hpickHeight using hhits
  let assigned : ι → ↥guards := fun i => ⟨pick i, hpickGuard i⟩
  have hinj : Function.Injective assigned := by
    intro i j heq
    by_contra hne
    have hguard : pick i = pick j := congrArg Subtype.val heq
    have hj : height (pick i) ∈ allowed j := hguard ▸ hpickHeight j
    exact Set.disjoint_left.mp (hdisjoint hne) (hpickHeight i) hj
  simpa only [Fintype.card_coe] using Fintype.card_le_of_injective assigned hinj

end InverseScattering
