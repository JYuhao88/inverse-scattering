module

public import Mathlib.Analysis.Calculus.Deriv.Mul
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Tactic.Ring

/-! # Kernel compression and a matching smooth radial incidence -/

public section

set_option autoImplicit false

namespace InverseScattering

/-- In the compression of a paired operator derivative to a right and
left kernel, derivatives of the two varying data contribute zero. The
pairing is real bilinear so the result also applies to complex
sesquilinear pairings and real frequency variation. -/
theorem hasDerivAt_paired_operator_on_kernels
    {E F Z : Type*}
    [NormedAddCommGroup E] [NormedSpace ℝ E]
    [NormedAddCommGroup F] [NormedSpace ℝ F]
    [NormedAddCommGroup Z] [NormedSpace ℝ Z]
    (pairing : F →L[ℝ] E →L[ℝ] Z)
    {A : ℝ → E →L[ℝ] F} {p q : ℝ → E} {t : ℝ}
    {A' : E →L[ℝ] F} {p' q' : E}
    (hA : HasDerivAt A A' t) (hp : HasDerivAt p p' t) (hq : HasDerivAt q q' t)
    (hRight : A t (p t) = 0)
    (hLeft : ∀ x, pairing (A t x) (q t) = 0) :
    HasDerivAt (fun s => pairing (A s (p s)) (q s))
      (pairing (A' (p t)) (q t)) t := by
  have h := ((hasDerivAt_const t pairing).clm_apply (hA.clm_apply hp)).clm_apply hq
  simpa only [zero_apply, zero_add, add_zero, map_zero, map_add,
    add_apply, hRight, hLeft] using h

/-- The far-field amplitude of a spherical monopole correction, scaled by
the positive wavenumber. The incident field is the regular spherical
monopole rather than a point-direction plane wave. -/
@[expose] noncomputable def scaledMonopoleScatteredAmplitude (k a : ℝ) : ℂ :=
  -(Real.sin (k*a) : ℂ) * Complex.exp (-((k*a : ℝ) : ℂ) * Complex.I)

/-- The radial total field multiplied by its common denominator k*r. -/
@[expose] noncomputable def monopoleTotalNumerator (k a r : ℝ) : ℂ :=
  (Real.sin (k*r) : ℂ) + scaledMonopoleScatteredAmplitude k a *
    Complex.exp (((k*r : ℝ) : ℂ) * Complex.I)

theorem monopoleTotalNumerator_eq_zero_at_radius (k a : ℝ) :
    monopoleTotalNumerator k a a = 0 := by
  have hExp : Complex.exp (-((k*a : ℝ) : ℂ) * Complex.I) *
      Complex.exp (((k*a : ℝ) : ℂ) * Complex.I) = 1 := by
    rw [← Complex.exp_add, show -((k*a : ℝ) : ℂ) * Complex.I +
      ((k*a : ℝ) : ℂ) * Complex.I = 0 by ring, Complex.exp_zero]
  unfold monopoleTotalNumerator scaledMonopoleScatteredAmplitude
  rw [mul_assoc, hExp, mul_one, add_neg_cancel]

theorem scaledMonopoleScatteredAmplitude_period (k a : ℝ) (hk : k ≠ 0) :
    scaledMonopoleScatteredAmplitude k (a + Real.pi / k) =
      scaledMonopoleScatteredAmplitude k a := by
  have hRadius : k * (a + Real.pi / k) = k*a + Real.pi := by
    rw [mul_add, ← mul_div_assoc, mul_div_cancel_left₀ _ hk]
  have hExp : Complex.exp (-((k*a + Real.pi : ℝ) : ℂ) * Complex.I) =
      -Complex.exp (-((k*a : ℝ) : ℂ) * Complex.I) := by
    rw [show -((k*a + Real.pi : ℝ) : ℂ) * Complex.I =
      -((k*a : ℝ) : ℂ) * Complex.I + -(↑Real.pi * Complex.I) by push_cast; ring,
      Complex.exp_add, Complex.exp_neg_pi_mul_I, mul_neg_one]
  unfold scaledMonopoleScatteredAmplitude
  rw [hRadius, Real.sin_add_pi, hExp]
  simp

/-- A positive gap of π/k gives two radial Dirichlet boundaries with the
same nonzero monopole correction when the incident wave is nonzero on
the first sphere. These identities concern the radial formula. -/
theorem exists_concentric_monopole_numerator_match
    {k a : ℝ} (hk : 0 < k) (ha : Real.sin (k*a) ≠ 0) :
    ∃ b > a, scaledMonopoleScatteredAmplitude k b = scaledMonopoleScatteredAmplitude k a ∧
      scaledMonopoleScatteredAmplitude k a ≠ 0 ∧
      monopoleTotalNumerator k a a = 0 ∧ monopoleTotalNumerator k a b = 0 := by
  let b := a + Real.pi / k
  have hSame := scaledMonopoleScatteredAmplitude_period k a hk.ne'
  have hNonzero : scaledMonopoleScatteredAmplitude k a ≠ 0 :=
    mul_ne_zero (neg_ne_zero.mpr (Complex.ofReal_ne_zero.mpr ha)) (Complex.exp_ne_zero _)
  refine ⟨b, lt_add_of_pos_right a (div_pos Real.pi_pos hk), hSame, hNonzero,
    monopoleTotalNumerator_eq_zero_at_radius k a, ?_⟩
  unfold monopoleTotalNumerator
  rw [← hSame]
  exact monopoleTotalNumerator_eq_zero_at_radius k b

end InverseScattering
