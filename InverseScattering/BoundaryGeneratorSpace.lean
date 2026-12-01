module

public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas

/-! # Iterated boundary-generator tests on a finite-dimensional trace space -/

public section

set_option autoImplicit false

namespace InverseScattering

variable {𝕜 E ι : Type*} [Field 𝕜] [AddCommGroup E] [Module 𝕜 E]

/-- Descending trace spaces: at each step retain vectors whose images
under every generator still lie in the previous space. -/
@[expose] def boundaryGeneratorSpace (D : ι → E →ₗ[𝕜] E) (T : Submodule 𝕜 E) :
    ℕ → Submodule 𝕜 E
  | 0 => T
  | n + 1 => boundaryGeneratorSpace D T n ⊓
      ⨅ i, (boundaryGeneratorSpace D T n).comap (D i)

theorem mem_boundaryGeneratorSpace_succ (D : ι → E →ₗ[𝕜] E) (T : Submodule 𝕜 E)
    (n : ℕ) (v : E) :
    v ∈ boundaryGeneratorSpace D T (n + 1) ↔
      v ∈ boundaryGeneratorSpace D T n ∧
        ∀ i, D i v ∈ boundaryGeneratorSpace D T n := by
  simp only [boundaryGeneratorSpace, Submodule.mem_inf, Submodule.mem_iInf,
    Submodule.mem_comap]

theorem boundaryGeneratorSpace_antitone (D : ι → E →ₗ[𝕜] E) (T : Submodule 𝕜 E) :
    Antitone (boundaryGeneratorSpace D T) :=
  antitone_nat_of_succ_le fun _ => inf_le_left

private theorem boundaryGeneratorSpace_plateau_later
    (D : ι → E →ₗ[𝕜] E) (T : Submodule 𝕜 E) {n m : ℕ} (hnm : n ≤ m)
    (h : boundaryGeneratorSpace D T (n + 1) = boundaryGeneratorSpace D T n) :
    boundaryGeneratorSpace D T (m + 1) = boundaryGeneratorSpace D T m := by
  induction m, hnm using Nat.le_induction with
  | base => exact h
  | succ k _ ih =>
    exact congrArg (fun V : Submodule 𝕜 E => V ⊓ ⨅ i, V.comap (D i)) ih

/-- The first dim T tests already give a stable space, even when the
ambient space is infinite dimensional. -/
theorem boundaryGeneratorSpace_stable (D : ι → E →ₗ[𝕜] E) (T : Submodule 𝕜 E)
    [FiniteDimensional 𝕜 T] :
    boundaryGeneratorSpace D T (Module.finrank 𝕜 T + 1) =
      boundaryGeneratorSpace D T (Module.finrank 𝕜 T) := by
  by_contra h
  -- The negated equality cannot permit a plateau at any earlier index.
  have hlen (j : ℕ) (hj : j ≤ Module.finrank 𝕜 T) :
      Module.finrank 𝕜 (boundaryGeneratorSpace D T (j + 1)) <
        Module.finrank 𝕜 (boundaryGeneratorSpace D T j) := by
    have hle : boundaryGeneratorSpace D T (j + 1) ≤ boundaryGeneratorSpace D T j :=
      boundaryGeneratorSpace_antitone D T (Nat.le_succ j)
    have hne : boundaryGeneratorSpace D T (j + 1) ≠ boundaryGeneratorSpace D T j :=
      fun hplateau => h (boundaryGeneratorSpace_plateau_later D T hj hplateau)
    have hleT : boundaryGeneratorSpace D T j ≤ T :=
      boundaryGeneratorSpace_antitone D T (Nat.zero_le j)
    let _ : FiniteDimensional 𝕜 (boundaryGeneratorSpace D T j) :=
      Module.Finite.of_injective (Submodule.inclusion hleT) (Submodule.inclusion_injective hleT)
    exact Submodule.finrank_lt_finrank_of_lt (lt_of_le_of_ne hle hne)
  have hbound (n : ℕ) (hn : n ≤ Module.finrank 𝕜 T + 1) :
      Module.finrank 𝕜 (boundaryGeneratorSpace D T n) + n ≤ Module.finrank 𝕜 T := by
    induction n with
    | zero => exact le_rfl
    | succ j ih =>
      have hstep := hlen j (by omega)
      have hprev := ih (by omega)
      omega
  have htooLong := hbound (Module.finrank 𝕜 T + 1) le_rfl
  omega

/-- A word acts in the order in which its generators are listed. -/
@[expose] def boundaryGeneratorWordAction (D : ι → E →ₗ[𝕜] E) : List ι → E → E
  | [], v => v
  | i :: w, v => boundaryGeneratorWordAction D w (D i v)

