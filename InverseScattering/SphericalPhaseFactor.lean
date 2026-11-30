module

public import Mathlib.Topology.Covering.Basic
import Mathlib.Topology.Connected.Clopen

/-! # Injectivity from mismatched composite degrees at one point -/

public section

set_option autoImplicit false

namespace InverseScattering

open Set

/-- A second point in the special fiber would force both outer local degrees there to be
one. The two composite degrees at the special point would then agree. -/
theorem subsingleton_specialFiber_of_degree_mismatch
    {X Y : Type*} {H : X → Y} {p : X} {d : X → ℕ} {a b : Y → ℕ}
    (hregular : ∀ x ≠ p, d x * a (H x) = 1 ∧ d x * b (H x) = 1)
    (hmismatch : d p * a (H p) ≠ d p * b (H p)) :
    Subsingleton (H ⁻¹' {H p}) := by
  have hspecial (x : H ⁻¹' {H p}) : (x : X) = p := by
    by_contra hxp
    obtain ⟨ha, hb⟩ := hregular x hxp
    have hx : H (x : X) = H p := x.property
    rw [hx] at ha hb
    have ha' : a (H p) = 1 := Nat.eq_one_of_mul_eq_one_left ha
    have hb' : b (H p) = 1 := Nat.eq_one_of_mul_eq_one_left hb
    exact hmismatch (by rw [ha', hb'])
  exact ⟨fun x y ↦ Subtype.ext ((hspecial x).trans (hspecial y).symm)⟩

/-- Homogeneity distributes the singleton special fiber to every fiber. -/
theorem injective_factor_of_degree_mismatch
    {X Y : Type*} {H : X → Y} {p : X} {d : X → ℕ} {a b : Y → ℕ}
    (hfibers : ∀ y, Nonempty ((H ⁻¹' {H p}) ≃ (H ⁻¹' {y})))
    (hregular : ∀ x ≠ p, d x * a (H x) = 1 ∧ d x * b (H x) = 1)
    (hmismatch : d p * a (H p) ≠ d p * b (H p)) :
    Function.Injective H := by
  intro x y hxy
  have := subsingleton_specialFiber_of_degree_mismatch hregular hmismatch
  obtain ⟨e⟩ := hfibers (H x)
  have he : e.symm ⟨x, rfl⟩ = e.symm ⟨y, hxy.symm⟩ := Subsingleton.elim _ _
  exact congrArg Subtype.val (e.symm.injective he)

private theorem exists_open_fiber_equiv
    {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {H : X → Y} (hH : IsCoveringMap H) (y : Y) :
    ∃ U : Set Y, y ∈ U ∧ IsOpen U ∧
      ∀ z ∈ U, Nonempty ((H ⁻¹' {y}) ≃ (H ⁻¹' {z})) := by
  obtain ⟨hDisc, U, hy, hU, hHU, e, he⟩ := hH y
  refine ⟨U, hy, hU, fun z hz ↦ ?_⟩
  have hEven : IsEvenlyCovered H z (H ⁻¹' {y}) :=
    ⟨hDisc, U, hz, hU, hHU, e, he⟩
  exact ⟨hEven.fiberHomeomorph.toEquiv⟩

/-- A covering over a preconnected base has equivalent fibers, including the possibility
that they are all empty. -/
theorem nonempty_fiber_equiv_of_isCoveringMap
    {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] [PreconnectedSpace Y]
    {H : X → Y} (hH : IsCoveringMap H) (y z : Y) :
    Nonempty ((H ⁻¹' {y}) ≃ (H ⁻¹' {z})) := by
  let T : Set Y := {w | Nonempty ((H ⁻¹' {y}) ≃ (H ⁻¹' {w}))}
  have hlocal (w : Y) : ∃ U : Set Y, w ∈ U ∧ IsOpen U ∧
      ∀ v ∈ U, w ∈ T ↔ v ∈ T := by
    obtain ⟨U, hw, hU, hEq⟩ := exists_open_fiber_equiv hH w
    refine ⟨U, hw, hU, fun v hv ↦ ?_⟩
    obtain ⟨e⟩ := hEq v hv
    exact ⟨fun ⟨f⟩ ↦ ⟨f.trans e⟩, fun ⟨f⟩ ↦ ⟨f.trans e.symm⟩⟩
  have hopen : IsOpen T := by
    rw [isOpen_iff_forall_mem_open]
    intro w hw
    obtain ⟨U, hwU, hU, hEq⟩ := hlocal w
    exact ⟨U, fun v hv ↦ (hEq v hv).mp hw, hU, hwU⟩
  have hclosed : IsClosed T := by
    rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
    intro w hw
    obtain ⟨U, hwU, hU, hEq⟩ := hlocal w
    exact ⟨U, fun v hv hvT ↦ hw ((hEq v hv).mpr hvT), hU, hwU⟩
  have hT : T = univ := IsClopen.eq_univ ⟨hclosed, hopen⟩ ⟨y, ⟨Equiv.refl _⟩⟩
  change z ∈ T
  rw [hT]
  exact mem_univ z

/-- Degree mismatch forces an injective covering over a preconnected base. -/
theorem injective_covering_factor_of_degree_mismatch
    {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] [PreconnectedSpace Y]
    {H : X → Y} {p : X} {d : X → ℕ} {a b : Y → ℕ}
    (hH : IsCoveringMap H)
    (hregular : ∀ x ≠ p, d x * a (H x) = 1 ∧ d x * b (H x) = 1)
    (hmismatch : d p * a (H p) ≠ d p * b (H p)) :
    Function.Injective H :=
  injective_factor_of_degree_mismatch (nonempty_fiber_equiv_of_isCoveringMap hH (H p))
    hregular hmismatch

end InverseScattering
