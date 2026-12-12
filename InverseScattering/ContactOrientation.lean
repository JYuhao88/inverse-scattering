module

public import Mathlib.Topology.Separation.Hausdorff

/-! # Orienting common zeros in the presence of double lifts

In a chart, A and B are the two closed sets of allowed signs.
Nonflatness excludes simultaneous limits of interiors. The analytic
finite-order argument giving this hypothesis is external.
-/

public section
open Filter Set Topology

set_option autoImplicit false

namespace InverseScattering

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- An interior sign is always available, including at a double lift. -/
theorem contactOrientation_chart {A B : Set X} (ha : IsClosed A) (hb : IsClosed B)
    (cover : ∀ x, x ∈ A ∨ x ∈ B)
    (sep : ∀ x, x ∈ closure (interior A) → x ∈ closure (interior B) → False)
    (x : X) : x ∈ interior A ∨ x ∈ interior B := by
  have h₁ : Aᶜ ⊆ interior B :=
    interior_maximal (fun y hy => (cover y).resolve_left hy) ha.isOpen_compl
  have h₂ : Bᶜ ⊆ interior A :=
    interior_maximal (fun y hy => (cover y).resolve_right hy) hb.isOpen_compl
  by_contra! h
  apply sep x
  · apply closure_mono h₂
    simpa only [closure_compl, mem_compl_iff] using h.2
  · apply closure_mono h₁
    simpa only [closure_compl, mem_compl_iff] using h.1

variable [T2Space Y] {R : X → Y → Prop}

/-- Any two continuous local choices agree at a point of overlap. -/
theorem contactOrientation_agree
    (thin : Dense {x | ∀ a b, R x a → R x b → a = b})
    {x : X} {f g : X → Y} (hf : ContinuousAt f x) (hg : ContinuousAt g x)
    (hr : ∀ᶠ y in 𝓝 x, R y (f y) ∧ R y (g y)) : f x = g x := by
  by_contra h
  have hn : ∀ᶠ y in 𝓝 x, f y ≠ g y :=
    (hf.prodMk_nhds hg) (isOpen_ne_fun continuous_fst continuous_snd |>.mem_nhds h)
  obtain ⟨y, hy, hmem⟩ := mem_closure_iff_nhds.mp (thin x) _ (hn.and hr)
  exact hy.1 (hmem _ _ hy.2.1 hy.2.2)

/-- Local sign choices glue globally, without assuming a globally indexed
pair of signs or deleting the exceptional double lifts. -/
theorem contactOrientation_global
    (thin : Dense {x | ∀ a b, R x a → R x b → a = b})
    (chart : ∀ x : X, ∃ f : X → Y,
      ∀ᶠ y in 𝓝 x, ContinuousAt f y ∧ R y (f y)) :
    ∃! F : X → Y, Continuous F ∧ ∀ x, R x (F x) := by
  choose f hf using chart
  let F : X → Y := fun x => f x x
  have hR : ∀ x, R x (F x) := fun x => (hf x).self_of_nhds.2
  have hcont : Continuous F := by
    apply continuous_iff_continuousAt.mpr
    intro x
    have he : f x =ᶠ[𝓝 x] F := by
      filter_upwards [(hf x).eventually_nhds] with y hy
      exact contactOrientation_agree (f := f x) (g := f y) thin hy.self_of_nhds.1 (hf y).self_of_nhds.1
        ((hy.mono fun _ h => h.2).and ((hf y).mono fun _ h => h.2))
    exact (hf x).self_of_nhds.1.congr he
  refine ⟨F, ⟨hcont, hR⟩, ?_⟩
  intro g hg
  funext x
  exact contactOrientation_agree thin hg.1.continuousAt hcont.continuousAt
    (Eventually.of_forall fun y => ⟨hg.2 y, hR y⟩)

end InverseScattering
