module

public import Mathlib.Algebra.Group.Hom.Basic
import Mathlib.Tactic.Abel
public import Mathlib.Algebra.Group.Basic

/-! # The axial multiplier and its conjugate

X is the wall space. Y is the smooth angular space. Z permits a fixed
finite part at the incident pole. The analytic inputs are the translation
identity and the two-sided inverse laws between these specific spaces.
-/

public section
set_option autoImplicit false
namespace InverseScattering.AxialTransform

variable {X Y Z : Type*} [AddCommGroup X] [AddCommGroup Y] [AddCommGroup Z]

/-- Resolvent identity without multiplying two angular distributions. -/
theorem exchange (A : X →+ Y) (B : Z →+ X) (r s : Z →+ Y) (D E : Y →+ Z)
    (h : ∀ z, A (B z) = s z - r z) (hr : ∀ z, D (r z) = z)
    (hs : ∀ f, s (E f) = f) (f : Y) :
    D (A (B (E f))) = D f - E f := by
  rw [h, hs, map_sub, hr]

/-- The inverse laws on the wall. No inverse of either radiation map is used. -/
theorem inverse (A : X →+ Y) (B : Z →+ X) (r s : Z →+ Y) (D E : Y →+ Z)
    (h : ∀ z, A (B z) = s z - r z)
    (hr : ∀ z, D (r z) = z) (hr' : ∀ f, r (D f) = f)
    (hs : ∀ z, E (s z) = z) (hs' : ∀ f, s (E f) = f) (x : X) :
    let L := fun u => u + B (D (A u))
    let K := fun u => u - B (E (A u))
    L (K x) = x ∧ K (L x) = x := by
  dsimp only
  constructor
  · rw [map_sub, map_sub, exchange A B r s D E h hr hs', map_sub, map_sub]
    abel
  · have opp : E (A (B (D (A x)))) = D (A x) - E (A x) := by
      rw [h, hr', map_sub, hs]
    rw [map_add, map_add, opp, map_add, map_sub]
    abel

/-- The physical column is recovered from the atom readout. -/
theorem recover (A : X →+ Y) (B : Z →+ X) (r : Z →+ Y) (D : Y →+ Z)
    (hr : ∀ z, D (r z) = z) (x x₀ : X) (a : Z)
    (htrace : x = x₀ + B a) (hfar : A x = -(r a)) :
    x + B (D (A x)) = x₀ := by
  rw [hfar, map_neg, hr, map_neg, htrace]
  abel

end InverseScattering.AxialTransform

