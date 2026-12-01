module

public import Mathlib.Basic.Real.Basic
public import Mathlib.LinearAlgebra.BilinearMap
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas

/-! # The nonpositive trial space obtained by killing the cross energy -/

public section

set_option autoImplicit false

namespace InverseScattering

variable {V : Type*} [AddCommGroup V] [Module ℝ V]

/-- The cross energy of a right-hand vector, viewed as a functional on the left trial space. -/
@[expose] def pocketCrossPairing (Q : V →ₗ[ℝ] V →ₗ[ℝ] ℝ)
    (E₁ E₂ : Submodule ℝ V) : E₂ →ₗ[ℝ] (E₁ →ₗ[ℝ] ℝ) :=
  Q.flip.domRestrict₁₂ E₂ E₁

theorem pocketCrossPairing_apply (Q : V →ₗ[ℝ] V →ₗ[ℝ] ℝ) (E₁ E₂ : Submodule ℝ V)
    (x : E₁) (y : E₂) :
    pocketCrossPairing Q E₁ E₂ y x = Q (x : V) (y : V) :=
  rfl

/-- Retain the full left trial space and the part of the right space annihilating it. -/
@[expose] def pocketCrossTrial (Q : V →ₗ[ℝ] V →ₗ[ℝ] ℝ)
    (E₁ E₂ : Submodule ℝ V) : Submodule ℝ V :=
  E₁ ⊔ (LinearMap.ker (pocketCrossPairing Q E₁ E₂)).map E₂.subtype

/-- Rank-nullity accounts for the exact dimension lost by imposing the cross constraints. -/
theorem pocketCrossTrial_finrank_add_rank (Q : V →ₗ[ℝ] V →ₗ[ℝ] ℝ)
    (E₁ E₂ : Submodule ℝ V) [Module.Finite ℝ E₁] [Module.Finite ℝ E₂]
    (hdisjoint : Disjoint E₁ E₂) :
    Module.finrank ℝ (pocketCrossTrial Q E₁ E₂) +
      Module.finrank ℝ (LinearMap.range (pocketCrossPairing Q E₁ E₂)) =
        Module.finrank ℝ E₁ + Module.finrank ℝ E₂ := by
  let K := LinearMap.ker (pocketCrossPairing Q E₁ E₂)
  have hK : K.map E₂.subtype ≤ E₂ := by
    rintro _ ⟨y, _, rfl⟩
    exact y.property
  have hsep : Disjoint E₁ (K.map E₂.subtype) := hdisjoint.mono_right hK
  have hsup := Submodule.finrank_sup_add_finrank_inf_eq E₁ (K.map E₂.subtype)
  rw [hsep.eq_bot, finrank_bot, add_zero, Submodule.finrank_map_subtype_eq] at hsup
  have hrank := (pocketCrossPairing Q E₁ E₂).finrank_range_add_finrank_ker
  change Module.finrank ℝ (E₁ ⊔ K.map E₂.subtype : Submodule ℝ V) + _ = _
  change _ + Module.finrank ℝ K = _ at hrank
  omega

/-- Symmetry and the right-kernel constraint eliminate both mixed terms in the energy. -/
theorem pocketCrossTrial_nonpos (Q : V →ₗ[ℝ] V →ₗ[ℝ] ℝ)
    (E₁ E₂ : Submodule ℝ V) (hsymm : ∀ x y, Q x y = Q y x)
    (h₁ : ∀ x ∈ E₁, Q x x ≤ 0) (h₂ : ∀ y ∈ E₂, Q y y ≤ 0)
    {w : V} (hw : w ∈ pocketCrossTrial Q E₁ E₂) :
    Q w w ≤ 0 := by
  obtain ⟨x, hx, _, ⟨y, hy, rfl⟩, rfl⟩ := Submodule.mem_sup.mp hw
  have hker : pocketCrossPairing Q E₁ E₂ y = 0 := LinearMap.mem_ker.mp hy
  have hc : Q x (y : V) = 0 :=
    DFunLike.congr_fun hker (⟨x, hx⟩ : E₁)
  have hc' : Q (y : V) x = 0 := (hsymm _ _).trans hc
  simp only [Submodule.subtype_apply, map_add, LinearMap.add_apply, hc, hc', zero_add, add_zero]
  exact add_nonpos (h₁ x hx) (h₂ y y.property)

/-- Two disjoint three-dimensional spaces yield a nonpositive trial space with dimension
six minus the cross-energy rank. The ambient space itself need not be finite-dimensional. -/
theorem pocketCrossTrial_finrank_sub_and_nonpos (Q : V →ₗ[ℝ] V →ₗ[ℝ] ℝ)
    (E₁ E₂ : Submodule ℝ V) [Module.Finite ℝ E₁] [Module.Finite ℝ E₂]
    (hdisjoint : Disjoint E₁ E₂) (hdim₁ : Module.finrank ℝ E₁ = 3)
    (hdim₂ : Module.finrank ℝ E₂ = 3) (hsymm : ∀ x y, Q x y = Q y x)
    (h₁ : ∀ x ∈ E₁, Q x x ≤ 0) (h₂ : ∀ y ∈ E₂, Q y y ≤ 0) :
    Module.finrank ℝ (pocketCrossTrial Q E₁ E₂) =
        6 - Module.finrank ℝ (LinearMap.range (pocketCrossPairing Q E₁ E₂)) ∧
      ∀ w ∈ pocketCrossTrial Q E₁ E₂, Q w w ≤ 0 := by
  refine ⟨?_, fun _ hw ↦ pocketCrossTrial_nonpos Q E₁ E₂ hsymm h₁ h₂ hw⟩
  have h := pocketCrossTrial_finrank_add_rank Q E₁ E₂ hdisjoint
  omega

end InverseScattering
