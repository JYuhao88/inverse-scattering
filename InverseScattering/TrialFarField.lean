module

public import InverseScattering.TraceWitness
public import Mathlib.Analysis.InnerProductSpace.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.GCongr
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # From a boundary residual to physical far-field separation -/

public section

open scoped InnerProductSpace

set_option autoImplicit false

namespace InverseScattering

variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H]

/-- The Neumann-trace estimate from coercivity at the solution and the
Cauchy–Schwarz inequality. -/
theorem norm_neumann_le_of_coercivity {q b : H} {h : ℝ}
    (hh : 0 < h) {A : H → H} (hEquation : A q = b)
    (hCoercive : h / 2 * ‖q‖ ^ 2 ≤ Complex.re ⟪q, A q⟫_ℂ) :
    ‖q‖ ≤ 2 * ‖b‖ / h := by
  by_cases hq : q = 0
  · rw [hq, norm_zero]
    positivity
  have hqPos := norm_pos_iff.mpr hq
  rw [hEquation] at hCoercive
  have hBound : (h / 2 * ‖q‖) * ‖q‖ ≤ ‖b‖ * ‖q‖ := by
    rw [mul_assoc, ← pow_two, mul_comm ‖b‖ ‖q‖]
    exact hCoercive.trans (re_inner_le_norm (𝕜 := ℂ) q b)
  apply (le_div_iff₀ hh).2
  calc
    ‖q‖ * h = 2 * (h / 2 * ‖q‖) := by ring
    _ ≤ 2 * ‖b‖ := mul_le_mul_of_nonneg_left (le_of_mul_le_mul_right hBound hqPos) (by norm_num)

/-- A bound for the far-field error from the reciprocity pairing of the
Dirichlet residual with the probe Neumann trace. -/
theorem norm_trialFarField_sub_le {q b residual : H} {h : ℝ}
    {A : H → H} {trial physical : ℂ} (hh : 0 < h) (hEquation : A q = b)
    (hCoercive : h / 2 * ‖q‖ ^ 2 ≤ Complex.re ⟪q, A q⟫_ℂ)
    (hPairing : ‖trial - physical‖ ≤ ‖q‖ * ‖residual‖ / (4 * Real.pi)) :
    ‖trial - physical‖ ≤ (2 * ‖b‖ / h) * ‖residual‖ / (4 * Real.pi) :=
  hPairing.trans (div_le_div_of_nonneg_right
    (mul_le_mul_of_nonneg_right (norm_neumann_le_of_coercivity hh hEquation hCoercive)
      (norm_nonneg _)) (by positivity))

/-- Explicit normalization of the a posteriori error when the source and
residual estimates come from an axisymmetric radial graph and a periodic
root-mean-square bound. -/
theorem norm_trialFarField_sub_le_periodic_rms {q b residual : H} {h J R k rms : ℝ}
    {A : H → H} {trial physical : ℂ}
    (hh : 0 < h) (hJ : 0 ≤ J) (hRms : 0 ≤ rms) (hEquation : A q = b)
    (hCoercive : h / 2 * ‖q‖ ^ 2 ≤ Complex.re ⟪q, A q⟫_ℂ)
    (hPairing : ‖trial - physical‖ ≤ ‖q‖ * ‖residual‖ / (4 * Real.pi))
    (hSource : ‖b‖ ≤ Real.sqrt (4 * Real.pi * J) * Real.sqrt (1 + 4 * k ^ 2 * R ^ 2))
    (hResidual : ‖residual‖ ^ 2 ≤ 2 * Real.pi ^ 2 * J * rms ^ 2) :
    ‖trial - physical‖ ≤
      Real.sqrt (2 * Real.pi) * J / h * Real.sqrt (1 + 4 * k ^ 2 * R ^ 2) * rms := by
  have hResidualNorm : ‖residual‖ ≤ Real.sqrt (2 * Real.pi ^ 2 * J) * rms := by
    apply (sq_le_sq₀ (norm_nonneg _) (by positivity)).1
    rw [mul_pow, Real.sq_sqrt (by positivity)]
    exact hResidual
  have hRoots : Real.sqrt (4 * Real.pi * J) * Real.sqrt (2 * Real.pi ^ 2 * J) =
      2 * Real.pi * Real.sqrt (2 * Real.pi) * J := by
    apply (sq_eq_sq₀ (by positivity) (by positivity)).1
    rw [mul_pow, Real.sq_sqrt (by positivity), Real.sq_sqrt (by positivity)]
    rw [mul_pow, mul_pow, Real.sq_sqrt (by positivity)]
    ring
  calc
    ‖trial - physical‖ ≤ (2 * ‖b‖ / h) * ‖residual‖ / (4 * Real.pi) :=
      norm_trialFarField_sub_le hh hEquation hCoercive hPairing
    _ ≤ (2 * (Real.sqrt (4 * Real.pi * J) * Real.sqrt (1 + 4 * k ^ 2 * R ^ 2)) / h) *
        (Real.sqrt (2 * Real.pi ^ 2 * J) * rms) / (4 * Real.pi) := by
      gcongr
    _ = (Real.sqrt (4 * Real.pi * J) * Real.sqrt (2 * Real.pi ^ 2 * J)) *
        (2 / (h * (4 * Real.pi))) * Real.sqrt (1 + 4 * k ^ 2 * R ^ 2) * rms := by
      field_simp
    _ = _ := by
      rw [hRoots]
      field_simp
      ring

