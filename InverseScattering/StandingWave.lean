module

public import Mathlib.Topology.Instances.Real.Lemmas

/-! # The phase restriction for real incidence -/

public section

open Filter Topology

set_option autoImplicit false

namespace InverseScattering

/-- If the real and imaginary parts of a field obey a nontrivial real linear
relation, and the field tends to a nonzero real value along a filter, the field
is real-valued. For a standing wave the filter follows a ray of constant
incident phase. Unique continuation is needed separately to extend a relation
from the shell to the exterior. -/
theorem imag_eq_zero_of_dependent_parts
    {α : Type*} {l : Filter α} [l.NeBot] {re im : α → ℝ} {c a b : ℝ}
    (hc : c ≠ 0) (hRe : Tendsto re l (𝓝 c)) (hIm : Tendsto im l (𝓝 0))
    (coefficients : a ≠ 0 ∨ b ≠ 0)
    (relation : ∀ x, a * re x + b * im x = 0) :
    ∀ x, im x = 0 := by
  have hzero : Tendsto (fun _ : α => (0 : ℝ)) l (𝓝 (a * c + b * 0)) :=
    ((hRe.const_mul a).add (hIm.const_mul b)).congr relation
  have hconst : Tendsto (fun _ : α => (0 : ℝ)) l (𝓝 0) := tendsto_const_nhds
  have hprod : a * c = 0 := by simpa using tendsto_nhds_unique hzero hconst
  have ha : a = 0 := (mul_eq_zero.mp hprod).resolve_right hc
  have hb : b ≠ 0 := coefficients.resolve_left (fun h => h ha)
  intro x
  have hpart : b * im x = 0 := by simpa [ha] using relation x
  exact (mul_eq_zero.mp hpart).resolve_left hb

end InverseScattering
