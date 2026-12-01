module

public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Calculus.FDeriv.Symmetric
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Tactic.Linarith

/-! # The logarithmic radial mode of the axial Helmholtz equation -/

public section

open Filter Set Topology

set_option autoImplicit false

namespace InverseScattering

/-- On a connected positive radial set, vanishing derivative of the cylindrical
flux gives exactly a constant plus a logarithmic mode. -/
theorem axialLogMode_of_flux_deriv_zero {F F₁ : ℝ → ℂ} {I : Set ℝ}
    (hI : IsOpen I) (hconn : IsPreconnected I) (hpos : I ⊆ Ioi 0)
    (hF : ∀ r ∈ I, HasDerivAt F (F₁ r) r)
    (hflux : ∀ r ∈ I, HasDerivAt (fun s => s • F₁ s) 0 r) :
    ∃ A B : ℂ, EqOn F (fun r => A + Real.log r • B) I ∧
      ∀ r ∈ I, F₁ r = r⁻¹ • B := by
  obtain ⟨B, hB⟩ := hI.exists_is_const_of_deriv_eq_zero hconn
    (fun r hr => (hflux r hr).differentiableAt.differentiableWithinAt)
    (fun r hr => (hflux r hr).deriv)
  have hslope (r : ℝ) (hr : r ∈ I) : F₁ r = r⁻¹ • B := by
    have h := congrArg (fun z : ℂ => r⁻¹ • z) (hB r hr)
    simpa only [smul_smul, inv_mul_cancel₀ (ne_of_gt (hpos hr)), one_smul] using h
  have hdiff (r : ℝ) (hr : r ∈ I) :
      HasDerivAt (fun s => F s - Real.log s • B) 0 r := by
    have hd := (hF r hr).sub ((Real.hasDerivAt_log (ne_of_gt (hpos hr))).smul_const B)
    rw [show (fun s => F s - Real.log s • B) = F - (fun s => Real.log s • B) by
      funext s; rfl]
    simpa only [hslope r hr, sub_self] using hd
  obtain ⟨A, hA⟩ := hI.exists_is_const_of_deriv_eq_zero hconn
    (fun r hr => (hdiff r hr).differentiableAt.differentiableWithinAt)
    (fun r hr => (hdiff r hr).deriv)
  exact ⟨A, B, fun r hr => sub_eq_iff_eq_add.mp (hA r hr), hslope⟩

