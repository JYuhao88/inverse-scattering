module

public import Mathlib.Analysis.Convex.Star
public import Mathlib.Analysis.InnerProductSpace.LinearMap
public import Mathlib.Analysis.SpecialFunctions.Pow.Real
public import Mathlib.Topology.MetricSpace.HausdorffDistance
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-! # A segment obstruction at the waist of the explicit two-lobed wall -/

public noncomputable section

open Set
open scoped InnerProductSpace

set_option autoImplicit false

namespace InverseScattering

/-- The segment from a nonpositive-height center to a point near the upper
lobe hits the waist plane beyond its allowed horizontal section. -/
theorem exists_lobedWaist_segment {E : Type*} [AddCommGroup E] [Module ℝ E]
    (horizontal height : E →ₗ[ℝ] ℝ) {c y : E}
    (hcHorizontal : 0 ≤ horizontal c) (hcHeight : height c ≤ 0)
    (hyHorizontal : (27 / 5 : ℝ) < horizontal y)
    (hyHeightLo : (7 / 10 : ℝ) ≤ height y) (hyHeightHi : height y ≤ 9 / 10) :
    ∃ x ∈ segment ℝ c y, height x = 2 / 5 ∧ (12 / 5 : ℝ) < horizontal x := by
  let t := ((2 / 5 : ℝ) - height c) / (height y - height c)
  have hden : 0 < height y - height c := by linarith
  have htLower : (4 / 9 : ℝ) ≤ t := (le_div_iff₀ hden).mpr (by linarith)
  have ht₀ : 0 ≤ t := by linarith
  have ht₁ : t ≤ 1 := (div_le_iff₀ hden).mpr (by linarith)
  have htEq : t * (height y - height c) = (2 / 5 : ℝ) - height c :=
    div_mul_cancel₀ _ hden.ne'
  refine ⟨(1 - t) • c + t • y, ⟨1 - t, t, sub_nonneg.mpr ht₁, ht₀, by ring, rfl⟩, ?_, ?_⟩
  · simp only [map_add, map_smul, smul_eq_mul]
    linarith only [htEq]
  · simp only [map_add, map_smul, smul_eq_mul]
    calc
      _ = (4 / 9 : ℝ) * (27 / 5) := by norm_num
      _ < (4 / 9 : ℝ) * horizontal y := mul_lt_mul_of_pos_left hyHorizontal (by norm_num)
      _ ≤ t * horizontal y :=
        mul_le_mul_of_nonneg_right htLower (by linarith)
      _ ≤ _ := le_add_of_nonneg_left (mul_nonneg (sub_nonneg.mpr ht₁) hcHorizontal)

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

/-- The actual norm estimate transfers the lobe coordinate margins to any
nearby point of an enclosed star-convex set. -/
theorem lobedMeridian_upper_mark_clearance {D O : Set E} {c p e v : E}
    (hStar : StarConvex ℝ c D) (hNest : D ⊆ O)
    (he : ‖e‖ = 1) (hv : ‖v‖ = 1)
    (hcHorizontal : 0 ≤ ⟪e, c⟫_ℝ) (hcHeight : ⟪v, c⟫_ℝ ≤ 0)
    (hpHorizontal : (11 / 2 : ℝ) < ⟪e, p⟫_ℝ) (hpHeight : ⟪v, p⟫_ℝ = 4 / 5)
    (hWaist : ∀ x ∈ O, ⟪v, x⟫_ℝ = 2 / 5 → ⟪e, x⟫_ℝ ≤ 153 / 100) :
    ∀ y ∈ D, (1 / 10 : ℝ) < ‖y - p‖ := by
  intro y hy
  by_contra! hnear
  have hcoord (w : E) (hw : ‖w‖ = 1) : |⟪w, y⟫_ℝ - ⟪w, p⟫_ℝ| ≤ 1 / 10 := by
    rw [← inner_sub_right]
    exact (abs_real_inner_le_norm _ _).trans (by simpa only [hw, one_mul] using hnear)
  obtain ⟨hrLo, _⟩ := abs_le.mp (hcoord e he)
  obtain ⟨hzLo, hzHi⟩ := abs_le.mp (hcoord v hv)
  let horizontal := (innerSL ℝ e).toLinearMap
  let height := (innerSL ℝ v).toLinearMap
  have hyHorizontal : (27 / 5 : ℝ) < ⟪e, y⟫_ℝ := by linarith
  have hyHeightLo : (7 / 10 : ℝ) ≤ ⟪v, y⟫_ℝ := by linarith
  have hyHeightHi : ⟪v, y⟫_ℝ ≤ 9 / 10 := by linarith
  obtain ⟨x, hx, hxHeight, hxHorizontal⟩ :=
    exists_lobedWaist_segment horizontal height hcHorizontal hcHeight
      hyHorizontal hyHeightLo hyHeightHi
  have hW := hWaist x (hNest (hStar.segment_subset hy hx)) hxHeight
  change (12 / 5 : ℝ) < ⟪e, x⟫_ℝ at hxHorizontal
  linarith

