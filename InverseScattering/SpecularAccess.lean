module

public import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-! # A reflected segment at a supporting point

The estimates use a real Hilbert space and two shape eigenvalues.
Propagation of singularities and the existence of the reflected expansion
of the physical field are separate analytic inputs.
-/

public section

open scoped InnerProductSpace
set_option autoImplicit false

namespace InverseScattering

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

/-- Quantitative supporting inequality for the optical path length. -/
theorem specularAccess_support {x q y d n v : E} {s c : ℝ}
    (hs : 0 ≤ s) (hv : ‖v‖ = 1) (hx : x - q = s • v)
    (href : v = d + (2*c) • n) :
    ⟪d, q⟫_ℝ + ‖x-q‖ - 2*c*⟪n, y-q⟫_ℝ ≤ ⟪d, y⟫_ℝ + ‖x-y‖ := by
  have hdist : ⟪v, x-q⟫_ℝ = ‖x-q‖ := by
    rw [hx, real_inner_smul_right, real_inner_self_eq_norm_sq, hv, norm_smul,
      Real.norm_eq_abs, abs_of_nonneg hs, hv]
    ring
  have hl : ⟪v, x-y⟫_ℝ ≤ ‖x-y‖ := by
    simpa only [hv, one_mul] using (le_abs_self _).trans (abs_real_inner_le_norm v (x-y))
  have hd : ⟪v, y-q⟫_ℝ = ⟪d, y⟫_ℝ - ⟪d, q⟫_ℝ + 2*c*⟪n, y-q⟫_ℝ := by
    rw [href, inner_add_left, real_inner_smul_left, inner_sub_right d]
  rw [inner_sub_right] at hdist hl hd
  linarith

/-- At strict support no competing reflection at even a weak support point
can have the same target. Only the two mutual support inequalities enter. -/
theorem specularAccess_unique {x q y d n m v w : E} {s t c b : ℝ}
    (hs : 0 ≤ s) (ht : 0 ≤ t) (hc : 0 < c) (hb : 0 ≤ b)
    (hv : ‖v‖ = 1) (hw : ‖w‖ = 1)
    (hx : x-q = s • v) (hy : x-y = t • w)
    (hr : v = d + (2*c) • n) (hr' : w = d + (2*b) • m)
    (hq : y ≠ q → ⟪n, y-q⟫_ℝ < 0) (hys : ⟪m, q-y⟫_ℝ ≤ 0) :
    y = q := by
  by_contra h
  have h₁ := specularAccess_support (y := y) hs hv hx hr
  have h₂ := specularAccess_support (y := q) ht hw hy hr'
  have h₃ := mul_neg_of_pos_of_neg (show 0 < 2*c by positivity) (hq h)
  have h₄ := mul_nonpos_of_nonneg_of_nonpos (show 0 ≤ 2*b by positivity) hys
  linarith

/-- The height deficit of the launch point can be paid by a short ray. -/
theorem specularAccess_escape {q d n e : E} {H c s : ℝ} (hd : ⟪e, d⟫_ℝ = 0)
    (h : H - ⟪e, q⟫_ℝ < 2*c*s*⟪e, n⟫_ℝ) :
    H < ⟪e, q + s • (d + (2*c) • n)⟫_ℝ := by
  rw [inner_add_right, real_inner_smul_right, inner_add_right, hd, real_inner_smul_right]
  linarith

/-- One positive curvature suffices for a linear amplitude deficit, with
room for a remainder that vanishes linearly at the reflecting wall. -/
theorem specularAccess_decay {s T l m A r : ℝ}
    (hs : 0 < s) (ht : s ≤ T) (hl : 0 < l) (hm : 0 ≤ m)
    (hj : A^2 * (1+s*l) * (1+s*m) = 1)
    (hr : r * (2*(1+T*l)) < s*l) :
    A + r < 1 := by
  have hp : 0 < 1+s*l := by positivity
  have ht' : 0 < T := hs.trans_le ht
  have hj' : A^2 * (1+s*l) ≤ 1 := by
    nlinarith only [hj, mul_nonneg (show 0 ≤ A^2*(1+s*l) by positivity)
      (show 0 ≤ s*m by positivity)]
  have he : s*l ≤ (1 - A) * (2*(1+s*l)) := by
    nlinarith only [hj', mul_nonneg (sq_nonneg (1-A)) hp.le]
  have ha : 0 ≤ 1-A := nonneg_of_mul_nonneg_left
    ((show 0 ≤ s*l by positivity).trans he) (by positivity)
  have he' : s*l ≤ (1 - A) * (2*(1+T*l)) :=
    he.trans (mul_le_mul_of_nonneg_left (by nlinarith) ha)
  have := lt_of_mul_lt_mul_right (hr.trans_le he') (show 0 ≤ 2*(1+T*l) by positivity)
  linarith

end InverseScattering
