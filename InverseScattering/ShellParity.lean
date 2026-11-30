module

public import InverseScattering.ShellTraceSpace
public import InverseScattering.HelmholtzSymmetry
import Mathlib.Tactic.Ring

/-! # Mirror decomposition of the actual shell normal trace space -/

public section

open Set

set_option autoImplicit false

namespace InverseScattering

variable {k : ℝ} {Ω Γ : Set Space3} {ν : Space3 → Space3}

/-- Pullback of an attainable boundary trace is attainable when the isometry
preserves the shell, sends the interface into itself, and transports its
chosen normal. -/
theorem shellTraceSpace_comp_isometry {g : Γ → ℂ}
    (hg : g ∈ classicalShellTraceSpace k Ω Γ ν) (A : Space3 ≃ₗᵢ[ℝ] Space3)
    (hΩ : A ⁻¹' Ω = Ω) (hΓ : MapsTo A Γ Γ) (hν : ∀ x ∈ Γ, A (ν x) = ν (A x)) :
    (fun x : Γ => g ⟨A x, hΓ x.property⟩) ∈ classicalShellTraceSpace k Ω Γ ν := by
  obtain ⟨u, hu, hc, hz, hTrace⟩ := hg
  have hOpen : IsOpenMap A := A.toHomeomorph.isOpenMap
  have hcl : A ⁻¹' closure Ω = closure Ω := by
    rw [hOpen.preimage_closure_eq_closure_preimage A.continuous, hΩ]
  have hfr : A ⁻¹' frontier Ω = frontier Ω := by
    rw [hOpen.preimage_frontier_eq_frontier_preimage A.continuous, hΩ]
  refine ⟨u ∘ A, by simpa only [hΩ] using hu.comp_isometry A,
    hc.comp A.continuous.continuousOn (fun _ hx => hcl.symm.subset hx), ?_, ?_⟩
  · exact fun _ hx => hz (hfr.symm.subset hx)
  · intro x
    have he : (u ∘ A) ∘ normalRay x (ν x) = u ∘ normalRay (A x) (ν (A x)) := by
      funext t
      simp only [Function.comp_apply, normalRay, map_add, map_smul, hν x x.property]
    rw [he]
    exact hTrace ⟨A x, hΓ x.property⟩

/-- For a mirror preserving the shell and its normal, the prescribed trace is
attainable exactly when its symmetric and antisymmetric combinations are
both attainable. The unnormalized combinations keep the formula independent
of any choice of real standing-wave phase. -/
theorem mem_shellTraceSpace_iff_mirror_parts {g : Γ → ℂ}
    (A : Space3 ≃ₗᵢ[ℝ] Space3) (hΩ : A ⁻¹' Ω = Ω) (hΓ : MapsTo A Γ Γ)
    (hν : ∀ x ∈ Γ, A (ν x) = ν (A x)) :
    g ∈ classicalShellTraceSpace k Ω Γ ν ↔
      g + (fun x : Γ => g ⟨A x, hΓ x.property⟩) ∈ classicalShellTraceSpace k Ω Γ ν ∧
      g - (fun x : Γ => g ⟨A x, hΓ x.property⟩) ∈ classicalShellTraceSpace k Ω Γ ν := by
  let T := classicalShellTraceSpace k Ω Γ ν
  constructor
  · intro hg
    have hp := shellTraceSpace_comp_isometry hg A hΩ hΓ hν
    exact ⟨T.add_mem hg hp, T.sub_mem hg hp⟩
  · rintro ⟨he, ho⟩
    have h := T.smul_mem (2 : ℂ)⁻¹ (T.add_mem he ho)
    convert h using 1
    ext x
    simp only [Pi.smul_apply, smul_eq_mul, Pi.add_apply, Pi.sub_apply]
    ring

/-- The parity sector of a trace space is a submodule of the same boundary
function space. The argument `σ` is set to +1 or -1 for a reflection. -/
@[expose] def traceParitySector {X : Type*} (T : Submodule ℂ (X → ℂ))
    (S : X → X) (σ : ℂ) : Submodule ℂ (X → ℂ) where
  carrier := {g | g ∈ T ∧ ∀ x, g (S x) = σ * g x}
  zero_mem' := ⟨T.zero_mem, by simp⟩
  add_mem' := fun ⟨hg, he⟩ ⟨hh, hf⟩ => ⟨T.add_mem hg hh, fun x => by
    simp only [Pi.add_apply, he, hf, mul_add]⟩
  smul_mem' := fun c _ ⟨hg, he⟩ => ⟨T.smul_mem c hg, fun x => by
    simp only [Pi.smul_apply, smul_eq_mul, he]
    ring⟩

/-- Exact even/odd sector test for the complex exterior trace. Finite point
witnesses can now be taken in either sector, using that sector's dimension. -/
theorem mem_shellTraceSpace_iff_mem_parity_sectors {g : Γ → ℂ}
    (A : Space3 ≃ₗᵢ[ℝ] Space3) (hInv : Function.Involutive A)
    (hΩ : A ⁻¹' Ω = Ω) (hΓ : MapsTo A Γ Γ) (hν : ∀ x ∈ Γ, A (ν x) = ν (A x)) :
    let S := fun x : Γ => (⟨A x, hΓ x.property⟩ : Γ)
    let T := classicalShellTraceSpace k Ω Γ ν
    g ∈ T ↔ g + g ∘ S ∈ traceParitySector T S 1 ∧ g - g ∘ S ∈ traceParitySector T S (-1) := by
  dsimp only
  let S := fun x : Γ => (⟨A x, hΓ x.property⟩ : Γ)
  have hinv (x : Γ) : S (S x) = x := Subtype.ext (hInv x)
  have hParts := mem_shellTraceSpace_iff_mirror_parts (k := k) (g := g) A hΩ hΓ hν
  constructor
  · intro hg
    obtain ⟨he, ho⟩ := hParts.mp hg
    refine ⟨⟨he, ?_⟩, ⟨ho, ?_⟩⟩
    · intro x
      change g (S x) + g (S (S x)) = 1 * (g x + g (S x))
      rw [hinv, one_mul, add_comm]
    · intro x
      change g (S x) - g (S (S x)) = -1 * (g x - g (S x))
      rw [hinv]
      ring
  · rintro ⟨⟨he, _⟩, ⟨ho, _⟩⟩
    exact hParts.mpr ⟨he, ho⟩

end InverseScattering
