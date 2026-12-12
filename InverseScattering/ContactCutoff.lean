module

public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Calculus.FDeriv.Mul
public import Mathlib.Analysis.Calculus.FDeriv.Congr
public import Mathlib.Topology.Connected.Basic

/-! # Cutting a boundary value along its zeros

This file treats the calculus and separation steps of the one-sided contact
argument. The disk filling theorem and the geometry producing tilted ovals
are independent inputs. -/

public section

open Filter Topology Set
set_option autoImplicit false

namespace InverseScattering

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]

/-- Cutting a zero value with zero first derivative preserves its derivative,
even for an arbitrary cut. -/
theorem rim_indicator_flat {x : E} {f : E → V} (A : Set E)
    (hf : HasFDerivAt f (0 : E →L[ℝ] V) x) (hz : f x = 0) :
    HasFDerivAt (A.indicator f) (0 : E →L[ℝ] V) x := by
  have hi : A.indicator f x = 0 := by
    by_cases hx : x ∈ A <;> simp [hx, hz]
  rw [hasFDerivAt_iff_isLittleO_nhds_zero] at hf ⊢
  simp only [hz, hi, sub_zero, zero_apply] at hf ⊢
  refine (Asymptotics.IsBigO.of_bound' (Eventually.of_forall ?_)).trans_isLittleO hf
  intro h
  by_cases ha : x + h ∈ A <;> simp [ha]

/-- The zero derivative of the squared value is automatic at a zero. -/
theorem rim_indicator_square {x : E} {f : E → ℂ} (A : Set E)
    (hf : DifferentiableAt ℝ f x) (hz : f x = 0) :
    HasFDerivAt (A.indicator (f * f)) (0 : E →L[ℝ] ℂ) x := by
  apply rim_indicator_flat
  · have hd := hf.hasFDerivAt.mul hf.hasFDerivAt
    have h0 : f x • fderiv ℝ f x + f x • fderiv ℝ f x = 0 := by
      ext z : 1
      simp [hz]
    rw [h0] at hd
    exact hd
  · simp [hz]

omit [NormedSpace ℝ E] [NormedSpace ℝ V] in
/-- The cut derivative is continuous at every point where its original
value vanishes. This applies to the first derivative of the square. -/
theorem rim_indicator_continuous {x : E} {g : E → V} (A : Set E)
    (hg : ContinuousAt g x) (hz : g x = 0) : ContinuousAt (A.indicator g) x := by
  have hi : A.indicator g x = 0 := by
    by_cases hx : x ∈ A <;> simp [hx, hz]
  rw [ContinuousAt, hi, tendsto_zero_iff_norm_tendsto_zero]
  rw [ContinuousAt, hz, tendsto_zero_iff_norm_tendsto_zero] at hg
  refine squeeze_zero (fun _ => norm_nonneg _) (fun y => ?_) hg
  by_cases ha : y ∈ A <;> simp [ha]

/-- A dense union of two open colors cannot be disconnected if nearby
ovals through an anchor never see both colors and some oval through
each candidate separating point meets the union. The map T describes
one continuously tracked point on such an oval. -/
theorem rim_oval_separation {X : Type*} [TopologicalSpace X] {U A B : Set X}
    (hU : IsPreconnected U) (hA : IsOpen A) (hB : IsOpen B)
    (hneA : (U ∩ A).Nonempty) (hneB : (U ∩ B).Nonempty)
    (hd : U ⊆ closure (A ∪ B))
    (oval : ∀ x ∈ U, ∃ T : X → X, ContinuousAt T x ∧ T x ∈ A ∪ B ∧
      (∀ᶠ y in 𝓝 x, y ∈ A → T y ∉ B) ∧ (∀ᶠ y in 𝓝 x, y ∈ B → T y ∉ A)) :
    False := by
  rw [closure_union] at hd
  obtain ⟨x, hx, hxa, hxb⟩ :=
    isPreconnected_closed_iff.mp hU _ _ isClosed_closure isClosed_closure hd
      (hneA.mono (inter_subset_inter_right _ subset_closure))
      (hneB.mono (inter_subset_inter_right _ subset_closure))
  obtain ⟨T, hc, ht, ha, hb⟩ := oval x hx
  rcases ht with ht | ht
  · obtain ⟨y, ⟨hy, hn⟩, hyb⟩ :=
      mem_closure_iff_nhds.mp hxb _ (inter_mem (hc (hA.mem_nhds ht)) hb)
    exact hn hyb hy
  · obtain ⟨y, ⟨hy, hn⟩, hya⟩ :=
      mem_closure_iff_nhds.mp hxa _ (inter_mem (hc (hB.mem_nhds ht)) ha)
    exact hn hya hy

end InverseScattering
