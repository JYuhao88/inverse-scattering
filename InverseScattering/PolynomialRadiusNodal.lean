module

public import InverseScattering.SphericalDecay
public import Mathlib.MeasureTheory.Integral.Bochner.ContinuousLinearMap
import Mathlib.Analysis.Normed.Module.Connected
import Mathlib.Tactic.NormNum

/-! # Sign-definite factors and spherical orthogonality -/

public section

open MeasureTheory Set
open scoped ComplexConjugate

set_option autoImplicit false

namespace InverseScattering

/-- A continuous quotient that is orthogonal to its product by a positive
factor must vanish, for a finite measure of full support. -/
theorem eq_zero_of_positive_factor_orthogonal
    {X : Type*} [TopologicalSpace X] [MeasurableSpace X] [OpensMeasurableSpace X]
    [CompactSpace X] (μ : Measure X) [IsFiniteMeasure μ] [μ.IsOpenPosMeasure]
    {P : X → ℝ} {H Q : X → ℂ} (hP : Continuous P) (hQ : Continuous Q)
    (hpos : ∀ x, 0 < P x) (hfac : ∀ x, H x = (P x : ℂ) * Q x)
    (horth : (∫ x, H x * conj (Q x) ∂μ) = 0) : Q = 0 := by
  let w : X → ℝ := fun x => P x * ‖Q x‖ ^ 2
  have hc : Continuous w := hP.mul (hQ.norm.pow 2)
  have hi : Integrable w μ := hc.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace w)
  have hnonneg : 0 ≤ w := fun x => mul_nonneg (hpos x).le (sq_nonneg _)
  have heq : (∫ x, (w x : ℂ) ∂μ) = ∫ x, H x * conj (Q x) ∂μ := by
    apply integral_congr_ae
    exact Filter.Eventually.of_forall fun x => by
      dsimp only
      rw [hfac x, mul_assoc, Complex.mul_conj, Complex.normSq_eq_norm_sq]
      simp only [w, Complex.ofReal_mul]
  have hzero : (∫ x, w x ∂μ) = 0 :=
    Complex.ofReal_eq_zero.mp ((integral_complex_ofReal (μ := μ) (f := w)).symm.trans
      (heq.trans horth))
  funext x
  by_contra hne
  have hw : w x ≠ 0 := (mul_pos (hpos x) (sq_pos_of_pos (norm_pos_iff.mpr hne))).ne'
  exact (integral_pos_of_integrable_nonneg_nonzero hc hi hnonneg hw).ne' hzero

/-- The same obstruction holds for a nowhere-zero real continuous factor
on a preconnected compact space, since such a factor has constant sign. -/
theorem eq_zero_of_nonvanishing_factor_orthogonal
    {X : Type*} [TopologicalSpace X] [MeasurableSpace X] [OpensMeasurableSpace X]
    [CompactSpace X] (μ : Measure X) [IsFiniteMeasure μ] [μ.IsOpenPosMeasure]
    (hconn : IsPreconnected (univ : Set X))
    {P : X → ℝ} {H Q : X → ℂ} (hP : Continuous P) (hQ : Continuous Q)
    (hnz : ∀ x, P x ≠ 0) (hfac : ∀ x, H x = (P x : ℂ) * Q x)
    (horth : (∫ x, H x * conj (Q x) ∂μ) = 0) : Q = 0 := by
  rcases hconn.mapsTo_Ioi_or_Iio hP.continuousOn (fun x _ => hnz x) with hpos | hneg
  · exact eq_zero_of_positive_factor_orthogonal μ hP hQ
      (fun x => hpos (mem_univ x)) hfac horth
  · apply eq_zero_of_positive_factor_orthogonal μ (P := fun x => -P x)
      (H := fun x => -H x) hP.neg hQ
    · exact fun x => neg_pos.mpr (hneg (mem_univ x))
    · intro x
      rw [hfac x, Complex.ofReal_neg, neg_mul]
    · simp_rw [neg_mul, integral_neg, horth, neg_zero]

/-- On the actual spherical area measure, the trace of a nonzero harmonic
cannot have a sign-definite factor with an orthogonal quotient. In the
polynomial-radius application, the orthogonality is supplied by the lower
degree of the homogeneous quotient. -/
theorem zero_sphere_trace_of_real_factor_orthogonal
    {P : UnitSphere3 → ℝ} {H Q : UnitSphere3 → ℂ}
    (hP : Continuous P) (hQ : Continuous Q) (hnz : ∀ x, P x ≠ 0)
    (hfac : ∀ x, H x = (P x : ℂ) * Q x)
    (horth : (∫ x, H x * conj (Q x) ∂(volume : Measure Space3).toSphere) = 0) :
    H = 0 := by
  have hdim : 1 < Module.rank ℝ Space3 := by
    rw [← Module.finrank_eq_rank, finrank_euclideanSpace_fin]
    norm_num
  have hconn : IsPreconnected (univ : Set UnitSphere3) := by
    let : PreconnectedSpace UnitSphere3 := isPreconnected_iff_preconnectedSpace.mp
      (isPreconnected_sphere hdim (0 : Space3) 1)
    exact isPreconnected_univ
  have hzero := eq_zero_of_nonvanishing_factor_orthogonal
    (volume : Measure Space3).toSphere hconn hP hQ hnz hfac horth
  funext x
  simp [hfac x, hzero]

end InverseScattering
