module

public import InverseScattering.ShellMatching
public import InverseScattering.HelmholtzSymmetry
public import InverseScattering.PointTraceWitness

/-! # The space of outer normal traces of classical Dirichlet shell solutions -/

public section

open Set
open scoped Laplacian

set_option autoImplicit false

namespace InverseScattering

/-- Traces are functions on the boundary itself. The normal is oriented out
of the outer obstacle and sampled at negative parameters. When the rays
approach through the domain, only the closed-domain values enter the trace. -/
@[expose] noncomputable def classicalShellTraceSpace (k : ℝ) (Ω Γ : Set Space3)
    (ν : Space3 → Space3) : Submodule ℂ (Γ → ℂ) where
  carrier := {g | ∃ u : Space3 → ℂ, SolvesHelmholtzOn k u Ω ∧ ContinuousOn u (closure Ω) ∧
    EqOn u 0 (frontier Ω) ∧ ∀ x : Γ,
      HasDerivWithinAt (u ∘ normalRay x (ν x)) (g x) (Iio (0 : ℝ)) 0}
  zero_mem' := by
    refine ⟨0, ?_, continuousOn_const, fun _ _ => rfl, fun _ => hasDerivWithinAt_const _ _ _⟩
    intro x _
    exact ⟨contDiffAt_const, by simp [Pi.zero_def]⟩
  add_mem' := by
    rintro g h ⟨u, hu, huc, huz, hut⟩ ⟨v, hv, hvc, hvz, hvt⟩
    refine ⟨u + v, hu.add hv, huc.add hvc, fun x hx => ?_, fun x => (hut x).add (hvt x)⟩
    simp only [Pi.add_apply, huz hx, hvz hx, Pi.zero_apply, add_zero]
  smul_mem' := by
    rintro c g ⟨u, hu, huc, huz, hut⟩
    refine ⟨c • u, hu.smul c, huc.const_smul c, fun x hx => ?_, fun x => (hut x).const_smul c⟩
    simp only [Pi.smul_apply, huz hx, Pi.zero_apply, smul_zero]

/-- The matched exterior trace lies in the actual space of attainable shell
traces on the interface, including in the presence of resonant multiplicity. -/
theorem ShellNormalMatch.mem_traceSpace {k : ℝ} {Ω Γ : Set Space3} {ν : Space3 → Space3}
    {g u : Space3 → ℂ} (h : ShellNormalMatch k Ω Γ ν g u) :
    (fun x : Γ => g x) ∈ classicalShellTraceSpace k Ω Γ ν :=
  ⟨u, h.mode.equation, h.mode.continuousUpTo, h.mode.zeroBoundary,
    fun x => h.normalTrace x x.property⟩

/-- A finite boundary certificate rules out matching of the prescribed trace
by any shell mode. Checking this direction needs no dimension hypothesis. -/
theorem no_shellNormalMatch_of_point_witness
    {k : ℝ} {Ω Γ : Set Space3} {ν : Space3 → Space3} {g : Space3 → ℂ}
    (c : Γ →₀ ℂ)
    (hzero : ∀ t ∈ classicalShellTraceSpace k Ω Γ ν, (∑ x ∈ c.support, c x * t x) = 0)
    (hne : (∑ x ∈ c.support, c x * g x) ≠ 0) :
    ¬ ∃ u, ShellNormalMatch k Ω Γ ν g u := by
  rintro ⟨u, hu⟩
  exact hne (hzero _ hu.mem_traceSpace)

end InverseScattering
