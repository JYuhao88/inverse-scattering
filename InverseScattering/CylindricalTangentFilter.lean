module

public import Mathlib.Analysis.Complex.Basic
public import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Cylindrical spectral filters at a tangential wall contact -/

public section

open MeasureTheory
open scoped ComplexConjugate

namespace InverseScattering

/-- The multiplier of a linear combination of the axial and azimuthal derivatives. -/
def cylindricalTangentWeight (a b c : ℂ) (ξ m : ℝ) : ℂ :=
  a + b * (ξ : ℂ) + c * (m : ℂ)

variable {X : Type*} {F : X → ℂ} {ξ m : X → ℝ}

private theorem cylindricalTangentWeight_mul_eq (a b c : ℂ) (x : X) :
    cylindricalTangentWeight a b c (ξ x) (m x) * F x =
      a * F x + b * ((ξ x : ℂ) * F x) + c * ((m x : ℂ) * F x) := by
  unfold cylindricalTangentWeight
  ring

variable [MeasurableSpace X] {μ : Measure X}

/-- The three moment integrability hypotheses make every affine filter integrable. -/
theorem cylindricalTangentFilter_integrable
    (hF : Integrable F μ) (hξ : Integrable (fun x => (ξ x : ℂ) * F x) μ)
    (hm : Integrable (fun x => (m x : ℂ) * F x) μ) (a b c : ℂ) :
    Integrable (fun x => cylindricalTangentWeight a b c (ξ x) (m x) * F x) μ := by
  simp_rw [cylindricalTangentWeight_mul_eq]
  exact ((hF.const_mul a).add (hξ.const_mul b)).add (hm.const_mul c)

/-- Dirichlet contact and its two tangential derivatives force the normalized
scattered multiplier to be exactly minus the incident phase. -/
theorem cylindricalTangentFilter_integral_eq_of_contact
    {k : ℝ} {p a b c : ℂ}
    (hF : Integrable F μ) (hξ : Integrable (fun x => (ξ x : ℂ) * F x) μ)
    (hm : Integrable (fun x => (m x : ℂ) * F x) μ)
    (hValue : (∫ x, F x ∂μ) = -p)
    (hAxial : (∫ x, (ξ x : ℂ) * F x ∂μ) = -(k : ℂ) * p)
    (hAzimuthal : (∫ x, (m x : ℂ) * F x ∂μ) = 0)
    (hNorm : a + b * (k : ℂ) = 1) :
    (∫ x, cylindricalTangentWeight a b c (ξ x) (m x) * F x ∂μ) = -p := by
  simp_rw [cylindricalTangentWeight_mul_eq]
  have hAdd := integral_add ((hF.const_mul a).add (hξ.const_mul b)) (hm.const_mul c)
  simp only [Pi.add_apply] at hAdd
  rw [hAdd, integral_add (hF.const_mul a) (hξ.const_mul b),
    integral_const_mul, integral_const_mul, integral_const_mul, hValue, hAxial, hAzimuthal]
  calc
    _ = -(a + b * (k : ℂ)) * p := by ring
    _ = -p := by rw [hNorm, neg_mul, one_mul]

/-- Absolute weighted data bound the norm of the filtered scattered contribution. -/
theorem cylindricalTangentFilter_norm_integral_le (a b c : ℂ) :
    ‖∫ x, cylindricalTangentWeight a b c (ξ x) (m x) * F x ∂μ‖ ≤
      ∫ x, ‖cylindricalTangentWeight a b c (ξ x) (m x)‖ * ‖F x‖ ∂μ := by
  simpa only [norm_mul] using
    (norm_integral_le_integral_norm
      (μ := μ) (fun x => cylindricalTangentWeight a b c (ξ x) (m x) * F x))

