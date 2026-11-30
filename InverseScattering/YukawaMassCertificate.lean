module

public import Mathlib.Analysis.Normed.Operator.Basic
public import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
public import Mathlib.Topology.MetricSpace.HausdorffDistance
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-! # The finite mass comparison for an attainable trace set -/

public section

set_option autoImplicit false

namespace InverseScattering

open Set Metric

variable {𝕜 X Y Z : Type*} [NontriviallyNormedField 𝕜]
  [NormedAddCommGroup X] [NormedSpace 𝕜 X]
  [NormedAddCommGroup Y] [NormedSpace 𝕜 Y]
  [NormedAddCommGroup Z] [NormedSpace 𝕜 Z]

/-- A subadditive finite mass square root yields an actual distance bound.
The constant C may be any known norm bound for the mass square root. -/
theorem yukawaMass_positivePart_div_le_infDist
    (T : Set X) (hT : T.Nonempty) (m : X → ℝ) (K : X →L[𝕜] Z) (C : ℝ)
    (hadd : ∀ x y, m (x + y) ≤ m x + m y)
    (hm : ∀ x, m x ≤ C * ‖x‖) (hmatch : ∀ x ∈ T, m x ≤ ‖K x‖)
    (hC : 0 < C + ‖K‖) (p : X) :
    max (m p - ‖K p‖) 0 / (C + ‖K‖) ≤ infDist p T := by
  refine (le_infDist hT).2 ?_
  intro t ht
  rw [div_le_iff₀ hC, dist_eq_norm, mul_comm]
  have hp : m p ≤ m (p - t) + m t := by
    simpa only [sub_add_cancel] using hadd (p - t) t
  have htK : ‖K t‖ ≤ ‖K p‖ + ‖K‖ * ‖p - t‖ := by
    calc
      ‖K t‖ = ‖K p + K (t - p)‖ := by rw [← map_add, add_sub_cancel]
      _ ≤ ‖K p‖ + ‖K (t - p)‖ := norm_add_le _ _
      _ ≤ _ := by
        rw [norm_sub_rev p t]
        exact add_le_add_right (K.le_opNorm _) _
  refine max_le ?_ (mul_nonneg hC.le (norm_nonneg _))
  calc
    m p - ‖K p‖ ≤ (C * ‖p - t‖ + ‖K t‖) - ‖K p‖ :=
      sub_le_sub_right (hp.trans (add_le_add (hm _) (hmatch _ ht))) _
    _ ≤ (C + ‖K‖) * ‖p - t‖ := by rw [add_mul]; linarith only [htK]

/-- The same estimate when the finite observation is a bounded linear
feature map, with the two operator norms as the distance constant. -/
theorem yukawaMass_map_positivePart_div_le_infDist
    (T : Submodule 𝕜 X) (A : X →L[𝕜] Y) (K : X →L[𝕜] Z)
    (hmatch : ∀ t ∈ T, ‖A t‖ ≤ ‖K t‖) (hAK : 0 < ‖A‖ + ‖K‖) (p : X) :
    max (‖A p‖ - ‖K p‖) 0 / (‖A‖ + ‖K‖) ≤ infDist p (T : Set X) :=
  yukawaMass_positivePart_div_le_infDist T ⟨0, T.zero_mem⟩ (fun x => ‖A x‖) K ‖A‖
    (fun x y => by simpa only [map_add] using norm_add_le (A x) (A y))
    A.le_opNorm hmatch hAK p

