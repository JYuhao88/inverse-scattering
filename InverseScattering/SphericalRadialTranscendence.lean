module

public import Mathlib.Analysis.Complex.Exponential
public import Mathlib.RingTheory.Algebraic.Integral
import Mathlib.Algebra.Algebra.Hom.Rat
import Mathlib.Analysis.Complex.IsIntegral
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-! # Algebraic endpoint obstruction for spherical radial Dirichlet data

The transcendence theorem used at the end is an explicit hypothesis.
The pinned Mathlib contains the analytical part of Lindemann–Weierstrass.
-/

public section

open Polynomial

set_option autoImplicit false

namespace InverseScattering

/-- A nonzero rational polynomial cannot supply a zero denominator at a
transcendental argument. -/
theorem radial_denominator_ne_zero {K : Type*} [Field K] [Algebra ℚ K]
    {x : K} (hx : Transcendental ℚ x) {Q : ℚ[X]} (hQ : Q ≠ 0) :
    aeval x Q ≠ 0 :=
  fun h => hx ⟨Q, hQ, h⟩

/-- The conjugate radial factors at a real endpoint are both nonzero
as soon as the two real polynomial values do not vanish simultaneously. -/
theorem radial_polynomial_factors_ne_zero {x : ℝ} {P Q : ℚ[X]}
    (h : aeval x P ≠ 0 ∨ aeval x Q ≠ 0) :
    aeval (x : ℂ) P + Complex.I * aeval (x : ℂ) Q ≠ 0 ∧
      aeval (x : ℂ) P - Complex.I * aeval (x : ℂ) Q ≠ 0 := by
  have hcast (R : ℚ[X]) : aeval (x : ℂ) R = ((aeval x R : ℝ) : ℂ) :=
    Polynomial.aeval_algHom_apply Complex.ofRealHom.toRatAlgHom x R
  constructor <;> intro he
  · have hRe : aeval x P = 0 := by
      simpa [hcast, Complex.mul_re] using congrArg Complex.re he
    have hIm : aeval x Q = 0 := by
      simpa [hcast, Complex.mul_im] using congrArg Complex.im he
    exact h.elim (fun hp => hp hRe) (fun hq => hq hIm)
  · have hRe : aeval x P = 0 := by
      simpa [hcast, Complex.mul_re] using congrArg Complex.re he
    have hIm : aeval x Q = 0 := by
      simpa [hcast, Complex.mul_im] using congrArg Complex.im he
    exact h.elim (fun hp => hp hRe) (fun hq => hq hIm)

/-- At a transcendental real endpoint it is enough that one of the two
rational polynomials be nonzero. -/
theorem radial_polynomial_factors_ne_zero_of_transcendental
    {x : ℝ} (hx : Transcendental ℚ x) {P Q : ℚ[X]} (h : P ≠ 0 ∨ Q ≠ 0) :
    aeval (x : ℂ) P + Complex.I * aeval (x : ℂ) Q ≠ 0 ∧
      aeval (x : ℂ) P - Complex.I * aeval (x : ℂ) Q ≠ 0 :=
  radial_polynomial_factors_ne_zero
    (h.imp (radial_denominator_ne_zero hx) (radial_denominator_ne_zero hx))

private theorem radial_aeval_isAlgebraic {x : ℂ} (hx : IsAlgebraic ℚ x)
    (P : ℚ[X]) : IsAlgebraic ℚ (aeval x P) := by
  induction P using Polynomial.induction_on' with
  | add P Q hP hQ =>
      rw [map_add]
      exact hP.add hQ
  | monomial n a =>
      rw [aeval_monomial]
      exact (isAlgebraic_algebraMap (R := ℚ) a).mul (hx.pow n)

/-- The quotient of the two exponential radial factors is forced to be
algebraic if all four non-exponential factors are algebraic.
The equality here is the zero determinant of the endpoint data. -/
theorem radial_phase_algebraic_of_dirichlet_determinant
    {s t Aₛ Aₜ Bₛ Bₜ : ℂ}
    (hAₛ : IsAlgebraic ℚ Aₛ) (hAₜ : IsAlgebraic ℚ Aₜ)
    (hBₛ : IsAlgebraic ℚ Bₛ) (hBₜ : IsAlgebraic ℚ Bₜ)
    (hden : Aₜ * Bₛ ≠ 0)
    (hD : (Complex.exp (t * Complex.I) * Aₜ) * (Complex.exp (-(s * Complex.I)) * Bₛ) =
      (Complex.exp (s * Complex.I) * Aₛ) * (Complex.exp (-(t * Complex.I)) * Bₜ)) :
    Complex.exp (2 * Complex.I * (t - s)) = (Aₛ * Bₜ) / (Aₜ * Bₛ) ∧
      IsAlgebraic ℚ (Complex.exp (2 * Complex.I * (t - s))) := by
  have hrewrite :
      Complex.exp (t * Complex.I - s * Complex.I) * (Aₜ * Bₛ) =
        Complex.exp (s * Complex.I - t * Complex.I) * (Aₛ * Bₜ) := by
    rw [sub_eq_add_neg, sub_eq_add_neg, Complex.exp_add, Complex.exp_add]
    calc
      _ = (Complex.exp (t * Complex.I) * Aₜ) * (Complex.exp (-(s * Complex.I)) * Bₛ) := by ring
      _ = (Complex.exp (s * Complex.I) * Aₛ) * (Complex.exp (-(t * Complex.I)) * Bₜ) := hD
      _ = _ := by ring
  have he :
      Complex.exp (2 * Complex.I * (t - s)) =
        Complex.exp (t * Complex.I - s * Complex.I) /
          Complex.exp (s * Complex.I - t * Complex.I) := by
    rw [← Complex.exp_sub]
    congr 1
    ring
  have hquot :
      Complex.exp (2 * Complex.I * (t - s)) = (Aₛ * Bₜ) / (Aₜ * Bₛ) := by
    rw [he, div_eq_div_iff (Complex.exp_ne_zero _) hden]
    exact hrewrite.trans (mul_comm _ _)
  refine ⟨hquot, ?_⟩
  rw [hquot, div_eq_mul_inv]
  exact (hAₛ.mul hBₜ).mul ((hAₜ.mul hBₛ).inv)

