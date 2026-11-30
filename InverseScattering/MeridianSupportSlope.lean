module

public import Mathlib.Analysis.Calculus.Deriv.Comp
public import Mathlib.Analysis.Calculus.Deriv.Inverse
public import Mathlib.Analysis.Calculus.Deriv.MeanValue
public import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Tactic.Ring

/-! # Intercept differences along opposite meridian slope branches -/

public noncomputable section

set_option autoImplicit false

open Filter Set
open scoped Topology

namespace InverseScattering

/-- Difference of the two line intercepts, measured at inverse slope points with slopes
\(\tau\) and \(-\tau\). A zero is the meridian slope resonance. -/
@[expose] def meridianSupportGap (F left right : ℝ → ℝ) (τ : ℝ) : ℝ :=
  (F (left τ) - τ * left τ) - (F (right τ) + τ * right τ)

/-- The inverse-branch derivatives cancel in the derivative of the intercept difference. -/
theorem hasDerivAt_meridianSupportGap {F left right : ℝ → ℝ} {τ dl dr : ℝ}
    (hl : HasDerivAt left dl τ) (hr : HasDerivAt right dr τ)
    (hSlopeLeft : HasDerivAt F τ (left τ))
    (hSlopeRight : HasDerivAt F (-τ) (right τ)) :
    HasDerivAt (meridianSupportGap F left right) (-(left τ + right τ)) τ := by
  have hFL : HasDerivAt (fun r ↦ F (left r)) (τ * dl) τ := hSlopeLeft.comp τ hl
  have hFR : HasDerivAt (fun r ↦ F (right r)) (-τ * dr) τ := hSlopeRight.comp τ hr
  have hMulL := HasDerivAt.fun_mul (hasDerivAt_id' τ) hl
  have hMulR := HasDerivAt.fun_mul (hasDerivAt_id' τ) hr
  unfold meridianSupportGap
  convert HasDerivAt.fun_sub (HasDerivAt.fun_sub hFL hMulL)
    (HasDerivAt.fun_add hFR hMulR) using 1
  ring

/-- On an interval where the two differentiable slope branches exist and their heights have
positive sum, their intercept difference is strictly decreasing. -/
theorem strictAntiOn_meridianSupportGap {F left right : ℝ → ℝ} {I : Set ℝ}
    (hI : Convex ℝ I)
    (hl : ∀ r ∈ I, ∃ dl, HasDerivAt left dl r ∧ HasDerivAt F r (left r))
    (hr : ∀ r ∈ I, ∃ dr, HasDerivAt right dr r ∧ HasDerivAt F (-r) (right r))
    (hHeight : ∀ r ∈ I, 0 < left r + right r) :
    StrictAntiOn (meridianSupportGap F left right) I := by
  have hD (r : ℝ) (rI : r ∈ I) :
      HasDerivAt (meridianSupportGap F left right) (-(left r + right r)) r := by
    obtain ⟨dl, hdl, hFl⟩ := hl r rI
    obtain ⟨dr, hdr, hFr⟩ := hr r rI
    exact hasDerivAt_meridianSupportGap hdl hdr hFl hFr
  refine strictAntiOn_of_deriv_neg hI
    (fun r rI ↦ (hD r rI).continuousAt.continuousWithinAt) ?_
  intro r rI
  have hrI : r ∈ I := interior_subset rI
  rw [(hD r hrI).deriv]
  exact neg_lt_zero.mpr (hHeight r hrI)

/-- Continuous inverse branches of positive and negative slopes have a strictly decreasing
intercept difference whenever the meridian has nonzero second derivative on each branch. -/
theorem strictAntiOn_meridianSupportGap_of_inverseSlopes
    {F left right : ℝ → ℝ} {I : Set ℝ} (hOpen : IsOpen I) (hI : Convex ℝ I)
    (hl : ContinuousOn left I) (hr : ContinuousOn right I)
    (hSlopeLeft : ∀ r ∈ I, HasDerivAt F r (left r))
    (hSlopeRight : ∀ r ∈ I, HasDerivAt F (-r) (right r))
    (hSecondLeft : ∀ r ∈ I, ∃ d ≠ 0, HasDerivAt (deriv F) d (left r))
    (hSecondRight : ∀ r ∈ I, ∃ d ≠ 0, HasDerivAt (deriv F) d (right r))
    (hHeight : ∀ r ∈ I, 0 < left r + right r) :
    StrictAntiOn (meridianSupportGap F left right) I := by
  refine strictAntiOn_meridianSupportGap hI ?_ ?_ hHeight
  · intro r rI
    have hNhds : I ∈ 𝓝 r := hOpen.mem_nhds rI
    have hNear : ∀ᶠ z in 𝓝 r, z ∈ I := hNhds
    have hInverse : ∀ᶠ z in 𝓝 r, deriv F (left z) = z :=
      hNear.mono fun z zI ↦ (hSlopeLeft z zI).deriv
    obtain ⟨d, hd, hSecond⟩ := hSecondLeft r rI
    exact ⟨d⁻¹, HasDerivAt.of_local_left_inverse
      ((hl r rI).continuousAt hNhds) hSecond hd hInverse, hSlopeLeft r rI⟩
  · intro r rI
    have hNhds : I ∈ 𝓝 r := hOpen.mem_nhds rI
    have hNear : ∀ᶠ z in 𝓝 r, z ∈ I := hNhds
    have hInverse : ∀ᶠ z in 𝓝 r, -deriv F (right z) = z :=
      hNear.mono fun z zI ↦ by rw [(hSlopeRight z zI).deriv, neg_neg]
    obtain ⟨d, hd, hSecond⟩ := hSecondRight r rI
    exact ⟨(-d)⁻¹, HasDerivAt.of_local_left_inverse
      ((hr r rI).continuousAt hNhds) hSecond.neg (neg_ne_zero.mpr hd) hInverse,
      hSlopeRight r rI⟩

/-- The intercept of one meridian along a branch of points with the same prescribed slope. -/
private theorem hasDerivAt_meridianIntercept {F branch : ℝ → ℝ} {τ d : ℝ}
    (hBranch : HasDerivAt branch d τ) (hSlope : HasDerivAt F τ (branch τ)) :
    HasDerivAt (fun r ↦ F (branch r) - r * branch r) (-branch τ) τ := by
  have hF : HasDerivAt (fun r ↦ F (branch r)) (τ * d) τ := hSlope.comp τ hBranch
  have hMul := HasDerivAt.fun_mul (hasDerivAt_id' τ) hBranch
  convert HasDerivAt.fun_sub hF hMul using 1
  ring

/-- Intercept difference for two different meridians at the same positive slope. -/
@[expose] def meridianCommonSlopeGap (F G left right : ℝ → ℝ) (τ : ℝ) : ℝ :=
  (F (left τ) - τ * left τ) - (G (right τ) - τ * right τ)

/-- Along common-slope branches, the derivative of the intercept gap is the difference
of the two heights. -/
theorem hasDerivAt_meridianCommonSlopeGap {F G left right : ℝ → ℝ} {τ dl dr : ℝ}
    (hl : HasDerivAt left dl τ) (hr : HasDerivAt right dr τ)
    (hSlopeLeft : HasDerivAt F τ (left τ))
    (hSlopeRight : HasDerivAt G τ (right τ)) :
    HasDerivAt (meridianCommonSlopeGap F G left right) (right τ - left τ) τ := by
  unfold meridianCommonSlopeGap
  convert HasDerivAt.fun_sub (hasDerivAt_meridianIntercept hl hSlopeLeft)
    (hasDerivAt_meridianIntercept hr hSlopeRight) using 1
  ring

/-- Between two distinct slopes with equal intercept gap, the two stationary heights
agree at some intermediate slope. -/
theorem exists_eq_heights_of_meridianCommonSlopeGap_eq {F G left right : ℝ → ℝ}
    {a b : ℝ} (hab : a < b)
    (hCont : ContinuousOn (meridianCommonSlopeGap F G left right) (Icc a b))
    (hBranches : ∀ r ∈ Ioo a b, ∃ dl dr,
      HasDerivAt left dl r ∧ HasDerivAt right dr r ∧
        HasDerivAt F r (left r) ∧ HasDerivAt G r (right r))
    (hEq : meridianCommonSlopeGap F G left right a =
      meridianCommonSlopeGap F G left right b) :
    ∃ r ∈ Ioo a b, left r = right r := by
  have hD (r : ℝ) (hr : r ∈ Ioo a b) :
      HasDerivAt (meridianCommonSlopeGap F G left right) (right r - left r) r := by
    obtain ⟨dl, dr, hl, hright, hFl, hFr⟩ := hBranches r hr
    exact hasDerivAt_meridianCommonSlopeGap hl hright hFl hFr
  obtain ⟨r, hr, hZero⟩ := exists_hasDerivAt_eq_zero hab hCont hEq hD
  exact ⟨r, hr, (sub_eq_zero.mp hZero).symm⟩

end InverseScattering
