module

public import Mathlib.Analysis.Convex.Star
public import Mathlib.Analysis.InnerProductSpace.LinearMap
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-! # Waist clearance for two successive record lobes -/

public noncomputable section

open Set
open scoped InnerProductSpace

set_option autoImplicit false

namespace InverseScattering

/-- A segment to a high-horizontal-coordinate point on the far side of
a waist crosses its plane with horizontal coordinate exceeding (3/25). -/
theorem exists_recordLobe_waist_segment {E : Type*} [AddCommGroup E] [Module ℝ E]
    (horizontal height : E →ₗ[ℝ] ℝ) {c y : E} {w : ℝ}
    (hcHorizontal : 0 ≤ horizontal c) (hyHorizontal : 3 ≤ horizontal y)
    (hc : height c + 1 / 10 ≤ w) (hy : w ≤ height y)
    (hSpan : height y - height c < 5 / 2) :
    ∃ x ∈ segment ℝ c y, height x = w ∧ (3 / 25 : ℝ) < horizontal x := by
  let t := (w - height c) / (height y - height c)
  have hden : 0 < height y - height c := by linarith
  have htLower : (1 / 25 : ℝ) < t := (lt_div_iff₀ hden).mpr (by linarith)
  have ht₀ : 0 ≤ t := by linarith
  have ht₁ : t ≤ 1 := (div_le_iff₀ hden).mpr (by linarith)
  have htEq : t * (height y - height c) = w - height c := div_mul_cancel₀ _ hden.ne'
  refine ⟨(1 - t) • c + t • y, ⟨1 - t, t, sub_nonneg.mpr ht₁, ht₀, by ring, rfl⟩, ?_, ?_⟩
  · simp only [map_add, map_smul, smul_eq_mul]
    linarith only [htEq]
  · simp only [map_add, map_smul, smul_eq_mul]
    calc
      (3 / 25 : ℝ) = (1 / 25 : ℝ) * 3 := by norm_num
      _ < t * 3 := mul_lt_mul_of_pos_right htLower (by norm_num)
      _ ≤ t * horizontal y := mul_le_mul_of_nonneg_left hyHorizontal ht₀
      _ ≤ (1 - t) * horizontal c + t * horizontal y :=
        le_add_of_nonneg_left (mul_nonneg (sub_nonneg.mpr ht₁) hcHorizontal)

/-- If the center is at or above the splitting height, the lower record
lobe is inaccessible beyond the stated horizontal threshold. -/
theorem recordLobe_lowerPeak_excluded {E : Type*} [AddCommGroup E] [Module ℝ E]
    (horizontal height : E →ₗ[ℝ] ℝ) {D O : Set E} {c y : E}
    (hStar : StarConvex ℝ c D) (hNest : D ⊆ O)
    (hcHorizontal : 0 ≤ horizontal c)
    (hc : -(3 / 5 : ℝ) ≤ height c) (hcTop : height c ≤ 11 / 10)
    (hWaist : ∀ x ∈ O, height x = -(7 / 10 : ℝ) → horizontal x ≤ 3 / 100)
    (hy : y ∈ D) (hyHorizontal : 3 ≤ horizontal y)
    (hyHeight : height y ∈ Icc (-(9 / 10 : ℝ)) (-(7 / 10 : ℝ))) : False := by
  obtain ⟨x, hx, hxHeight, hxHorizontal⟩ :=
    exists_recordLobe_waist_segment horizontal (-height) (w := 7 / 10) hcHorizontal hyHorizontal
      (by change -height c + 1 / 10 ≤ 7 / 10; linarith)
      (by change (7 / 10 : ℝ) ≤ -height y; linarith only [hyHeight.2])
      (by change -height y - -height c < (5 / 2 : ℝ); linarith only [hcTop, hyHeight.1])
  have hxHeight' : height x = -(7 / 10 : ℝ) := by
    change -height x = 7 / 10 at hxHeight
    linarith
  have hsmall := hWaist x (hNest (hStar.segment_subset hy hx)) hxHeight'
  linarith

