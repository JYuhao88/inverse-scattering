module

public import Mathlib.Analysis.Analytic.IsolatedZeros
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.Analytic.Constructions
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-! # Separation of two analytic germs with opposite pole phases -/

public section

open Filter Topology

set_option autoImplicit false

namespace InverseScattering

private theorem polePhase_positive_samples {k : ℝ} (hk : 0 < k)
    (shift : ℝ) (hshift : 0 < shift) :
    ∃ s : ℕ → ℝ, (∀ n, 0 < s n) ∧ Tendsto s atTop (𝓝[>] (0 : ℝ)) ∧
      ∀ n, Complex.exp (2 * (k : ℂ) * Complex.I / (s n : ℂ)) =
        Complex.exp (((2 * k * shift : ℝ) : ℂ) * Complex.I) := by
  let step : ℝ := Real.pi / k
  let r (n : ℕ) : ℝ := (n : ℝ) * step + shift
  have hstep : 0 < step := div_pos Real.pi_pos hk
  have hrpos (n : ℕ) : 0 < r n :=
    add_pos_of_nonneg_of_pos (mul_nonneg (Nat.cast_nonneg n) hstep.le) hshift
  have hr : Tendsto r atTop atTop :=
    tendsto_atTop_add_const_right _ shift (tendsto_natCast_atTop_atTop.atTop_mul_const hstep)
  let s (n : ℕ) : ℝ := (r n)⁻¹
  have hspos (n : ℕ) : 0 < s n := inv_pos.mpr (hrpos n)
  refine ⟨s, hspos, tendsto_nhdsWithin_iff.mpr
    ⟨tendsto_inv_atTop_zero.comp hr, Eventually.of_forall hspos⟩, ?_⟩
  intro n
  have harg : 2 * k * r n = (n : ℝ) * (2 * Real.pi) + 2 * k * shift := by
    dsimp [r, step]
    field_simp
  have hphase : 2 * (k : ℂ) * Complex.I / (s n : ℂ) =
      (((n : ℝ) * (2 * Real.pi) + 2 * k * shift : ℝ) : ℂ) * Complex.I := by
    rw [← harg]
    simp only [s, Complex.ofReal_inv, div_inv_eq_mul, Complex.ofReal_mul,
      Complex.ofReal_ofNat]
    ring
  rw [hphase, Complex.ofReal_add, add_mul, Complex.exp_add]
  have hperiod : Complex.exp ((((n : ℝ) * (2 * Real.pi) : ℝ) : ℂ) * Complex.I) = 1 := by
    simpa only [Complex.ofReal_mul, Complex.ofReal_natCast, Complex.ofReal_ofNat, mul_assoc]
      using Complex.exp_nat_mul_two_pi_mul_I n
  rw [hperiod, one_mul]

