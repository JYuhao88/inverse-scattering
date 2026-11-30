module

public import InverseScattering.PlaneWaveExterior
import Mathlib.Analysis.Normed.Module.Ball.Homeomorph
import Mathlib.Analysis.Normed.Module.Connected

/-! # Comparing an exterior field with a point-singular continuation -/

public section

open Set Metric

set_option autoImplicit false

namespace InverseScattering

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

private theorem punctured_ball_preconnected (hdim : 1 < Module.rank ℝ E)
    (c : E) {r : ℝ} (hr : 0 < r) : IsPreconnected (ball c r \ {c}) := by
  let e := OpenPartialHomeomorph.univBall c r
  have hSrc (x : E) : x ∈ e.source := by simp [e]
  have hTgt : e.target = ball c r := OpenPartialHomeomorph.univBall_target c hr
  have hZero : e 0 = c := OpenPartialHomeomorph.univBall_apply_zero c r
  have hImage : e '' ({0}ᶜ : Set E) = ball c r \ {c} := by
    ext y
    constructor
    · rintro ⟨x, hx, rfl⟩
      refine ⟨hTgt ▸ e.map_source (hSrc x), ?_⟩
      intro h
      exact hx (e.injOn (hSrc x) (hSrc 0) ((mem_singleton_iff.mp h).trans hZero.symm))
    · rintro ⟨hy, hne⟩
      have hInv := e.right_inv (hTgt.symm ▸ hy)
      refine ⟨e.symm y, ?_, hInv⟩
      intro h
      exact hne (hInv.symm.trans ((congrArg (fun z => e z) (mem_singleton_iff.mp h)).trans hZero))
  rw [← hImage]
  exact (isConnected_compl_singleton_of_one_lt_rank hdim (0 : E)).2.image _
    (OpenPartialHomeomorph.continuous_univBall c r).continuousOn

/-- Removing one point does not disconnect a connected open scattering region
in real dimension at least two. The point may also lie outside the region. -/
theorem preconnected_sdiff_singleton_of_open (hdim : 1 < Module.rank ℝ E)
    {U : Set E} (hU : IsOpen U) (hcU : IsPreconnected U) (c : E) :
    IsPreconnected (U \ {c}) := by
  by_cases hc : c ∈ U
  · obtain ⟨r, hr, hBall⟩ := Metric.isOpen_iff.mp hU c hc
    rw [isPreconnected_iff_subset_of_disjoint]
    intro s t hs ht hCover hDisj
    let B := ball c r
    have hB : IsOpen B := isOpen_ball
    have hcenter : c ∈ B := mem_ball_self hr
    have hsmall : B \ {c} ⊆ U \ {c} := sdiff_subset_sdiff_left hBall
    have hside := (isPreconnected_iff_subset_of_disjoint.mp
      (punctured_ball_preconnected hdim c hr)) s t hs ht (hsmall.trans hCover)
      (eq_empty_of_subset_empty (by rw [← hDisj]; exact inter_subset_inter_left _ hsmall))
    have extendSide (a b : Set E) (ha : IsOpen a) (hb : IsOpen b)
        (cover : U \ {c} ⊆ a ∪ b) (hn : (U \ {c}) ∩ (a ∩ b) = ∅)
        (small : B \ {c} ⊆ a) : U \ {c} ⊆ a ∨ U \ {c} ⊆ b := by
      have hcvr : U ⊆ (a ∪ B) ∪ (b \ {c}) := by
        intro x hx
        by_cases hxc : x = c
        · exact Or.inl (Or.inr (hxc ▸ hcenter))
        · rcases cover ⟨hx, hxc⟩ with h | h
          · exact Or.inl (Or.inl h)
          · exact Or.inr ⟨h, hxc⟩
      have hsep : U ∩ ((a ∪ B) ∩ (b \ {c})) = ∅ := by
        apply eq_empty_iff_forall_notMem.mpr
        rintro x ⟨hx, haB, hb', hxc⟩
        have hxa : x ∈ a := haB.elim id (fun h => small ⟨h, hxc⟩)
        exact (eq_empty_iff_forall_notMem.mp hn x) ⟨⟨hx, hxc⟩, hxa, hb'⟩
      rcases isPreconnected_iff_subset_of_disjoint.mp hcU _ _ (ha.union hB)
          (hb.sdiff isClosed_singleton) hcvr hsep with h | h
      · exact Or.inl fun x hx => (h hx.1).elim id (fun h' => small ⟨h', hx.2⟩)
      · exact Or.inr fun x hx => (h hx.1).1
    rcases hside with h | h
    · exact extendSide s t hs ht hCover hDisj h
    · exact (extendSide t s ht hs (union_comm s t ▸ hCover)
        (inter_comm s t ▸ hDisj) h).symm
  · have hEq : U \ {c} = U := by
      apply Subset.antisymm sdiff_subset
      exact fun x hx => ⟨hx, fun he => hc ((mem_singleton_iff.mp he) ▸ hx)⟩
    rwa [hEq]

