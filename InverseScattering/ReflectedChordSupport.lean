module

public import Mathlib.Analysis.InnerProductSpace.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Module
import Mathlib.Tactic.Ring

/-! # Support of the backward reflected chord on a sphere -/

public noncomputable section

open scoped InnerProductSpace

set_option autoImplicit false

namespace InverseScattering

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

/-- The sphere normal written in meridian coordinates. -/
@[expose] def reflectedChordWallNormal (c s : ℝ) (e d : E) : E :=
  c • e - s • d

/-- The chord normal in the same meridian plane. -/
@[expose] def reflectedChordSupportNormal (c s : ℝ) (e d : E) : E :=
  (c ^ 2 - s ^ 2) • e - (2 * c * s) • d

/-- Specular reflection across the tangent plane with given unit normal. -/
@[expose] def reflectedChordDirection (d n : E) : E :=
  d - (2 * ⟪d, n⟫_ℝ) • n

private theorem inner_meridian_sub {e d : E} (he : ‖e‖ = 1) (hd : ‖d‖ = 1)
    (hed : ⟪e, d⟫_ℝ = 0) (u v x y : ℝ) :
    ⟪u • e - v • d, x • e - y • d⟫_ℝ = u * x + v * y := by
  have hde : ⟪d, e⟫_ℝ = 0 := (real_inner_comm _ _).trans hed
  simp [inner_sub_left, inner_sub_right, real_inner_smul_left, real_inner_smul_right,
    he, hd, hed, hde, mul_comm]

/-- The reflected direction is orthogonal to the unit chord normal. Along
the entire reflected line, the inner product with that normal is a times c.
Nonnegative parameters give the backward half-line in the inverse problem. -/
theorem sphericalReflectedChord_geometry {e d : E} {c s a : ℝ}
    (he : ‖e‖ = 1) (hd : ‖d‖ = 1) (hed : ⟪e, d⟫_ℝ = 0) (hcs : c ^ 2 + s ^ 2 = 1) :
    let n := reflectedChordWallNormal c s e d
    let m := reflectedChordSupportNormal c s e d
    let r := reflectedChordDirection d n
    ‖n‖ = 1 ∧ ‖m‖ = 1 ∧ ⟪d, n⟫_ℝ = -s ∧ ⟪m, r⟫_ℝ = 0 ∧
      ∀ t : ℝ, ⟪m, a • n - t • r⟫_ℝ = a * c := by
  dsimp
  let n := reflectedChordWallNormal c s e d
  let m := reflectedChordSupportNormal c s e d
  let r := reflectedChordDirection d n
  change ‖n‖ = 1 ∧ ‖m‖ = 1 ∧ ⟪d, n⟫_ℝ = -s ∧ ⟪m, r⟫_ℝ = 0 ∧
    ∀ t : ℝ, ⟪m, a • n - t • r⟫_ℝ = a * c
  have hde : ⟪d, e⟫_ℝ = 0 := (real_inner_comm _ _).trans hed
  have hn : ‖n‖ = 1 := by
    have h := inner_meridian_sub he hd hed c s c s
    rw [real_inner_self_eq_norm_sq] at h
    change ‖n‖ ^ 2 = c * c + s * s at h
    nlinarith [norm_nonneg n]
  have hm : ‖m‖ = 1 := by
    have h := inner_meridian_sub he hd hed (c ^ 2 - s ^ 2) (2 * c * s)
      (c ^ 2 - s ^ 2) (2 * c * s)
    rw [real_inner_self_eq_norm_sq] at h
    change ‖m‖ ^ 2 = (c ^ 2 - s ^ 2) * (c ^ 2 - s ^ 2) + (2 * c * s) * (2 * c * s) at h
    have hm_sq : ‖m‖ ^ 2 = 1 := by
      calc
        _ = (c ^ 2 + s ^ 2) ^ 2 := by rw [h]; ring
        _ = 1 := by rw [hcs, one_pow]
    nlinarith [norm_nonneg m]
  have hdn : ⟪d, n⟫_ℝ = -s := by
    simp [n, reflectedChordWallNormal, inner_sub_right, real_inner_smul_right, hde, hd]
  have hmd : ⟪m, d⟫_ℝ = -(2 * c * s) := by
    simp [m, reflectedChordSupportNormal, inner_sub_left, real_inner_smul_left, hed, hd]
  have hmn : ⟪m, n⟫_ℝ = c := by
    change ⟪(c ^ 2 - s ^ 2) • e - (2 * c * s) • d, c • e - s • d⟫_ℝ = c
    rw [inner_meridian_sub he hd hed]
    calc
      _ = c * (c ^ 2 + s ^ 2) := by ring
      _ = c := by rw [hcs, mul_one]
  have hmr : ⟪m, r⟫_ℝ = 0 := by
    change ⟪m, d - (2 * ⟪d, n⟫_ℝ) • n⟫_ℝ = 0
    rw [inner_sub_right, real_inner_smul_right, hmd, hdn, hmn]
    ring
  refine ⟨hn, hm, hdn, hmr, fun t => ?_⟩
  rw [inner_sub_right, real_inner_smul_right, real_inner_smul_right, hmn, hmr, mul_zero, sub_zero]

