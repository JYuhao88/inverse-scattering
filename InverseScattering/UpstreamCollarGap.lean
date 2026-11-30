module

public import InverseScattering.UpstreamRay
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith

/-! # A gap down to the sound-soft wall on an upstream collar -/

public noncomputable section

open Set

set_option autoImplicit false

namespace InverseScattering

/-- A derivative bound for a remainder vanishing at the wall gives an
error proportional to distance, even with one-sided derivatives at the wall. -/
theorem norm_upstreamCollar_error_le
    {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    {r dr : ℝ → E} {S K : ℝ} (h0 : r 0 = 0)
    (hd : ∀ t ∈ Icc 0 S, HasDerivWithinAt r (dr t) (Icc 0 S) t)
    (hBound : ∀ t ∈ Ico 0 S, ‖dr t‖ ≤ K) {t : ℝ} (ht : t ∈ Icc 0 S) :
    ‖r t‖ ≤ K * t := by
  simpa only [h0, sub_zero] using norm_image_sub_le_of_norm_deriv_le_segment' hd hBound t ht

/-- A lower bound on the leading amplitude loss per unit distance. The
coefficients are twice the principal curvatures in the physical application. -/
@[expose] def upstreamCollarRate (a b S : ℝ) : ℝ :=
  (a + b) / (Real.sqrt (1 + (a + b) * S) * (Real.sqrt (1 + (a + b) * S) + 1))

theorem upstreamCollarRate_pos {a b S : ℝ} (hab : 0 < a + b) (hS : 0 ≤ S) :
    0 < upstreamCollarRate a b S := by
  have hs : 0 < Real.sqrt (1 + (a + b) * S) :=
    Real.sqrt_pos.mpr (add_pos_of_pos_of_nonneg zero_lt_one (mul_nonneg hab.le hS))
  exact div_pos hab (mul_pos hs (add_pos hs zero_lt_one))

/-- Nonnegative spreading in both directions gives a loss linear in the
collar distance. One of the two spreading coefficients may be zero. -/
theorem upstreamCollar_le_leading_gap {a b S t : ℝ}
    (ha : 0 ≤ a) (hb : 0 ≤ b) (ht : t ∈ Icc 0 S) :
    upstreamCollarRate a b S * t ≤ 1 - ‖curvatureRayAmplitude a b t‖ := by
  let A := a + b
  let q := Real.sqrt (1 + A * t)
  let Q := Real.sqrt (1 + A * S)
  let P := Real.sqrt ((1 + a * t) * (1 + b * t))
  have hA : 0 ≤ A := add_nonneg ha hb
  have hq : 0 < q :=
    Real.sqrt_pos.mpr (add_pos_of_pos_of_nonneg zero_lt_one (mul_nonneg hA ht.1))
  have hSq : q ^ 2 = 1 + A * t :=
    Real.sq_sqrt (add_nonneg zero_le_one (mul_nonneg hA ht.1))
  have hqQ : q ≤ Q := Real.sqrt_le_sqrt
    (add_le_add le_rfl (mul_le_mul_of_nonneg_left ht.2 hA))
  have hqP : q ≤ P := by
    apply Real.sqrt_le_sqrt
    dsimp [A]
    nlinarith only [mul_nonneg (mul_nonneg ha ht.1) (mul_nonneg hb ht.1)]
  have hnorm : ‖curvatureRayAmplitude a b t‖ = 1 / P := by
    rw [curvatureRayAmplitude, Complex.norm_real, norm_neg, Real.norm_eq_abs,
      abs_of_nonneg (inv_nonneg.mpr (hq.le.trans hqP)), one_div]
  have hden : q * (q + 1) ≤ Q * (Q + 1) :=
    mul_le_mul hqQ (add_le_add hqQ le_rfl) (add_nonneg hq.le zero_le_one) (hq.le.trans hqQ)
  have hfrac : A / (Q * (Q + 1)) ≤ A / (q * (q + 1)) :=
    div_le_div_of_nonneg_left hA (mul_pos hq (add_pos hq zero_lt_one)) hden
  calc
    _ ≤ A / (q * (q + 1)) * t := mul_le_mul_of_nonneg_right hfrac ht.1
    _ = 1 - 1 / q := by
      field_simp [hq.ne', (add_pos hq zero_lt_one).ne']
      nlinarith only [hSq]
    _ ≤ 1 - ‖curvatureRayAmplitude a b t‖ := by
      rw [hnorm]
      exact sub_le_sub_left (one_div_le_one_div_of_le hq hqP) 1

/-- A genuine derivative estimate for the exact demodulated error gives a
linear amplitude gap uniformly down to distance zero. -/
theorem upstreamCollar_amplitude_gap {a b S k C : ℝ} {B dR : ℝ → ℂ}
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hB : B 0 = -1)
    (hd : ∀ t ∈ Icc 0 S,
      HasDerivWithinAt (fun s => B s - curvatureRayAmplitude a b s) (dR t) (Icc 0 S) t)
    (hBound : ∀ t ∈ Ico 0 S, ‖dR t‖ ≤ C / k) {t : ℝ} (ht : t ∈ Icc 0 S) :
    (upstreamCollarRate a b S - C / k) * t ≤ 1 - ‖B t‖ := by
  have hWall : B 0 - curvatureRayAmplitude a b 0 = 0 := by simp [hB]
  have hErr := norm_upstreamCollar_error_le hWall hd hBound ht
  have hTri : ‖B t‖ ≤ ‖B t - curvatureRayAmplitude a b t‖ + ‖curvatureRayAmplitude a b t‖ := by
    simpa only [sub_add_cancel] using
      (norm_add_le (B t - curvatureRayAmplitude a b t) (curvatureRayAmplitude a b t))
  rw [sub_mul]
  linarith only [upstreamCollar_le_leading_gap ha hb ht, hErr, hTri]

