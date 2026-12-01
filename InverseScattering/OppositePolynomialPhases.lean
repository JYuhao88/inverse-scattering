module

public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
public import Mathlib.Topology.Algebra.Polynomial
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-! # Independence of polynomial incidence jets on opposing ray phases -/

public noncomputable section

set_option autoImplicit false

namespace InverseScattering

open Filter Polynomial
open scoped Topology

private theorem polynomial_eq_zero_of_eval_norm_tendsto_zero {ι : Type*}
    {l : Filter ι} [NeBot l] (P : Polynomial ℂ) {x : ι → ℂ}
    (hLarge : Tendsto (fun t => ‖x t‖) l atTop)
    (h0 : Tendsto (fun t => ‖P.eval (x t)‖) l (𝓝 0)) : P = 0 := by
  by_cases hd : 0 < P.degree
  · exact (not_tendsto_atTop_of_tendsto_nhds h0 (P.tendsto_norm_atTop hd hLarge)).elim
  · have hP := eq_C_of_degree_le_zero (le_of_not_gt hd)
    rw [hP] at h0 ⊢
    have hn : ‖P.coeff 0‖ = 0 := tendsto_const_nhds_iff.mp
      (by simpa only [eval_C] using h0)
    simp only [norm_eq_zero.mp hn, map_zero]

private def planePolyPhase (ω r : ℝ) : ℂ :=
  Complex.exp ((↑(ω * r) : ℂ) * Complex.I)

private theorem norm_planePolyPhase (ω r : ℝ) : ‖planePolyPhase ω r‖ = 1 :=
  Complex.norm_exp_ofReal_mul_I _

private theorem planePolyPhase_mul (ω₁ ω₂ r : ℝ) :
    planePolyPhase ω₁ r * planePolyPhase ω₂ r = planePolyPhase (ω₁ + ω₂) r := by
  unfold planePolyPhase
  rw [← Complex.exp_add, add_mul, Complex.ofReal_add]
  congr 1
  push_cast
  ring

private theorem planePolyPhase_subseq {ω : ℝ} (hω : 0 < ω) (ε : ℝ) (n : ℕ) :
    planePolyPhase (2 * ω) (((n : ℝ) + ε) * (Real.pi / ω)) =
      Complex.exp ((↑(2 * ε * Real.pi) : ℂ) * Complex.I) := by
  unfold planePolyPhase
  have heq : (2 * ω) * (((n : ℝ) + ε) * (Real.pi / ω)) =
      (n : ℝ) * (2 * Real.pi) + 2 * ε * Real.pi := by
    field_simp [hω.ne']
  rw [heq, Complex.ofReal_add, add_mul, Complex.exp_add]
  have he : ((↑((n : ℝ) * (2 * Real.pi)) : ℂ) * Complex.I) =
      (n : ℂ) * (2 * Real.pi * Complex.I) := by push_cast; ring
  rw [he, Complex.exp_nat_mul_two_pi_mul_I, one_mul]

/-- Decay of the sum of two opposite ray phases, each multiplied by a
polynomial, forces both polynomials to vanish. The argument samples two
explicit arithmetic subsequences on which the relative phase is ±1. -/
theorem oppositePolynomialPhases_eq_zero_of_norm_tendsto_zero
    {ω : ℝ} (hω : 0 < ω) (P Q : Polynomial ℂ)
    (h : Tendsto (fun r : ℝ =>
      ‖Complex.exp ((↑(ω * r) : ℂ) * Complex.I) * P.eval (r : ℂ) +
        Complex.exp ((↑((-ω) * r) : ℂ) * Complex.I) * Q.eval (r : ℂ)‖) atTop (𝓝 0)) :
    P = 0 ∧ Q = 0 := by
  have hu (r : ℝ) :
      ‖planePolyPhase ω r * P.eval (r : ℂ) + planePolyPhase (-ω) r * Q.eval (r : ℂ)‖ =
        ‖planePolyPhase (2 * ω) r * P.eval (r : ℂ) + Q.eval (r : ℂ)‖ := calc
    _ = ‖planePolyPhase ω r *
        (planePolyPhase ω r * P.eval (r : ℂ) + planePolyPhase (-ω) r * Q.eval (r : ℂ))‖ := by
      rw [norm_mul, norm_planePolyPhase, one_mul]
    _ = _ := by
      rw [mul_add, ← mul_assoc, ← mul_assoc, planePolyPhase_mul, planePolyPhase_mul, add_neg_cancel]
      simp [planePolyPhase, two_mul]
  have h' : Tendsto (fun r : ℝ =>
      ‖planePolyPhase (2 * ω) r * P.eval (r : ℂ) + Q.eval (r : ℂ)‖) atTop (𝓝 0) :=
    h.congr hu
  let seq (ε : ℝ) (n : ℕ) : ℝ := ((n : ℝ) + ε) * (Real.pi / ω)
  have hseq (ε : ℝ) : Tendsto (seq ε) atTop atTop :=
    (tendsto_atTop_add_const_right atTop ε tendsto_natCast_atTop_atTop).atTop_mul_const
      (div_pos Real.pi_pos hω)
  have hnorm (ε : ℝ) : Tendsto (fun n : ℕ => ‖(seq ε n : ℂ)‖) atTop atTop := by
    simpa only [Complex.norm_real, Real.norm_eq_abs, Function.comp_def] using tendsto_abs_atTop_atTop.comp (hseq ε)
  have hplus : P + Q = 0 := by
    apply polynomial_eq_zero_of_eval_norm_tendsto_zero (P + Q) (hnorm 0)
    refine (h'.comp (hseq 0)).congr fun n => ?_
    change ‖planePolyPhase (2 * ω) (seq 0 n) * P.eval (seq 0 n : ℂ) + Q.eval (seq 0 n : ℂ)‖ =
      ‖(P + Q).eval (seq 0 n : ℂ)‖
    rw [planePolyPhase_subseq hω]
    simp
  have hminus : Q - P = 0 := by
    apply polynomial_eq_zero_of_eval_norm_tendsto_zero (Q - P) (hnorm (1 / 2))
    refine (h'.comp (hseq (1 / 2))).congr fun n => ?_
    change ‖planePolyPhase (2 * ω) (seq (1 / 2) n) * P.eval (seq (1 / 2) n : ℂ) +
        Q.eval (seq (1 / 2) n : ℂ)‖ = ‖(Q - P).eval (seq (1 / 2) n : ℂ)‖
    rw [planePolyPhase_subseq hω]
    norm_num [Complex.exp_pi_mul_I, sub_eq_add_neg, add_comm]
  have hQP := sub_eq_zero.mp hminus
  rw [hQP, ← two_mul] at hplus
  have hP := (mul_eq_zero.mp hplus).resolve_left two_ne_zero
  exact ⟨hP, hQP.trans hP⟩

end InverseScattering