/-- Two analytic germs that agree up to the singular phase on the positive real ray are zero.
The proof uses the phase values one and minus one. -/
theorem polePhase_eventually_zero_of_real {k : ℝ} (hk : 0 < k) {cPlus cMinus : ℂ → ℂ}
    (hPlus : AnalyticAt ℂ cPlus 0) (hMinus : AnalyticAt ℂ cMinus 0)
    (h : ∀ᶠ s in 𝓝[>] (0 : ℝ),
      cPlus (Complex.ofReal s) =
        Complex.exp (2 * (k : ℂ) * Complex.I / Complex.ofReal s) * cMinus (Complex.ofReal s)) :
    ∀ᶠ z in 𝓝 (0 : ℂ), cPlus z = 0 ∧ cMinus z = 0 := by
  have hgerm (shift : ℝ) (hshift : 0 < shift) :
      ∀ᶠ z in 𝓝 (0 : ℂ),
        cPlus z = Complex.exp (((2 * k * shift : ℝ) : ℂ) * Complex.I) * cMinus z := by
    obtain ⟨s, hspos, hs, hsphase⟩ := polePhase_positive_samples hk shift hshift
    have hsc : Tendsto (fun n => (s n : ℂ)) atTop (𝓝[≠] (0 : ℂ)) := by
      refine tendsto_nhdsWithin_iff.mpr ⟨?_, Eventually.of_forall fun n => ?_⟩
      · simpa only [Complex.ofReal_zero, Function.comp_def] using
          (Complex.continuous_ofReal.continuousAt (x := (0 : ℝ))).tendsto.comp
            (tendsto_nhds_of_tendsto_nhdsWithin hs)
      · exact Complex.ofReal_ne_zero.mpr (hspos n).ne'
    apply (hPlus.frequently_eq_iff_eventually_eq (AnalyticAt.mul analyticAt_const hMinus)).mp
    apply hsc.frequently
    apply Eventually.frequently
    filter_upwards [hs.eventually h] with n hn
    simpa only [Pi.mul_apply, hsphase n] using hn
  have hplusPhase : 2 * k * (Real.pi / k) = 2 * Real.pi := by
    field_simp
  have hminusPhase : 2 * k * (Real.pi / (2 * k)) = Real.pi := by
    field_simp
  have hplus : ∀ᶠ z in 𝓝 (0 : ℂ), cPlus z = cMinus z := by
    simpa only [hplusPhase, Complex.ofReal_mul, Complex.ofReal_ofNat,
      Complex.exp_two_pi_mul_I, one_mul] using
      hgerm (Real.pi / k) (div_pos Real.pi_pos hk)
  have hminus : ∀ᶠ z in 𝓝 (0 : ℂ), cPlus z = -cMinus z := by
    simpa only [hminusPhase, Complex.exp_pi_mul_I, neg_one_mul] using
      hgerm (Real.pi / (2 * k)) (div_pos Real.pi_pos (mul_pos two_pos hk))
  filter_upwards [hplus, hminus] with z hzPlus hzMinus
  have hsum : 2 * cMinus z = 0 := by
    rw [two_mul]
    calc
      _ = cPlus z + cMinus z := congrArg (fun x => x + cMinus z) hzPlus.symm
      _ = 0 := by rw [hzMinus, neg_add_cancel]
  have hzero : cMinus z = 0 := (mul_eq_zero.mp hsum).resolve_left two_ne_zero
  exact ⟨hzPlus.trans hzero, hzero⟩

/-- The punctured complex neighborhood formulation implies the same vanishing of germs. -/
theorem polePhase_eventually_zero {k : ℝ} (hk : 0 < k) {cPlus cMinus : ℂ → ℂ}
    (hPlus : AnalyticAt ℂ cPlus 0) (hMinus : AnalyticAt ℂ cMinus 0)
    (h : ∀ᶠ z in 𝓝[≠] (0 : ℂ),
      cPlus z = Complex.exp (2 * (k : ℂ) * Complex.I / z) * cMinus z) :
    ∀ᶠ z in 𝓝 (0 : ℂ), cPlus z = 0 ∧ cMinus z = 0 := by
  apply polePhase_eventually_zero_of_real hk hPlus hMinus
  have ht : Tendsto (fun s : ℝ => (s : ℂ)) (𝓝[>] (0 : ℝ)) (𝓝[≠] (0 : ℂ)) := by
    refine tendsto_nhdsWithin_iff.mpr ⟨?_, ?_⟩
    · simpa only [Complex.ofReal_zero] using
        (Complex.continuous_ofReal.continuousAt (x := (0 : ℝ))).tendsto.mono_left
          nhdsWithin_le_nhds
    · filter_upwards [self_mem_nhdsWithin] with s hs
      exact Complex.ofReal_ne_zero.mpr (Set.mem_Ioi.mp hs).ne'
  exact ht.eventually h

/-- The opposite incoming and outgoing factors can be compared directly. -/
theorem polePhase_eventually_zero_of_opposed {k : ℝ} (hk : 0 < k)
    {cPlus cMinus : ℂ → ℂ} (hPlus : AnalyticAt ℂ cPlus 0) (hMinus : AnalyticAt ℂ cMinus 0)
    (h : ∀ᶠ z in 𝓝[≠] (0 : ℂ),
      Complex.exp (-((k : ℂ) * Complex.I / z)) * cPlus z =
        Complex.exp ((k : ℂ) * Complex.I / z) * cMinus z) :
    ∀ᶠ z in 𝓝 (0 : ℂ), cPlus z = 0 ∧ cMinus z = 0 := by
  apply polePhase_eventually_zero hk hPlus hMinus
  filter_upwards [h] with z hz
  have heq := congrArg (fun u => Complex.exp ((k : ℂ) * Complex.I / z) * u) hz
  have harg : (k : ℂ) * Complex.I / z + (k : ℂ) * Complex.I / z =
      2 * (k : ℂ) * Complex.I / z := by ring
  simpa only [← mul_assoc, ← Complex.exp_add, add_neg_cancel, Complex.exp_zero, one_mul, harg]
    using heq

end InverseScattering
