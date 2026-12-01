module

public import InverseScattering.PlaneWaveExterior
import Mathlib.Analysis.InnerProductSpace.Calculus
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-! # Uniform error of the finite-radius outgoing kernel of a physical source -/

public noncomputable section

open scoped InnerProductSpace
set_option autoImplicit false

namespace InverseScattering

/-- Axial projection and transverse phase error for a source inside the enclosing ball. -/
theorem cavity_source_geometry {R b : ℝ} (hbR : b < R) {p ω : Space3}
    (hp : ‖p‖ ≤ b) (hω : ‖ω‖ = 1) :
    let s := ‖R • ω - p‖
    let v := R - ⟪ω, p⟫_ℝ
    R - b ≤ s ∧ R - b ≤ v ∧ 0 ≤ s - v ∧
      s - v ≤ b ^ 2 / (2 * (R-b)) ∧ |R-s| ≤ b := by
  dsimp only
  have hb := (norm_nonneg p).trans hp
  have hR := hb.trans_lt hbR
  have hnorm : ‖R • ω‖ = R := by rw [norm_smul, Real.norm_eq_abs, abs_of_pos hR, hω, mul_one]
  have hproj : |⟪ω,p⟫_ℝ| ≤ ‖p‖ := by simpa only [hω, one_mul] using abs_real_inner_le_norm ω p
  have hdiff : |R - ‖R • ω - p‖| ≤ b := by
    have h := abs_norm_sub_norm_le (R • ω) (R • ω - p)
    rw [sub_sub_cancel, hnorm] at h
    exact h.trans hp
  have hs : R-b ≤ ‖R • ω - p‖ := by linarith [(abs_le.mp hdiff).2]
  have hv : R-b ≤ R - ⟪ω,p⟫_ℝ := by linarith [(abs_le.mp hproj).2]
  have hsq : ‖R • ω - p‖ ^ 2 - (R-⟪ω,p⟫_ℝ)^2 = ‖p‖^2 - ⟪ω,p⟫_ℝ^2 := by
    rw [norm_sub_sq_real, hnorm, real_inner_smul_left]; ring
  have hperp : 0 ≤ ‖p‖^2 - ⟪ω,p⟫_ℝ^2 := by nlinarith [sq_le_sq' (abs_le.mp hproj).1 (abs_le.mp hproj).2]
  have hpos : 0 ≤ ‖R • ω - p‖ - (R-⟪ω,p⟫_ℝ) := by
    nlinarith only [hsq, hperp, hs, hv, sub_pos.mpr hbR,
      sq_nonneg (‖R • ω - p‖ - (R-⟪ω,p⟫_ℝ))]
  refine ⟨hs, hv, hpos, (le_div_iff₀ (by positivity : 0 < 2 * (R-b))).2 ?_, hdiff⟩
  nlinarith only [hsq, sq_nonneg ⟪ω,p⟫_ℝ, sq_le_sq₀ (norm_nonneg p) hb |>.2 hp,
    mul_nonneg hpos (show 0 ≤ ‖R • ω - p‖ + (R-⟪ω,p⟫_ℝ) - 2*(R-b) by linarith)]

private theorem cavity_phase_lipschitz (x y : ℝ) :
    ‖Complex.exp (Complex.I * (x : ℂ)) - Complex.exp (Complex.I * (y : ℂ))‖ ≤ |x-y| := by
  have hh : Complex.exp (Complex.I * (x : ℂ)) =
      Complex.exp (Complex.I * (y : ℂ)) * Complex.exp (Complex.I * ((x-y : ℝ) : ℂ)) := by
    rw [← Complex.exp_add]; congr 1; push_cast; ring
  rw [hh, ← mul_sub_one, norm_mul, Complex.norm_exp_I_mul_ofReal, one_mul]
  simpa only [Real.norm_eq_abs] using (Real.norm_exp_I_mul_ofReal_sub_one_le (x := x-y))

/-- The normalized outgoing free kernel approaches the actual plane-wave receiver kernel,
uniformly over source points. The common Green normalization factor is omitted on both sides. -/
theorem cavity_normalized_kernel_error {k R b : ℝ} (hk : 0 ≤ k) (hbR : b < R)
    {p ω : Space3} (hp : ‖p‖ ≤ b) (hω : ‖ω‖ = 1) :
    let s := ‖R • ω - p‖
    ‖((R/s : ℝ) : ℂ) * Complex.exp (Complex.I * ((k*(s-R) : ℝ) : ℂ)) -
        Complex.exp (Complex.I * ((-k * ⟪ω,p⟫_ℝ : ℝ) : ℂ))‖ ≤
      (b + k*b^2/2)/(R-b) := by
  obtain ⟨hs, _, hphase₀, hphase, hrad⟩ := cavity_source_geometry hbR hp hω
  let s := ‖R • ω - p‖
  let x := k*(s-R)
  let y := -k*⟪ω,p⟫_ℝ
  let e := Complex.exp (Complex.I * (x : ℂ))
  let a := Complex.exp (Complex.I * (y : ℂ))
  change ‖((R/s : ℝ) : ℂ) * e - a‖ ≤ _
  have hD := sub_pos.mpr hbR
  have hspos : 0 < s := hD.trans_le hs
  have hdr : |R/s-1| ≤ b/(R-b) := by
    rw [div_sub_one hspos.ne', abs_div, abs_of_pos hspos]
    exact div_le_div₀ ((norm_nonneg p).trans hp) hrad hD hs
  have hphase' : |x-y| ≤ k*(b^2/(2*(R-b))) := by
    have heq : x-y = k*(s-(R-⟪ω,p⟫_ℝ)) := by dsimp [x,y]; ring
    rw [heq, abs_mul, abs_of_nonneg hk, abs_of_nonneg hphase₀]
    exact mul_le_mul_of_nonneg_left hphase hk
  have htri : ‖((R/s : ℝ) : ℂ)*e-a‖ ≤ |R/s-1| + |x-y| := by
    calc
      _ = ‖((R/s-1 : ℝ) : ℂ)*e+(e-a)‖ := by congr 1; push_cast; ring
      _ ≤ ‖((R/s-1 : ℝ) : ℂ)*e‖ + ‖e-a‖ := norm_add_le _ _
      _ ≤ _ := by
        rw [norm_mul, show ‖e‖=1 from Complex.norm_exp_I_mul_ofReal _, mul_one, Complex.norm_real,
          Real.norm_eq_abs]
        exact add_le_add le_rfl (cavity_phase_lipschitz x y)
  calc
    _ ≤ b/(R-b) + k*(b^2/(2*(R-b))) := htri.trans (add_le_add hdr hphase')
    _ = _ := by field_simp

/-- Radial derivative of the physical distance to a source. -/
theorem cavity_source_distance_hasDerivAt {R b : ℝ} (hbR : b < R) {p ω : Space3}
    (hp : ‖p‖ ≤ b) (hω : ‖ω‖ = 1) :
    HasDerivAt (fun r : ℝ => ‖r • ω - p‖)
      ((R - ⟪ω,p⟫_ℝ) / ‖R • ω - p‖) R := by
  have hs := (sub_pos.mpr hbR).trans_le (cavity_source_geometry hbR hp hω).1
  have hRay : HasDerivAt (fun r : ℝ => r • ω - p) ω R := by
    simpa only [one_smul, id_eq] using ((hasDerivAt_id R).smul_const ω).sub_const p
  have hd := (hRay.norm_sq).sqrt (pow_ne_zero 2 hs.ne')
  simp_rw [Real.sqrt_sq (norm_nonneg _)] at hd
  apply hd.congr_deriv
  rw [inner_sub_left, real_inner_smul_left, real_inner_comm p ω,
    real_inner_self_eq_norm_sq, hω]
  field_simp

/-- The unnormalized outgoing kernel has the exact impedance derivative shown here.
The constant factor (1/(4pi)) of the free Green function is omitted. -/
theorem cavity_outgoing_kernel_impedance_identity {k R b : ℝ} (hbR : b < R)
    {p ω : Space3} (hp : ‖p‖ ≤ b) (hω : ‖ω‖ = 1) :
    let s := ‖R • ω - p‖
    let v := R - ⟪ω,p⟫_ℝ
    let K := fun r : ℝ =>
      Complex.exp (Complex.I * (k : ℂ) * (‖r • ω - p‖ : ℂ)) / (‖r • ω - p‖ : ℂ)
    deriv K R - Complex.I * (k : ℂ) * K R =
      Complex.exp (Complex.I * (k : ℂ) * (s : ℂ)) *
        (Complex.I * (k : ℂ) * (((v - s) / s ^ 2 : ℝ) : ℂ)
          - ((v / s ^ 3 : ℝ) : ℂ)) := by
  dsimp only
  have hs := (sub_pos.mpr hbR).trans_le (cavity_source_geometry hbR hp hω).1
  have hsC : (‖R • ω - p‖ : ℂ) ≠ 0 := by exact_mod_cast hs.ne'
  have hDist := (cavity_source_distance_hasDerivAt hbR hp hω).ofReal_comp
  have hPhase := (hDist.const_mul (Complex.I * (k : ℂ))).cexp
  rw [(hPhase.fun_div hDist hsC).deriv]
  push_cast
  field_simp
  ring

/-- Uniform radial impedance bound for the unnormalized free kernel over all sources
in the radius-(b) ball. -/
theorem cavity_outgoing_kernel_impedance_error {k R b : ℝ} (hk : 0 ≤ k) (hbR : b < R)
    {p ω : Space3} (hp : ‖p‖ ≤ b) (hω : ‖ω‖ = 1) :
    let K := fun r : ℝ =>
      Complex.exp (Complex.I * (k : ℂ) * (‖r • ω - p‖ : ℂ)) / (‖r • ω - p‖ : ℂ)
    ‖deriv K R - Complex.I * (k : ℂ) * K R‖ ≤ 1/(R-b)^2 + k*b^2/(2*(R-b)^3) := by
  change ‖_‖ ≤ _
  rw [cavity_outgoing_kernel_impedance_identity hbR hp hω]
  obtain ⟨hs, hv, hsv, hphase, _⟩ := cavity_source_geometry hbR hp hω
  let s := ‖R • ω - p‖
  let v := R - ⟪ω,p⟫_ℝ
  have hD := sub_pos.mpr hbR
  have hspos := hD.trans_le hs
  have hvpos := hD.trans_le hv
  have hvs : v ≤ s := sub_nonneg.mp hsv
  have hphase' : (s - v) / s ^ 2 ≤ (b^2/(2*(R-b))) / (R-b)^2 :=
    div_le_div₀ (hsv.trans hphase) hphase (by positivity) (pow_le_pow_left₀ hD.le hs 2)
  have hr : v / s^3 ≤ 1/(R-b)^2 := by
    calc
      _ ≤ s / s^3 := div_le_div_of_nonneg_right hvs (by positivity)
      _ = 1/s^2 := by field_simp
      _ ≤ _ := one_div_le_one_div_of_le (by positivity) (pow_le_pow_left₀ hD.le hs 2)
  have hAbs : |(v - s) / s^2| = (s - v) / s^2 := by
    rw [abs_div, abs_of_nonpos (sub_nonpos.mpr hvs), abs_of_nonneg (sq_nonneg _), neg_sub]
  rw [norm_mul, mul_assoc, ← Complex.ofReal_mul, Complex.norm_exp_I_mul_ofReal, one_mul]
  refine (norm_sub_le _ _).trans ?_
  simp only [norm_mul, Complex.norm_I, one_mul, Complex.norm_real, Real.norm_eq_abs]
  rw [abs_of_nonneg hk, hAbs, abs_of_nonneg (div_nonneg hvpos.le (pow_nonneg hspos.le 3))]
  calc
    _ ≤ k * ((b^2/(2*(R-b))) / (R-b)^2) + 1/(R-b)^2 :=
      add_le_add (mul_le_mul_of_nonneg_left hphase' hk) hr
    _ = _ := by field_simp; ring

end InverseScattering