/-- An exact wall contact consumes at least unit weighted spectral mass. -/
theorem cylindricalTangentFilter_one_le_weighted_mass
    {k : ℝ} {p a b c : ℂ} (hp : ‖p‖ = 1)
    (hF : Integrable F μ) (hξ : Integrable (fun x => (ξ x : ℂ) * F x) μ)
    (hm : Integrable (fun x => (m x : ℂ) * F x) μ)
    (hValue : (∫ x, F x ∂μ) = -p)
    (hAxial : (∫ x, (ξ x : ℂ) * F x ∂μ) = -(k : ℂ) * p)
    (hAzimuthal : (∫ x, (m x : ℂ) * F x ∂μ) = 0)
    (hNorm : a + b * (k : ℂ) = 1) :
    1 ≤ ∫ x, ‖cylindricalTangentWeight a b c (ξ x) (m x)‖ * ‖F x‖ ∂μ := by
  simpa only [cylindricalTangentFilter_integral_eq_of_contact
      hF hξ hm hValue hAxial hAzimuthal hNorm, norm_neg, hp] using
    cylindricalTangentFilter_norm_integral_le (F := F) (ξ := ξ) (m := m) (μ := μ) a b c

/-- The signed near-miss estimate, before specifying the scattered contribution. -/
theorem cylindricalTangentFilter_re_phase_aligned_add_ge
    {p s : ℂ} {B : ℝ} (hp : ‖p‖ = 1) (hs : ‖s‖ ≤ B) :
    1 - B ≤ (conj p * (p + s)).re := by
  have hPhase : conj p * p = 1 := by
    rw [mul_comm, Complex.mul_conj, Complex.normSq_eq_norm_sq, hp]
    norm_num
  have hNorm : ‖conj p * s‖ = ‖s‖ := by
    rw [norm_mul, Complex.norm_conj, hp, one_mul]
  have hReal := (abs_le.mp (Complex.abs_re_le_norm (conj p * s))).1
  rw [hNorm] at hReal
  rw [mul_add, hPhase, Complex.add_re, Complex.one_re]
  linarith only [hReal, hs]

/-- A weighted upper bound (B) gives a phase-aligned filtered total residual
with real part at least (1-B). -/
theorem cylindricalTangentFilter_re_phase_aligned_residual_ge
    {p a b c : ℂ} {B : ℝ} (hp : ‖p‖ = 1)
    (hB : (∫ x, ‖cylindricalTangentWeight a b c (ξ x) (m x)‖ * ‖F x‖ ∂μ) ≤ B) :
    1 - B ≤ (conj p *
      (p + ∫ x, cylindricalTangentWeight a b c (ξ x) (m x) * F x ∂μ)).re :=
  cylindricalTangentFilter_re_phase_aligned_add_ge hp
    ((cylindricalTangentFilter_norm_integral_le a b c).trans hB)

/-- Taking the real parts of the filter coefficients preserves normalization
and only decreases the absolute multiplier at each real pair of frequencies. -/
theorem cylindricalTangentWeight_re_le {a b c : ℂ} {k : ℝ}
    (hNorm : a + b * (k : ℂ) = 1) (ξ m : ℝ) :
    a.re + b.re * k = 1 ∧
    ‖cylindricalTangentWeight (a.re : ℂ) (b.re : ℂ) (c.re : ℂ) ξ m‖ ≤
      ‖cylindricalTangentWeight a b c ξ m‖ := by
  have hReal : (cylindricalTangentWeight a b c ξ m).re = a.re + b.re * ξ + c.re * m := by
    simp [cylindricalTangentWeight, Complex.add_re, Complex.mul_re]
  constructor
  · simpa [Complex.add_re, Complex.mul_re] using congrArg Complex.re hNorm
  · have hEq : cylindricalTangentWeight (a.re : ℂ) (b.re : ℂ) (c.re : ℂ) ξ m =
        ((cylindricalTangentWeight a b c ξ m).re : ℂ) := by
      rw [hReal]
      simp only [cylindricalTangentWeight, Complex.ofReal_add, Complex.ofReal_mul]
    rw [hEq, Complex.norm_real, Real.norm_eq_abs]
    exact Complex.abs_re_le_norm _

end InverseScattering
