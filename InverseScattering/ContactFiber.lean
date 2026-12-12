module

public import Mathlib.Topology.Connected.Clopen
public import Mathlib.Basic.Complex.Basic
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity

/-! # Continuation through the conjugate families of contact roots

Apply the topological lemma to the space of triples (height, direction, root).
The construction of a connected half of each fiber and closedness of the
height map are inputs, as is clopenness of the vanishing-germ condition. -/

public section

open Set
set_option autoImplicit false
namespace InverseScattering

/-- A seed reaches all of a fiber covered by a connected set and its reflection. -/
theorem contact_fiber_transfer {X : Type*} [TopologicalSpace X]
    {P C : Set X} (r : X → X) (hP : IsClopen P) (hC : IsPreconnected C)
    (hr : ∀ x, r x ∈ P ↔ x ∈ P)
    {x y : X} (hx : x ∈ C ∪ r '' C) (hy : y ∈ C ∪ r '' C)
    (h : x ∈ P) : y ∈ P := by
  have hne : (C ∩ P).Nonempty := by
    rcases hx with hx | ⟨z, hz, rfl⟩
    · exact ⟨x, hx, h⟩
    · exact ⟨z, hz, (hr z).mp h⟩
  have sub := hC.subset_isClopen hP hne
  rcases hy with hy | ⟨z, hz, rfl⟩
  · exact sub hy
  · exact (hr z).mpr (sub hz)

/-- A closed surjection over a connected interval suffices. A globally continuous
choice of square root is unnecessary. -/
theorem contact_fiber_propagation {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] [PreconnectedSpace Y] (f : X → Y) (r : X → X)
    (hf : IsClosedMap f) (hs : Function.Surjective f)
    (fibers : ∀ y, ∃ C : Set X, IsPreconnected C ∧ f ⁻¹' {y} = C ∪ r '' C)
    {P : Set X} (hP : IsClopen P) (hr : ∀ x, r x ∈ P ↔ x ∈ P)
    (seed : P.Nonempty) : P = univ := by
  have sat : ∀ x z, f x = f z → x ∈ P → z ∈ P := by
    intro x z h hx
    obtain ⟨C, hC, he⟩ := fibers (f z)
    apply contact_fiber_transfer r hP hC hr (x := x) _ _ hx
    · rw [← he]; exact h
    · rw [← he]; exact rfl
  have hc : (f '' P)ᶜ = f '' Pᶜ := by
    ext y
    constructor
    · intro h
      obtain ⟨z, rfl⟩ := hs y
      exact ⟨z, fun hz => h ⟨z, hz, rfl⟩, rfl⟩
    · rintro ⟨z, hz, rfl⟩ ⟨x, hx, h⟩
      exact hz (sat x z h hx)
  have openImage : IsOpen (f '' P) := by
    rw [← isClosed_compl_iff, hc]
    exact hf _ hP.isOpen.isClosed_compl
  have whole := IsClopen.eq_univ ⟨hf _ hP.isClosed, openImage⟩ (seed.image f)
  apply eq_univ_of_forall
  intro z
  have h : f z ∈ f '' P := by rw [whole]; exact mem_univ _
  obtain ⟨x, hx, he⟩ := h
  exact sat x z he hx

/-- The reciprocal formulation works even if the leading coefficient
of the restricted polynomial vanishes. -/
theorem contact_root_equation {f u v w h c : ℂ}
    (hw : w ^ 2 = u ^ 2 - 2 * f * v)
    (hh : 2 * f * h + u + w = 0) (hf : f ≠ 0) (hc : c * h = 1) :
    2 * f + 2 * u * c + v * c ^ 2 = 0 := by
  have hq : 2 * f * h ^ 2 + 2 * u * h + v = 0 := by
    apply mul_left_cancel₀ (show (2 : ℂ) * f ≠ 0 from mul_ne_zero (by norm_num) hf)
    linear_combination (2 * f * h + u - w) * hh + hw
  linear_combination c ^ 2 * hq - (2 * f * (c * h + 1) + 2 * u * c) * hc

/-- Positive real part of the inverse, in real components. -/
theorem contact_root_positive {f u w a b x y : ℝ}
    (hf : f < 0) (hu : 0 < u) (hw : 0 ≤ w)
    (ha : 2 * f * a + u + w = 0)
    (hre : x * a - y * b = 1) (him : x * b + y * a = 0) : 0 < x := by
  have hp : 0 < a := by
    by_contra! h
    nlinarith [mul_nonneg_of_nonpos_of_nonpos hf.le h]
  have he : x * (a ^ 2 + b ^ 2) = a := by
    linear_combination a * hre + b * him
  exact pos_of_mul_pos_left (he.symm ▸ hp) (by positivity)

end InverseScattering