/-- The reflected unit direction has the doubled-angle meridian coordinates;
the statement in terms of (c,s) avoids choosing an angular chart. -/
theorem sphericalReflectedChord_direction_coords {e d : E} {c s : ℝ}
    (he : ‖e‖ = 1) (hd : ‖d‖ = 1) (hed : ⟪e, d⟫_ℝ = 0) (hcs : c ^ 2 + s ^ 2 = 1) :
    reflectedChordDirection d (reflectedChordWallNormal c s e d) =
      (2 * c * s) • e + (c ^ 2 - s ^ 2) • d := by
  have hdn := (sphericalReflectedChord_geometry (a := 1) he hd hed hcs).2.2.1
  change ⟪d, reflectedChordWallNormal c s e d⟫_ℝ = -s at hdn
  unfold reflectedChordDirection
  rw [hdn]
  unfold reflectedChordWallNormal
  calc
    _ = (2 * c * s) • e + (1 - 2 * s ^ 2) • d := by module
    _ = _ := by rw [show 1 - 2 * s ^ 2 = c ^ 2 - s ^ 2 by linarith only [hcs]]

/-- In the first octant the spherical chord has support at least
(a/sqrt 2) in its unit normal. -/
theorem sphericalReflectedChord_support_lower {a θ t : ℝ} {e d : E}
    (ha : 0 ≤ a) (hθ₀ : 0 ≤ θ) (hθ₁ : θ ≤ Real.pi / 4)
    (he : ‖e‖ = 1) (hd : ‖d‖ = 1) (hed : ⟪e, d⟫_ℝ = 0) :
    let n := reflectedChordWallNormal (Real.cos θ) (Real.sin θ) e d
    let m := reflectedChordSupportNormal (Real.cos θ) (Real.sin θ) e d
    a / Real.sqrt 2 ≤ ⟪m, a • n - t • reflectedChordDirection d n⟫_ℝ := by
  have hcs : Real.cos θ ^ 2 + Real.sin θ ^ 2 = 1 := by
    rw [add_comm, Real.sin_sq_add_cos_sq]
  have h := (sphericalReflectedChord_geometry (a := a) he hd hed hcs).2.2.2.2 t
  dsimp
  rw [h]
  have hπ : Real.pi / 4 ≤ Real.pi := by linarith [Real.pi_pos]
  have hcos := Real.cos_le_cos_of_nonneg_of_le_pi hθ₀ hπ hθ₁
  rw [Real.cos_pi_div_four] at hcos
  have hrec : 1 / Real.sqrt 2 = Real.sqrt 2 / 2 := by
    apply (div_eq_div_iff (Real.sqrt_pos.2 (by norm_num : (0 : ℝ) < 2)).ne'
      (by norm_num : (2 : ℝ) ≠ 0)).2
    norm_num [Real.mul_self_sqrt (by norm_num : (0 : ℝ) ≤ 2)]
  calc
    a / Real.sqrt 2 = a * (1 / Real.sqrt 2) := by simp [div_eq_mul_inv]
    _ = a * (Real.sqrt 2 / 2) := by rw [hrec]
    _ ≤ a * Real.cos θ := mul_le_mul_of_nonneg_left hcos ha

/-- In a downstream direction, the support of the upstream half-ball is
bounded by that of its equatorial disk. The estimate needs no unit hypotheses. -/
theorem inner_le_equatorial_support_of_upstream {m d x : E} {R : ℝ}
    (hx : ‖x‖ ≤ R) (hupstream : ⟪x, d⟫_ℝ ≤ 0) (hdownstream : 0 ≤ ⟪m, d⟫_ℝ) :
    ⟪m, x⟫_ℝ ≤ R * ‖m - ⟪m, d⟫_ℝ • d‖ := by
  let mT := m - ⟪m, d⟫_ℝ • d
  have hdx : ⟪d, x⟫_ℝ ≤ 0 := by rwa [real_inner_comm]
  have hsplit : ⟪mT, x⟫_ℝ = ⟪m, x⟫_ℝ - ⟪m, d⟫_ℝ * ⟪d, x⟫_ℝ := by
    simp only [mT, inner_sub_left, real_inner_smul_left]
  calc
    ⟪m, x⟫_ℝ ≤ ⟪mT, x⟫_ℝ := by
      rw [hsplit]
      linarith only [mul_nonpos_of_nonneg_of_nonpos hdownstream hdx]
    _ ≤ ‖mT‖ * ‖x‖ := real_inner_le_norm _ _
    _ ≤ ‖mT‖ * R := mul_le_mul_of_nonneg_left hx (norm_nonneg _)
    _ = R * ‖mT‖ := mul_comm _ _

/-- The two directional upper bounds for the support of an upstream
half-ball, with unit testing direction. -/
theorem inner_le_upstream_halfBall_support {m d x : E} {R : ℝ}
    (hm : ‖m‖ = 1) (hx : ‖x‖ ≤ R) (hupstream : ⟪x, d⟫_ℝ ≤ 0) :
    ⟪m, x⟫_ℝ ≤ if 0 ≤ ⟪m, d⟫_ℝ then R * ‖m - ⟪m, d⟫_ℝ • d‖ else R := by
  by_cases h : 0 ≤ ⟪m, d⟫_ℝ
  · simpa [h] using inner_le_equatorial_support_of_upstream hx hupstream h
  · have hnorm : ⟪m, x⟫_ℝ ≤ ‖x‖ := by simpa only [hm, one_mul] using real_inner_le_norm m x
    simpa [h] using hnorm.trans hx

end InverseScattering
