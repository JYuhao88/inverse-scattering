module

public import Mathlib.Analysis.InnerProductSpace.Adjoint
import Mathlib.Analysis.InnerProductSpace.Rayleigh
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # A posteriori estimates for bounded-cavity normal-equation iteration -/

public noncomputable section

set_option autoImplicit false

namespace InverseScattering

variable {𝕜 X Y : Type*} [RCLike 𝕜]
  [NormedAddCommGroup X] [InnerProductSpace 𝕜 X] [CompleteSpace X]
  [NormedAddCommGroup Y] [InnerProductSpace 𝕜 Y] [CompleteSpace Y]

/-- Error propagator for a real Richardson step on the normal equation. -/
@[expose] def cavityNormalError (B : X →L[𝕜] Y) (η : ℝ) : X →L[𝕜] X :=
  1 - (η : 𝕜) • (B.adjoint ∘L B)

/-- Starting from a trial state, correct by the adjoint of the data residual. -/
@[expose] def cavityNormalIterate (B : X →L[𝕜] Y) (η : ℝ) (b : Y) (x : X) : ℕ → X
  | 0 => x
  | n + 1 =>
    let xₙ := cavityNormalIterate B η b x n
    xₙ + (η : 𝕜) • B.adjoint (b - B xₙ)

/-- The exact state error is propagated by the corresponding operator power. -/
theorem cavityNormalIterate_error (B : X →L[𝕜] Y) (η : ℝ) {b : Y} {u : X}
    (hu : B u = b) (x : X) (n : ℕ) :
    u - cavityNormalIterate B η b x n = (cavityNormalError B η ^ n) (u - x) := by
  induction n with
  | zero => simp [cavityNormalIterate]
  | succ n ih =>
    simp only [cavityNormalIterate]
    have hres (z : X) : B.adjoint (b - B z) = B.adjoint (B (u - z)) := by
      rw [B.map_sub, hu]
    rw [hres]
    have hstep (z v : X) : u - (z + v) = (u - z) - v := by abel
    rw [hstep]
    calc
      _ = cavityNormalError B η (u - cavityNormalIterate B η b x n) := by
        simp [cavityNormalError]
      _ = _ := by rw [ih, pow_succ']; rfl

/-- A certified power bound converts the computed increment to an exact-state bound. -/
theorem cavityNormalIterate_posterior (B : X →L[𝕜] Y) (η : ℝ) {b : Y} {u : X}
    (hu : B u = b) (x : X) {n : ℕ} {q : ℝ}
    (hq : ‖cavityNormalError B η ^ n‖ ≤ q) (hq1 : q < 1) :
    ‖u - x‖ ≤ ‖cavityNormalIterate B η b x n - x‖ / (1 - q) := by
  have herr : ‖u - cavityNormalIterate B η b x n‖ ≤ q * ‖u - x‖ := by
    rw [cavityNormalIterate_error B η hu x n]
    exact ((cavityNormalError B η ^ n).le_opNorm _).trans
      (mul_le_mul_of_nonneg_right hq (norm_nonneg _))
  have htri : ‖u - x‖ ≤ ‖u - cavityNormalIterate B η b x n‖ +
      ‖cavityNormalIterate B η b x n - x‖ := by
    calc
      _ = ‖(u - cavityNormalIterate B η b x n) +
        (cavityNormalIterate B η b x n - x)‖ := by congr 1; abel
      _ ≤ _ := norm_add_le _ _
  apply (le_div_iff₀ (sub_pos.mpr hq1)).2
  nlinarith only [herr, htri]

/-- The error remaining after the computed block of iterations is at most
\(q/(1-q)\) times the increment of that block. -/
theorem cavityNormalIterate_tail (B : X →L[𝕜] Y) (η : ℝ) {b : Y} {u : X}
    (hu : B u = b) (x : X) {n : ℕ} {q : ℝ}
    (hq : ‖cavityNormalError B η ^ n‖ ≤ q) (hq1 : q < 1) :
    ‖u - cavityNormalIterate B η b x n‖ ≤
      q * (‖cavityNormalIterate B η b x n - x‖ / (1 - q)) := by
  rw [cavityNormalIterate_error B η hu x n]
  calc
    _ ≤ ‖cavityNormalError B η ^ n‖ * ‖u - x‖ := (cavityNormalError B η ^ n).le_opNorm _
    _ ≤ q * ‖u - x‖ := mul_le_mul_of_nonneg_right hq (norm_nonneg _)
    _ ≤ _ := mul_le_mul_of_nonneg_left (cavityNormalIterate_posterior B η hu x hq hq1)
      ((norm_nonneg _).trans hq)

omit [CompleteSpace X] [CompleteSpace Y] in
/-- A lower singular bound controls the state error by the physical data residual. -/
theorem cavityNormal_error_le_dataResidual (B : X →L[𝕜] Y) {σ : ℝ} (hσ : 0 < σ)
    (hLower : ∀ x : X, σ * ‖x‖ ≤ ‖B x‖) {b : Y} {u : X} (hu : B u = b) (x : X) :
    ‖u - x‖ ≤ ‖b - B x‖ / σ := by
  apply (le_div_iff₀ hσ).2
  simpa only [mul_comm, map_sub, hu] using hLower (u - x)

private theorem cavityNormalError_apply (B : X →L[𝕜] Y) (η : ℝ) (x : X) :
    cavityNormalError B η x = x - (η : 𝕜) • B.adjoint (B x) := by
  simp [cavityNormalError]

private theorem cavityNormalError_isSymmetric (B : X →L[𝕜] Y) (η : ℝ) :
    (cavityNormalError B η).IsSymmetric := by
  intro x y
  change inner 𝕜 (cavityNormalError B η x) y = inner 𝕜 x (cavityNormalError B η y)
  simp only [cavityNormalError_apply, inner_sub_left, inner_sub_right, inner_smul_left,
    inner_smul_right, RCLike.conj_ofReal, ContinuousLinearMap.adjoint_inner_left,
    ContinuousLinearMap.adjoint_inner_right]

private theorem cavityNormalError_reApplyInnerSelf (B : X →L[𝕜] Y) (η : ℝ) (x : X) :
    (cavityNormalError B η).reApplyInnerSelf x = ‖x‖ ^ 2 - η * ‖B x‖ ^ 2 := by
  rw [ContinuousLinearMap.reApplyInnerSelf_apply, cavityNormalError_apply, inner_sub_left,
    map_sub, inner_smul_left, RCLike.conj_ofReal, RCLike.re_ofReal_mul,
    ContinuousLinearMap.adjoint_inner_left, inner_self_eq_norm_sq, inner_self_eq_norm_sq]

/-- The positive normal-equation error has a certified contraction from a
lower singular bound and a step resolving the upper operator bound. -/
theorem norm_cavityNormalError_le (B : X →L[𝕜] Y) {η σ : ℝ}
    (hη : 0 ≤ η) (hσ : 0 ≤ σ) (hStep : η * ‖B‖ ^ 2 ≤ 1)
    (hRange : η * σ ^ 2 ≤ 1) (hLower : ∀ x : X, σ * ‖x‖ ≤ ‖B x‖) :
    ‖cavityNormalError B η‖ ≤ 1 - η * σ ^ 2 := by
  rw [ContinuousLinearMap.norm_eq_iSup_rayleighQuotient _
    (cavityNormalError_isSymmetric B η)]
  apply ciSup_le
  intro x
  by_cases hx : x = 0
  · simpa [hx, ContinuousLinearMap.rayleighQuotient] using sub_nonneg.mpr hRange
  have hU := pow_le_pow_left₀ (norm_nonneg _) (B.le_opNorm x) 2
  have hL := pow_le_pow_left₀ (mul_nonneg hσ (norm_nonneg _)) (hLower x) 2
  rw [mul_pow] at hU hL
  have hUη := mul_le_mul_of_nonneg_left hU hη
  have hLη := mul_le_mul_of_nonneg_left hL hη
  have hStepX := mul_le_mul_of_nonneg_right hStep (sq_nonneg ‖x‖)
  have hPos : 0 ≤ ‖x‖ ^ 2 - η * ‖B x‖ ^ 2 := by
    nlinarith only [hUη, hStepX]
  rw [ContinuousLinearMap.rayleighQuotient, cavityNormalError_reApplyInnerSelf, abs_div,
    abs_of_nonneg hPos, abs_of_nonneg (sq_nonneg ‖x‖)]
  apply (div_le_iff₀ (sq_pos_of_pos (norm_pos_iff.mpr hx))).2
  nlinarith only [hLη]

/-- A bound of three for the cavity operator makes the step one ninth admissible. -/
theorem norm_cavityNormalError_one_ninth_le (B : X →L[𝕜] Y) {σ : ℝ}
    (hUpper : ‖B‖ ≤ 3) (hσ : 0 ≤ σ) (hσ3 : σ ≤ 3)
    (hLower : ∀ x : X, σ * ‖x‖ ≤ ‖B x‖) :
    ‖cavityNormalError B (1 / 9)‖ ≤ 1 - (1 / 9) * σ ^ 2 := by
  apply norm_cavityNormalError_le B (by norm_num) hσ _ _ hLower
  · have h := pow_le_pow_left₀ (norm_nonneg _) hUpper 2
    linarith
  · have h := pow_le_pow_left₀ hσ hσ3 2
    linarith

/-- The physical contraction permits a unit step. -/
theorem norm_cavityNormalError_unit_le (B : X →L[𝕜] Y) {σ : ℝ}
    (hUpper : ‖B‖ ≤ 1) (hσ : 0 ≤ σ) (hσ1 : σ ≤ 1)
    (hLower : ∀ x : X, σ * ‖x‖ ≤ ‖B x‖) :
    ‖cavityNormalError B 1‖ ≤ 1 - σ ^ 2 := by
  simpa only [one_mul] using norm_cavityNormalError_le B (η := 1)
    zero_le_one hσ (by simpa using pow_le_pow_left₀ (norm_nonneg _) hUpper 2)
    (by simpa using pow_le_pow_left₀ hσ hσ1 2) hLower

end InverseScattering
