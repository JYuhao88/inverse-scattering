module

public import Mathlib.Analysis.Analytic.Order
public import Mathlib.Analysis.SpecialFunctions.SmoothTransition
import Mathlib.Analysis.Calculus.IteratedDeriv.FaaDiBruno
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # An even smooth perturbation that destroys analyticity at the equator -/

public section

open Filter Polynomial
open scoped ContDiff Topology

set_option autoImplicit false

namespace InverseScattering

/-- The smooth even function equal to \(e^{-1/t^2}\) away from zero. -/
@[expose] noncomputable def flatReferenceBump (t : ℝ) : ℝ :=
  expNegInvGlue (t ^ 2)

@[simp] theorem flatReferenceBump_zero : flatReferenceBump 0 = 0 := by
  simp [flatReferenceBump]

theorem flatReferenceBump_even : Function.Even flatReferenceBump := by
  intro t
  simp [flatReferenceBump]

theorem flatReferenceBump_pos {t : ℝ} (ht : t ≠ 0) : 0 < flatReferenceBump t :=
  expNegInvGlue.pos_of_pos (sq_pos_of_ne_zero ht)

theorem flatReferenceBump_abs_le_one (t : ℝ) : |flatReferenceBump t| ≤ 1 := by
  have hnonneg : 0 ≤ flatReferenceBump t := expNegInvGlue.nonneg _
  rw [abs_of_nonneg hnonneg]
  by_cases ht : t = 0
  · simp [ht]
  · rw [flatReferenceBump, expNegInvGlue, ite_eq_right (sq_pos_of_ne_zero ht).not_ge]
    exact Real.exp_le_one_iff.mpr (neg_nonpos.mpr (inv_nonneg.mpr (sq_nonneg t)))

theorem flatReferenceBump_contDiff : ContDiff ℝ ∞ flatReferenceBump :=
  expNegInvGlue.contDiff.comp (contDiff_id.pow 2)

theorem flatReferenceBump_hasDerivAt (t : ℝ) :
    HasDerivAt flatReferenceBump (((t ^ 2)⁻¹) ^ 2 * flatReferenceBump t * (2 * t)) t := by
  have h : HasDerivAt expNegInvGlue (((t ^ 2)⁻¹) ^ 2 * expNegInvGlue (t ^ 2)) (t ^ 2) := by
    simpa using expNegInvGlue.hasDerivAt_polynomial_eval_inv_mul (1 : ℝ[X]) (t ^ 2)
  have hs : HasDerivAt (fun x : ℝ => x ^ 2) (2 * t) t := by
    simpa using (hasDerivAt_pow 2 t)
  exact HasDerivAt.comp t (h := fun x : ℝ => x ^ 2) h hs

