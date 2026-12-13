module

public import Mathlib.Analysis.Normed.Module.FiniteDimension
public import Mathlib.Analysis.Complex.Basic

/-! # Maximal rank under real changes of shape

The missing column is zero at the initial speed and has an image outside
the old span at the perturbing speed. The perturbation parameter is real,
even though rank is over the complex numbers.
-/

public section

open Filter Set
open scoped Topology

set_option autoImplicit false
namespace InverseScattering

variable {ι E : Type*} [Finite ι] [NormedAddCommGroup E] [NormedSpace ℂ E]

/-- After dividing the last column by t, openness gives independence
along a punctured real interval. Then restore its original scaling. -/
theorem shell_rank_add_column (f g : ι → E) (y : E)
    (hf : LinearIndependent ℂ f) (hy : y ∉ Submodule.span ℂ (range f)) :
    ∀ᶠ t : ℝ in 𝓝[≠] 0, LinearIndependent ℂ (fun o : Option ι =>
      match o with
      | none => (t : ℂ) • y
      | some i => f i + (t : ℂ) • g i) := by
  let u (t : ℝ) (o : Option ι) : E :=
    match o with
    | none => y
    | some i => f i + (t : ℂ) • g i
  have hu : Continuous u := by
    apply continuous_pi
    intro o
    cases o with
    | none => exact continuous_const
    | some i =>
      exact continuous_const.add (Complex.continuous_ofReal.smul continuous_const)
  have h0 : LinearIndependent ℂ (u 0) := by
    rw [linearIndependent_option]
    simpa [Function.comp_def, u] using And.intro hf hy
  have hev := (hu.tendsto 0).eventually h0.eventually
  filter_upwards [hev.filter_mono nhdsWithin_le_nhds,
    self_mem_nhdsWithin (a := (0 : ℝ)) (s := {0}ᶜ)] with t ht ht0
  change t ≠ 0 at ht0
  let s : Option ι → ℂˣ
    | none => Units.mk0 (t : ℂ) (Complex.ofReal_ne_zero.mpr ht0)
    | some _ => 1
  convert ht.units_smul s using 1
  funext o
  cases o <;> simp [u, s]

/-- A maximal independent family forces every perturbation of a
vanishing column back into the old finite span. -/
theorem shell_rank_at_maximum {X : Type*} (A B : X → E) (v : ι → X) (z : X)
    (h : LinearIndependent ℂ (A ∘ v)) (hz : A z = 0)
    (hmax : ∀ t : ℝ, ¬ LinearIndependent ℂ (fun o : Option ι =>
      let x := Option.elim o z v
      A x + (t : ℂ) • B x)) :
    B z ∈ Submodule.span ℂ (range (A ∘ v)) := by
  by_contra hn
  obtain ⟨t, ht⟩ := (shell_rank_add_column (A ∘ v) (B ∘ v) (B z) h hn).exists
  apply hmax t
  convert ht using 1
  funext o
  cases o <;> simp [Option.elim, hz]

end InverseScattering
