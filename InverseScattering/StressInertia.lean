module

public import Mathlib.Basic.Real.Basic
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.Tactic.Linarith

/-! # Two-wall translation tests after removing null boundary readings

The translation domain for two phases is six-dimensional. T maps the phase
space to the quotient by the common null traces. An uncontrolled space is
measured by the rank of A, not by the dimension of the ambient quotient.
The test only needs a sign reversal, not an eigenbasis for the pencil.
-/

public section
set_option autoImplicit false
namespace InverseScattering

open Module LinearMap

variable {W V H : Type*} [AddCommGroup W] [Module ℝ W]
  [AddCommGroup V] [Module ℝ V] [AddCommGroup H] [Module ℝ H]

/-- An anticommuting sign form forces every simultaneously controlled
vector and its quarter turn to be invisible in the quotient. -/
theorem stress_paired_kernel (T : W →ₗ[ℝ] V) (A : V →ₗ[ℝ] H)
    (J : W →ₗ[ℝ] W) (Q : V → ℝ) (hq : Q 0 = 0)
    (hpos : ∀ v, A v = 0 → v ≠ 0 → 0 < Q v)
    (hsign : ∀ w, Q (T (J w)) = -Q (T w)) :
    ker ((A.comp T).prod ((A.comp T).comp J)) ≤ ker T := by
  intro w hw
  have hz : (A (T w), A (T (J w))) = (0, 0) := hw
  have hx : A (T w) = 0 := congrArg Prod.fst hz
  have hy : A (T (J w)) = 0 := congrArg Prod.snd hz
  change T w = 0
  by_contra hn
  have hp := hpos _ hx hn
  have hnonneg : 0 ≤ Q (T (J w)) := by
    by_cases h : T (J w) = 0
    · rw [h, hq]
    · exact (hpos _ hy h).le
  rw [hsign] at hnonneg
  exact (not_lt_of_ge (neg_nonneg.mp hnonneg)) hp

variable [Module.Finite ℝ W] [Module.Finite ℝ H]

/-- A real pencil positive off a small exceptional quotient must have at
least half the visible dimension in the exceptional target. -/
theorem stress_paired_dimension (T : W →ₗ[ℝ] V) (A : V →ₗ[ℝ] H)
    (J : W →ₗ[ℝ] W) (Q : V → ℝ) (hq : Q 0 = 0)
    (hpos : ∀ v, A v = 0 → v ≠ 0 → 0 < Q v)
    (hsign : ∀ w, Q (T (J w)) = -Q (T w)) :
    finrank ℝ W ≤ finrank ℝ (ker T) + 2 * finrank ℝ H := by
  let L := (A.comp T).prod ((A.comp T).comp J)
  have hker : finrank ℝ (ker L) ≤ finrank ℝ (ker T) :=
    Submodule.finrank_mono (stress_paired_kernel T A J Q hq hpos hsign)
  have hdim := L.finrank_range_add_finrank_ker
  have hr : finrank ℝ (range L) ≤ finrank ℝ (H × H) := Submodule.finrank_le _
  rw [Module.finrank_prod] at hr
  omega

/-- Six translation slots, at most one invisible trace, and two
uncontrolled directions exclude the sign reversal of a matching pair. -/
theorem stress_six_slot_exclusion (T : W →ₗ[ℝ] V) (A : V →ₗ[ℝ] H)
    (J : W →ₗ[ℝ] W) (Q : V → ℝ) (hq : Q 0 = 0)
    (hpos : ∀ v, A v = 0 → v ≠ 0 → 0 < Q v)
    (hw : finrank ℝ W = 6) (ht : finrank ℝ (ker T) ≤ 1)
    (ha : finrank ℝ H ≤ 2) :
    ¬ ∀ w, Q (T (J w)) = -Q (T w) := by
  intro h
  have := stress_paired_dimension T A J Q hq hpos h
  omega

/-- The weighted cut-off energy is bounded independently of the depth
once the Dirichlet form absorbs the weighted gradient term. -/
theorem stress_weighted_absorption (energy gradient error : ℝ)
    (h : energy = error + gradient / 4) (hg : gradient ≤ energy) :
    3 * energy ≤ 4 * error := by
  linarith

end InverseScattering