/-- If the center is at or below the splitting height, the next record
lobe is inaccessible beyond the stated horizontal threshold. -/
theorem recordLobe_nextPeak_excluded {E : Type*} [AddCommGroup E] [Module ℝ E]
    (horizontal height : E →ₗ[ℝ] ℝ) {D O : Set E} {c y : E}
    (hStar : StarConvex ℝ c D) (hNest : D ⊆ O)
    (hcHorizontal : 0 ≤ horizontal c)
    (hc : height c ≤ -(3 / 5 : ℝ)) (hcBottom : -(11 / 10 : ℝ) ≤ height c)
    (hWaist : ∀ x ∈ O, height x = -(1 / 2 : ℝ) → horizontal x ≤ 3 / 100)
    (hy : y ∈ D) (hyHorizontal : 3 ≤ horizontal y)
    (hyHeight : height y ∈ Icc (-(1 / 2 : ℝ)) (-(3 / 10 : ℝ))) : False := by
  obtain ⟨x, hx, hxHeight, hxHorizontal⟩ :=
    exists_recordLobe_waist_segment horizontal height (w := -(1 / 2 : ℝ)) hcHorizontal
      hyHorizontal (by linarith) hyHeight.1 (by linarith only [hyHeight.2, hcBottom])
  have hsmall := hWaist x (hNest (hStar.segment_subset hy hx)) hxHeight
  linarith

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

/-- The backward axial half-line preserves the horizontal coordinate.
A ball about any point on it has the two displayed coordinate bounds. -/
theorem recordLobe_coordinates_of_near_axial_ray {e d p y : E} {t ε : ℝ}
    (he : ‖e‖ = 1) (hd : ‖d‖ = 1) (hed : ⟪e, d⟫_ℝ = 0)
    (ht : 0 ≤ t) (hnear : ‖y - (p - t • d)‖ ≤ ε) :
    ⟪e, p⟫_ℝ - ε ≤ ⟪e, y⟫_ℝ ∧ ⟪d, y⟫_ℝ ≤ ⟪d, p⟫_ℝ + ε := by
  have hcoord (w : E) (hw : ‖w‖ = 1) :
      |⟪w, y⟫_ℝ - ⟪w, p - t • d⟫_ℝ| ≤ ε := by
    rw [← inner_sub_right]
    exact (abs_real_inner_le_norm _ _).trans (by simpa only [hw, one_mul] using hnear)
  have hhor : ⟪e, p - t • d⟫_ℝ = ⟪e, p⟫_ℝ := by
    rw [inner_sub_right, real_inner_smul_right, hed, mul_zero, sub_zero]
  have hvert : ⟪d, p - t • d⟫_ℝ = ⟪d, p⟫_ℝ - t := by
    simp [inner_sub_right, real_inner_smul_right, hd]
  have hlo := (abs_le.mp (hcoord e he)).1
  have hhi := (abs_le.mp (hcoord d hd)).2
  rw [hhor] at hlo
  rw [hvert] at hhi
  exact ⟨by linarith only [hlo], by linarith only [hhi, ht]⟩

