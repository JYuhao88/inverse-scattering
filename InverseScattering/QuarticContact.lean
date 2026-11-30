module

public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.Topology.Order.OrderClosed
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # An explicit pair with quartic contact between analytic walls -/

public section

set_option autoImplicit false

namespace InverseScattering

/-- The inner defining polynomial, over either real or complex coordinates. -/
@[expose] def quarticInnerPolynomial {K : Type*} [CommRing K] (x t y : K) : K :=
  4 * x ^ 2 + 2 * t ^ 2 + y ^ 2 + 2 * x ^ 4 + 3 * t ^ 4

/-- The outer defining polynomial. Its wall level is `1 + ε`. -/
@[expose] def quarticOuterPolynomial {K : Type*} [CommRing K] (x t y : K) : K :=
  4 * x ^ 2 + 2 * t ^ 2 + y ^ 2 + x ^ 4 + 2 * t ^ 4

/-- The difference of the two polynomials, with levels moved to the left. -/
theorem quartic_contact_level_difference {K : Type*} [CommRing K] (ε x t y : K) :
    (quarticInnerPolynomial x t y - 1) -
      (quarticOuterPolynomial x t y - (1 + ε)) = ε + x ^ 4 + t ^ 4 := by
  unfold quarticInnerPolynomial quarticOuterPolynomial
  ring

@[expose] def quarticInnerObstacle : Set (ℝ × ℝ × ℝ) :=
  {p | quarticInnerPolynomial p.1 p.2.1 p.2.2 < 1}

@[expose] def quarticClosedInnerSublevel : Set (ℝ × ℝ × ℝ) :=
  {p | quarticInnerPolynomial p.1 p.2.1 p.2.2 ≤ 1}

@[expose] def quarticOuterObstacle (ε : ℝ) : Set (ℝ × ℝ × ℝ) :=
  {p | quarticOuterPolynomial p.1 p.2.1 p.2.2 < 1 + ε}

/-- A positive opening strictly encloses even the closed inner sublevel. -/
theorem quartic_closed_inner_subset_outer {ε : ℝ} (hε : 0 < ε) :
    quarticClosedInnerSublevel ⊆ quarticOuterObstacle ε := by
  rintro ⟨x, t, y⟩ hi
  change quarticInnerPolynomial x t y ≤ 1 at hi
  change quarticOuterPolynomial x t y < 1 + ε
  linarith only [hi, quartic_contact_level_difference ε x t y,
    (show 0 ≤ x ^ 4 by positivity), (show 0 ≤ t ^ 4 by positivity), hε]

/-- In particular the closure of the open inner obstacle is in the open outer one. -/
theorem closure_quartic_inner_subset_outer {ε : ℝ} (hε : 0 < ε) :
    closure quarticInnerObstacle ⊆ quarticOuterObstacle ε := by
  apply Set.Subset.trans _ (quartic_closed_inner_subset_outer hε)
  apply closure_lt_subset_le _ continuous_const
  unfold quarticInnerPolynomial
  fun_prop

/-- The closed inner obstacle has maximal Euclidean radius one,
attained only at its two points on the vertical axis. -/
theorem quartic_inner_max_radius {x t y : ℝ} (hi : quarticInnerPolynomial x t y ≤ 1) :
    x ^ 2 + t ^ 2 + y ^ 2 ≤ 1 ∧
      (x ^ 2 + t ^ 2 + y ^ 2 = 1 ↔ x = 0 ∧ t = 0 ∧ y ^ 2 = 1) := by
  unfold quarticInnerPolynomial at hi
  have hx4 : 0 ≤ x ^ 4 := by positivity
  have ht4 : 0 ≤ t ^ 4 := by positivity
  constructor
  · nlinarith only [hi, sq_nonneg x, sq_nonneg t, hx4, ht4]
  · constructor
    · intro heq
      have hx : x = 0 := by
        by_contra h
        nlinarith only [heq, hi, sq_pos_of_ne_zero h, sq_nonneg t, hx4, ht4]
      have ht : t = 0 := by
        by_contra h
        nlinarith only [heq, hi, sq_nonneg x, sq_pos_of_ne_zero h, hx4, ht4]
      exact ⟨hx, ht, by simpa [hx, ht] using heq⟩
    · rintro ⟨rfl, rfl, hy⟩
      simpa using hy

/-- A horizontal quarter-turn about the vertical axis changes membership
in the inner obstacle. -/
theorem quartic_inner_horizontal_anisotropy :
    ((0, (1 / 2 : ℝ), 0) ∈ quarticInnerObstacle) ∧
      (((1 / 2 : ℝ), 0, 0) ∉ quarticInnerObstacle) := by
  norm_num [quarticInnerObstacle, quarticInnerPolynomial]

/-- At zero second tangential coordinate, a fourth root of `-ε`
transports the inner complex wall equation to the outer one. -/
theorem quartic_outer_wall_of_inner_complex_wall {ε x y : ℂ}
    (hx : x ^ 4 = -ε) (hy : quarticInnerPolynomial x 0 y = 1) :
    quarticOuterPolynomial x 0 y = 1 + ε := by
  apply sub_eq_zero.mp
  calc
    quarticOuterPolynomial x 0 y - (1 + ε) =
        -((quarticInnerPolynomial x 0 y - 1) -
          (quarticOuterPolynomial x 0 y - (1 + ε))) := by rw [hy]; ring
    _ = 0 := by rw [quartic_contact_level_difference, hx]; ring

/-- The complex wall equations have a common point with second tangential
coordinate zero and first tangential coordinate nonzero. -/
theorem exists_quartic_complex_wall_intersection {ε : ℂ} (hε : ε ≠ 0) :
    ∃ x y : ℂ, x ≠ 0 ∧ x ^ 4 = -ε ∧ quarticInnerPolynomial x 0 y = 1 ∧
      quarticOuterPolynomial x 0 y = 1 + ε := by
  obtain ⟨x, hx⟩ := IsAlgClosed.exists_pow_nat_eq (-ε) (n := 4) (by decide)
  obtain ⟨y, hy⟩ := IsAlgClosed.exists_pow_nat_eq (1 - 4 * x ^ 2 - 2 * x ^ 4)
    (n := 2) (by decide)
  have hxn : x ≠ 0 := by
    intro hz
    apply hε
    simpa [hz] using hx.symm
  have hi : quarticInnerPolynomial x 0 y = 1 := by
    unfold quarticInnerPolynomial
    rw [hy]
    ring
  exact ⟨x, y, hxn, hx, hi, quartic_outer_wall_of_inner_complex_wall hx hi⟩

end InverseScattering
