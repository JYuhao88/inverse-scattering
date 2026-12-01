module

public import Mathlib.Analysis.InnerProductSpace.LinearMap
public import Mathlib.Analysis.Normed.Module.Connected
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.Analysis.LocallyConvex.Separation
public import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.Tactic.Linarith

/-! # A common escaping ray for at most three separating directions -/

public section

open Module
open scoped InnerProductSpace

namespace InverseScattering

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  [FiniteDimensional ℝ E]

/-- Three real linear functionals on a three-dimensional vector space have a common
nonzero nonnegative direction. -/
theorem exists_ne_zero_linear_nonneg_three {V : Type*} [AddCommGroup V] [Module ℝ V]
    [FiniteDimensional ℝ V] (hdim : finrank ℝ V = 3) (forms : Fin 3 → V →ₗ[ℝ] ℝ) :
    ∃ v : V, v ≠ 0 ∧ ∀ i, 0 ≤ forms i v := by
  let L : V →ₗ[ℝ] (Fin 3 → ℝ) := LinearMap.pi forms
  have hdim' : finrank ℝ V = finrank ℝ (Fin 3 → ℝ) := by
    rw [hdim]
    simp
  by_cases h : Function.Injective L
  · have hs := (LinearMap.injective_iff_surjective_of_finrank_eq_finrank hdim').mp h
    obtain ⟨v, hv⟩ := hs (fun _ => 1)
    have hval (i : Fin 3) : forms i v = 1 := congrFun hv i
    refine ⟨v, ?_, fun i => (hval i).ge.trans' zero_le_one⟩
    intro hz
    have hl := hval 0
    simp [hz] at hl
  · rw [Function.Injective] at h
    push Not at h
    obtain ⟨x, y, heq, hne⟩ := h
    refine ⟨x - y, sub_ne_zero.mpr hne, fun i => ?_⟩
    have hv : L (x - y) = 0 := by rw [map_sub, heq, sub_self]
    have hval : forms i (x - y) = 0 := congrFun hv i
    rw [hval]

/-- The application to three inner-product normals. -/
theorem exists_ne_zero_inner_nonneg_three
    (hdim : finrank ℝ E = 3) (normal : Fin 3 → E) :
    ∃ v : E, v ≠ 0 ∧ ∀ i, 0 ≤ ⟪normal i, v⟫_ℝ := by
  obtain ⟨v, hv, hn⟩ :=
    exists_ne_zero_linear_nonneg_three hdim (fun i => (innerSL ℝ (normal i)).toLinearMap)
  exact ⟨v, hv, fun i => by simpa [innerSL_apply_apply] using hn i⟩

/-- Three strict separators at one point give an unbounded ray avoiding all three sets.
The separator for each carrier is supplied as a hypothesis. -/
theorem exists_ray_avoiding_three_separated_sets
    (hdim : finrank ℝ E = 3) (carrier : Fin 3 → Set E) (x : E) (normal : Fin 3 → E)
    (hsep : ∀ i y, y ∈ carrier i → ⟪normal i, y⟫_ℝ < ⟪normal i, x⟫_ℝ) :
    ∃ v : E, v ≠ 0 ∧ ∀ t : ℝ, 0 ≤ t → ∀ i, x + t • v ∉ carrier i := by
  obtain ⟨v, hv, hnonneg⟩ := exists_ne_zero_inner_nonneg_three hdim normal
  refine ⟨v, hv, fun t ht i hm => ?_⟩
  have hs := hsep i (x + t • v) hm
  rw [inner_add_right, real_inner_smul_right] at hs
  linarith [mul_nonneg ht (hnonneg i)]

/-- A point outside three closed convex carriers has a nonconstant ray avoiding them.
No compactness is needed for the ray; bounded carriers then allow escape to infinity. -/
theorem exists_ray_avoiding_three_closed_convex_sets
    (hdim : finrank ℝ E = 3) (carrier : Fin 3 → Set E) (x : E)
    (hclosed : ∀ i, IsClosed (carrier i)) (hconvex : ∀ i, Convex ℝ (carrier i))
    (hx : ∀ i, x ∉ carrier i) :
    ∃ v : E, v ≠ 0 ∧ ∀ t : ℝ, 0 ≤ t → ∀ i, x + t • v ∉ carrier i := by
  classical
  have hsep (i : Fin 3) : ∃ f : E →L[ℝ] ℝ, ∀ y ∈ carrier i, f y < f x := by
    obtain ⟨f, u, hy, hxu⟩ :=
      geometric_hahn_banach_closed_point (hconvex i) (hclosed i) (hx i)
    exact ⟨f, fun y hy' => (hy y hy').trans hxu⟩
  choose forms hforms using hsep
  obtain ⟨v, hv, hnonneg⟩ :=
    exists_ne_zero_linear_nonneg_three hdim (fun i => (forms i).toLinearMap)
  refine ⟨v, hv, fun t ht i hm => ?_⟩
  have hs := hforms i (x + t • v) hm
  rw [map_add, map_smul] at hs
  exact (not_lt_of_ge (le_add_of_nonneg_right
    (mul_nonneg ht (hnonneg i)))) hs


