module

public import Mathlib.Algebra.Order.Archimedean.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Third-order compatibility of a prescribed first layer

Round 1493. The pressure has been rotated and divided by its nonzero
value at the base point. The two lower-case variables r and s are the
second and third normal derivatives of the real column ratio. We start
at the coefficient identities, without formalizing the PDE.
-/

public section
set_option autoImplicit false

namespace InverseScattering.DepthCompatibility

theorem normalJet {A x y m e d u v r s : ℝ}
    (laplaceVariation : d = -2*m-e)
    (third : u = -(x+y)) (fourth : v = -A*u+A*(x+y)+2*e-2*d)
    (ratio₃ : u = 3*r) (ratio₄ : v = 4*s-6*A*r) :
    3*r = -(x+y) ∧ s = m+e := by
  constructor
  · linarith
  · rw [third, laplaceVariation] at fourth
    have h : 3*r = -(x+y) := by linarith
    linarith [congrArg (fun z : ℝ => A*z) h]

theorem contactJet {x y m e r s l a b : ℝ}
    (r₂ : 3*r = -(x+y)) (r₃ : s = m+e)
    (order₂ : a-y/2 = r/2)
    (order₃ : b+l*a/2-l*y/2 = -s/6) :
    6*a = 2*y-x ∧ 12*b = -2*m-2*e+l*(4*y+x) := by
  have h : 6*a = 2*y-x := by linarith
  exact ⟨h, by linarith [congrArg (fun z : ℝ => l*z) h]⟩

theorem principal {x y a k l e : ℝ}
    (first : 6*a = 2*y-x)
    (second : 12*(k*a) = -2*(k*x+l*y)-2*e+l*(4*y+x)) :
    (4*k-2*l)*y-l*x+2*e = 0 := by
  linarith [congrArg (fun z : ℝ => k*z) first]

/-- The first axis is aligned with g. The other column has first component w. -/
theorem curlWitness {A B g u v w : ℝ}
    (hg : g ≠ 0) (hu : g*u = 0) (hw : g*w = 0)
    (h₁ : 12*(A*u+B*v) = 2*g) :
    v-w ≠ 0 := by
  have h : u = 0 := (mul_eq_zero.mp hu).resolve_left hg
  have j : w = 0 := (mul_eq_zero.mp hw).resolve_left hg
  intro hf
  have p : v = 0 := by linarith
  rw [p, h] at h₁
  apply hg
  linarith

end InverseScattering.DepthCompatibility