/-- For a two-lobed wall the signs of the center's coordinates pick one of
four fixed marks. This requires neither reflection of the inner set nor
a lower bound on its size. -/
theorem lobedMeridian_four_marks_clearance {D O : Set E} {c e v : E} {R : ℝ}
    (hStar : StarConvex ℝ c D) (hNest : D ⊆ O)
    (he : ‖e‖ = 1) (hv : ‖v‖ = 1) (hOrtho : ⟪e, v⟫_ℝ = 0)
    (hR : (11 / 2 : ℝ) < R)
    (hWaist : ∀ x ∈ O, |⟪v, x⟫_ℝ| = 2 / 5 → |⟪e, x⟫_ℝ| ≤ 153 / 100) :
    ∃ e' ∈ ({e, -e} : Set E), ∃ v' ∈ ({v, -v} : Set E),
      ∀ y ∈ D, (1 / 10 : ℝ) < ‖y - (R • e' + (4 / 5 : ℝ) • v')‖ := by
  have hE : ∃ e' ∈ ({e, -e} : Set E), 0 ≤ ⟪e', c⟫_ℝ := by
    rcases le_total (0 : ℝ) ⟪e, c⟫_ℝ with h | h
    · exact ⟨e, by simp, h⟩
    · exact ⟨-e, by simp, by simpa only [inner_neg_left, neg_nonneg] using h⟩
  have hV : ∃ v' ∈ ({v, -v} : Set E), ⟪v', c⟫_ℝ ≤ 0 := by
    rcases le_total ⟪v, c⟫_ℝ (0 : ℝ) with h | h
    · exact ⟨v, by simp, h⟩
    · exact ⟨-v, by simp, by simpa only [inner_neg_left, neg_nonpos] using h⟩
  obtain ⟨e', he', hEc⟩ := hE
  obtain ⟨v', hv', hVc⟩ := hV
  refine ⟨e', he', v', hv', ?_⟩
  simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at he' hv'
  have hEnorm : ‖e'‖ = 1 := by
    rcases he' with rfl | rfl <;> simp [he]
  have hVnorm : ‖v'‖ = 1 := by
    rcases hv' with rfl | rfl <;> simp [hv]
  have hEV : ⟪e', v'⟫_ℝ = 0 := by
    rcases he' with rfl | rfl <;> rcases hv' with rfl | rfl <;> simp [hOrtho]
  have hVE : ⟪v', e'⟫_ℝ = 0 := (real_inner_comm e' v').trans hEV
  let p := R • e' + (4 / 5 : ℝ) • v'
  have hpE : ⟪e', p⟫_ℝ = R := by
    simp [p, inner_add_right, real_inner_smul_right, hEnorm, hEV]
  have hpV : ⟪v', p⟫_ℝ = (4 / 5 : ℝ) := by
    simp [p, inner_add_right, real_inner_smul_right, hVnorm, hVE]
  refine lobedMeridian_upper_mark_clearance hStar hNest hEnorm hVnorm hEc hVc
    (hpE.symm ▸ hR) hpV ?_
  intro x hx hxHeight
  have hvAbs : |⟪v, x⟫_ℝ| = 2 / 5 := by
    have heq : |⟪v, x⟫_ℝ| = |⟪v', x⟫_ℝ| := by
      rcases hv' with rfl | rfl <;> simp
    rw [heq, hxHeight, abs_of_nonneg (by norm_num)]
  have heAbs : |⟪e', x⟫_ℝ| = |⟪e, x⟫_ℝ| := by
    rcases he' with rfl | rfl <;> simp
  exact (le_abs_self _).trans (heAbs.symm ▸ hWaist x hx hvAbs)

