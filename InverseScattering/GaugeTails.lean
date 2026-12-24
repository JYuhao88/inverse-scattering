module

public import Mathlib.MeasureTheory.Integral.Bochner.Set

/-! Upper tail integrals preserve the triangle inequality even when the
maximizing events depend on the vector. In the geometric application each
sample gives a convex gauge, and the event is a prescribed upper quantile. -/

public section
set_option autoImplicit false
open MeasureTheory

namespace InverseScattering.GaugeTails

variable {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω} [IsFiniteMeasure μ]

theorem upperTailMax {f : Ω → ℝ} (hf : Integrable f μ)
    {s t : Set Ω} (hs : MeasurableSet s) (ht : MeasurableSet t)
    (hmass : μ.real s = μ.real t) (c : ℝ)
    (hcut : ∀ x, x ∈ t ↔ c ≤ f x) :
    (∫ x in s, f x ∂μ) ≤ ∫ x in t, f x ∂μ := by
  have hc : Integrable (fun _ : Ω => c) μ := integrable_const c
  have hi : Integrable (fun x => f x - c) μ := hf.sub hc
  have hp : s.indicator (fun x => f x - c) ≤ t.indicator (fun x => f x - c) := by
    intro x
    by_cases hx : x ∈ t
    · have hle := (hcut x).mp hx
      by_cases hy : x ∈ s
      · simp [Set.indicator_of_mem, hx, hy]
      · simpa [hx, hy] using sub_nonneg.mpr hle
    · have hle : f x < c := lt_of_not_ge (fun h => hx ((hcut x).mpr h))
      by_cases hy : x ∈ s
      · simpa [hx, hy] using sub_nonpos.mpr hle.le
      · simp [hx, hy]
  have h := integral_mono (hi.indicator hs) (hi.indicator ht) hp
  rw [integral_indicator hs, integral_indicator ht,
      integral_sub hf.integrableOn hc.integrableOn,
      integral_sub hf.integrableOn hc.integrableOn,
      setIntegral_const, setIntegral_const, hmass] at h
  rw [sub_le_sub_iff_right] at h
  exact h

theorem subadditive {f g h : Ω → ℝ}
    (hf : Integrable f μ) (hg : Integrable g μ) (hh : Integrable h μ)
    (htri : ∀ x, f x ≤ g x + h x)
    {s p q : Set Ω} (hs : MeasurableSet s) (hp : MeasurableSet p) (hq : MeasurableSet q)
    (hsp : μ.real s = μ.real p) (hsq : μ.real s = μ.real q)
    (a b : ℝ) (hpa : ∀ x, x ∈ p ↔ a ≤ g x) (hqb : ∀ x, x ∈ q ↔ b ≤ h x) :
    (∫ x in s, f x ∂μ) ≤ (∫ x in p, g x ∂μ) + ∫ x in q, h x ∂μ := by
  have hmono : (∫ x in s, f x ∂μ) ≤ ∫ x in s, g x + h x ∂μ :=
    integral_mono hf.integrableOn (hg.integrableOn.add hh.integrableOn) htri
  rw [integral_add hg.integrableOn hh.integrableOn] at hmono
  exact hmono.trans (add_le_add (upperTailMax hg hs hp hsp a hpa)
    (upperTailMax hh hs hq hsq b hqb))

end InverseScattering.GaugeTails