/-- Last step for finite spherical Hankel polynomials after their powers
of the radius have been cleared. The two radial endpoint factors are
rational polynomials combined as \(P \pm iQ\). -/
theorem radial_dirichlet_determinant_ne_of_algebraic_endpoints
    (hermiteLindemann : ∀ z : ℂ, z ≠ 0 → IsAlgebraic ℚ z →
      Transcendental ℚ (Complex.exp z))
    {s t : ℂ} (hs : IsAlgebraic ℚ s) (ht : IsAlgebraic ℚ t) (hst : s ≠ t)
    (P Q : ℚ[X])
    (hP : (aeval t P + Complex.I * aeval t Q) *
      (aeval s P - Complex.I * aeval s Q) ≠ 0) :
    (Complex.exp (t * Complex.I) * (aeval t P + Complex.I * aeval t Q)) *
        (Complex.exp (-(s * Complex.I)) * (aeval s P - Complex.I * aeval s Q)) ≠
      (Complex.exp (s * Complex.I) * (aeval s P + Complex.I * aeval s Q)) *
        (Complex.exp (-(t * Complex.I)) * (aeval t P - Complex.I * aeval t Q)) := by
  intro hD
  have hI := (Complex.isIntegral_I ℚ).isAlgebraic
  have htwo : IsAlgebraic ℚ (2 : ℂ) :=
    isAlgebraic_natCast (R := ℚ) 2
  have hz : 2 * Complex.I * (t - s) ≠ 0 :=
    mul_ne_zero (mul_ne_zero (by norm_num) Complex.I_ne_zero) (sub_ne_zero.mpr hst.symm)
  have h := radial_phase_algebraic_of_dirichlet_determinant
    ((radial_aeval_isAlgebraic hs P).add (hI.mul (radial_aeval_isAlgebraic hs Q)))
    ((radial_aeval_isAlgebraic ht P).add (hI.mul (radial_aeval_isAlgebraic ht Q)))
    ((radial_aeval_isAlgebraic hs P).sub (hI.mul (radial_aeval_isAlgebraic hs Q)))
    ((radial_aeval_isAlgebraic ht P).sub (hI.mul (radial_aeval_isAlgebraic ht Q)))
    hP hD
  exact (hermiteLindemann _ hz ((htwo.mul hI).mul (ht.sub hs))) h.2

/-- Real version with a nonzero pair of real polynomial values at each endpoint. -/
theorem radial_dirichlet_determinant_ne_of_real_algebraic_endpoints
    (hermiteLindemann : ∀ z : ℂ, z ≠ 0 → IsAlgebraic ℚ z →
      Transcendental ℚ (Complex.exp z))
    {s t : ℝ} (hs : IsAlgebraic ℚ s) (ht : IsAlgebraic ℚ t) (hst : s ≠ t)
    (P Q : ℚ[X]) (hPs : aeval s P ≠ 0 ∨ aeval s Q ≠ 0)
    (hPt : aeval t P ≠ 0 ∨ aeval t Q ≠ 0) :
    (Complex.exp ((t : ℂ) * Complex.I) * (aeval (t : ℂ) P + Complex.I * aeval (t : ℂ) Q)) *
        (Complex.exp (-((s : ℂ) * Complex.I)) * (aeval (s : ℂ) P - Complex.I * aeval (s : ℂ) Q)) ≠
      (Complex.exp ((s : ℂ) * Complex.I) * (aeval (s : ℂ) P + Complex.I * aeval (s : ℂ) Q)) *
        (Complex.exp (-((t : ℂ) * Complex.I)) * (aeval (t : ℂ) P - Complex.I * aeval (t : ℂ) Q)) :=
  radial_dirichlet_determinant_ne_of_algebraic_endpoints hermiteLindemann
    (hs.algHom Complex.ofRealHom.toRatAlgHom) (ht.algHom Complex.ofRealHom.toRatAlgHom)
    (fun h => hst (Complex.ofReal_injective h)) P Q
    (mul_ne_zero (radial_polynomial_factors_ne_zero hPt).1
      (radial_polynomial_factors_ne_zero hPs).2)

end InverseScattering
