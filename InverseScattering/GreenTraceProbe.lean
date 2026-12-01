module

public import Mathlib.Analysis.Complex.Basic
public import Mathlib.MeasureTheory.Integral.Prod
public import Mathlib.MeasureTheory.Integral.Bochner.ContinuousLinearMap
import Mathlib.MeasureTheory.Measure.Typeclasses.Probability

/-! # Averaging a boundary Green representation to test the Neumann residual -/

public section

open MeasureTheory

set_option autoImplicit false

namespace InverseScattering

variable {X Y : Type*} [MeasurableSpace X] [MeasurableSpace Y]
variable {μ : Measure X} {σ : Measure Y} [SFinite μ] [SFinite σ]

/-- Averaging a phase-corrected layer identity gives a single complex linear
probe of the normal trace. The product kernel may be singular on the diagonal. -/
theorem integral_greenTraceProbe_eq {K : X → Y → ℂ} {e : Y → ℂ} {U : X → ℂ}
    (hKer : Integrable (Function.uncurry (fun x y => K x y * e y)) (μ.prod σ))
    (hId : ∀ᵐ x ∂μ, (∫ y, K x y * e y ∂σ) = U x) :
    (∫ y, (∫ x, K x y ∂μ) * e y ∂σ) = ∫ x, U x ∂μ := by
  calc
    _ = ∫ y, ∫ x, K x y * e y ∂μ ∂σ := by simp only [integral_mul_const]
    _ = ∫ x, ∫ y, K x y * e y ∂σ ∂μ := (integral_integral_swap hKer).symm
    _ = _ := integral_congr_ae hId

/-- A positive average on the test patch quantitatively separates each
candidate trace in surface L², given its boundary layer representation. -/
theorem greenTraceProbe_margin_le_l2_product [IsProbabilityMeasure μ]
    {K : X → Y → ℂ} {e : Y → ℂ} {U : X → ℂ} {margin : ℝ}
    (hKer : Integrable (Function.uncurry (fun x y => K x y * e y)) (μ.prod σ))
    (hId : ∀ᵐ x ∂μ, (∫ y, K x y * e y ∂σ) = U x)
    (hMargin : ∀ᵐ x ∂μ, margin ≤ (U x).re)
    (hW : MemLp (fun y => ∫ x, K x y ∂μ) (ENNReal.ofReal 2) σ)
    (he : MemLp e (ENNReal.ofReal 2) σ) :
    margin ≤ Real.sqrt (∫ y, ‖∫ x, K x y ∂μ‖ ^ 2 ∂σ) *
      Real.sqrt (∫ y, ‖e y‖ ^ 2 ∂σ) := by
  let W (y : Y) := ∫ x, K x y ∂μ
  have hU : Integrable U μ := hKer.integral_prod_left.congr hId
  have hRe := integral_mono_ae (integrable_const margin) (Complex.reCLM.integrable_comp hU)
    hMargin
  rw [integral_const, probReal_univ, one_smul] at hRe
  have hComm : (∫ x, (U x).re ∂μ) = (∫ x, U x ∂μ).re := integral_re hU
  have hCS := integral_mul_norm_le_Lp_mul_Lq Real.HolderConjugate.two_two hW he
  simp only [Real.rpow_two, ← Real.sqrt_eq_rpow] at hCS
  calc
    margin ≤ (∫ x, U x ∂μ).re := hRe.trans_eq hComm
    _ ≤ ‖∫ x, U x ∂μ‖ := (le_abs_self _).trans (Complex.abs_re_le_norm _)
    _ = ‖∫ y, W y * e y ∂σ‖ := congrArg norm (integral_greenTraceProbe_eq hKer hId).symm
    _ ≤ ∫ y, ‖W y * e y‖ ∂σ := norm_integral_le_integral_norm _
    _ = ∫ y, ‖W y‖ * ‖e y‖ ∂σ := by simp only [norm_mul]
    _ ≤ _ := hCS

end InverseScattering
