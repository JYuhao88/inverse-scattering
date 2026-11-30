module

public import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Calculus.TangentCone.Real
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Forced cylindrical radial Wronskians -/

public section

open Set MeasureTheory

set_option autoImplicit false

namespace InverseScattering

/-- If `Lu=0` and `Lv=-2u` for the cylindrical radial Helmholtz operator,
then a common initial zero gives a forced Wronskian integral at every later zero of `u`. -/
theorem forced_radial_wronskian_at_zero
    {u du v dv : ℝ → ℝ} {k a b : ℝ}
    (hpos : ∀ r ∈ uIcc a b, 0 < r)
    (hu : ∀ r ∈ uIcc a b, HasDerivAt u (du r) r)
    (hv : ∀ r ∈ uIcc a b, HasDerivAt v (dv r) r)
    (hdu : ∀ r ∈ uIcc a b, HasDerivAt du (-(du r) / r - k ^ 2 * u r) r)
    (hdv : ∀ r ∈ uIcc a b,
      HasDerivAt dv (-(dv r) / r - k ^ 2 * v r - 2 * u r) r)
    (hua : u a = 0) (hva : v a = 0) (hub : u b = 0) :
    b * du b * v b = 2 * ∫ r in a..b, r * u r ^ 2 := by
  let W := fun r => r * (u r * dv r - du r * v r)
  have hW (r : ℝ) (hr : r ∈ uIcc a b) :
      HasDerivAt W (-2 * (r * u r ^ 2)) r := by
    have h := (hasDerivAt_id' r).mul
      (((hu r hr).mul (hdv r hr)).sub ((hdu r hr).mul (hv r hr)))
    convert h using 1
    simp only [Pi.sub_apply, Pi.mul_apply]
    field_simp [(hpos r hr).ne']
    ring
  have hucont := HasDerivAt.continuousOn hu
  have hc : ContinuousOn (fun r => r * u r ^ 2) (uIcc a b) :=
    continuous_id.continuousOn.mul (hucont.pow 2)
  have hI := intervalIntegral.integral_eq_sub_of_hasDerivAt hW
    ((continuousOn_const.mul hc).intervalIntegrable)
  rw [intervalIntegral.integral_const_mul] at hI
  simp only [W, hua, hva, hub, zero_mul, zero_sub] at hI
  linarith only [hI]

/-- A nonzero derivative at an endpoint certifies nonzero oriented weighted mass. -/
theorem radial_weighted_square_integral_ne_zero
    {u du : ℝ → ℝ} {a b : ℝ} (hab : a ≠ b)
    (hpos : ∀ r ∈ uIcc a b, 0 < r)
    (hu : ∀ r ∈ uIcc a b, HasDerivAt u (du r) r) (hdu : du a ≠ 0) :
    (∫ r in a..b, r * u r ^ 2) ≠ 0 := by
  have hex : ∃ r ∈ uIcc a b, u r ≠ 0 := by
    by_contra! hn
    have ha : a ∈ uIcc a b := left_mem_uIcc
    have hzero : HasDerivWithinAt u 0 (uIcc a b) a :=
      (hasDerivWithinAt_const a (uIcc a b) (0 : ℝ)).congr_of_mem hn ha
    have huniq := uniqueDiffOn_uIcc hab a ha
    exact hdu (((hu a ha).hasDerivWithinAt.derivWithin huniq).symm.trans
      (hzero.derivWithin huniq))
  have hc : ContinuousOn (fun r => r * u r ^ 2) (uIcc a b) :=
    continuous_id.continuousOn.mul ((HasDerivAt.continuousOn hu).pow 2)
  have hforward {l r : ℝ} (hlr : l < r) (hs : Icc l r = uIcc a b) :
      0 < ∫ x in l..r, x * u x ^ 2 := by
    have hc' : ContinuousOn (fun r => r * u r ^ 2) (Icc l r) := hs ▸ hc
    have h := intervalIntegral.integral_lt_integral_of_continuousOn_of_le_of_exists_lt
      hlr (f := fun _ => 0) continuousOn_const hc'
      (fun x hx => mul_nonneg (hpos x (hs ▸ Ioc_subset_Icc_self hx)).le (sq_nonneg _))
      (by
        obtain ⟨x, hx, hux⟩ := hex
        exact ⟨x, hs ▸ hx, mul_pos (hpos x hx) (sq_pos_of_ne_zero hux)⟩)
    simpa only [intervalIntegral.integral_zero] using h
  rcases lt_or_gt_of_ne hab with h | h
  · exact (hforward h (uIcc_of_le h.le).symm).ne'
  · rw [intervalIntegral.integral_symm b a]
    exact neg_ne_zero.mpr (hforward h (uIcc_of_ge h.le).symm).ne'

/-- The exact forced radial model cannot have common zeros for a second radius
when its first field has a nonzero initial derivative. -/
theorem not_common_radial_zero_of_forced_wronskian
    {u du v dv : ℝ → ℝ} {k a b : ℝ}
    (hpos : ∀ r ∈ uIcc a b, 0 < r)
    (hu : ∀ r ∈ uIcc a b, HasDerivAt u (du r) r)
    (hv : ∀ r ∈ uIcc a b, HasDerivAt v (dv r) r)
    (hdu : ∀ r ∈ uIcc a b, HasDerivAt du (-(du r) / r - k ^ 2 * u r) r)
    (hdv : ∀ r ∈ uIcc a b,
      HasDerivAt dv (-(dv r) / r - k ^ 2 * v r - 2 * u r) r)
    (hua : u a = 0) (hva : v a = 0) (hub : u b = 0)
    (hab : a ≠ b) (hDerivative : du a ≠ 0) : v b ≠ 0 := by
  intro hvb
  have he := forced_radial_wronskian_at_zero hpos hu hv hdu hdv hua hva hub
  rw [hvb, mul_zero] at he
  exact (mul_ne_zero two_ne_zero
    (radial_weighted_square_integral_ne_zero hab hpos hu hDerivative)) he.symm

end InverseScattering
