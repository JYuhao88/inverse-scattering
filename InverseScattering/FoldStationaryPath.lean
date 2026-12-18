module

public import Mathlib.Analysis.Analytic.Uniqueness
public import Mathlib.Analysis.Calculus.Deriv.Comp
public import Mathlib.Analysis.Calculus.TangentCone.Real
public import Mathlib.Topology.Order.DenselyOrdered

/-! # A nonzero analytic continuation along a path with stationary endpoint

S is the set of parameters in the fluid. G is the trace of the physical
field on the path, extended by zero. The continuation F, its nonvanishing
and its endpoint derivative are separate analytic inputs. -/

public section

set_option autoImplicit false

open Filter Set Topology

namespace InverseScattering.FoldStationaryPath

variable {F G : ℝ → ℝ} {S : Set ℝ}

/-- Equality of germs cannot be lost through a first encounter with a zero. -/
theorem no_first_contact (hs : IsOpen S) (hstart : 0 ∈ S)
    (hF : AnalyticOnNhd ℝ F (Icc 0 1))
    (hG : AnalyticOnNhd ℝ G (Icc 0 1 ∩ S))
    (hc : ContinuousOn G (Icc 0 1))
    (hz : ∀ t ∈ Icc (0 : ℝ) 1, t ∉ S → G t = 0)
    (hn : ∀ t ∈ Ioc (0 : ℝ) 1, F t ≠ 0)
    (he : F =ᶠ[𝓝 0] G) : Icc 0 1 ⊆ S ∧ EqOn F G (Icc 0 1) := by
  have hsub : Icc 0 1 ⊆ S := by
    by_contra h
    obtain ⟨t, ht, htS⟩ := not_subset.mp h
    obtain ⟨a, ha, hmin⟩ :=
      (isCompact_Icc.inter_right hs.isClosed_compl).exists_isLeast
        (show (Icc (0 : ℝ) 1 ∩ Sᶜ).Nonempty from ⟨t, ht, htS⟩)
    have hap : 0 < a := lt_of_le_of_ne ha.1.1 (fun h => ha.2 (h ▸ hstart))
    have hsmall : Icc 0 a ⊆ Icc (0 : ℝ) 1 := Icc_subset_Icc le_rfl ha.1.2
    have heq : EqOn F G (Ico 0 a) := by
      have sub : Ico 0 a ⊆ Icc 0 1 ∩ S := by
        intro y hy
        have hy1 := hsmall (Ico_subset_Icc_self hy)
        exact ⟨hy1, by_contra fun hys => hy.2.not_ge (hmin ⟨hy1, hys⟩)⟩
      exact (hF.mono (sub.trans inter_subset_left)).eqOn_of_preconnected_of_eventuallyEq
        (hG.mono sub) isPreconnected_Ico (left_mem_Ico.mpr hap) he
    have hend : EqOn F G (Icc 0 a) :=
      heq.of_subset_closure (hF.continuousOn.mono hsmall) (hc.mono hsmall)
        Ico_subset_Icc_self (by rw [closure_Ico hap.ne])
    exact hn a ⟨hap, ha.1.2⟩ ((hend (right_mem_Icc.mpr hap.le)).trans (hz a ha.1 ha.2))
  exact ⟨hsub, hF.eqOn_of_preconnected_of_eventuallyEq
    (hG.mono (fun _ h => ⟨h, hsub h⟩)) isPreconnected_Icc
    (left_mem_Icc.mpr zero_le_one) he⟩

/-- A differentiable realization forces zero endpoint derivative. -/
theorem endpoint_zero {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    {x : ℝ → E} {u : E → ℝ} {v : ℝ}
    (hs : IsOpen S) (hstart : 0 ∈ S)
    (hF : AnalyticOnNhd ℝ F (Icc 0 1))
    (hG : AnalyticOnNhd ℝ (u ∘ x) (Icc 0 1 ∩ S))
    (hc : ContinuousOn (u ∘ x) (Icc 0 1))
    (hz : ∀ t ∈ Icc (0 : ℝ) 1, t ∉ S → (u ∘ x) t = 0)
    (hn : ∀ t ∈ Ioc (0 : ℝ) 1, F t ≠ 0)
    (he : F =ᶠ[𝓝 0] u ∘ x)
    (hx : HasDerivAt x 0 1) (hu : 1 ∈ S → DifferentiableAt ℝ u (x 1))
    (hv : HasDerivAt F v 1) : v = 0 := by
  obtain ⟨sub, eq⟩ := no_first_contact hs hstart hF hG hc hz hn he
  have h1 : (1 : ℝ) ∈ Icc 0 1 := right_mem_Icc.mpr zero_le_one
  have hzero := (hu (sub h1)).hasFDerivAt.comp_hasDerivAt 1 hx
  rw [map_zero] at hzero
  have hcmp : HasDerivWithinAt F 0 (Icc 0 1) 1 :=
    hzero.hasDerivWithinAt.congr (fun _ h => eq h) (eq h1)
  have hd := uniqueDiffOn_Icc (show (0 : ℝ) < 1 from zero_lt_one) 1 h1
  exact (hv.hasDerivWithinAt.derivWithin hd).symm.trans (hcmp.derivWithin hd)

end InverseScattering.FoldStationaryPath
