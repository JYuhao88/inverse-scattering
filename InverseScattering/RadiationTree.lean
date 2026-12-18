module

public import Mathlib.Data.List.Basic

/-! # Bounded search after source separation

This is the combinatorial part only. The children are optional, and their
definition need not be computable. The drop of three strict spectral levels,
the coverage by child nodes and the validity of a reported body are inputs.
No finite family of candidates or possible nodes is assumed. -/

public section

set_option autoImplicit false

namespace InverseScattering.RadiationTree

variable {Node Body : Type*}

/-- One node can report its own body and continue searching for smaller ones. -/
structure Search (Node Body : Type*) where
  rank : Node → ℕ
  report : Node → Option Body
  next : Node → Bool → Option Node
  fits : Node → Body → Prop
  valid : ∀ x b, report x = some b → fits x b
  descend : ∀ x i y, next x i = some y → rank y + 3 ≤ rank x
  inherit_fit : ∀ x i y b, next x i = some y → fits y b → fits x b
  cover : ∀ x b, fits x b → report x = some b ∨
    ∃ i y, next x i = some y ∧ fits y b

variable (s : Search Node Body)

/-- A repeated body can be reported in different branches. -/
def collect : ℕ → Node → List Body
  | 0, x => (s.report x).toList
  | h + 1, x => (s.report x).toList ++
    [false, true].flatMap fun i =>
      (s.next x i).toList.flatMap (collect h)

theorem collect_succ {h : ℕ} {x : Node} {b : Body} :
    b ∈ collect s (h + 1) x ↔
      s.report x = some b ∨ ∃ i y, s.next x i = some y ∧ b ∈ collect s h y := by
  rw [collect, List.mem_append, List.mem_flatMap]
  have hi (i : Bool) : i ∈ [false, true] := by cases i <;> simp
  simp only [hi, true_and, List.mem_flatMap, Option.mem_toList]

theorem sound {h : ℕ} {x : Node} {b : Body} (hb : b ∈ collect s h x) :
    s.fits x b := by
  induction h generalizing x with
  | zero =>
    exact s.valid x b (by simpa [collect] using hb)
  | succ h ih =>
    rcases (collect_succ s).mp hb with he | ⟨i, y, hn, hy⟩
    · exact s.valid x b he
    · exact s.inherit_fit x i y b hn (ih hy)

theorem complete {h : ℕ} {x : Node} {b : Body} (hf : s.fits x b)
    (budget : s.rank x < 3 * (h + 1)) : b ∈ collect s h x := by
  induction h generalizing x with
  | zero =>
    rcases s.cover x b hf with hr | ⟨i, y, hn, _⟩
    · simpa [collect] using hr
    · have := s.descend x i y hn
      omega
  | succ h ih =>
    apply (collect_succ s).mpr
    rcases s.cover x b hf with hr | ⟨i, y, hn, hy⟩
    · exact Or.inl hr
    · have := s.descend x i y hn
      exact Or.inr ⟨i, y, hn, ih hy (by omega)⟩

theorem at_spectral_depth (x : Node) (b : Body) :
    b ∈ collect s (s.rank x / 3) x ↔ s.fits x b :=
  ⟨fun hb => sound s hb, fun hf => complete s hf (by omega)⟩

end InverseScattering.RadiationTree