/-- The perturbation has a global derivative bound, so a small scalar
multiple controls the spherical gradient as well as the radius. -/
theorem flatReferenceBump_abs_deriv_le_two (t : ℝ) : |deriv flatReferenceBump t| ≤ 2 := by
  rw [(flatReferenceBump_hasDerivAt t).deriv]
  by_cases ht : t = 0
  · simp [ht]
  have ha : 0 < |t| := abs_pos.mpr ht
  have hpoly : 1 / |t| ^ 3 ≤ 1 + (|t| ^ 2)⁻¹ + ((|t| ^ 2)⁻¹) ^ 2 / 2 := by
    have hscaled : (1 / |t| ^ 3) * |t| ^ 4 ≤
        (1 + (|t| ^ 2)⁻¹ + ((|t| ^ 2)⁻¹) ^ 2 / 2) * |t| ^ 4 := by
      field_simp [ha.ne']
      nlinarith [sq_nonneg (|t| - 1 / 2), sq_nonneg (|t| ^ 2)]
    exact le_of_mul_le_mul_right hscaled (pow_pos ha 4)
  have hden : 1 ≤ |t| ^ 3 * Real.exp ((|t| ^ 2)⁻¹) := by
    rw [mul_comm]
    apply (div_le_iff₀ (pow_pos ha 3)).mp
    exact hpoly.trans (Real.quadratic_le_exp_of_nonneg (by positivity))
  have habs : |((t ^ 2)⁻¹) ^ 2 * flatReferenceBump t * (2 * t)| =
      2 / (|t| ^ 3 * Real.exp ((|t| ^ 2)⁻¹)) := by
    have hb : 0 ≤ flatReferenceBump t := expNegInvGlue.nonneg _
    rw [abs_mul, abs_mul, abs_of_nonneg (sq_nonneg _), abs_of_nonneg hb, abs_mul,
      abs_of_nonneg (show (0 : ℝ) ≤ 2 by positivity)]
    rw [flatReferenceBump, expNegInvGlue, ite_eq_right (sq_pos_of_ne_zero ht).not_ge,
      ← sq_abs t, Real.exp_neg]
    field_simp [ha.ne', (Real.exp_pos ((|t| ^ 2)⁻¹)).ne']
  rw [habs]
  exact (div_le_iff₀ (by positivity)).mpr (by linarith)

private theorem expNegInvGlue_iteratedDeriv_polynomial_zero (n : ℕ) (p : ℝ[X]) :
    iteratedDeriv n (fun t : ℝ => p.eval t⁻¹ * expNegInvGlue t) 0 = 0 := by
  induction n generalizing p with
  | zero => simp
  | succ n ih =>
      rw [iteratedDeriv_succ']
      have hderiv : deriv (fun t : ℝ => p.eval t⁻¹ * expNegInvGlue t) =
          (fun t => (X ^ 2 * (p - derivative p)).eval t⁻¹ * expNegInvGlue t) :=
        funext fun t => (expNegInvGlue.hasDerivAt_polynomial_eval_inv_mul p t).deriv
      rw [hderiv]
      exact ih _

/-- Every Taylor derivative of the perturbation vanishes at the equator. -/
theorem flatReferenceBump_iteratedDeriv_zero (n : ℕ) :
    iteratedDeriv n flatReferenceBump 0 = 0 := by
  have hglue : ∀ j : ℕ, iteratedDeriv j expNegInvGlue 0 = 0 := fun j => by
    simpa using expNegInvGlue_iteratedDeriv_polynomial_zero j (1 : ℝ[X])
  have houter : ContDiffAt ℝ ∞ expNegInvGlue ((fun t : ℝ => t ^ 2) 0) :=
    expNegInvGlue.contDiff.contDiffAt
  have hinner : ContDiffAt ℝ ∞ (fun t : ℝ => t ^ 2) 0 :=
    (contDiff_id.pow 2).contDiffAt
  change iteratedDeriv n (expNegInvGlue ∘ fun t : ℝ => t ^ 2) 0 = 0
  rw [iteratedDeriv_comp_eq_sum_orderedFinpartition (f := fun t : ℝ => t ^ 2)
    houter hinner (by simp : (n : WithTop ENat) ≤ ∞)]
  simp [hglue]

theorem flatReferenceBump_not_analyticAt_zero : ¬ AnalyticAt ℝ flatReferenceBump 0 := by
  intro hana
  have horder : analyticOrderAt flatReferenceBump 0 = ⊤ :=
    ENat.eq_top_iff_forall_ge.mpr fun n =>
      (natCast_le_analyticOrderAt_iff_iteratedDeriv_eq_zero hana).mpr
        (fun i _ => flatReferenceBump_iteratedDeriv_zero i)
  obtain ⟨r, hr, hball⟩ := Metric.eventually_nhds_iff_ball.mp
    (analyticOrderAt_eq_top.mp horder)
  have hhalf : 0 < r / 2 := by positivity
  have hmem : r / 2 ∈ Metric.ball (0 : ℝ) r := by
    simpa [Metric.mem_ball, abs_of_pos hr] using (show r / 2 < r by linarith)
  exact (flatReferenceBump_pos hhalf.ne').ne' (hball _ hmem)

/-- Adding a nonzero multiple of the flat bump to an analytic profile
destroys analyticity at zero. -/
theorem not_analyticAt_add_flatReferenceBump {R : ℝ → ℝ} {ε : ℝ}
    (hR : AnalyticAt ℝ R 0) (hε : ε ≠ 0) :
    ¬ AnalyticAt ℝ (fun t => R t + ε * flatReferenceBump t) 0 := by
  intro h
  have hdiff := h.fun_sub hR
  have hscaled := (analyticAt_const (v := ε⁻¹)).fun_mul hdiff
  apply flatReferenceBump_not_analyticAt_zero
  convert hscaled using 1
  funext t
  rw [add_sub_cancel_left, ← mul_assoc, inv_mul_cancel₀ hε, one_mul]

end InverseScattering
