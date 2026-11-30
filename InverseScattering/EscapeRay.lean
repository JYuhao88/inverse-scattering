module

public import InverseScattering.ShellMatching
public import InverseScattering.FarZone
public import InverseScattering.RayMultiplicity
import Mathlib.Analysis.Calculus.Deriv.Slope
import Mathlib.Topology.Order.IntermediateValue

/-! # A zero on every ray launched from a strictly enclosed obstacle -/

public section

open Set Topology Filter

set_option autoImplicit false

namespace InverseScattering

private theorem le_norm_ray_add_norm_origin (p : Space3) (e : UnitSphere3)
    {t : ℝ} (ht : 0 ≤ t) : t ≤ ‖normalRay p e t‖ + ‖p‖ := by
  have hle := norm_sub_le (normalRay p e t) p
  rwa [normalRay, add_sub_cancel_left, norm_radialPoint t ht e] at hle

/-- A continuous path from an open obstacle to the complement of its
closure meets its boundary at an interior parameter. -/
theorem exists_frontier_on_path {X : Type*} [TopologicalSpace X] {D : Set X}
    (hD : IsOpen D) {γ : ℝ → X} (hγ : Continuous γ) {T : ℝ} (hT : 0 < T)
    (hStart : γ 0 ∈ D) (hEnd : γ T ∉ closure D) :
    ∃ t ∈ Ioo 0 T, γ t ∈ frontier D := by
  have hHit : ∃ t ∈ Icc 0 T, γ t ∈ frontier D := by
    by_contra! h
    have hCover : Icc 0 T ⊆ γ ⁻¹' D ∪ γ ⁻¹' (closure D)ᶜ := by
      intro t ht
      by_cases hm : γ t ∈ D
      · exact Or.inl hm
      · exact Or.inr fun hcl => h t ht (hD.frontier_eq.symm ▸ ⟨hcl, hm⟩)
    obtain ⟨t, _, hin, hout⟩ := isPreconnected_Icc (γ ⁻¹' D) (γ ⁻¹' (closure D)ᶜ)
      (hD.preimage hγ) (isClosed_closure.isOpen_compl.preimage hγ) hCover
      ⟨0, ⟨le_rfl, hT.le⟩, hStart⟩ ⟨T, ⟨hT.le, le_rfl⟩, hEnd⟩
    exact hout (subset_closure hin)
  obtain ⟨t, ht, hfr⟩ := hHit
  have hmem := hD.frontier_eq ▸ hfr
  exact ⟨t, ⟨ht.1.lt_of_ne (fun he => hmem.2 (he ▸ hStart)),
    ht.2.lt_of_ne (fun he => hEnd (he ▸ hmem.1))⟩, hfr⟩

/-- When the obstacles may touch, a ray starting inside the outer obstacle
still crosses a zero of the inner field at a positive parameter. -/
theorem exists_ray_zero_from_mem_of_enclosing_same_farField
    {k R : ℝ} {d : UnitSphere3} {Di Do : Set Space3} {u v si so : Space3 → ℂ}
    {a : UnitSphere3 → ℂ} (hk : 0 < k) (hR : 0 ≤ R)
    (hOpen : IsOpen Do) (hInclude : Di ⊆ Do)
    (hConn : IsPreconnected (closure Do)ᶜ) (hTail : {x | R < ‖x‖} ⊆ (closure Do)ᶜ)
    (hAccessible : frontier Do ⊆ closure (closure Do)ᶜ)
    (hu : SoundSoftPlaneWaveField k d Di u si a) (hv : SoundSoftPlaneWaveField k d Do v so a)
    {p : Space3} (hp : p ∈ Do) (e : UnitSphere3) :
    ∃ t > 0, normalRay p e t ∈ frontier Do ∧ u (normalRay p e t) = 0 := by
  have hz := outer_zeroBoundary_of_same_farField hk hR hOpen hInclude
    hConn hTail hAccessible hu hv
  let T := R + ‖p‖ + 1
  have hT : 0 < T := by dsimp [T]; positivity
  have hr : R < ‖normalRay p e T‖ := by
    have hle := le_norm_ray_add_norm_origin p e hT.le
    dsimp only [T] at hle ⊢
    linarith
  have hCont : Continuous (normalRay p (e : Space3)) :=
    continuous_const.add (continuous_id.smul continuous_const)
  obtain ⟨t, ht, hfr⟩ := exists_frontier_on_path hOpen hCont hT
    (by simpa [normalRay] using hp) (hTail hr)
  exact ⟨t, ht.1, hfr, hz hfr⟩

/-- For a matching nested pair, each unit ray starting in the closure
of the inner obstacle has a strictly positive parameter where the inner
total field vanishes on the outer boundary. In particular, a single
zero-free escaping ray rules out all strictly enclosing matches. -/
theorem exists_ray_zero_of_same_farField
    {k R : ℝ} {d : UnitSphere3} {Di Do : Set Space3} {u v si so : Space3 → ℂ}
    {a : UnitSphere3 → ℂ} (hk : 0 < k) (hR : 0 ≤ R)
    (hOpen : IsOpen Do) (hNest : closure Di ⊆ Do)
    (hConn : IsPreconnected (closure Do)ᶜ) (hTail : {x | R < ‖x‖} ⊆ (closure Do)ᶜ)
    (hAccessible : frontier Do ⊆ closure (closure Do)ᶜ)
    (hu : SoundSoftPlaneWaveField k d Di u si a) (hv : SoundSoftPlaneWaveField k d Do v so a)
    {p : Space3} (hp : p ∈ closure Di) (e : UnitSphere3) :
    ∃ t > 0, normalRay p e t ∈ frontier Do ∧ u (normalRay p e t) = 0 :=
  exists_ray_zero_from_mem_of_enclosing_same_farField hk hR hOpen (subset_closure.trans hNest)
    hConn hTail hAccessible hu hv (hNest hp) e