/-- Continuous increasing finite tests which detect every point of a
compact nonempty set yield one common test and a positive uniform margin. -/
theorem yukawaMass_uniform_rejection {P : Type*} [TopologicalSpace P]
    {s : Set P} (hs : IsCompact s) (hne : s.Nonempty) (M : ℕ → P → ℝ) (cap : P → ℝ)
    (hM : ∀ n, Continuous (M n)) (hcap : Continuous cap)
    (hmono : ∀ x ∈ s, Monotone (fun n => M n x))
    (hdetect : ∀ x ∈ s, ∃ n, cap x < M n x) :
    ∃ N : ℕ, ∃ ε : ℝ, 0 < ε ∧ ∀ x ∈ s, cap x + ε ≤ M N x := by
  let U (n : ℕ) : Set P := {x | cap x < M n x}
  have hcover : s ⊆ ⋃ n, U n := fun x hx => mem_iUnion.mpr (hdetect x hx)
  obtain ⟨f, hf⟩ := hs.elim_finite_subcover U (fun n => isOpen_lt hcap (hM n)) hcover
  let N := f.sup id
  have hstrict (x : P) (hx : x ∈ s) : cap x < M N x := by
    obtain ⟨n, hn, hxn⟩ := mem_iUnion₂.mp (hf hx)
    exact (show cap x < M n x from hxn).trans_le
      (hmono x hx (Finset.le_sup (f := id) hn))
  obtain ⟨p, hp, hmin⟩ := hs.exists_isMinOn hne ((hM N).sub hcap).continuousOn
  refine ⟨N, M N p - cap p, sub_pos.mpr (hstrict p hp), ?_⟩
  intro x hx
  have h := isMinOn_iff.mp hmin x hx
  change M N p - cap p ≤ M N x - cap x at h
  linarith only [h]

/-- A checked first-step rejection for the spherical radial calculation
with k = η = a = 1 and b = 5/4, using its explicit reduced mass formulas. -/
theorem yukawaMass_sphere_first_step :
    (∫ x : ℝ in (0 : ℝ)..(1 / 4 : ℝ), Real.sin x ^ 2) /
        ((Real.cos (1 / 4) - (4 / 5) * Real.sin (1 / 4)) ^ 2 +
          Real.sin (1 / 4) ^ 2) < 1 / 108 ∧
      (1 / 52 : ℝ) < (1 - (3 / 2) * Real.exp (-1 / 2)) / 4 := by
  have hhalf : (0 : ℝ) ≤ 1 / 2 := by norm_num
  have hexp : (13 / 8 : ℝ) < Real.exp (1 / 2) := by
    have h := Real.sum_le_exp_of_nonneg hhalf 4
    norm_num [Finset.sum_range_succ, Nat.factorial] at h
    linarith only [h]
  have hneg : Real.exp (-1 / 2) < (8 / 13 : ℝ) := by
    rw [show (-1 / 2 : ℝ) = -(1 / 2) by ring, Real.exp_neg, inv_eq_one_div]
    exact (div_lt_iff₀ (Real.exp_pos _)).2 (by linarith only [hexp])
  have hwall : (3 / 4 : ℝ) < Real.cos (1 / 4) - (4 / 5) * Real.sin (1 / 4) := by
    have hc := Real.one_sub_sq_div_two_le_cos (x := 1 / 4)
    have hs := Real.sin_le (show (0 : ℝ) ≤ 1 / 4 by norm_num)
    linarith only [hc, hs]
  have hmass : (∫ x : ℝ in (0 : ℝ)..(1 / 4 : ℝ), Real.sin x ^ 2) ≤ 1 / 192 := by
    calc
      _ ≤ ∫ x : ℝ in (0 : ℝ)..(1 / 4 : ℝ), x ^ 2 := by
        apply intervalIntegral.integral_mono_on (by norm_num)
          ((Real.continuous_sin.pow 2).intervalIntegrable _ _)
          ((continuous_id.pow 2).intervalIntegrable _ _)
        intro x _
        exact sq_le_sq.mpr (Real.abs_sin_le_abs (x := x))
      _ = _ := by rw [integral_pow]; norm_num
  have hden :
      (9 / 16 : ℝ) < (Real.cos (1 / 4) - (4 / 5) * Real.sin (1 / 4)) ^ 2 +
          Real.sin (1 / 4) ^ 2 := by
    nlinarith only [hwall, sq_nonneg (Real.sin (1 / 4))]
  refine ⟨(div_lt_iff₀ (by linarith only [hden])).2 ?_, by linarith only [hneg]⟩
  linarith only [hmass, hden]

end InverseScattering
