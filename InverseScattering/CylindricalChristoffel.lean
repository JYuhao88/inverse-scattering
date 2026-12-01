module

public import Mathlib.Algebra.Polynomial.Eval.Defs
public import Mathlib.MeasureTheory.Integral.Bochner.Basic
public import Mathlib.MeasureTheory.Function.L2Space
import Mathlib.MeasureTheory.Function.LpSeminorm.Indicator
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Normalized polynomial filters from approximation at one atom -/

public section

open MeasureTheory Set Polynomial
open scoped RealInnerProductSpace ENNReal

namespace InverseScattering

/-- The singleton indicator to approximate in the measure augmented by an atom. -/
noncomputable def christoffelAtom (k : ℝ) : ℝ → ℝ :=
  ({k} : Set ℝ).indicator (fun _ => 1)

/-- Separate the approximation error on the spectral measure from the error
at the incident frequency. Only the singleton at that frequency must be null. -/
theorem christoffel_atom_sq_error_split
    {μ : Measure ℝ} {k : ℝ} (hAtom : μ {k} = 0) (p : Polynomial ℝ)
    (hInt : Integrable (fun x => (p.eval x - christoffelAtom k x) ^ 2)
      (μ + Measure.dirac k)) :
    Integrable (fun x => p.eval x ^ 2) μ ∧
      (∫ x, (p.eval x - christoffelAtom k x) ^ 2 ∂(μ + Measure.dirac k)) =
        (∫ x, p.eval x ^ 2 ∂μ) + (p.eval k - 1) ^ 2 := by
  have hSplit := integrable_add_measure.mp hInt
  have hAway : ∀ᵐ x ∂μ, x ≠ k := by
    rw [ae_iff, show {x : ℝ | ¬ x ≠ k} = {k} by ext x; simp]
    exact hAtom
  have hEq : (fun x => (p.eval x - christoffelAtom k x) ^ 2) =ᵐ[μ]
      (fun x => p.eval x ^ 2) := by
    filter_upwards [hAway] with x hx
    simp [christoffelAtom, hx]
  refine ⟨hSplit.1.congr hEq, ?_⟩
  rw [integral_add_measure hSplit.1 hSplit.2, integral_congr_ae hEq, integral_dirac]
  simp [christoffelAtom]

