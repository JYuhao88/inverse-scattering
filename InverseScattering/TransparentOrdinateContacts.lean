module

public import Mathlib.Order.Interval.Set.UnorderedInterval
public import Mathlib.Topology.EMetricSpace.BoundedVariation
import Mathlib.Tactic.Linarith

/-! # Pole clearance with a reflected child ordinate arm -/

public section

open Set

set_option autoImplicit false

namespace InverseScattering

/-- A signed ordinate step may use the nonmonotone child arm before the last
return. Afterwards the future wall and the lower envelope for the step lie
on the ordinarily ordered incoming arm. Here `z` gives a future wall point
attaining the lower ordinate envelope in the atlas order. -/
theorem twoArmMeridian_pole_clearance
    {A : Type*} [LinearOrder A] {Y : A → ℝ} {wall : ℝ → A} {F : ℝ → ℝ}
    {c top u : A} {a H s h z : ℝ}
    (hF : ∀ t, 0 ≤ F t) (hproj : ∀ t, Y (wall t) = F t + t)
    (hReturn : F H + H = a) (hAbove : a ≤ Y u)
    (hTail : ∀ t ≥ H, c ≤ wall t) (hMono : MonotoneOn Y (Ici c))
    (hsh : s ≤ h) (hhz : h ≤ z) (hzw : wall z ≤ wall h) (hzt : wall z ≤ top)
    (hu : u ∈ uIcc (wall h) top) :
    F s ≤ F s - s + Y u := by
  rcases le_total s H with hs | hs
  · linarith only [hF H, hReturn, hAbove, hs]
  · have hzu : wall z ≤ u := (le_min hzw hzt).trans hu.1
    have hcz : wall z ∈ Ici c := hTail z (hs.trans (hsh.trans hhz))
    have hYu : Y (wall z) ≤ Y u := hMono hcz (hcz.trans hzu) hzu
    rw [hproj z] at hYu
    linarith only [hYu, hF z, hsh, hhz]

/-- The variation of the ordinate projection is the sum of its two arm
lengths, including a step passing through the common minimum. -/
theorem twoArmMeridian_variation
    {A : Type*} [LinearOrder A] {Y : A → ℝ} {l c r : A}
    (hlc : l ≤ c) (hcr : c ≤ r)
    (hLeft : AntitoneOn Y (Icc l c)) (hRight : MonotoneOn Y (Icc c r)) :
    eVariationOn Y (Icc l r) =
      ENNReal.ofReal (Y l - Y c) + ENNReal.ofReal (Y r - Y c) := by
  have hSplit := eVariationOn.Icc_add_Icc Y (s := (univ : Set A)) hlc hcr (mem_univ c)
  simp only [univ_inter] at hSplit
  have hNeg : MonotoneOn (fun t => -Y t) (Icc l c) :=
    fun _ ht _ hu htu => neg_le_neg (hLeft ht hu htu)
  have hNegVar : eVariationOn (fun t => -Y t) (Icc l c) = eVariationOn Y (Icc l c) := by
    have hdist (x y : ℝ) : edist (-x) (-y) = edist x y := by
      rw [edist_dist, edist_dist, Real.dist_eq, Real.dist_eq, neg_sub_neg, abs_sub_comm y x]
    simp only [eVariationOn, hdist]
  have hL := hNeg.eVariationOn_eq (left_mem_Icc.mpr hlc) (right_mem_Icc.mpr hlc)
  have hR := hRight.eVariationOn_eq (left_mem_Icc.mpr hcr) (right_mem_Icc.mpr hcr)
  rw [inter_self, hNegVar, neg_sub_neg] at hL
  rw [inter_self] at hR
  rw [← hSplit, hL, hR]

end InverseScattering
