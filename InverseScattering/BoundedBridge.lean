module

public import Mathlib.Analysis.Analytic.IsolatedZeros
import Mathlib.Analysis.Analytic.Constructions
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Tactic.Linarith

/-! # Real accumulation after complex continuation

The two analytic functions represent the two possible signs of the
continued kernel along a real line. Reaching their zero sets is an input.
-/

public section

open Filter Set Topology

set_option autoImplicit false

namespace InverseScattering.BoundedBridge

/-- The signs at the successive endpoints need not coincide.
Use the identity theorem on the product of the two restrictions. -/
theorem signs {a q : ℝ} {f g : ℝ → ℂ} {x : ℕ → ℝ}
    (hf : AnalyticOnNhd ℝ f (Iio a)) (hg : AnalyticOnNhd ℝ g (Iio a))
    (hq : q < a) (ht : Tendsto x atTop (𝓝 q))
    (hne : ∀ᶠ n in atTop, x n ≠ q)
    (hz : ∀ᶠ n in atTop, f (x n) = 0 ∨ g (x n) = 0)
    (hfar : ∃ r < a, f r ≠ 0 ∧ g r ≠ 0) : False := by
  have ht' : Tendsto x atTop (𝓝[≠] q) :=
    tendsto_nhdsWithin_iff.mpr ⟨ht, by simpa using hne⟩
  have hm : AnalyticOnNhd ℝ (fun r => f r * g r) (Iio a) :=
    fun r hr => (hf r hr).mul (hg r hr)
  have hz' : ∀ᶠ n in atTop, f (x n) * g (x n) = 0 :=
    hz.mono fun _ h => mul_eq_zero.mpr h
  have hfq : ∃ᶠ r in 𝓝[≠] q, f r * g r = 0 := ht'.frequently hz'.frequently
  have h := hm.eqOn_zero_of_preconnected_of_frequently_eq_zero
    isPreconnected_Iio hq hfq
  obtain ⟨r, hr, hr₁, hr₂⟩ := hfar
  exact mul_ne_zero hr₁ hr₂ (h hr)

/-- If a characteristic circle centred t behind the pole reaches a point
of longitudinal depth u and transverse distance r, it lies in this cap. -/
theorem cap {A t u r : ℝ} (h : (u + t)^2 + r^2 ≤ A * t) :
    4 * r^2 + 4 * A * u ≤ A^2 := by
  nlinarith [sq_nonneg (2*t + 2*u - A)]

end InverseScattering.BoundedBridge