/-- Membership at a finite depth tests agreement with the trace space for
every word of length at most that depth. -/
theorem mem_boundaryGeneratorSpace_iff_words
    (D : ι → E →ₗ[𝕜] E) (T : Submodule 𝕜 E) (n : ℕ) (v : E) :
    v ∈ boundaryGeneratorSpace D T n ↔
      ∀ w : List ι, w.length ≤ n → boundaryGeneratorWordAction D w v ∈ T := by
  induction n generalizing v with
  | zero =>
    constructor
    · intro hv w hw
      obtain rfl := List.length_eq_zero_iff.mp (Nat.eq_zero_of_le_zero hw)
      exact hv
    · intro h
      exact h [] (by simp)
  | succ n ih =>
    rw [mem_boundaryGeneratorSpace_succ]
    constructor
    · rintro ⟨hv, hD⟩ w hw
      cases w with
      | nil => exact (ih v).1 hv [] (by simp)
      | cons i w =>
        have hw' : w.length ≤ n := Nat.le_of_succ_le_succ hw
        exact (ih (D i v)).1 (hD i) w hw'
    · intro h
      refine ⟨(ih v).2 (fun w hw => h w (Nat.le_trans hw (Nat.le_succ n))), ?_⟩
      intro i
      apply (ih (D i v)).2
      intro w hw
      exact h (i :: w) (Nat.succ_le_succ hw)

/-- At the dimension bound, the retained space is invariant under each
generator. -/
theorem boundaryGeneratorSpace_mem_of_mem_stable
    (D : ι → E →ₗ[𝕜] E) (T : Submodule 𝕜 E) [FiniteDimensional 𝕜 T]
    {v : E} (hv : v ∈ boundaryGeneratorSpace D T (Module.finrank 𝕜 T)) (i : ι) :
    D i v ∈ boundaryGeneratorSpace D T (Module.finrank 𝕜 T) := by
  have h : v ∈ boundaryGeneratorSpace D T (Module.finrank 𝕜 T + 1) := by
    rw [boundaryGeneratorSpace_stable]
    exact hv
  exact ((mem_boundaryGeneratorSpace_succ D T _ _).1 h).2 i

/-- Finite testing at depth dim T is equivalent to testing words of every
length. -/
theorem mem_boundaryGeneratorSpace_stable_iff_all_words
    (D : ι → E →ₗ[𝕜] E) (T : Submodule 𝕜 E) [FiniteDimensional 𝕜 T] (v : E) :
    v ∈ boundaryGeneratorSpace D T (Module.finrank 𝕜 T) ↔
      ∀ w : List ι, boundaryGeneratorWordAction D w v ∈ T := by
  constructor
  · intro hv w
    have hword (x : E) (hx : x ∈ boundaryGeneratorSpace D T (Module.finrank 𝕜 T)) :
        boundaryGeneratorWordAction D w x ∈ boundaryGeneratorSpace D T (Module.finrank 𝕜 T) := by
      induction w generalizing x with
      | nil => exact hx
      | cons i w ih =>
        exact ih (D i x) (boundaryGeneratorSpace_mem_of_mem_stable D T hx i)
    exact boundaryGeneratorSpace_antitone D T (Nat.zero_le _) (hword v hv)
  · intro h
    exact (mem_boundaryGeneratorSpace_iff_words D T _ v).2 (fun w _ => h w)

/-- Every index at or beyond the dimension bound gives the same space. -/
theorem boundaryGeneratorSpace_eq_of_finrank_le
    (D : ι → E →ₗ[𝕜] E) (T : Submodule 𝕜 E) [FiniteDimensional 𝕜 T]
    {n : ℕ} (hn : Module.finrank 𝕜 T ≤ n) :
    boundaryGeneratorSpace D T n = boundaryGeneratorSpace D T (Module.finrank 𝕜 T) := by
  refine le_antisymm (boundaryGeneratorSpace_antitone D T hn) ?_
  intro v hv
  have hall := (mem_boundaryGeneratorSpace_stable_iff_all_words D T v).1 hv
  exact (mem_boundaryGeneratorSpace_iff_words D T n v).2 (fun w _ => hall w)

/-- Any generator-invariant subspace contained in T survives all tests. -/
theorem le_boundaryGeneratorSpace_of_invariant
    (D : ι → E →ₗ[𝕜] E) (T W : Submodule 𝕜 E) (hWT : W ≤ T)
    (hW : ∀ i, ∀ v ∈ W, D i v ∈ W) (n : ℕ) :
    W ≤ boundaryGeneratorSpace D T n := by
  induction n with
  | zero => exact hWT
  | succ n ih =>
    intro v hv
    exact (mem_boundaryGeneratorSpace_succ D T n v).2
      ⟨ih hv, fun i => ih (hW i v hv)⟩

/-- Every joint eigenvector already in the trace space survives at every
depth, with no dimensional assumption. -/
theorem mem_boundaryGeneratorSpace_of_joint_eigenvector
    (D : ι → E →ₗ[𝕜] E) (T : Submodule 𝕜 E) {v : E} (hv : v ∈ T)
    (χ : ι → 𝕜) (hEig : ∀ i, D i v = χ i • v) (n : ℕ) :
    v ∈ boundaryGeneratorSpace D T n := by
  induction n with
  | zero => exact hv
  | succ n ih =>
    refine (mem_boundaryGeneratorSpace_succ D T n v).2 ⟨ih, fun i => ?_⟩
    rw [hEig i]
    exact Submodule.smul_mem _ _ ih

end InverseScattering
