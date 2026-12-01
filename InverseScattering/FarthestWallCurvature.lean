module

public import InverseScattering.FarthestWallRadialJet
public import Mathlib.Analysis.Complex.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # The curvature constraint at a farthest Dirichlet wall point -/

public section

namespace InverseScattering

/-- The curvature coefficient has a nonnegative projection on the incident
jet, including at oblique incidence on the wall. -/
theorem wallCurvature_incident_norm_sq {k r μ η : ℝ}
    (hr : 0 ≤ r) (hη : 0 ≤ η) :
    (k^2 * r * (1 - μ^2))^2 + (2 * k * μ)^2 + η^2 * (1 + (k*(1-μ)*r)^2) ≤
      (k^2 * r * (1 - μ^2) + η)^2 + (2 * k * μ - η * k * (1-μ) * r)^2 := by
  nlinarith only [mul_nonneg (mul_nonneg (mul_nonneg (sq_nonneg k) hr) hη)
    (sq_nonneg (1-μ))]

/-- The directional denominator stays positive for every positive size and
wavenumber, including a tangential or exactly axial incident direction. -/
theorem wallCurvature_weight_pos {k r μ : ℝ} (hk : 0 < k) (hr : 0 < r) :
    0 < (k^2*r*(1-μ^2))^2 + (2*k*μ)^2 := by
  by_cases hμ : μ = 0
  · subst μ
    simp
    positivity
  · have hpos := sq_pos_of_ne_zero (mul_ne_zero (mul_ne_zero (show (2 : ℝ) ≠ 0 by norm_num) hk.ne') hμ)
    nlinarith only [hpos, sq_nonneg (k^2*r*(1-μ^2))]

/-- Weighted Cauchy–Schwarz eliminates the unknown nonnegative curvature term
from the squared modulus estimate. Both weights are squared lengths. -/
theorem wallCurvature_ellipse_of_bound {A B η p q : ℝ} (hA : 0 < A) (hB : 0 < B)
    (h : B + η^2*A ≤ (q+η*p)^2) : 1 ≤ p^2/A + q^2/B := by
  have hCS : (q+η*p)^2*(A*B) ≤ (B+η^2*A)*(B*p^2+A*q^2) := by
    nlinarith only [sq_nonneg (B*p-A*η*q)]
  have hm := (mul_le_mul_of_nonneg_right h (mul_nonneg hA.le hB.le)).trans hCS
  have hc := (mul_le_mul_iff_right₀ (show 0 < B+η^2*A by positivity)).mp hm
  field_simp [hA.ne', hB.ne']
  nlinarith only [hc]

/-- A complex radial jet obeying the matched wall equation must spend at least
one unit in the indicated two squared derivative norms. -/
theorem wallCurvature_radial_budget {k r μ η : ℝ} {v j phase : ℂ}
    (hk : 0 < k) (hr : 0 < r) (hη : 0 ≤ η) (hphase : ‖phase‖ = 1)
    (hjet : ((k^2*r*(1-μ^2)+η : ℝ) : ℂ) +
      ((2*k*μ-η*k*(1-μ)*r : ℝ) : ℂ)*Complex.I = phase*(j+(η : ℂ)*v)) :
    1 ≤ ‖v‖^2 / (1 + (k*(1-μ)*r)^2) + ‖j‖^2 / ((k^2*r*(1-μ^2))^2 + (2*k*μ)^2) := by
  let B := (k^2*r*(1-μ^2))^2 + (2*k*μ)^2
  have hB : 0 < B := wallCurvature_weight_pos hk hr
  let X := k^2*r*(1-μ^2)+η
  let Y := 2*k*μ-η*k*(1-μ)*r
  have hnorm : ‖(X : ℂ)+(Y : ℂ)*Complex.I‖ ≤ ‖j‖ + η*‖v‖ := calc
    _ = ‖j+(η : ℂ)*v‖ := by rw [show (X : ℂ)+(Y : ℂ)*Complex.I = _ from hjet,
      norm_mul, hphase, one_mul]
    _ ≤ ‖j‖ + ‖(η : ℂ)*v‖ := norm_add_le _ _
    _ = _ := by rw [norm_mul, Complex.norm_real, Real.norm_eq_abs, abs_of_nonneg hη]
  have hs := pow_le_pow_left₀ (norm_nonneg _) hnorm 2
  rw [Complex.sq_norm, Complex.normSq_apply] at hs
  simp at hs
  have hlow : B+η^2*(1+(k*(1-μ)*r)^2) ≤ (‖j‖+η*‖v‖)^2 :=
    (wallCurvature_incident_norm_sq (k := k) (μ := μ) hr.le hη).trans (by
      change X^2 + Y^2 ≤ _
      nlinarith only [hs])
  exact wallCurvature_ellipse_of_bound (by positivity) hB hlow

/-- The actual one-sided derivatives of a scattered radial field obey the weighted
ellipse at a zero Dirichlet wall with the enclosing-sphere curvature bound. -/
theorem wallCurvature_budget_of_exterior_derivatives
    {k H μ r : ℝ} {f f₁ : ℝ → ℂ} {f₂ : ℂ} (hk : 0 < k) (hr : 0 < r) (hH : 2/r ≤ H)
    (hf : HasDerivWithinAt f (f₁ r) (Set.Ici r) r)
    (hf₁ : HasDerivWithinAt f₁ f₂ (Set.Ici r) r)
    (hZero : Complex.exp ((r : ℂ) * ((k : ℂ) * (μ : ℂ) * Complex.I)) + f r = 0)
    (hWall : Complex.exp ((r : ℂ) * ((k : ℂ) * (μ : ℂ) * Complex.I)) *
        ((k : ℂ) * (μ : ℂ) * Complex.I) ^ 2 + f₂ +
      (H : ℂ) * (Complex.exp ((r : ℂ) * ((k : ℂ) * (μ : ℂ) * Complex.I)) *
        ((k : ℂ) * (μ : ℂ) * Complex.I) + f₁ r) = 0) :
    let q : ℂ := -(k : ℂ) * Complex.I
    let v := radialReducedDerivative q f f₁ r
    let w := radialReducedSecondDerivative q (f r) (f₁ r) f₂ r
    1 ≤ ‖v‖^2 / (1 + (k*(1-μ)*r)^2) +
      ‖w + 2*(k : ℂ)*Complex.I*v‖^2 / ((k^2*r*(1-μ^2))^2 + (2*k*μ)^2) := by
  let η := H - 2/r
  let phase := -Complex.exp (((k : ℂ)*(1-(μ : ℂ))*(r : ℂ))*Complex.I)
  have hz := (radialWall_scatteredJet_of_exterior_derivatives hr.ne' hf hf₁ hZero hWall).2.2
  dsimp only
  apply wallCurvature_radial_budget (η := η) (phase := phase) hk hr (sub_nonneg.mpr hH)
  · simp [phase, Complex.norm_exp]
  · convert hz using 1
    dsimp only [η, phase]
    push_cast
    ring

/-- For small radius the least directional cost occurs at μ = 0. -/
theorem wallCurvature_small_weight {s μ : ℝ} (hs : s^2 ≤ 2) :
    s^2 ≤ s^2*(1-μ^2)^2 + 4*μ^2 := by
  nlinarith only [mul_nonneg (sub_nonneg.mpr hs) (sq_nonneg μ), sq_nonneg (s*μ^2)]

/-- Completing the square gives the sharp second branch of the direction-free cost. -/
theorem wallCurvature_large_weight {s μ : ℝ} (hs : 0 < s) :
    4*(1-1/s^2) ≤ s^2*(1-μ^2)^2 + 4*μ^2 := by
  rw [show 4*(1-1/s^2) = (4*(s^2-1))/s^2 by field_simp]
  apply (div_le_iff₀ (sq_pos_of_pos hs)).mpr
  nlinarith only [sq_nonneg (s^2*(1-μ^2)-2)]

end InverseScattering
