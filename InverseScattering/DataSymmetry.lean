module

public import Mathlib.Analysis.InnerProductSpace.LinearMap
public import Mathlib.Analysis.Complex.RealDeriv
public import Mathlib.Analysis.SpecialFunctions.ExpDeriv

/-! # The transverse fixed point from phased far-field covariance -/

public section

open Filter Topology
open scoped InnerProductSpace

set_option autoImplicit false

namespace InverseScattering

/-- Differentiating a phase factor along a real curve adds precisely the
phase derivative to the imaginary logarithmic derivative. -/
theorem im_logDeriv_of_exp_phase
    {f g : ℝ → ℂ} {z : ℝ → ℝ} {df dg a : ℂ} {dz : ℝ}
    (hf : HasDerivAt f df 0) (hg : HasDerivAt g dg 0) (hz : HasDerivAt z dz 0)
    (hz₀ : z 0 = 0) (hg₀ : g 0 = a) (ha : a ≠ 0)
    (hCov : f =ᶠ[𝓝 0] fun t => Complex.exp (Complex.I * (z t : ℂ)) * g t) :
    (df / a).im = dz + (dg / a).im := by
  have hPhase := (hz.ofReal_comp.const_mul Complex.I).cexp
  have hProd := (hPhase.mul hg).congr_of_eventuallyEq hCov
  have hDerivative := hf.unique hProd
  have hdf : df = Complex.I * (dz : ℂ) * a + dg := by
    simpa [hz₀, hg₀, mul_comm (Complex.I * (dz : ℂ))] using hDerivative
  rw [hdf, add_div, mul_div_cancel_right₀ _ ha]
  simp [Complex.mul_im]

/-- Work in the real tangent space at the forward incidence direction. The
curves are the far-field amplitude in each tangent direction, `Q` is the
orthogonal action on that space and `b` is the transverse translation. The
directional derivatives of the covariance phase recover the affine
fixed-point identity for the represented logarithmic phase gradient. -/
theorem phaseGradient_fixed_of_covariance
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    (Q : E ≃ₗᵢ[ℝ] E) {b c : E} {k : ℝ} {a : ℂ}
    {A : E → ℝ → ℂ} {dA : E → ℂ} {phase : E → ℝ → ℝ}
    (hk : k ≠ 0) (ha : a ≠ 0)
    (hA : ∀ v, HasDerivAt (A v) (dA v) 0) (hA₀ : ∀ v, A v 0 = a)
    (hPhase : ∀ v, HasDerivAt (phase v) (-k * ⟪v, b⟫_ℝ) 0)
    (hPhase₀ : ∀ v, phase v 0 = 0)
    (hCov : ∀ v, A v =ᶠ[𝓝 0] fun t =>
      Complex.exp (Complex.I * (phase v t : ℂ)) * A (Q.symm v) t)
    (hRep : ∀ v, -((dA v / a).im) / k = ⟪v, c⟫_ℝ) :
    c = Q c + b := by
  have hInner (v : E) : ⟪v, c⟫_ℝ = ⟪v, Q c + b⟫_ℝ := by
    have hDeriv := im_logDeriv_of_exp_phase (hA v) (hA (Q.symm v)) (hPhase v)
      (hPhase₀ v) (hA₀ (Q.symm v)) ha (hCov v)
    have hQ : ⟪Q.symm v, c⟫_ℝ = ⟪v, Q c⟫_ℝ := by
      simpa using (Q.inner_map_map (Q.symm v) c).symm
    rw [← hRep v, hDeriv, neg_add, add_div, neg_mul, neg_neg, mul_comm k,
      mul_div_cancel_right₀ _ hk, hRep (Q.symm v), hQ, inner_add_right]
    exact add_comm _ _
  have hZero : ⟪c - (Q c + b), c - (Q c + b)⟫_ℝ = 0 := by
    rw [inner_sub_right, hInner (c - (Q c + b)), sub_self]
  exact sub_eq_zero.mp (inner_self_eq_zero.mp hZero)

end InverseScattering
