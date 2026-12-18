module

public import Mathlib.MeasureTheory.Integral.Bochner.Set
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Concentration of a transverse projection

The Fourier estimate, lower bound on the projected norm and physical
tail estimate are inputs. The set carrying the projection need not
have any regularity beyond measurability.
-/

public section

open MeasureTheory

set_option autoImplicit false

namespace InverseScattering.ProjectedArea

variable {X : Type*} [MeasurableSpace X] {μ : Measure X} {S : Set X}
  {f : X → ℝ} {R q : ℝ}

/-- Cauchy on the observed set with a separate one-sided tail error. -/
theorem massBound (hs : MeasurableSet S) (hfin : μ S ≠ ⊤) (harea : μ.real S ≤ R^2)
    (hR : 0 < R) (hq : 0 < q) (hf : Integrable f μ)
    (hf2 : Integrable (fun x => f x ^ 2) μ) (hnorm : (∫ x, f x ^ 2 ∂μ) ≤ q^2)
    {T : ℝ} (htail : (∫ x in Sᶜ, f x ∂μ) ≤ T) :
    (∫ x, f x ∂μ) ≤ R * q + T := by
  have hc : IntegrableOn (fun _ : X => q^2) S μ := integrableOn_const hfin
  have h := integral_mono (hf.integrableOn.const_mul (2*R*q))
    ((hf2.integrableOn.const_mul (R^2)).add hc)
    (show (fun x => 2*R*q * f x) ≤
      (fun x => R^2 * f x^2) + (fun _ => q^2) from
      fun x => by simp only [Pi.add_apply]; nlinarith [sq_nonneg (R * f x - q)])
  simp only [Pi.add_apply] at h
  rw [integral_const_mul, integral_add (hf2.integrableOn.const_mul (R^2)) hc,
    integral_const_mul, setIntegral_const, smul_eq_mul] at h
  have hpart : (∫ x in S, f x ^ 2 ∂μ) ≤ q^2 :=
    (setIntegral_le_integral hf2 (Filter.Eventually.of_forall fun x => sq_nonneg (f x))).trans hnorm
  rw [← integral_add_compl hs hf]
  refine add_le_add ?_ htail
  apply le_of_mul_le_mul_left _ (mul_pos (mul_pos (by norm_num : (0:ℝ) < 2) hR) hq)
  linarith only [h, mul_le_mul_of_nonneg_left hpart (sq_nonneg R),
    mul_le_mul_of_nonneg_right harea (sq_nonneg q)]

/-- Rearranging a Fourier bound forces variation even with leakage. -/
theorem variationFloor (hs : MeasurableSet S) (hfin : μ S ≠ ⊤) (harea : μ.real S ≤ R^2)
    (hR : 0 < R) (hq : 0 < q) (hf : Integrable f μ)
    (hf2 : Integrable (fun x => f x ^ 2) μ) (hnorm : (∫ x, f x ^ 2 ∂μ) ≤ q^2)
    (htail : (∫ x in Sᶜ, f x ∂μ) ≤ R * q)
    {V : ℝ} (hv : 0 ≤ V) (hFourier : q^2 ≤ (∫ x, f x ∂μ) * V) :
    q ≤ 2 * R * V := by
  have h := massBound hs hfin harea hR hq hf hf2 hnorm htail
  apply le_of_mul_le_mul_left _ hq
  linarith only [hFourier, mul_le_mul_of_nonneg_right h hv]

end InverseScattering.ProjectedArea