/-- Two trial disks give a lower bound on the difference of the two physical
complex amplitudes. -/
theorem trialFarField_separation_lower_bound
    {trialA trialB physicalA physicalB : ℂ} {errorA errorB : ℝ}
    (hA : ‖trialA - physicalA‖ ≤ errorA) (hB : ‖trialB - physicalB‖ ≤ errorB) :
    ‖trialA - trialB‖ - (errorA + errorB) ≤ ‖physicalA - physicalB‖ := by
  have h := dist_triangle4 trialA physicalA physicalB trialB
  simp only [dist_eq_norm] at h
  rw [norm_sub_rev physicalB trialB] at h
  linarith

/-- Strictly disjoint trial disks certify distinct physical amplitudes. -/
theorem physicalFarField_ne_of_disjoint_trial_disks
    {trialA trialB physicalA physicalB : ℂ} {errorA errorB : ℝ}
    (hA : ‖trialA - physicalA‖ ≤ errorA) (hB : ‖trialB - physicalB‖ ≤ errorB)
    (hSep : errorA + errorB < ‖trialA - trialB‖) :
    physicalA ≠ physicalB := by
  have hPos := (sub_pos.mpr hSep).trans_le (trialFarField_separation_lower_bound hA hB)
  exact sub_ne_zero.mp (norm_pos_iff.mp hPos)

/-- A reciprocal probe orthogonal to the shell traces turns two trial
far-field disks into a uniform lower bound on the outer trace mismatch. -/
theorem trace_distance_lower_bound_of_trial_far_fields
    {trialA trialB physicalA physicalB : ℂ} {errorA errorB probeBound : ℝ}
    {traces : Submodule ℂ H} {g probe : H}
    (hA : ‖trialA - physicalA‖ ≤ errorA) (hB : ‖trialB - physicalB‖ ≤ errorB)
    (hReciprocity : ‖⟪g, probe⟫_ℂ‖ = (4 * Real.pi) * ‖physicalA - physicalB‖)
    (hOrthogonal : probe ∈ tracesᗮ) (hBoundPos : 0 < probeBound)
    (hProbeBound : ‖probe‖ ≤ probeBound) :
    ∀ t ∈ traces, (4 * Real.pi) * (‖trialA - trialB‖ - (errorA + errorB)) / probeBound ≤
      ‖g - t‖ := by
  intro t ht
  apply (div_le_iff₀ hBoundPos).2
  calc
    (4 * Real.pi) * (‖trialA - trialB‖ - (errorA + errorB)) ≤
        (4 * Real.pi) * ‖physicalA - physicalB‖ :=
      mul_le_mul_of_nonneg_left (trialFarField_separation_lower_bound hA hB) (by positivity)
    _ = ‖⟪g, probe⟫_ℂ‖ := hReciprocity.symm
    _ ≤ ‖g - t‖ * ‖probe‖ := norm_inner_le_trace_residual hOrthogonal ht
    _ ≤ ‖g - t‖ * probeBound := mul_le_mul_of_nonneg_left hProbeBound (norm_nonneg _)

end InverseScattering
