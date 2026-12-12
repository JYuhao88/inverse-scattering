module

public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Complex.RealDeriv
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-! # Elimination on a real projective line of outgoing corrections

These statements concern the scalar algebra and the meridian differential equation.
Existence of the far-field expansions, preparation and compactness are separate. -/

public section

open Set
set_option autoImplicit false

namespace InverseScattering

/-- The determinant identity at a common zero and a common tangent.
The second field and amplitude are independent complex variables after reflection. -/
theorem outgoingPencil_wedge {F G P Q c b Fr Ft Gr Gt Pr Pt Qr Qt : ℂ}
    (hf : F + c * P = 0) (hg : G + b * Q = 0)
    (ht : (Fr + c*Pr)*(Gt + b*Qt) - (Ft + c*Pt)*(Gr + b*Qr) = 0) :
    (F*Pr-P*Fr)*(G*Qt-Q*Gt) - (F*Pt-P*Ft)*(G*Qr-Q*Gr) = 0 := by
  rw [eq_neg_of_add_eq_zero_left hf, eq_neg_of_add_eq_zero_left hg]
  linear_combination P * Q * ht

/-- A common complex projective root kills the binary quadratic resultant,
also at infinity and when either form vanishes identically. -/
theorem outgoingPencil_sylvester {a b c d e f x y : ℂ}
    (hne : x ≠ 0 ∨ y ≠ 0)
    (hp : a*x^2+b*x*y+c*y^2 = 0) (hq : d*x^2+e*x*y+f*y^2 = 0) :
    (a*f-c*d)^2 - (a*e-b*d)*(b*f-c*e) = 0 := by
  by_cases hx : x = 0
  · subst x
    have hy := hne.resolve_left (by simp)
    simp [hy] at hp hq
    simp [hp, hq]
  have ha : a = -(b*(y/x)+c*(y/x)^2) := by
    field_simp
    linear_combination hp
  have hd : d = -(e*(y/x)+f*(y/x)^2) := by
    field_simp
    linear_combination hq
  rw [ha, hd]
  ring

/-- Cancellation of the cubic order in the radial and meridional minor.
The variable z denotes ik, and t is the cosine of the observation angle.
B and C are the two far-field factors, extended in the same parameters. -/
theorem outgoingPencil_skew (z r t B C Bt Ct : ℂ) :
    (-B*(1+z*r*(t-1)))*(r*Ct+z*r^2*C)
      - (r*Bt-z*r^2*B)*(-C*(1-z*r*(t-1))) =
    -z*r^2*(2*B*C+(t-1)*(Bt*C+B*Ct)) + r*(Bt*C-B*Ct) := by
  ring

/-- A bounded-end meridian cannot solve the limiting equation nontrivially.
We assume only continuity up to the two poles and interior differentiability. -/
theorem outgoingPencil_meridian {A A' : ℝ → ℂ}
    (hc : ContinuousOn A (Icc (-1) 1))
    (hd : ∀ t ∈ Ioo (-1) 1, HasDerivAt A (A' t) t)
    (he : ∀ t ∈ Ioo (-1) 1, 2 * A t + ((t : ℂ)-1) * A' t = 0) :
    ∀ t ∈ Ioo (-1) 1, A t = 0 := by
  let H : ℝ → ℂ := fun t => ((t : ℂ) - 1)^2 * A t
  have hz (t : ℝ) (ht : t ∈ Ioo (-1) 1) : HasDerivAt H 0 t := by
    have hbase : HasDerivAt (fun s : ℝ => (s : ℂ)) 1 t := by
      simpa using (hasDerivAt_id' t).ofReal_comp
    have hp := ((hbase.sub_const 1).pow 2).mul (hd t ht)
    convert hp using 1
    simp
    linear_combination -((t : ℂ) - 1) * he t ht
  obtain ⟨u, hu⟩ := isOpen_Ioo.exists_is_const_of_deriv_eq_zero
    isPreconnected_Ioo (fun t ht => (hz t ht).differentiableAt.differentiableWithinAt)
    (fun t ht => (hz t ht).deriv)
  have hcc : ContinuousOn H (Icc (-1) 1) :=
    ((Complex.continuous_ofReal.sub continuous_const).pow 2).continuousOn.mul hc
  have hEq : EqOn H (fun _ => u) (Ioo (-1) 1) := hu
  have hEnd := hEq.of_subset_closure hcc continuousOn_const Ioo_subset_Icc_self
    (by rw [closure_Ioo (by norm_num : (-1 : ℝ) ≠ 1)])
    (right_mem_Icc.mpr (by norm_num : (-1 : ℝ) ≤ 1))
  have hzero : u = 0 := by simpa [H] using hEnd.symm
  intro t ht
  have hne : (t : ℂ) - 1 ≠ 0 := sub_ne_zero.mpr (by exact_mod_cast ht.2.ne)
  exact (mul_eq_zero.mp ((hu t ht).trans hzero)).resolve_left (pow_ne_zero _ hne)

end InverseScattering
