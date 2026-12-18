module

public import Mathlib.Analysis.Analytic.Uniqueness
public import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Tactic.Linarith

/-! # Analytic return along a meridian whose height can reverse -/

public section

open Filter Set Topology

set_option autoImplicit false

namespace InverseScattering

/-- A common germ forces equality at the equator. Choose the separating
height near a pole of A or above all earlier heights. Neither monotonicity
of H nor continuation of A above that separating height is assumed. -/
theorem meridian_return_of_barrier {t r : ℝ} {H A B : ℝ → ℝ}
    (ht : 0 ≤ t) (hzero : H 0 = 0) (hcont : ContinuousOn H (Icc 0 t))
    (hfinal : H t < r)
    (hA : AnalyticOnNhd ℝ (A ∘ H) {s | s ∈ Icc 0 t ∧ H s ≤ r})
    (hB : AnalyticOnNhd ℝ B (Icc 0 t))
    (hbar : ∀ s ∈ Icc 0 t, H s = r → A r ≠ B s)
    (hgerm : A ∘ H =ᶠ[𝓝 t] B) : A 0 = B 0 := by
  have agree (a : ℝ) (ha : a ∈ Icc 0 t) (h : ∀ s ∈ Icc a t, H s ≤ r) :
      A (H a) = B a := by
    have hsub : Icc a t ⊆ Icc 0 t := Icc_subset_Icc ha.1 le_rfl
    have hcomp : AnalyticOnNhd ℝ (A ∘ H) (Icc a t) :=
      hA.mono fun s hs => ⟨hsub hs, h s hs⟩
    exact hcomp.eqOn_of_preconnected_of_eventuallyEq (hB.mono hsub) isPreconnected_Icc
      (right_mem_Icc.mpr ha.2) hgerm (left_mem_Icc.mpr ha.2)
  by_cases hex : (Icc 0 t ∩ H ⁻¹' ({r} : Set ℝ)).Nonempty
  · have hc : IsCompact (Icc 0 t ∩ H ⁻¹' ({r} : Set ℝ)) :=
      isCompact_Icc.of_isClosed_subset
        (hcont.preimage_isClosed_of_isClosed isClosed_Icc isClosed_singleton) inter_subset_left
    obtain ⟨a, ha, hmax⟩ := hc.exists_isGreatest hex
    have har : H a = r := ha.2
    exfalso
    apply hbar a ha.1 har
    rw [← har]
    apply agree a ha.1
    intro s hs
    by_contra! hgt
    obtain ⟨v, hv, he⟩ := intermediate_value_Icc' hs.2
      (hcont.mono (Icc_subset_Icc (ha.1.1.trans hs.1) le_rfl))
      (show r ∈ Icc (H t) (H s) from ⟨hfinal.le, hgt.le⟩)
    have hva : v ≤ a := hmax (show v ∈ Icc 0 t ∩ H ⁻¹' ({r} : Set ℝ) from
      ⟨⟨(ha.1.1.trans hs.1).trans hv.1, hv.2⟩, he⟩)
    have hsa := le_antisymm (hv.1.trans hva) hs.1
    rw [hsa, har] at hgt
    exact (lt_irrefl _ hgt)
  · have h := agree 0 (left_mem_Icc.mpr ht) (by
      intro s hs
      by_contra! hgt
      obtain ⟨v, hv, he⟩ := intermediate_value_Icc' hs.2
        (hcont.mono (Icc_subset_Icc hs.1 le_rfl))
        (show r ∈ Icc (H t) (H s) from ⟨hfinal.le, hgt.le⟩)
      exact hex ⟨v, ⟨hs.1.trans hv.1, hv.2⟩, he⟩)
    rwa [hzero] at h

end InverseScattering
