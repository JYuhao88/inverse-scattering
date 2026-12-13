module

public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.Order.Filter.Basic
public import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.LinearCombination

/-! # Extracting atoms from scalar wall tests

The two filters distinguish exceptional sets for the coefficient measure
and for area measure. The Fubini identity and analyticity on the sphere
are inputs. No comparison of null sets for the two filters is required.
-/

public section
set_option autoImplicit false

namespace InverseScattering

open Filter Module

variable {𝕜 A W : Type*} [Field 𝕜] [AddCommGroup W] [Module 𝕜 W]

/-- After taking the absolutely continuous part in the second variable,
the entire essential span is killed off the exceptional set. -/
theorem wall_measure_support
    (coeff area : Filter A) (M : Set A)
    (D : A → A → 𝕜) (h : A → W →ₗ[𝕜] 𝕜) (g : A → W)
    (hspan : ∀ l : W →ₗ[𝕜] 𝕜, (∀ᶠ b in area, l (g b) = 0) → l = 0)
    (hzero : ∀ᶠ a in coeff, ∀ᶠ b in area, D a b * h a (g b) = 0)
    (hrow : ∀ a ∉ M, ∀ᶠ b in area, D a b ≠ 0) :
    ∀ᶠ a in coeff, a ∉ M → h a = 0 := by
  apply hzero.mono
  intro a ha haM
  apply hspan
  apply (ha.and (hrow a haM)).mono
  intro b hb
  exact (mul_eq_zero.mp hb.1).resolve_left hb.2

/-- A linear family of measures is jointly determined by the atoms on M
when all its densities vanish off M. The domain is the essential span. -/
theorem wall_atom_injection
    (coeff : Filter A) (M : Set A) (h : A → W →ₗ[𝕜] 𝕜)
    (atoms : W →ₗ[𝕜] (M → 𝕜))
    (hsupp : ∀ᶠ a in coeff, a ∉ M → h a = 0)
    (hdet : ∀ w, atoms w = 0 → (∀ᶠ a in coeff, a ∉ M → h a w = 0) → w = 0) :
    Function.Injective atoms := by
  intro u v huv
  apply sub_eq_zero.mp
  apply hdet
  · rw [map_sub, huv, sub_self]
  · apply hsupp.mono
    intro a ha haM
    rw [ha haM]
    rfl

/-- The radiation space is a quotient of two copies of the essential
span (the second copy is coordinatized in a conjugate basis). -/
theorem wall_atom_rank {V : Type*} [AddCommGroup V] [Module 𝕜 V]
    [Module.Finite 𝕜 W] [Module.Finite 𝕜 V]
    (M : Set A) [Fintype M] (atoms : W →ₗ[𝕜] (M → 𝕜))
    (rad : W × W →ₗ[𝕜] V) (hinj : Function.Injective atoms)
    (hsurj : Function.Surjective rad) :
    finrank 𝕜 V ≤ 2 * Fintype.card M := by
  have h₁ := atoms.finrank_le_finrank_of_injective hinj
  have h₂ := rad.finrank_le_finrank_of_surjective hsurj
  rw [Module.finrank_fintype_fun_eq_card] at h₁
  rw [Module.finrank_prod] at h₂
  omega

/-- A complex determinant survives despite balanced real pencils. -/
theorem wall_block_injection (z t : 𝕜) (h : z ^ 2 + t ^ 2 ≠ 0)
    (u v : 𝕜) (hu : z * u + t * v = 0) (hv : t * u - z * v = 0) :
    u = 0 ∧ v = 0 := by
  constructor
  · apply (mul_eq_zero.mp (show (z ^ 2 + t ^ 2) * u = 0 from ?_)).resolve_left h
    linear_combination z * hu + t * hv
  · apply (mul_eq_zero.mp (show (z ^ 2 + t ^ 2) * v = 0 from ?_)).resolve_left h
    linear_combination t * hu - z * hv

end InverseScattering