/-- In a weak enclosure, a zero-free positive ray from an inner closure
point forces that starting point onto the outer boundary. -/
theorem mem_outer_frontier_of_enclosing_match_of_zeroFree_ray
    {k R : ℝ} {d : UnitSphere3} {Di Do : Set Space3} {u v si so : Space3 → ℂ}
    {a : UnitSphere3 → ℂ} (hk : 0 < k) (hR : 0 ≤ R)
    (hOpen : IsOpen Do) (hInclude : Di ⊆ Do)
    (hConn : IsPreconnected (closure Do)ᶜ) (hTail : {x | R < ‖x‖} ⊆ (closure Do)ᶜ)
    (hAccessible : frontier Do ⊆ closure (closure Do)ᶜ)
    (hu : SoundSoftPlaneWaveField k d Di u si a) (hv : SoundSoftPlaneWaveField k d Do v so a)
    {p : Space3} (hp : p ∈ closure Di) (e : UnitSphere3)
    (hRay : ∀ t > 0, u (normalRay p e t) ≠ 0) : p ∈ frontier Do := by
  rw [hOpen.frontier_eq]
  refine ⟨closure_mono hInclude hp, fun hin => ?_⟩
  obtain ⟨t, ht, _, hz⟩ := exists_ray_zero_from_mem_of_enclosing_same_farField hk hR hOpen
    hInclude hConn hTail hAccessible hu hv hin e
  exact hRay t ht hz

/-- A connected enclosing open domain cannot cross a complete inner boundary
that also belongs to its own boundary. -/
theorem eq_of_connected_enclosure_of_shared_inner_frontier
    {X : Type*} [TopologicalSpace X] {Di Do : Set X}
    (hIn : IsOpen Di) (hOut : IsOpen Do) (hConn : IsPreconnected Do)
    (hNe : Di.Nonempty) (hInclude : Di ⊆ Do) (hFront : frontier Di ⊆ frontier Do) : Do = Di := by
  obtain ⟨p, hp⟩ := hNe
  refine subset_antisymm (hConn.subset_of_closure_inter_subset hIn ⟨p, hInclude hp, hp⟩ ?_) hInclude
  rintro x ⟨hcl, hx⟩
  by_contra h
  have hi : x ∈ frontier Di := by
    rw [hIn.frontier_eq]
    exact ⟨hcl, h⟩
  have ho := hFront hi
  rw [hOut.frontier_eq] at ho
  exact ho.2 hx

/-- A physical escaping ray with a nonzero one-sided Dirichlet derivative
and analytic interior trace has only finitely many positive zeros. The
far-end estimate is derived from the actual scattered far-field expansion. -/
theorem finite_ray_zeros_of_transverse_boundary
    {k R : ℝ} {d e : UnitSphere3} {Di : Set Space3} {p : Space3}
    {u si : Space3 → ℂ} {a : UnitSphere3 → ℂ} {g : ℂ}
    (hu : SoundSoftPlaneWaveField k d Di u si a) (hp : p ∈ frontier Di)
    (hTail : {x | R < ‖x‖} ⊆ (closure Di)ᶜ)
    (hAnalytic : AnalyticOnNhd ℝ (u ∘ normalRay p e) (Ioi 0))
    (hTrans : HasDerivWithinAt (u ∘ normalRay p e) g (Ioi 0) 0) (hg : g ≠ 0) :
    {t : ℝ | 0 < t ∧ u (normalRay p e t) = 0}.Finite := by
  apply finite_complex_zeros_above_of_eventually_ne_zero hAnalytic
  · have hSlope := (hasDerivWithinAt_iff_tendsto_slope' (show (0 : ℝ) ∉ Ioi 0 by simp)).mp hTrans
    filter_upwards [hSlope.eventually_ne hg] with t ht
    intro hz
    apply ht
    simp only [slope, Function.comp_apply, normalRay, zero_smul, add_zero,
      show u (p + t • (e : Space3)) = 0 from hz, show u p = 0 from hu.zeroBoundary hp,
      vsub_self, smul_zero]
  · have hPlane : Continuous (planeWave k (d : Space3)) := by unfold planeWave; fun_prop
    have hs : ContinuousOn si {x | R < ‖x‖} :=
      ((hu.equation.continuousOn.mono hTail).sub hPlane.continuousOn).congr fun x hx => by
        have h : u x = planeWave k d x + si x := hu.decomposition (hTail hx)
        change si x = u x - planeWave k d x
        rw [h, add_sub_cancel_left]
    obtain ⟨B, hB, hFar⟩ := hu.farField.exists_farZone_total_norm_ge_half hs d
    filter_upwards [eventually_gt_atTop (max 0 (B + ‖p‖))] with t ht
    have hLarge : B < ‖normalRay p e t‖ := by
      have hle := le_norm_ray_add_norm_origin p e ((le_max_left 0 _).trans ht.le)
      linarith [(le_max_right 0 (B + ‖p‖)).trans_lt ht]
    have hDec := hu.decomposition (hTail (((le_max_left R 1).trans hB).trans_lt hLarge))
    have hf := hFar _ hLarge.le
    intro hz
    change u (normalRay p e t) = 0 at hz
    change u (normalRay p e t) = planeWave k d (normalRay p e t) + si (normalRay p e t) at hDec
    rw [← hDec, hz, norm_zero] at hf
    norm_num at hf

end InverseScattering
