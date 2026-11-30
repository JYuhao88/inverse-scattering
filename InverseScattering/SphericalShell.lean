module

public import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Tactic.Ring

/-! # The first two radial Dirichlet determinants -/

public section

set_option autoImplicit false

namespace InverseScattering

/-- The degree-zero and degree-one radial boundary determinants of a spherical
shell cannot both vanish at distinct scaled radii. The inputs are the sine and
cosine pairs at the two radii. Only their unit-circle identities are needed. -/
theorem first_two_radial_determinants_separate
    {a b sa ca sb cb : ℝ} (distinct : a ≠ b)
    (unit_a : sa ^ 2 + ca ^ 2 = 1) (unit_b : sb ^ 2 + cb ^ 2 = 1)
    (degree_zero : ca * sb - sa * cb = 0) :
    (sa - a * ca) * (-cb - b * sb) -
      (-ca - a * sa) * (sb - b * cb) ≠ 0 := by
  intro degree_one
  have dot_norm : (ca * sb - sa * cb) ^ 2 + (sa * sb + ca * cb) ^ 2 = 1 := by
    calc
      _ = (sa ^ 2 + ca ^ 2) * (sb ^ 2 + cb ^ 2) := by ring
      _ = 1 := by rw [unit_a, unit_b, one_mul]
  have dot_ne : sa * sb + ca * cb ≠ 0 := by
    intro dot_zero
    simp [degree_zero, dot_zero] at dot_norm
  have product_zero : (a - b) * (sa * sb + ca * cb) = 0 := by
    calc
      _ = ((sa - a * ca) * (-cb - b * sb) - (-ca - a * sa) * (sb - b * cb)) -
          (1 + a * b) * (ca * sb - sa * cb) := by ring
      _ = 0 := by simp [degree_one, degree_zero]
  exact distinct (sub_eq_zero.mp ((mul_eq_zero.mp product_zero).resolve_right dot_ne))

end InverseScattering