omit [FiniteDimensional ℝ E] in
private theorem exists_ray_mem_sphere {x v : E} (hv : v ≠ 0) {r : ℝ}
    (hr : ‖x‖ ≤ r) :
    ∃ t : ℝ, 0 ≤ t ∧ x + t • v ∈ Metric.sphere (0 : E) r := by
  have hvpos : 0 < ‖v‖ := norm_pos_iff.mpr hv
  let T := (r + ‖x‖ + 1) / ‖v‖
  have hT : 0 ≤ T := div_nonneg (by linarith [norm_nonneg x]) hvpos.le
  have hprod : T * ‖v‖ = r + ‖x‖ + 1 :=
    div_mul_cancel₀ _ hvpos.ne'
  have htri := norm_sub_le (x + T • v) x
  rw [add_sub_cancel_left, norm_smul, Real.norm_of_nonneg hT, hprod] at htri
  have hc : Continuous (fun t : ℝ => ‖x + t • v‖) := by fun_prop
  have hm : r ∈ Set.Icc ‖x + (0 : ℝ) • v‖ ‖x + T • v‖ :=
    ⟨by simpa using hr, by linarith⟩
  obtain ⟨t, ht, he⟩ := intermediate_value_Icc hT hc.continuousOn hm
  exact ⟨t, ht.1, by simpa [Metric.mem_sphere, dist_zero_right] using he⟩

/-- The complement of the union of three bounded closed convex carriers in three dimensions
is path connected. Each point is joined by a ray segment to a common enclosing sphere. -/
theorem isPathConnected_compl_three_closed_convex_sets
    (hdim : finrank ℝ E = 3) (carrier : Fin 3 → Set E)
    (hclosed : ∀ i, IsClosed (carrier i)) (hconvex : ∀ i, Convex ℝ (carrier i))
    (hbounded : Bornology.IsBounded (⋃ i, carrier i)) :
    IsPathConnected ((⋃ i, carrier i)ᶜ : Set E) := by
  obtain ⟨B, hB⟩ := isBounded_iff_forall_norm_le.mp hbounded
  have hdim₂ : 1 < Module.rank ℝ E :=
    Module.one_lt_rank_of_one_lt_finrank (by rw [hdim]; decide)
  let _ : Nontrivial E := Module.nontrivial_of_finrank_pos (by rw [hdim]; decide)
  have hsubset (r : ℝ) (hBr : B < r) :
      Metric.sphere (0 : E) r ⊆ ((⋃ i, carrier i)ᶜ : Set E) := by
    intro x hx hx'
    have hnorm : ‖x‖ = r := by simpa [Metric.mem_sphere, dist_zero_right] using hx
    exact hBr.not_ge (hnorm ▸ hB x hx')
  rw [isPathConnected_iff]
  refine ⟨?_, ?_⟩
  · let r := max B 0 + 1
    have hr : 0 ≤ r := by dsimp [r]; linarith [le_max_right B 0]
    have hBr : B < r := by dsimp [r]; linarith [le_max_left B 0]
    obtain ⟨x, hx⟩ := (NormedSpace.sphere_nonempty (x := (0 : E))).mpr hr
    exact ⟨x, hsubset r hBr hx⟩
  · intro x hx y hy
    let r := max B (max ‖x‖ ‖y‖) + 1
    have hBr : B < r := by
      dsimp [r]
      linarith [le_max_left B (max ‖x‖ ‖y‖)]
    have hxr : ‖x‖ ≤ r := by
      dsimp [r]
      linarith [(le_max_left ‖x‖ ‖y‖).trans (le_max_right B (max ‖x‖ ‖y‖))]
    have hyr : ‖y‖ ≤ r := by
      dsimp [r]
      linarith [(le_max_right ‖x‖ ‖y‖).trans (le_max_right B (max ‖x‖ ‖y‖))]
    have hj (z : E) (hz : z ∈ ((⋃ i, carrier i)ᶜ : Set E)) (hzr : ‖z‖ ≤ r) :
        ∃ w ∈ Metric.sphere (0 : E) r, JoinedIn ((⋃ i, carrier i)ᶜ : Set E) z w := by
      obtain ⟨v, hv, hray⟩ := exists_ray_avoiding_three_closed_convex_sets hdim carrier z
        hclosed hconvex (fun i hi => hz (Set.mem_iUnion.mpr ⟨i, hi⟩))
      obtain ⟨t, ht, hts⟩ := exists_ray_mem_sphere hv hzr
      let ray := fun s : ℝ => z + s • v
      have hc : Continuous ray := by dsimp [ray]; fun_prop
      have hp := ((convex_Icc (0 : ℝ) t).isPathConnected ⟨0, ⟨le_rfl, ht⟩⟩).image hc
      have hbetween := hp.joinedIn (ray 0) ⟨0, ⟨le_rfl, ht⟩, rfl⟩
        (ray t) ⟨t, ⟨ht, le_rfl⟩, rfl⟩
      refine ⟨ray t, hts, ?_⟩
      have hs : ray '' Set.Icc 0 t ⊆ ((⋃ i, carrier i)ᶜ : Set E) := by
        rintro _ ⟨s, hs, rfl⟩ hmem
        obtain ⟨i, hi⟩ := Set.mem_iUnion.mp hmem
        exact hray s hs.1 i hi
      simpa [ray] using hbetween.mono hs
    obtain ⟨a, ha, hxa⟩ := hj x hx hxr
    obtain ⟨b, hb, hyb⟩ := hj y hy hyr
    have hSphere := isPathConnected_sphere hdim₂ (0 : E) ((norm_nonneg x).trans hxr)
    exact hxa.trans (((hSphere.joinedIn a ha b hb).mono (hsubset r hBr)).trans hyb.symm)

end InverseScattering