/-- Quantitative record-cap hypotheses place every possible point close
to each backward ray in its protected height window. One of the two rays
then has uniform clearance from the entire inner star-shaped set. -/
theorem recordLobe_exists_axial_ray_clearance {D O : Set E} {c e d p₁ p₂ : E} {ε : ℝ}
    (hStar : StarConvex ℝ c D) (hNest : D ⊆ O)
    (he : ‖e‖ = 1) (hd : ‖d‖ = 1) (hed : ⟪e, d⟫_ℝ = 0)
    (hcHorizontal : 0 ≤ ⟪e, c⟫_ℝ)
    (hcHeight : ⟪d, c⟫_ℝ ∈ Icc (-(11 / 10 : ℝ)) (11 / 10))
    (hp₁ : 3 ≤ ⟪e, p₁⟫_ℝ - ε) (hp₂ : 3 ≤ ⟪e, p₂⟫_ℝ - ε)
    (hWaist₁ : ∀ x ∈ O, ⟪d, x⟫_ℝ = -(7 / 10 : ℝ) → ⟪e, x⟫_ℝ ≤ 3 / 100)
    (hWaist₂ : ∀ x ∈ O, ⟪d, x⟫_ℝ = -(1 / 2 : ℝ) → ⟪e, x⟫_ℝ ≤ 3 / 100)
    (hCap₁ : ∀ y ∈ O, ⟪e, p₁⟫_ℝ - ε ≤ ⟪e, y⟫_ℝ → ⟪d, y⟫_ℝ ≤ ⟪d, p₁⟫_ℝ + ε →
      ⟪d, y⟫_ℝ ∈ Icc (-(9 / 10 : ℝ)) (-(7 / 10 : ℝ)))
    (hCap₂ : ∀ y ∈ O, ⟪e, p₂⟫_ℝ - ε ≤ ⟪e, y⟫_ℝ → ⟪d, y⟫_ℝ ≤ ⟪d, p₂⟫_ℝ + ε →
      ⟪d, y⟫_ℝ ∈ Icc (-(1 / 2 : ℝ)) (-(3 / 10 : ℝ))) :
    ∃ p ∈ ({p₁, p₂} : Set E), ∀ (t : ℝ), 0 ≤ t → ∀ y ∈ D, ε < ‖y - (p - t • d)‖ := by
  let horizontal := (innerSL ℝ e).toLinearMap
  let height := (innerSL ℝ d).toLinearMap
  rcases le_total (-(3 / 5 : ℝ)) ⟪d, c⟫_ℝ with hc | hc
  · refine ⟨p₁, by simp, fun t ht y hy => lt_of_not_ge fun hnear => ?_⟩
    obtain ⟨hh, hz⟩ :=
      recordLobe_coordinates_of_near_axial_ray (p := p₁) (y := y) (t := t) (ε := ε)
        he hd hed ht hnear
    exact recordLobe_lowerPeak_excluded horizontal height hStar hNest hcHorizontal hc hcHeight.2
      hWaist₁ hy (hp₁.trans hh) (hCap₁ y (hNest hy) hh hz)
  · refine ⟨p₂, by simp, fun t ht y hy => lt_of_not_ge fun hnear => ?_⟩
    obtain ⟨hh, hz⟩ :=
      recordLobe_coordinates_of_near_axial_ray (p := p₂) (y := y) (t := t) (ε := ε)
        he hd hed ht hnear
    exact recordLobe_nextPeak_excluded horizontal height hStar hNest hcHorizontal hc hcHeight.1
      hWaist₂ hy (hp₂.trans hh) (hCap₂ y (hNest hy) hh hz)

/-- For a horizontal ray component transverse to a horizontal radial unit
vector, the squared horizontal radius grows by the squared displacement. -/
theorem recordLobe_transverse_ray_norm_sq {e dT : E} {R t : ℝ}
    (he : ‖e‖ = 1) (hed : ⟪e, dT⟫_ℝ = 0) :
    ‖R • e - t • dT‖ ^ 2 = R ^ 2 + t ^ 2 * ‖dT‖ ^ 2 := by
  simp only [norm_sub_sq_real, norm_smul, Real.norm_eq_abs, real_inner_smul_left,
    real_inner_smul_right, hed, he, mul_one, mul_zero, sub_zero, mul_pow, sq_abs]

/-- An oblique backward ray immediately leaves the radius of the
horizontal support point. -/
theorem recordLobe_radius_lt_transverse_ray_norm {e dT : E} {R t : ℝ}
    (he : ‖e‖ = 1) (hed : ⟪e, dT⟫_ℝ = 0) (ht : 0 < t) (hdT : dT ≠ 0) :
    R < ‖R • e - t • dT‖ := by
  have hsq := recordLobe_transverse_ray_norm_sq (R := R) (t := t) he hed
  have hp : 0 < t ^ 2 * ‖dT‖ ^ 2 := mul_pos (pow_pos ht _) (pow_pos (norm_pos_iff.mpr hdT) _)
  nlinarith [norm_nonneg (R • e - t • dT)]

end InverseScattering
