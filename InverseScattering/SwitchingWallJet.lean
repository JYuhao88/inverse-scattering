module

public import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus

/-! # Normalized integrals on a switching thin wall interval -/

public section

open Filter MeasureTheory Set
open scoped Interval Topology

set_option autoImplicit false

namespace InverseScattering

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]

/-- The integral divided by the signed interval length. Swapping the
endpoints changes the signs of both the integral and the divisor. -/
@[expose] noncomputable def wallIntervalAverage (f : ℝ → E) (a b : ℝ) : E :=
  (b - a)⁻¹ • ∫ x in a..b, f x

/-- Uniform pointwise control passes to the normalized integral without
a loss depending on how small the interval is or how it is oriented. -/
theorem norm_wallIntervalAverage_sub_le {f : ℝ → E} {a b ε : ℝ} {p : E}
    (hne : a ≠ b) (hint : IntervalIntegrable f volume a b)
    (hError : ∀ x ∈ uIcc a b, ‖f x - p‖ ≤ ε) :
    ‖wallIntervalAverage f a b - p‖ ≤ ε := by
  have hlen : b - a ≠ 0 := sub_ne_zero.mpr hne.symm
  have hAbs : |b - a| ≠ 0 := abs_ne_zero.mpr hlen
  have hInt : ‖∫ x in a..b, f x - p‖ ≤ ε * |b - a| :=
    intervalIntegral.norm_integral_le_of_norm_le_const
      (fun x hx => hError x (uIoc_subset_uIcc hx))
  have hAvg : wallIntervalAverage f a b - p =
      (b - a)⁻¹ • ∫ x in a..b, f x - p := by
    rw [wallIntervalAverage,
      intervalIntegral.integral_sub hint intervalIntegrable_const,
      intervalIntegral.integral_const, smul_sub, smul_smul, inv_mul_cancel₀ hlen, one_smul]
  rw [hAvg, norm_smul, Real.norm_eq_abs, abs_inv]
  calc
    _ ≤ |b - a|⁻¹ * (ε * |b - a|) :=
      mul_le_mul_of_nonneg_left hInt (inv_nonneg.mpr (abs_nonneg _))
    _ = ε := by rw [← mul_assoc, mul_comm |b - a|⁻¹ ε, mul_assoc, inv_mul_cancel₀ hAbs, mul_one]

/-- Data of the branch in whose exterior the thin interval is available. -/
structure ZeroWallIntervalJet (f : ℝ → E) (a b : ℝ) (p : E) (ε : ℝ) : Prop where
  integrable : IntervalIntegrable f volume a b
  integral_zero : (∫ x in a..b, f x) = 0
  error : ∀ x ∈ uIcc a b, ‖f x - p‖ ≤ ε

/-- Equal endpoint values of one wall field give a zero integral of that
field's derivative. Either endpoint can be higher. -/
theorem ZeroWallIntervalJet.of_eq_endpoints
    {u f : ℝ → E} {a b ε : ℝ} {p : E}
    (hCont : ContinuousOn u (uIcc a b))
    (hDeriv : ∀ x ∈ Ioo (min a b) (max a b), HasDerivAt u (f x) x)
    (hInt : IntervalIntegrable f volume a b)
    (hEqual : u a = u b)
    (hError : ∀ x ∈ uIcc a b, ‖f x - p‖ ≤ ε) :
    ZeroWallIntervalJet f a b p ε := by
  refine ⟨hInt, ?_, hError⟩
  rw [intervalIntegral.integral_eq_sub_of_hasDeriv_right hCont
      (fun x hx => (hDeriv x hx).hasDerivWithinAt) hInt, hEqual, sub_self]

/-- A vanishing integral on a nondegenerate interval bounds its candidate
derivative limit by the uniform error alone. -/
theorem ZeroWallIntervalJet.norm_le
    {f : ℝ → E} {a b ε : ℝ} {p : E}
    (h : ZeroWallIntervalJet f a b p ε) (hne : a ≠ b) :
    ‖p‖ ≤ ε := by
  have hAvg := norm_wallIntervalAverage_sub_le hne h.integrable h.error
  simpa only [wallIntervalAverage, h.integral_zero, smul_zero, zero_sub, norm_neg] using hAvg

/-- At each index either branch may give the zero integral, with no
restriction on how often it switches. Both branches use the same proposed
derivative limit, and only the chosen branch needs to be integrable or
controlled on that index's interval. -/
theorem eq_zero_of_switching_wall_integrals
    {ι : Type*} {l : Filter ι} [l.NeBot] {a b ε : ι → ℝ}
    {f g : ι → ℝ → E} {p : E}
    (hErr : Tendsto ε l (𝓝 0))
    (hNondegenerate : ∀ᶠ i in l, a i ≠ b i)
    (hSwitch : ∀ᶠ i in l,
      ZeroWallIntervalJet (f i) (a i) (b i) p (ε i) ∨
      ZeroWallIntervalJet (g i) (a i) (b i) p (ε i)) :
    p = 0 := by
  have hBound : ∀ᶠ i in l, ‖p‖ ≤ ε i := by
    filter_upwards [hNondegenerate, hSwitch] with i hne h
    exact h.elim (fun hf => hf.norm_le hne) (fun hg => hg.norm_le hne)
  exact norm_le_zero_iff.mp (le_of_tendsto_of_tendsto tendsto_const_nhds hErr hBound)

end InverseScattering
