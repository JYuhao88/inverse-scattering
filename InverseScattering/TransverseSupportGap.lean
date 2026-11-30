module

public import Mathlib.Analysis.InnerProductSpace.Calculus
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Analysis.Calculus.Deriv.Add
import Mathlib.Tactic.Abel
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith

/-! # Tangential phase separation from a transverse support gap -/

public noncomputable section

open scoped InnerProductSpace

set_option autoImplicit false

namespace InverseScattering

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

/-- The unit direction from the inner source to the observation point. -/
@[expose] def transverseSourceRay (x y : E) : E :=
  ‖x - y‖⁻¹ • (x - y)

/-- A positive support gap, divided by an upper distance bound, gives a
uniform normal component for every inner source ray. -/
theorem transverseSourceRay_unit_and_support {x y n : E} {δ M : ℝ}
    (hδ : 0 < δ)
    (hSupport : δ ≤ ⟪n, x⟫_ℝ - ⟪n, y⟫_ℝ) (hDistance : ‖x - y‖ ≤ M) :
    ‖transverseSourceRay x y‖ = 1 ∧ δ / M ≤ ⟪n, transverseSourceRay x y⟫_ℝ := by
  have hxy : x ≠ y := fun h => by
    rw [h, sub_self] at hSupport
    exact hδ.not_ge hSupport
  have hnorm : 0 < ‖x - y‖ := norm_pos_iff.mpr (sub_ne_zero.mpr hxy)
  unfold transverseSourceRay
  constructor
  · rw [norm_smul, Real.norm_of_nonneg (inv_nonneg.mpr hnorm.le), inv_mul_cancel₀ hnorm.ne']
  · rw [real_inner_smul_right, inner_sub_right, ← div_eq_inv_mul]
    exact (div_le_div_of_nonneg_left hδ.le hnorm hDistance).trans
      (div_le_div_of_nonneg_right hSupport hnorm.le)

/-- A unit tangent (d), orthogonal to a unit support normal (n), has a
strictly smaller phase derivative on source rays with positive normal
component than on the incident ray itself. -/
theorem transverseSupportGap_inner_sub_le {n d w : E} {η : ℝ}
    (hn : ‖n‖ = 1) (hd : ‖d‖ = 1) (hw : ‖w‖ = 1) (hnd : ⟪n, d⟫_ℝ = 0)
    (hη : 0 ≤ η) (hRay : η ≤ ⟪n, w⟫_ℝ) :
    ⟪d, w - d⟫_ℝ ≤ -η ^ 2 / 2 := by
  have hProj : η ≤ ‖w - d‖ := by
    calc
      _ ≤ ⟪n, w - d⟫_ℝ := by rwa [inner_sub_right, hnd, sub_zero]
      _ ≤ _ := by simpa only [hn, one_mul] using real_inner_le_norm n (w - d)
  have hSq : η ^ 2 ≤ ‖w - d‖ ^ 2 := pow_le_pow_left₀ hη hProj 2
  rw [norm_sub_sq_real, hw, hd, one_pow, real_inner_comm d w] at hSq
  rw [inner_sub_right, real_inner_self_eq_norm_sq, hd, one_pow]
  linarith only [hSq]

/-- Perturbing the tangential differentiation direction by (v-d) can
lose at most (2|v-d|) of the phase margin. -/
theorem transverseSupportGap_perturbed_inner_sub_le {n d w v : E} {η : ℝ}
    (hn : ‖n‖ = 1) (hd : ‖d‖ = 1) (hw : ‖w‖ = 1) (hnd : ⟪n, d⟫_ℝ = 0)
    (hη : 0 ≤ η) (hRay : η ≤ ⟪n, w⟫_ℝ) :
    ⟪v, w - d⟫_ℝ ≤ -η ^ 2 / 2 + 2 * ‖v - d‖ := by
  have hDist : ‖w - d‖ ≤ 2 := by
    simpa only [hw, hd, show (1 : ℝ) + 1 = 2 by norm_num] using norm_sub_le w d
  have hErr : ⟪v - d, w - d⟫_ℝ ≤ 2 * ‖v - d‖ := by
    calc
      _ ≤ ‖v - d‖ * ‖w - d‖ := real_inner_le_norm _ _
      _ ≤ ‖v - d‖ * 2 := mul_le_mul_of_nonneg_left hDist (norm_nonneg _)
      _ = _ := mul_comm _ _
  have hSplit : ⟪v, w - d⟫_ℝ =
      ⟪d, w - d⟫_ℝ + ⟪v - d, w - d⟫_ℝ := by
    rw [← inner_add_left, show d + (v - d) = v by abel]
  rw [hSplit]
  exact add_le_add (transverseSupportGap_inner_sub_le hn hd hw hnd hη hRay) hErr

/-- The derivative of the dephased single-layer phase on a real curve.
The observation and source must be distinct at the point of differentiation. -/
theorem hasDerivAt_transverseSourcePhase {x : ℝ → E} {v y d : E} {t : ℝ}
    (hx : HasDerivAt x v t) (hne : x t ≠ y) :
    HasDerivAt (fun s => dist (x s) y - ⟪d, x s⟫_ℝ)
      ⟪v, transverseSourceRay (x t) y - d⟫_ℝ t := by
  have hnonzero : ‖x t - y‖ ≠ 0 := (norm_pos_iff.mpr (sub_ne_zero.mpr hne)).ne'
  have hSq : HasDerivAt (fun s => ‖x s - y‖ ^ 2)
      (2 * ⟪x t - y, v⟫_ℝ) t := HasDerivAt.norm_sq (hx.sub_const y)
  have hN := hSq.sqrt (pow_ne_zero 2 hnonzero)
  simp_rw [Real.sqrt_sq (norm_nonneg _)] at hN
  have hLinear : HasDerivAt (fun s => ⟪d, x s⟫_ℝ) (⟪d, v⟫_ℝ) t := by
    simpa only [inner_zero_left, zero_add, inner_zero_right, add_zero] using
      (hasDerivAt_const t d).inner ℝ hx
  simp only [dist_eq_norm]
  apply HasDerivAt.congr_deriv (HasDerivAt.fun_sub hN hLinear)
  rw [transverseSourceRay, inner_sub_right, real_inner_smul_right, real_inner_comm (x t - y) v,
    real_inner_comm d v]
  field_simp [hnonzero]

/-- At a support point the derivative of the actual distance-minus-plane
phase has the quadratic, uniformly negative bound. -/
theorem transverseSourcePhase_deriv_le {x : ℝ → E} {y d n : E} {t δ M : ℝ}
    (hx : HasDerivAt x d t) (hn : ‖n‖ = 1) (hd : ‖d‖ = 1)
    (hnd : ⟪n, d⟫_ℝ = 0) (hδ : 0 < δ) (hM : 0 < M)
    (hSupport : δ ≤ ⟪n, x t⟫_ℝ - ⟪n, y⟫_ℝ) (hDistance : ‖x t - y‖ ≤ M) :
    deriv (fun s => dist (x s) y - ⟪d, x s⟫_ℝ) t ≤ -(δ / M) ^ 2 / 2 := by
  have hne : x t ≠ y := fun h => by
    rw [h, sub_self] at hSupport
    exact hδ.not_ge hSupport
  obtain ⟨hw, hRay⟩ := transverseSourceRay_unit_and_support hδ hSupport hDistance
  rw [(hasDerivAt_transverseSourcePhase hx hne).deriv]
  exact transverseSupportGap_inner_sub_le hn hd hw hnd (div_nonneg hδ.le hM.le) hRay

/-- The same phase bound remains negative with a quantitative allowance
for a tilted differentiation direction. -/
theorem transverseSourcePhase_deriv_le_of_close {x : ℝ → E} {v y d n : E} {t δ M : ℝ}
    (hx : HasDerivAt x v t) (hn : ‖n‖ = 1) (hd : ‖d‖ = 1)
    (hnd : ⟪n, d⟫_ℝ = 0) (hδ : 0 < δ) (hM : 0 < M)
    (hSupport : δ ≤ ⟪n, x t⟫_ℝ - ⟪n, y⟫_ℝ) (hDistance : ‖x t - y‖ ≤ M)
    (hClose : ‖v - d‖ ≤ (δ / M) ^ 2 / 8) :
    deriv (fun s => dist (x s) y - ⟪d, x s⟫_ℝ) t ≤ -(δ / M) ^ 2 / 4 := by
  have hne : x t ≠ y := fun h => by
    rw [h, sub_self] at hSupport
    exact hδ.not_ge hSupport
  obtain ⟨hw, hRay⟩ := transverseSourceRay_unit_and_support hδ hSupport hDistance
  rw [(hasDerivAt_transverseSourcePhase hx hne).deriv]
  have h := transverseSupportGap_perturbed_inner_sub_le (v := v) hn hd hw hnd
    (div_nonneg hδ.le hM.le) hRay
  linarith only [hClose, h]

end InverseScattering
