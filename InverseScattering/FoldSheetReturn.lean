module

public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Analytic.IsolatedZeros
import Mathlib.Analysis.Analytic.Linear
import Mathlib.Analysis.Analytic.Constructions
import Mathlib.Topology.Order.DenselyOrdered

/-! # Reflection and return of an analytic fold germ -/

public section

open Filter Set Topology

set_option autoImplicit false

namespace InverseScattering

/-- The analytic identity theorem turns a one-sided reflected identification
into equality of full signed germs. The side can be either open half-line
at the fold, or any punctured set accumulating there. -/
theorem foldSheet_eventuallyEq_reflection_of_side {f g : ℝ → ℂ} {side : Set ℝ}
    (hf : AnalyticAt ℝ f 0) (hg : AnalyticAt ℝ g 0)
    (h₀ : (0 : ℝ) ∉ side) [NeBot (𝓝[side] (0 : ℝ))]
    (h : f =ᶠ[𝓝[side] (0 : ℝ)] fun p => g (-p)) :
    f =ᶠ[𝓝 (0 : ℝ)] fun p => g (-p) := by
  have hg₀ : AnalyticAt ℝ (fun p => g (-p)) 0 := by
    have hn : AnalyticAt ℝ (fun p : ℝ => -p) 0 :=
      (analyticAt_id : AnalyticAt ℝ (id : ℝ → ℝ) 0).fun_neg
    exact hg.fun_comp_of_eq hn (neg_zero : -(0 : ℝ) = 0)
  have hl : 𝓝[side] (0 : ℝ) ≤ 𝓝[≠] (0 : ℝ) :=
    nhdsWithin_mono _ (fun _ hp he => h₀ (mem_singleton_iff.mp he ▸ hp))
  exact (hf.frequently_eq_iff_eventually_eq hg₀).mp (h.frequently.filter_mono hl)

/-- Applying the signed coordinate involution to both members preserves full
germ equality at the fold. -/
theorem foldSheet_eventuallyEq_reflect {f g : ℝ → ℂ}
    (h : f =ᶠ[𝓝 (0 : ℝ)] g) :
    (fun p => f (-p)) =ᶠ[𝓝 (0 : ℝ)] fun p => g (-p) := by
  have hn : Tendsto (fun p : ℝ => -p) (𝓝 (0 : ℝ)) (𝓝 (0 : ℝ)) := by
    simpa only [neg_zero] using (continuous_neg.continuousAt (x := (0 : ℝ))).tendsto
  exact h.comp_tendsto hn

/-- The germ after two consecutive sheet flips at a common simple fold
agrees with the original germ. Each identification only needs to hold
on its observed open side before continuation. -/
theorem foldSheet_return_eventuallyEq {f g h : ℝ → ℂ}
    (hf : AnalyticAt ℝ f 0) (hg : AnalyticAt ℝ g 0) (hh : AnalyticAt ℝ h 0)
    (hfg : f =ᶠ[𝓝[>] (0 : ℝ)] fun p => g (-p))
    (hgh : g =ᶠ[𝓝[<] (0 : ℝ)] fun p => h (-p)) :
    f =ᶠ[𝓝 (0 : ℝ)] h := by
  have hfg' := foldSheet_eventuallyEq_reflection_of_side hf hg (by simp) hfg
  have hgh' := foldSheet_eventuallyEq_reflection_of_side hg hh (by simp) hgh
  have hflip := foldSheet_eventuallyEq_reflect hgh'
  filter_upwards [hfg', hflip] with p h₁ h₂
  exact h₁.trans (by simpa only [neg_neg] using h₂)

end InverseScattering
