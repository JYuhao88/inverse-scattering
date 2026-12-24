module

public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.Algebra.Polynomial.Degree.Operations
public import Mathlib.Basic.Real.Basic

/-! Finite algebra for the pressure test. The incident atom, boundary jumps,
spectral sign and continuation across the inner domain are analytic inputs. -/

public section

set_option autoImplicit false
namespace InverseScattering.PressureInertia

variable {𝕜 : Type*} [Field 𝕜]

/-- Restriction to a complex null line turns the reflected product
identity on the complex sphere into a polynomial identity in one variable. -/
theorem lineConstant (p q : Polynomial 𝕜) {b : 𝕜} (hb : b ≠ 0)
    (eq : p * q = Polynomial.C b) : p.natDegree = 0 := by
  have h : p * q ≠ 0 := by
    rw [eq]
    exact Polynomial.C_ne_zero.mpr hb
  obtain ⟨hp,hq⟩ := mul_ne_zero_iff.mp h
  have t := Polynomial.natDegree_mul hp hq
  rw [eq, Polynomial.natDegree_C] at t
  omega

variable {S H V X L A : Type*}
  [AddCommGroup S] [Module 𝕜 S] [Module.Finite 𝕜 S]
  [AddCommGroup H] [Module 𝕜 H] [Module.Finite 𝕜 H]
  [AddCommGroup V] [Module 𝕜 V] [Module.Finite 𝕜 V]
  [AddCommGroup X] [Module 𝕜 X] [Module.Finite 𝕜 X]
  [AddCommGroup L] [Module 𝕜 L] [Module.Finite 𝕜 L]

/-- The four trial blocks consist of strict low modes of the cut pieces,
inner critical modes, independent physical radiation columns and a
nonpositive subspace of the pressure comparison. -/
theorem budget (low : (S × H × V × X) →ₗ[𝕜] L)
    (form : (S × H × V × X) → ℝ)
    (physical : V → A) (probe : X → A)
    (sign : ∀ a, form a ≤ 0)
    (strict : ∀ a, form a = 0 → a.1 = 0)
    (spectral : ∀ a, low a = 0 → 0 ≤ form a)
    (jump : ∀ h v x, low (0,h,v,x) = 0 → form (0,h,v,x) = 0 →
      physical v = probe x)
    (separate : ∀ v x, physical v = probe x → v = 0 ∧ x = 0)
    (inner : ∀ h, low (0,h,0,0) = 0 → form (0,h,0,0) = 0 → h = 0) :
    Module.finrank 𝕜 S + (Module.finrank 𝕜 H +
      (Module.finrank 𝕜 V + Module.finrank 𝕜 X)) ≤ Module.finrank 𝕜 L := by
  have zero : ∀ a, low a = 0 → a = 0 := by
    rintro ⟨s,h,v,x⟩ ha
    have he := le_antisymm (sign _) (spectral _ ha)
    have hs : s = 0 := strict _ he
    subst s
    obtain ⟨hv,hx⟩ := separate v x (jump h v x ha he)
    subst v
    subst x
    have hh := inner h ha he
    subst h
    rfl
  have inj : Function.Injective low := by
    intro a b eq
    apply sub_eq_zero.mp
    apply zero
    rw [map_sub, eq, sub_self]
  simpa only [Module.finrank_prod] using low.finrank_le_finrank_of_injective inj

theorem saturation {n m ni h ρ x : ℕ}
    (budget : ni + m + (h + (ρ + x)) ≤ n)
    (occupied : 2 ≤ h + ρ) (loss : n ≤ m + 2) :
    x = 0 ∧ ni = 0 ∧ h + ρ = 2 := by omega

end InverseScattering.PressureInertia