/-- Density only needs to approximate the singleton indicator. Splitting off
the added atom allows division by a polynomial value bounded away from zero. -/
theorem christoffel_exists_normalized_polynomial_of_atom_approx
    {μ : Measure ℝ} {k : ℝ} (hAtom : μ {k} = 0)
    (hApprox : ∀ η : ℝ, 0 < η → ∃ p : Polynomial ℝ,
      Integrable (fun x => (p.eval x - christoffelAtom k x) ^ 2) (μ + Measure.dirac k) ∧
      (∫ x, (p.eval x - christoffelAtom k x) ^ 2 ∂(μ + Measure.dirac k)) < η)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ q : Polynomial ℝ, q.eval k = 1 ∧
      Integrable (fun x => q.eval x ^ 2) μ ∧ (∫ x, q.eval x ^ 2 ∂μ) < ε := by
  obtain ⟨p, hInt, hErr⟩ := hApprox (min (1 / 4) (ε / 4))
    (lt_min (by norm_num) (div_pos hε (by norm_num)))
  obtain ⟨hpI, hSplit⟩ := christoffel_atom_sq_error_split hAtom p hInt
  rw [hSplit] at hErr
  have hP0 : 0 ≤ ∫ x, p.eval x ^ 2 ∂μ := integral_nonneg fun x => sq_nonneg (p.eval x)
  have hkSq : (p.eval k - 1) ^ 2 < 1 / 4 :=
    (le_add_of_nonneg_left hP0).trans_lt (hErr.trans_le (min_le_left _ _))
  have hpHalf : (1 / 2 : ℝ) < p.eval k := by
    by_contra! h
    have hB : (1 / 2 : ℝ) ≤ 1 - p.eval k := by linarith only [h]
    have hB2 := pow_le_pow_left₀ (by norm_num : (0 : ℝ) ≤ 1 / 2) hB 2
    nlinarith only [hB2, hkSq]
  have hp0 : 0 < p.eval k := (by norm_num : (0 : ℝ) < 1 / 2).trans hpHalf
  have hpLt : (∫ x, p.eval x ^ 2 ∂μ) < ε / 4 :=
    (le_add_of_nonneg_right (sq_nonneg _)).trans_lt (hErr.trans_le (min_le_right _ _))
  have hpSq : (1 / 4 : ℝ) ≤ (p.eval k) ^ 2 := by
    calc
      _ = (1 / 2 : ℝ) ^ 2 := by norm_num
      _ ≤ _ := pow_le_pow_left₀ (by norm_num) hpHalf.le 2
  let q := C (p.eval k)⁻¹ * p
  have hqEval (x : ℝ) : q.eval x ^ 2 = ((p.eval k) ^ 2)⁻¹ * p.eval x ^ 2 := by
    simp only [q, eval_mul, eval_C, mul_pow, inv_pow]
  refine ⟨q, ?_, ?_, ?_⟩
  · simp [q, hp0.ne']
  · simpa only [hqEval] using hpI.const_mul ((p.eval k) ^ 2)⁻¹
  · simp_rw [hqEval]
    rw [integral_const_mul, ← div_eq_inv_mul]
    apply (div_lt_iff₀ (sq_pos_of_pos hp0)).mpr
    exact hpLt.trans_le (calc
      ε / 4 = ε * (1 / 4) := by ring
      _ ≤ _ := mul_le_mul_of_nonneg_left hpSq hε.le)

/-- Real polynomial density in the actual augmented `Lp ℝ 2` space
gives an arbitrarily small normalized polynomial filter on the atomless part. -/
theorem christoffel_exists_normalized_polynomial_of_denseRange
    {μ : Measure ℝ} {k : ℝ} (hAtom : μ {k} = 0)
    (hPoly : ∀ p : Polynomial ℝ, MemLp p.eval 2 (μ + Measure.dirac k))
    (hDense : DenseRange (fun p : Polynomial ℝ => (hPoly p).toLp p.eval))
    {ε : ℝ} (hε : 0 < ε) :
    ∃ q : Polynomial ℝ, q.eval k = 1 ∧
      Integrable (fun x => q.eval x ^ 2) μ ∧ (∫ x, q.eval x ^ 2 ∂μ) < ε := by
  apply christoffel_exists_normalized_polynomial_of_atom_approx hAtom _ hε
  intro η hη
  let ν := μ + Measure.dirac k
  have hν (s : Set ℝ) :
      ν s = μ s + Measure.dirac k s := Measure.add_apply _ _ _
  have hMass : ν {k} ≠ ∞ := by
    rw [hν, hAtom, Measure.dirac_apply_of_mem (mem_singleton k)]
    simp
  have hAt : MemLp (christoffelAtom k) 2 ν :=
    memLp_indicator_const 2 (measurableSet_singleton k).nullMeasurableSet 1 (Or.inr hMass)
  let v := hAt.toLp (christoffelAtom k)
  obtain ⟨p, hNear⟩ := Metric.mem_closure_range_iff.mp (hDense v)
    (Real.sqrt η) (Real.sqrt_pos.2 hη)
  have hSub := (hPoly p).sub hAt
  let w := hSub.toLp (p.eval - christoffelAtom k)
  have hw : w = (hPoly p).toLp p.eval - v := MemLp.toLp_sub (hPoly p) hAt
  have hN : ‖w‖ < Real.sqrt η := by
    rw [hw, ← dist_eq_norm, dist_comm]
    exact hNear
  have hN2 := pow_lt_pow_left₀ (n := 2) hN (norm_nonneg _) (by decide)
  rw [Real.sq_sqrt hη.le] at hN2
  refine ⟨p, hSub.integrable_sq, ?_⟩
  change (∫ x, (p.eval x - christoffelAtom k x) ^ 2 ∂ν) < η
  calc
    _ = ∫ x, (w x) ^ 2 ∂ν := by
      apply integral_congr_ae
      filter_upwards [hSub.coeFn_toLp] with x hx
      exact congrArg (fun t : ℝ => t ^ 2) hx.symm
    _ = ‖w‖ ^ 2 := by
      rw [← real_inner_self_eq_norm_sq w, L2.inner_def]
      simp only [real_inner_self_eq_norm_sq, Real.norm_eq_abs, sq_abs, ν]
    _ < η := hN2

end InverseScattering
