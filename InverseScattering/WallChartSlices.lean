module

public import Mathlib.Analysis.Normed.Module.Connected
public import Mathlib.Topology.Order.IntermediateValue

/-! # Finite complex slices exclude a real wall patch -/

public section

open Set

set_option autoImplicit false

namespace InverseScattering

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- Removing a countable level cannot disconnect a real plane. Consequently
a continuous real observation on a surface chart has an uncountable fiber at
each level strictly between two of its values. -/
theorem wall_chart_level_not_countable (hDim : 1 < Module.rank ℝ E)
    {f : E → ℝ} (hf : Continuous f) {x y : E} {s : ℝ}
    (hx : f x < s) (hy : s < f y) :
    ¬ {p | f p = s}.Countable := by
  intro hCount
  have hConnected := hCount.isConnected_compl_of_one_lt_rank hDim
  have hx' : x ∈ {p | f p = s}ᶜ := hx.ne
  have hy' : y ∈ {p | f p = s}ᶜ := hy.ne'
  obtain ⟨p, hp, hfp⟩ := hConnected.isPreconnected.intermediate_value hx' hy' hf.continuousOn
    (show s ∈ Icc (f x) (f y) from ⟨hx.le, hy.le⟩)
  exact hp hfp

/-- A real linear slicing coordinate with countable fibers on a candidate
zero set rules out a parametrized surface patch there. A disk chart may be
parametrized by the whole real plane. Only the scalar observation on the
chart and injectivity of the chart enter the conclusion. -/
theorem no_wall_chart_of_countable_slices {X : Type*} [Uncountable E]
    (hDim : 1 < Module.rank ℝ E) {S : Set X} (height : X → ℝ)
    (hSlice : ∀ s, {x ∈ S | height x = s}.Countable)
    {chart : E → X} (hInjective : Function.Injective chart)
    (hContinuous : Continuous (height ∘ chart)) :
    ¬ range chart ⊆ S := by
  intro hS
  let f := height ∘ chart
  have hCount (s : ℝ) : {p | f p = s}.Countable := by
    apply ((hSlice s).preimage hInjective).mono
    intro p hp
    exact ⟨hS ⟨p, rfl⟩, hp⟩
  by_cases hc : ∀ p, f p = f 0
  · exact (not_countable_univ (α := E)) ((hCount (f 0)).mono fun p _ => hc p)
  · push Not at hc
    obtain ⟨p, hp⟩ := hc
    rcases lt_or_gt_of_ne hp with h | h
    · obtain ⟨s, hs, ht⟩ := exists_between h
      exact wall_chart_level_not_countable hDim hContinuous hs ht (hCount s)
    · obtain ⟨s, hs, ht⟩ := exists_between h
      exact wall_chart_level_not_countable hDim hContinuous hs ht (hCount s)

end InverseScattering