/-- Equal far fields force equality everywhere in the comparison exterior
away from the single singular point of the extended reference field. The
comparison can cross or lie inside the reference obstacle. -/
theorem eqOn_punctured_exterior_of_same_farField
    {c : Space3} {R k : ℝ} {u v : Space3 → ℂ} {U : Set Space3} {a : UnitSphere3 → ℂ}
    (hk : 0 < k) (hR : ‖c‖ ≤ R) (hU : IsOpen U) (hcU : IsPreconnected U)
    (hExt : {x | R < ‖x‖} ⊆ U)
    (hu : SolvesHelmholtzOn k u {c}ᶜ) (hv : SolvesHelmholtzOn k v U)
    (huf : HasPhysicalFarField k u a) (hvf : HasPhysicalFarField k v a) :
    EqOn u v (U \ {c}) := by
  have hdim : 1 < Module.rank ℝ Space3 := by
    rw [← Module.finrank_eq_rank, finrank_euclideanSpace_fin]
    norm_num
  apply eqOn_of_same_physicalFarField hk ((norm_nonneg _).trans hR)
    (hU.sdiff isClosed_singleton) (preconnected_sdiff_singleton_of_open hdim hU hcU c)
    (fun x hx => ⟨hExt hx, fun he => (not_lt_of_ge hR) ((mem_singleton_iff.mp he) ▸ hx)⟩)
    (hu.mono (fun _ hx => hx.2)) (hv.mono sdiff_subset) huf hvf

/-- On a reference nodal surface away from the pole, the comparison total
field restricted to its exterior and extended by zero has zero values. -/
theorem indicator_total_eq_zero_on_reference_surface
    {c : Space3} {u v w : Space3 → ℂ} {U Γ : Set Space3}
    (he : EqOn u v (U \ {c})) (hΓ : c ∉ Γ) (hz : ∀ x ∈ Γ, w x + u x = 0) :
    EqOn (U.indicator (fun x => w x + v x)) 0 Γ := by
  classical
  intro x hx
  by_cases h : x ∈ U
  · have hne : x ∉ ({c} : Set Space3) := fun hxc => hΓ ((mem_singleton_iff.mp hxc) ▸ hx)
    rw [indicator_of_mem h, ← he ⟨h, hne⟩]
    exact hz x hx
  · exact indicator_of_notMem h _

/-- A connected orbit of a nonzero point stays on its original side of a
nodal boundary. Regular openness then recovers the whole obstacle from
the dense set of such points, including at singular boundary zeros. -/
theorem mapsTo_regular_open_of_connected_orbits
    {X : Type*} [TopologicalSpace X] {D A : Set X} {orbit : X → Set X} {f : X → X}
    (hD : IsOpen D) (hRegular : interior (closure D) = D)
    (hDense : D ⊆ closure (D ∩ A)) (hf : Continuous f) (hfOpen : IsOpenMap f)
    (hOrbit : ∀ x ∈ D ∩ A, IsPreconnected (orbit x))
    (hStart : ∀ x ∈ D ∩ A, x ∈ orbit x)
    (hEnd : ∀ x ∈ D ∩ A, f x ∈ orbit x)
    (hAvoid : ∀ x ∈ D ∩ A, Disjoint (orbit x) (frontier D)) :
    MapsTo f D D := by
  have hMap : MapsTo f (D ∩ A) D := by
    intro x hx
    have cover : orbit x ⊆ D ∪ (closure D)ᶜ := by
      intro y hy
      by_cases h : y ∈ D
      · exact Or.inl h
      · exact Or.inr fun hc => Set.disjoint_left.mp (hAvoid x hx) hy
          (hD.frontier_eq.symm ▸ ⟨hc, h⟩)
    have hSplit := (hOrbit x hx).subset_or_subset hD isClosed_closure.isOpen_compl
      (Set.disjoint_left.mpr (fun _ h hn => hn (subset_closure h))) cover
    rcases hSplit with h | h
    · exact h (hEnd x hx)
    · exact False.elim ((h (hStart x hx)) (subset_closure hx.1))
  have hImage : f '' D ⊆ closure D := by
    rintro _ ⟨x, hx, rfl⟩
    exact hMap.closure hf (hDense hx)
  have hInt := (hfOpen _ hD).subset_interior_iff.mpr hImage
  rw [hRegular] at hInt
  exact mapsTo_iff_image_subset.mpr hInt

end InverseScattering
