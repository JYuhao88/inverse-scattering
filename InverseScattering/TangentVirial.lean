module

public import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith

/-! # Scalar steps for the shifted frequency spheres

The compact support, zero traces, Fourier transforms, integrations by parts
and the spectral min-max argument are separate analytic hypotheses.
-/

public section
set_option autoImplicit false
namespace InverseScattering.TangentVirial

/-- At external tangency the degree-three term drops out in three
dimensions, including for two different radii. -/
theorem tangent (D C T a b : ℝ) (ha : 0 < a) (hb : 0 < b)
    (hd : 0 ≤ D) (ht : 0 ≤ T)
    (h : (4 - 3) * D + (3 - 3) * C - (2 - 3) * (4 * a * b * T) = 0) :
    D = 0 ∧ T = 0 := by
  have hp : 0 < 4 * a * b := mul_pos (mul_pos (by linarith) ha) hb
  have hz := mul_nonneg hp.le ht
  have ht' : 4 * a * b * T = 0 := by linarith
  exact ⟨by linarith, (mul_eq_zero.mp ht').resolve_left hp.ne'⟩

/-- The energy and the full dilation for the equal-radius case.
D, G, M are squared Laplacian, gradient and mass norms respectively.
T includes the factor four times the squared half-separation. -/
theorem eliminate (D G M T c : ℝ)
    (energy : D - 2 * c * G + c^2 * M - T = 0)
    (scale : D + 2 * c * G - 3 * c^2 * M + T = 0) :
    D = c^2 * M := by
  linarith

/-- A nonzero transverse derivative rules out a nonpositive squared
intersection radius. Strict Cauchy then places the original vector
below the transverse Rayleigh quotient. -/
theorem below (D G M c P H : ℝ) (hm : 0 < M)
    (hp : 0 < P) (hh : 0 < H) (ht : H = c * P)
    (hd : D = c^2 * M) (hs : G^2 < D * M) :
    0 < c ∧ G < c * M := by
  have hc : 0 < c := by
    by_contra! h
    have hz := mul_nonpos_of_nonpos_of_nonneg h hp.le
    linarith
  refine ⟨hc, ?_⟩
  rw [hd] at hs
  by_contra! h
  have hz := mul_nonneg (sub_nonneg.mpr h)
    (show 0 ≤ G + c * M by linarith [mul_pos hc hm])
  linarith

end InverseScattering.TangentVirial