/-- If the frequency exceeds the explicit threshold from the spreading
rate, the exact scattered modulus stays strictly below one on the whole
punctured collar. -/
theorem norm_lt_one_of_upstreamCollar_derivative {a b S k C : ℝ} {B dR : ℝ → ℂ}
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hab : 0 < a + b)
    (hS : 0 ≤ S) (hk : 0 < k) (hkLarge : C / upstreamCollarRate a b S < k)
    (hB : B 0 = -1)
    (hd : ∀ t ∈ Icc 0 S,
      HasDerivWithinAt (fun s => B s - curvatureRayAmplitude a b s) (dR t) (Icc 0 S) t)
    (hBound : ∀ t ∈ Ico 0 S, ‖dR t‖ ≤ C / k) :
    ∀ t ∈ Ioc 0 S, ‖B t‖ < 1 := by
  have hRate := upstreamCollarRate_pos hab hS
  have hStrict : C / k < upstreamCollarRate a b S :=
    (div_lt_iff₀ hk).mpr (by
      simpa only [mul_comm k] using (div_lt_iff₀ hRate).mp hkLarge)
  intro t ht
  have hGap := upstreamCollar_amplitude_gap ha hb hB hd hBound (Ioc_subset_Icc_self ht)
  exact sub_pos.mp (lt_of_lt_of_le (mul_pos (sub_pos.mpr hStrict) ht.1) hGap)

/-- Physical ray consequence of the collar estimate. The wall value cancels
the demodulated error at the endpoint, and a unit incident wave cannot be
cancelled by a scattered term of smaller modulus. -/
theorem upstreamCollar_total_ne_zero
    {k a b S C : ℝ} {d e : UnitSphere3} {D : Set Space3}
    {u sc : Space3 → ℂ} {far : UnitSphere3 → ℂ} {p : Space3} {dR : ℝ → ℂ}
    (hu : SoundSoftPlaneWaveField k d D u sc far) (hp : p ∈ frontier D)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hab : 0 < a + b)
    (hS : 0 ≤ S) (hk : 0 < k) (hkLarge : C / upstreamCollarRate a b S < k)
    (hd : ∀ t ∈ Icc 0 S,
      HasDerivWithinAt
        (fun s => upstreamDemodulatedAmplitude k d e p u s - curvatureRayAmplitude a b s)
        (dR t) (Icc 0 S) t)
    (hBound : ∀ t ∈ Ico 0 S, ‖dR t‖ ≤ C / k)
    {t : ℝ} (ht : t ∈ Ioc 0 S) (hx : normalRay p e t ∈ (closure D)ᶜ) :
    u (normalRay p e t) ≠ 0 := by
  have hSmall := norm_lt_one_of_upstreamCollar_derivative ha hb hab hS hk hkLarge
    (upstreamDemodulatedAmplitude_zero hu hp) hd hBound t ht
  rw [norm_upstreamDemodulatedAmplitude_eq_norm_scattered hu hx] at hSmall
  intro hz
  have hDec : u (normalRay p e t) =
      planeWave k d (normalRay p e t) + sc (normalRay p e t) := hu.decomposition hx
  have hScatter := eq_neg_of_add_eq_zero_right (hDec.symm.trans hz)
  rw [hScatter, norm_neg, norm_planeWave] at hSmall
  exact lt_irrefl _ hSmall

end InverseScattering