/-- For a compact nonempty inner set, the marked point's distance from
the whole set is strictly greater than one tenth. -/
theorem lobedMeridian_four_marks_infDist {D O : Set E} {c e v : E} {R : ℝ}
    (hCompact : IsCompact D) (hNonempty : D.Nonempty)
    (hStar : StarConvex ℝ c D) (hNest : D ⊆ O)
    (he : ‖e‖ = 1) (hv : ‖v‖ = 1) (hOrtho : ⟪e, v⟫_ℝ = 0)
    (hR : (11 / 2 : ℝ) < R)
    (hWaist : ∀ x ∈ O, |⟪v, x⟫_ℝ| = 2 / 5 → |⟪e, x⟫_ℝ| ≤ 153 / 100) :
    ∃ e' ∈ ({e, -e} : Set E), ∃ v' ∈ ({v, -v} : Set E),
      (1 / 10 : ℝ) < Metric.infDist (R • e' + (4 / 5 : ℝ) • v') D := by
  obtain ⟨e', he', v', hv', hClear⟩ :=
    lobedMeridian_four_marks_clearance hStar hNest he hv hOrtho hR hWaist
  let p := R • e' + (4 / 5 : ℝ) • v'
  obtain ⟨y, hy, hMin⟩ := hCompact.exists_isMinOn hNonempty
    (continuous_const.dist continuous_id).continuousOn
  have hDist : dist p y ≤ Metric.infDist p D :=
    (Metric.le_infDist hNonempty).mpr (fun x hx => isMinOn_iff.mp hMin x hx)
  refine ⟨e', he', v', hv', lt_of_lt_of_le ?_ hDist⟩
  simpa only [dist_comm p y, dist_eq_norm] using hClear y hy

/-- The explicit polynomial base already supplies the horizontal mark
radius; the branched correction on the real wall is nonnegative. -/
theorem lobedMeridian_mark_radius_lt {q : ℝ} (hq : 0 ≤ q) :
    (11 / 2 : ℝ) <
      Real.sqrt (1 - (4 / 5 : ℝ) ^ 2) * (1 + 20 * (4 / 5 : ℝ) ^ 4 + q) := by
  rw [show (1 - (4 / 5 : ℝ) ^ 2) = (3 / 5 : ℝ) ^ 2 by norm_num,
    Real.sqrt_sq (by norm_num)]
  linarith

/-- At the waist, a correction at most one hundredth suffices for the
physical section bound. -/
theorem lobedMeridian_waist_radius_lt {q : ℝ} (hq : q ≤ 1 / 100) :
    Real.sqrt (1 - (2 / 5 : ℝ) ^ 2) * (1 + 20 * (2 / 5 : ℝ) ^ 4 + q) < 153 / 100 := by
  have hroot : Real.sqrt (1 - (2 / 5 : ℝ) ^ 2) ≤ 1 := by
    simpa only [Real.sqrt_one] using
      Real.sqrt_le_sqrt (show 1 - (2 / 5 : ℝ) ^ 2 ≤ 1 by norm_num)
  calc
    _ ≤ Real.sqrt (1 - (2 / 5 : ℝ) ^ 2) * (1 + 20 * (2 / 5 : ℝ) ^ 4 + 1 / 100) :=
      mul_le_mul_of_nonneg_left (by linarith) (Real.sqrt_nonneg _)
    _ ≤ 1 * (1 + 20 * (2 / 5 : ℝ) ^ 4 + 1 / 100) :=
      mul_le_mul_of_nonneg_right hroot (by norm_num)
    _ < _ := by norm_num

/-- The branch factor in the real meridian radius of the explicit wall. -/
@[expose] def lobedMeridianBranchFactor (z : ℝ) : ℝ :=
  ((z - 4 / 5) ^ 2 + (1 / 100000 : ℝ) ^ 2) *
    ((z + 4 / 5) ^ 2 + (1 / 100000 : ℝ) ^ 2)

/-- Both numerical bounds for the actual branched wall, with its fixed
real exponent and coefficient. -/
theorem lobedMeridian_explicit_wall_bounds :
    let F := fun z : ℝ => Real.sqrt (1 - z ^ 2) *
      (1 + 20 * z ^ 4 + lobedMeridianBranchFactor z ^ Real.sqrt 2 / 100)
    (11 / 2 : ℝ) < F (4 / 5) ∧ F (2 / 5) < 153 / 100 := by
  intro F
  have hMark : 0 ≤ lobedMeridianBranchFactor (4 / 5) := by
    norm_num [lobedMeridianBranchFactor]
  have hWaistLo : 0 ≤ lobedMeridianBranchFactor (2 / 5) := by
    norm_num [lobedMeridianBranchFactor]
  have hWaistHi : lobedMeridianBranchFactor (2 / 5) ≤ 1 := by
    norm_num [lobedMeridianBranchFactor]
  refine ⟨lobedMeridian_mark_radius_lt (div_nonneg (Real.rpow_nonneg hMark _) (by norm_num)),
    lobedMeridian_waist_radius_lt ?_⟩
  exact div_le_div_of_nonneg_right
    (Real.rpow_le_one hWaistLo hWaistHi (Real.sqrt_nonneg 2)) (by norm_num)

end InverseScattering
