module

public import Mathlib.Order.ConditionallyCompleteLattice.Indexed
public import Mathlib.Algebra.Order.Archimedean.Real.Basic
public import Mathlib.Order.Interval.Set.UnorderedInterval
public import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Tactic.Linarith

/-! # The lower ordinate needed by future meridian segments -/

public noncomputable section

open Set Filter Topology

set_option autoImplicit false

namespace InverseScattering

/-- Lowest wall ordinate on the remaining imaginary-height ray. -/
@[expose] def futureMeridianFloor (F : ℝ → ℝ) (h : ℝ) : ℝ :=
  sInf ((fun t => F t + t) '' Ici h)

private theorem futureMeridianFloor_bddBelow {F : ℝ → ℝ} {h : ℝ}
    (hF : ∀ t ≥ h, 0 ≤ F t) : BddBelow ((fun t => F t + t) '' Ici h) := by
  refine ⟨h, ?_⟩
  rintro _ ⟨t, ht, rfl⟩
  exact ht.trans (le_add_of_nonneg_left (hF t ht))

theorem le_futureMeridianFloor {F : ℝ → ℝ} {h : ℝ}
    (hF : ∀ t ≥ h, 0 ≤ F t) : h ≤ futureMeridianFloor F h := by
  apply le_csInf ((nonempty_Ici : (Ici h).Nonempty).image _)
  rintro _ ⟨t, ht, rfl⟩
  exact ht.trans (le_add_of_nonneg_left (hF t ht))

theorem futureMeridianFloor_le_ordinate {F : ℝ → ℝ} {h t : ℝ}
    (hF : ∀ s ≥ h, 0 ≤ F s) (ht : h ≤ t) :
    futureMeridianFloor F h ≤ F t + t :=
  csInf_le (futureMeridianFloor_bddBelow hF) (mem_image_of_mem _ ht)

theorem futureMeridianFloor_le_future {F : ℝ → ℝ} {h u : ℝ}
    (hF : ∀ t ≥ h, 0 ≤ F t) (hu : h ≤ u) :
    futureMeridianFloor F h ≤ futureMeridianFloor F u := by
  apply le_csInf ((nonempty_Ici : (Ici u).Nonempty).image _)
  rintro _ ⟨t, ht, rfl⟩
  exact futureMeridianFloor_le_ordinate hF (hu.trans ht)

/-- The ordinate rise of the future floor is at most the one-sided
oscillation of the wall on the removed interval. This also handles a
minimum attained after that interval. -/
theorem futureMeridianFloor_sub_le_oscillation {F : ℝ → ℝ} {h u D : ℝ}
    (hF : ∀ t ≥ h, 0 ≤ F t) (hu : h ≤ u)
    (hOsc : ∀ t ∈ Icc h u, F u + u - (F t + t) ≤ D) :
    futureMeridianFloor F u - futureMeridianFloor F h ≤ D := by
  have hD : 0 ≤ D := by simpa using hOsc u (right_mem_Icc.mpr hu)
  have hFu : ∀ t ≥ u, 0 ≤ F t := fun t ht => hF t (hu.trans ht)
  suffices hbound : futureMeridianFloor F u - D ≤ futureMeridianFloor F h by linarith
  apply le_csInf ((nonempty_Ici : (Ici h).Nonempty).image _)
  rintro _ ⟨t, ht, rfl⟩
  rcases le_total t u with htu | hut
  · linarith only [hOsc t ⟨ht, htu⟩, futureMeridianFloor_le_ordinate hFu le_rfl]
  · linarith only [futureMeridianFloor_le_ordinate hFu hut, hD]

/-- Even when the vertical integral is reversed, each point in that integral
lies above every earlier floor and stays away from the pole x + y = 0 by
at least the earlier wall radius. -/
theorem futureMeridianFloor_signed_step {F : ℝ → ℝ} {s h y t : ℝ}
    (hF : ∀ z ≥ s, 0 ≤ F z) (hs : s ≤ h) (hy : futureMeridianFloor F h ≤ y)
    (ht : t ∈ uIcc (F h + h) y) :
    futureMeridianFloor F s ≤ t ∧ F s ≤ (F s - s) + t := by
  have hwall := futureMeridianFloor_le_ordinate hF hs
  have hfloor := (futureMeridianFloor_le_future hF hs).trans hy
  have hle := (le_min hwall hfloor).trans ht.1
  exact ⟨hle, by linarith only [hle, le_futureMeridianFloor hF]⟩

/-- A wall whose ordinate reaches the obstruction level must first
pass strictly to the left of that abscissa on a compact prefix whose
entire ordinate stays above the obstruction. -/
theorem meridian_abscissa_passes_before_ordinate {F : ℝ → ℝ} {a H : ℝ}
    (hF : Continuous F) (hH : 0 ≤ H) (hE : a < F 0) (hdip : F H + H ≤ a) :
    ∃ s ∈ Ioo 0 H, F s - s < a ∧ ∀ t ∈ Icc 0 s, a < F t + t := by
  let S := Icc 0 H ∩ {t : ℝ | F t + t ≤ a}
  have hcompact : IsCompact S :=
    isCompact_Icc.inter_right (isClosed_le (hF.add continuous_id) continuous_const)
  obtain ⟨u, hu, hfirst⟩ := hcompact.exists_isLeast ⟨H, right_mem_Icc.mpr hH, hdip⟩
  have huH : u ≤ H := hu.1.2
  have hu₀ : 0 < u := by
    refine lt_of_le_of_ne hu.1.1 ?_
    intro he
    have hle : F u + u ≤ a := hu.2
    rw [← he, add_zero] at hle
    exact (not_lt_of_ge hle) hE
  have hleft : F u - u < a := by linarith only [hu₀, (show F u + u ≤ a from hu.2)]
  have hnear : ∀ᶠ s in 𝓝[<] u, F s - s < a :=
    ((hF.sub continuous_id).continuousAt.eventually (gt_mem_nhds hleft)).filter_mono
      nhdsWithin_le_nhds
  have hnearp : ∀ᶠ s in 𝓝[<] u, 0 < s :=
    (lt_mem_nhds hu₀).filter_mono nhdsWithin_le_nhds
  obtain ⟨s, hs, hs₀, hsu⟩ := (hnear.and (hnearp.and self_mem_nhdsWithin)).exists
  have hsu' : s < u := hsu
  refine ⟨s, ⟨hs₀, hsu'.trans_le huH⟩, hs, ?_⟩
  intro t ht
  by_contra! hle
  have htS : t ∈ S := ⟨⟨ht.1, ht.2.trans (hsu'.le.trans huH)⟩, hle⟩
  exact (not_le_of_gt (ht.2.trans_lt hsu')) (hfirst htS)

end InverseScattering
