module

public import Mathlib.Topology.Order.Compact
public import Mathlib.Topology.Order.Lattice
public import Mathlib.Topology.Instances.Real.Lemmas

/-! # Compact sublevel clipping

On a compact carrier, two continuous approximate inequalities can be
tightened uniformly into any relative neighborhood of their exact intersection.
-/

public section

open Set Filter Topology

set_option autoImplicit false

namespace InverseScattering

/-- Slightly enlarged simultaneous sublevels remain in a relatively open
neighborhood of the exact simultaneous zero sublevel on a compact set. -/
theorem exists_pos_common_sublevel_subset_of_isCompact
    {X : Type*} [TopologicalSpace X] {S U : Set X} {f g : X → ℝ}
    (hS : IsCompact S) (hf : ContinuousOn f S) (hg : ContinuousOn g S)
    (hU : IsOpen (Subtype.val ⁻¹' U : Set S))
    (hclip : ∀ x ∈ S, f x ≤ 0 → g x ≤ 0 → x ∈ U) :
    ∃ ε : ℝ, 0 < ε ∧ ∀ x ∈ S, f x ≤ ε → g x ≤ ε → x ∈ U := by
  let : CompactSpace S := isCompact_iff_compactSpace.mp hS
  have himage : Subtype.val '' ((Subtype.val ⁻¹' U : Set S)ᶜ) = S \ U := by
    ext x
    constructor
    · rintro ⟨z, hz, rfl⟩
      exact ⟨z.property, hz⟩
    · rintro ⟨hxS, hxU⟩
      exact ⟨⟨x, hxS⟩, hxU, rfl⟩
  have hbad : IsCompact (S \ U) := by
    rw [← himage]
    exact hU.isClosed_compl.isCompact.image continuous_subtype_val
  have hpos : ∀ x ∈ S \ U, 0 < max (f x) (g x) := by
    intro x hx
    apply lt_of_not_ge
    intro hxmax
    exact hx.2 (hclip x hx.1 ((le_max_left _ _).trans hxmax)
      ((le_max_right _ _).trans hxmax))
  obtain ⟨δ, hδ, hmargin⟩ := hbad.exists_forall_le' ((hf.sup hg).mono sdiff_subset) hpos
  refine ⟨δ / 2, half_pos hδ, ?_⟩
  intro x hx hfx hgx
  by_contra hxU
  exact (not_le_of_gt (half_lt_self hδ)) ((hmargin x ⟨hx, hxU⟩).trans (max_le hfx hgx))

/-- An ambient open target is in particular open relative to the compact carrier. -/
theorem exists_pos_common_sublevel_subset_of_isOpen
    {X : Type*} [TopologicalSpace X] {S U : Set X} {f g : X → ℝ}
    (hS : IsCompact S) (hf : ContinuousOn f S) (hg : ContinuousOn g S) (hU : IsOpen U)
    (hclip : ∀ x ∈ S, f x ≤ 0 → g x ≤ 0 → x ∈ U) :
    ∃ ε : ℝ, 0 < ε ∧ ∀ x ∈ S, f x ≤ ε → g x ≤ ε → x ∈ U :=
  exists_pos_common_sublevel_subset_of_isCompact hS hf hg
    (hU.preimage continuous_subtype_val) hclip

/-- Approximate simultaneous clipping along a sequence, or any filter,
with two tolerances tending independently to zero. -/
theorem eventually_mem_of_common_sublevel_tendsto_zero
    {X ι : Type*} [TopologicalSpace X] {S U : Set X} {f g : X → ℝ}
    {l : Filter ι} {x : ι → X} {a b : ι → ℝ}
    (hS : IsCompact S) (hf : ContinuousOn f S) (hg : ContinuousOn g S)
    (hU : IsOpen (Subtype.val ⁻¹' U : Set S))
    (hclip : ∀ y ∈ S, f y ≤ 0 → g y ≤ 0 → y ∈ U)
    (ha : Tendsto a l (𝓝 0)) (hb : Tendsto b l (𝓝 0))
    (hx : ∀ᶠ j in l, x j ∈ S ∧ f (x j) ≤ a j ∧ g (x j) ≤ b j) :
    ∀ᶠ j in l, x j ∈ U := by
  obtain ⟨ε, hε, hmargin⟩ :=
    exists_pos_common_sublevel_subset_of_isCompact hS hf hg hU hclip
  have ha' : ∀ᶠ j in l, a j < ε := ha.eventually (gt_mem_nhds hε)
  have hb' : ∀ᶠ j in l, b j < ε := hb.eventually (gt_mem_nhds hε)
  filter_upwards [hx, ha', hb'] with j hj haj hbj
  exact hmargin (x j) hj.1 (hj.2.1.trans haj.le) (hj.2.2.trans hbj.le)

end InverseScattering