/-- The ordinary second-derivative equation r F'' + F' = 0 supplies the
flux hypothesis of the cylindrical logarithmic classification. -/
theorem axialLogMode_of_euler {F F₁ F₂ : ℝ → ℂ} {I : Set ℝ}
    (hI : IsOpen I) (hconn : IsPreconnected I) (hpos : I ⊆ Ioi 0)
    (hF : ∀ r ∈ I, HasDerivAt F (F₁ r) r)
    (hF₁ : ∀ r ∈ I, HasDerivAt F₁ (F₂ r) r)
    (hEuler : ∀ r ∈ I, F₁ r + r • F₂ r = 0) :
    ∃ A B : ℂ, EqOn F (fun r => A + Real.log r • B) I ∧
      ∀ r ∈ I, F₁ r = r⁻¹ • B := by
  apply axialLogMode_of_flux_deriv_zero hI hconn hpos hF
  intro r hr
  rw [show (fun s => s • F₁ s) = id • F₁ by rw [Pi.smul_def']; rfl]
  simpa only [id_eq, one_smul, add_comm (r • F₂ r) (F₁ r), hEuler r hr] using
    (hasDerivAt_id r).smul (hF₁ r hr)

/-- One vanishing radial derivative removes the logarithmic term. -/
theorem axialLogMode_logCoeff_eq_zero_of_slope {r : ℝ} (hr : 0 < r) {B : ℂ}
    (h : r⁻¹ • B = 0) : B = 0 := by
  have h' := congrArg (fun z : ℂ => r • z) h
  simpa only [smul_smul, mul_inv_cancel₀ hr.ne', one_smul, smul_zero] using h'

/-- Boundedness along any sufficiently small positive radii removes
the logarithmic mode. -/
theorem axialLogMode_logCoeff_eq_zero_of_bound {A B : ℂ} {C : ℝ}
    (h : ∀ᶠ r in 𝓝[>] (0 : ℝ), ‖A + Real.log r • B‖ ≤ C) : B = 0 := by
  by_contra hB
  have hpos : 0 < ‖B‖ := norm_pos_iff.mpr hB
  have hlarge : ∀ᶠ r in 𝓝[>] (0 : ℝ),
      Real.log r < -((C + ‖A‖) / ‖B‖) :=
    Real.tendsto_log_nhdsGT_zero.eventually (Iio_mem_atBot _)
  obtain ⟨r, hr, hrlarge⟩ := (h.and hlarge).exists
  have hnorm : |Real.log r| * ‖B‖ ≤ C + ‖A‖ := by
    calc
      _ = ‖(A + Real.log r • B) - A‖ := by
        rw [add_sub_cancel_left, norm_smul, Real.norm_eq_abs]
      _ ≤ ‖A + Real.log r • B‖ + ‖A‖ := norm_sub_le _ _
      _ ≤ _ := add_le_add hr le_rfl
  have hlt : C + ‖A‖ < -Real.log r * ‖B‖ :=
    (div_lt_iff₀ hpos).mp (by linarith only [hrlarge])
  exact (not_lt_of_ge (hnorm.trans' (mul_le_mul_of_nonneg_right
    (neg_le_abs (Real.log r)) hpos.le))) hlt

private theorem product_derivative_eq_zero
    {L : (ℝ × ℝ) →L[ℝ] ℂ} (hR : L (1, 0) = 0) (hZ : L (0, 1) = 0) : L = 0 := by
  apply ContinuousLinearMap.ext
  intro p
  have hp : p = p.1 • ((1, 0) : ℝ × ℝ) + p.2 • ((0, 1) : ℝ × ℝ) := by
    ext <;> simp
  conv_lhs => rw [hp]
  rw [map_add, map_smul, map_smul, hR, hZ]
  simp

/-- On a connected open positive-radius meridian, the radial equation and
vanishing axial derivative force a single pair of logarithmic coefficients.
The domain need not be a product of intervals. -/
theorem axialLogMode_of_meridian_euler
    {h : ℝ × ℝ → ℂ} {U : Set (ℝ × ℝ)}
    (hU : IsOpen U) (hconn : IsPreconnected U)
    (hpos : ∀ p ∈ U, 0 < p.1)
    (hreg : ∀ p ∈ U, ContDiffAt ℝ 2 h p)
    (hZ : ∀ p ∈ U, fderiv ℝ h p (0, 1) = 0)
    (hEuler : ∀ p ∈ U, fderiv ℝ h p (1, 0) +
      p.1 • fderiv ℝ (fderiv ℝ h) p (1, 0) (1, 0) = 0) :
    ∃ A B : ℂ, EqOn h (fun p => A + Real.log p.1 • B) U ∧
      ∀ p ∈ U, fderiv ℝ h p (1, 0) = p.1⁻¹ • B := by
  let DH := fderiv ℝ h
  let flux : ℝ × ℝ → ℂ := fun p => p.1 • DH p (1, 0)
  have hpartial (p : ℝ × ℝ) (hp : p ∈ U) (v : ℝ × ℝ) :
      HasFDerivAt (fun q => DH q v)
        ((ContinuousLinearMap.apply ℝ ℂ v).comp (fderiv ℝ DH p)) p := by
    have hDD : DifferentiableAt ℝ DH p :=
      ((hreg p hp).fderiv_right (m := 1) (by decide)).differentiableAt_one
    exact (ContinuousLinearMap.apply ℝ ℂ v).hasFDerivAt.comp p hDD.hasFDerivAt
  have hFluxDeriv (p : ℝ × ℝ) (hp : p ∈ U) : HasFDerivAt flux (0 : (ℝ × ℝ) →L[ℝ] ℂ) p := by
    have hz : (fun q => DH q (0, 1)) =ᶠ[𝓝 p] fun _ => (0 : ℂ) := by
      filter_upwards [hU.mem_nhds hp] with q hq using hZ q hq
    have hzd : ((ContinuousLinearMap.apply ℝ ℂ (0, 1)).comp (fderiv ℝ DH p)) = 0 := by
      rw [← (hpartial p hp (0, 1)).fderiv, hz.fderiv_eq, fderiv_const_apply]
    have hmix : fderiv ℝ DH p (0, 1) (1, 0) = 0 := by
      have hs := ((hreg p hp).isSymmSndFDerivAt (by simp)).eq ((0, 1) : ℝ × ℝ) (1, 0)
      change fderiv ℝ DH p (0, 1) (1, 0) = fderiv ℝ DH p (1, 0) (0, 1) at hs
      rw [hs]
      exact congrArg (fun L : (ℝ × ℝ) →L[ℝ] ℂ => L (1, 0)) hzd
    have hd := (hasFDerivAt_fst (𝕜 := ℝ) (p := p)).smul (hpartial p hp (1, 0))
    have hzero : p.1 • ((ContinuousLinearMap.apply ℝ ℂ (1, 0)).comp (fderiv ℝ DH p)) +
        (ContinuousLinearMap.fst ℝ ℝ ℝ).smulRight (DH p (1, 0)) = 0 := by
      apply product_derivative_eq_zero
      · simpa [DH, add_comm] using hEuler p hp
      · simp [hmix]
    rw [hzero, Pi.smul_def'] at hd
    exact hd
  obtain ⟨B, hB⟩ := hU.exists_is_const_of_fderiv_eq_zero hconn
    (fun p hp => (hFluxDeriv p hp).differentiableAt.differentiableWithinAt)
    (fun p hp => (hFluxDeriv p hp).fderiv)
  have hslope (p : ℝ × ℝ) (hp : p ∈ U) : DH p (1, 0) = p.1⁻¹ • B := by
    have heq := congrArg (fun z : ℂ => p.1⁻¹ • z) (hB p hp)
    simpa only [flux, smul_smul, inv_mul_cancel₀ (hpos p hp).ne', one_smul] using heq
  have hdiff (p : ℝ × ℝ) (hp : p ∈ U) :
      HasFDerivAt (fun q => h q - Real.log q.1 • B) (0 : (ℝ × ℝ) →L[ℝ] ℂ) p := by
    have hd : DifferentiableAt ℝ h p := (hreg p hp).differentiableAt (by decide)
    have hlog := (Real.hasDerivAt_log (hpos p hp).ne').hasFDerivAt.comp p
      (hasFDerivAt_fst (𝕜 := ℝ) (p := p))
    have hb := hd.hasFDerivAt.sub (hlog.smul_const B)
    have hzero : DH p -
        ((ContinuousLinearMap.toSpanSingleton ℝ p.1⁻¹).comp
          (ContinuousLinearMap.fst ℝ ℝ ℝ)).smulRight B = 0 := by
      apply product_derivative_eq_zero
      · simpa [DH] using sub_eq_zero.mpr (hslope p hp)
      · simp [DH, hZ p hp]
    change HasFDerivAt (fun q => h q - Real.log q.1 • B) _ p at hb
    rw [hzero] at hb
    exact hb
  obtain ⟨A, hA⟩ := hU.exists_is_const_of_fderiv_eq_zero hconn
    (fun p hp => (hdiff p hp).differentiableAt.differentiableWithinAt)
    (fun p hp => (hdiff p hp).fderiv)
  exact ⟨A, B, fun p hp => sub_eq_iff_eq_add.mp (hA p hp), hslope⟩

end InverseScattering
