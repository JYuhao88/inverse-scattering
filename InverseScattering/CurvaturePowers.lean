module

public import Mathlib.Algebra.BigOperators.Group.Finset.Basic

/-! # Leading exponents of two curvature observables

The geometric asymptotics, transfer to real roots and the physical zero
theorem are analytic inputs. Here we verify that after substitution the
selected leading monomials cannot cancel as a formal two-variable sum.
-/

public section
set_option autoImplicit false
namespace InverseScattering.CurvaturePowers

abbrev Powers := ℕ × ℕ

/-- The substitutions A and AB. -/
theorem meanGauss : Function.Injective
    (fun i : Powers => (i.1 + i.2, i.2)) := by
  rintro ⟨a,b⟩ ⟨c,d⟩ h
  change (a+b,b) = (c+d,d) at h
  obtain ⟨h₁,h₂⟩ := Prod.mk.inj h
  subst d
  exact Prod.ext (Nat.add_right_cancel h₁) rfl

/-- The substitutions A or AB, paired with B^j. -/
theorem curvatureJet (s j : ℕ) (hj : 0 < j) :
    Function.Injective (fun i : Powers => (i.1, s*i.1 + j*i.2)) := by
  rintro ⟨a,b⟩ ⟨c,d⟩ h
  change (a,s*a+j*b) = (c,s*c+j*d) at h
  obtain ⟨h₁,h₂⟩ := Prod.mk.inj h
  subst c
  exact Prod.ext rfl (Nat.eq_of_mul_eq_mul_left hj (Nat.add_left_cancel h₂))

/-- For a finite leading support, one surviving coefficient is sufficient.
The coefficients already include the angular factors at the chosen ray. -/
theorem coefficient {R : Type*} [AddCommMonoid R] (S : Finset Powers)
    (f : Powers → Powers) (hf : Function.Injective f) (c : Powers → R)
    (i : Powers) (hi : i ∈ S) (hc : c i ≠ 0) :
    (∑ j ∈ S, if f j = f i then c j else 0) ≠ 0 := by
  rw [Finset.sum_eq_single_of_mem i hi]
  · simpa using hc
  · intro j _ h
    have hne : f j ≠ f i := fun e => h (hf e)
    simp [hne]

/-- At degree 80 the count in the two-circle construction already suffices. -/
theorem twoCircles :
    16 * (4 * (80 + 1) + 1) + 2 < (80 + 1)^2 := by decide

end InverseScattering.CurvaturePowers
