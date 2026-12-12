module

public import Mathlib.Basic.Complex.Basic
import Mathlib.Tactic.LinearCombination

/-! # Changing the origin of the mixed angular trace test

In the fraction field of the spinor cone modulo w, the three components
of X are independent over the constant field. A primitive angular tuple
gives a vector Y orthogonal to X. A common scalar shear can cancel the
last component at three noncollinear origins only if Y vanishes there.
The polynomial model and the translation rule are external inputs.
-/

public section

set_option autoImplicit false
namespace InverseScattering

/-- Cofactor expansion for three homogeneous linear constraints. -/
theorem mixed_trace_cofactors {F : Type*} [Field F]
    (x y z a b c l m n u v t : F)
    (hx : x*u + y*v + z*t = 0)
    (ha : a*u + b*v + c*t = 0)
    (hl : l*u + m*v + n*t = 0)
    (hdet : (b*n-c*m)*x + (c*l-a*n)*y + (a*m-b*l)*z ≠ 0) :
    u = 0 ∧ v = 0 ∧ t = 0 := by
  refine ⟨?_, ?_, ?_⟩
  · apply (mul_eq_zero.mp (show ((b*n-c*m)*x + (c*l-a*n)*y + (a*m-b*l)*z)*u = 0 from
      by linear_combination (b*n-c*m)*hx + (z*m-y*n)*ha + (y*c-z*b)*hl)).resolve_left hdet
  · apply (mul_eq_zero.mp (show ((b*n-c*m)*x + (c*l-a*n)*y + (a*m-b*l)*z)*v = 0 from
      by linear_combination (c*l-a*n)*hx + (x*n-z*l)*ha + (z*a-x*c)*hl)).resolve_left hdet
  · apply (mul_eq_zero.mp (show ((b*n-c*m)*x + (c*l-a*n)*y + (a*m-b*l)*z)*t = 0 from
      by linear_combination (a*m-b*l)*hx + (y*l-x*m)*ha + (x*b-y*a)*hl)).resolve_left hdet

/-- Use the first center as origin and write the other two as differences.
Here the nonzero common factor of the shift is absorbed in the scalar g. -/
theorem three_origin_shear {K F : Type*} [Field K] [Field F] (i : K →+* F)
    (x y z u v t g : F) (a b c l m n : K)
    (hind : ∀ A B C : K, i A*x + i B*y + i C*z = 0 → A = 0 ∧ B = 0 ∧ C = 0)
    (hcross : ¬(b*n-c*m = 0 ∧ c*l-a*n = 0 ∧ a*m-b*l = 0))
    (htan : x*u + y*v + z*t = 0) (hzero : g = 0)
    (hfirst : g - (i a*u + i b*v + i c*t) = 0)
    (hsecond : g - (i l*u + i m*v + i n*t) = 0) :
    u = 0 ∧ v = 0 ∧ t = 0 := by
  refine mixed_trace_cofactors x y z (i a) (i b) (i c) (i l) (i m) (i n) u v t htan
    ((sub_eq_zero.mp hfirst).symm.trans hzero) ((sub_eq_zero.mp hsecond).symm.trans hzero) ?_
  intro he
  apply hcross
  apply hind
  simpa only [map_sub, map_mul] using he

end InverseScattering
