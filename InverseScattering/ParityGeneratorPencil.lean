module

public import Mathlib.Analysis.InnerProductSpace.Basic
public import Mathlib.Analysis.Normed.Operator.NNNorm
public import Mathlib.Analysis.RCLike.Lemmas
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # The normalized off-diagonal parity pencil -/

public noncomputable section

set_option autoImplicit false

namespace InverseScattering

open Set Metric
open scoped InnerProductSpace

variable {𝕜 X Y : Type*} [RCLike 𝕜]
  [NormedAddCommGroup X] [InnerProductSpace 𝕜 X]
  [NormedAddCommGroup Y] [InnerProductSpace 𝕜 Y]

/-- The quadratic form coupling the two normalized parity blocks. -/
@[expose] def parityGeneratorEnergy (C : Y →L[𝕜] X) (a : X) (b : Y) : ℝ :=
  ‖a‖ ^ 2 + ‖b‖ ^ 2 - 2 * RCLike.re (inner 𝕜 a (C b))

theorem parityGeneratorEnergy_complete_square (C : Y →L[𝕜] X) (a : X) (b : Y) :
    parityGeneratorEnergy C a b = ‖a - C b‖ ^ 2 + ‖b‖ ^ 2 - ‖C b‖ ^ 2 := by
  rw [norm_sub_sq (𝕜 := 𝕜)]
  unfold parityGeneratorEnergy
  ring

/-- The lower bound holds without assuming that the off-diagonal map is
a contraction, or that either block is finite dimensional. -/
theorem parityGeneratorEnergy_lower (C : Y →L[𝕜] X) (a : X) (b : Y) :
    (1 - ‖C‖) * (‖a‖ ^ 2 + ‖b‖ ^ 2) ≤ parityGeneratorEnergy C a b := by
  have hinner : RCLike.re (inner 𝕜 a (C b)) ≤ ‖C‖ * (‖a‖ * ‖b‖) := by
    calc
      _ ≤ ‖a‖ * ‖C b‖ := re_inner_le_norm a (C b)
      _ ≤ ‖a‖ * (‖C‖ * ‖b‖) := mul_le_mul_of_nonneg_left (C.le_opNorm b) (norm_nonneg _)
      _ = _ := by ring
  have hsq := mul_nonneg (norm_nonneg C) (sq_nonneg (‖a‖ - ‖b‖))
  unfold parityGeneratorEnergy
  nlinarith only [hinner, hsq]

/-- The entire normalized pencil is positive semidefinite exactly when
its off-diagonal map is a contraction. -/
theorem parityGeneratorEnergy_nonnegative_iff (C : Y →L[𝕜] X) :
    (∀ a b, 0 ≤ parityGeneratorEnergy C a b) ↔ ‖C‖ ≤ 1 := by
  constructor
  · intro h
    apply C.opNorm_le_bound zero_le_one
    intro b
    have hCb : 0 ≤ ‖b‖ ^ 2 - ‖C b‖ ^ 2 := by
      simpa [parityGeneratorEnergy_complete_square] using h (C b) b
    rw [one_mul]
    exact (sq_le_sq₀ (norm_nonneg _) (norm_nonneg _)).1 (sub_nonneg.mp hCb)
  · intro h a b
    exact (mul_nonneg (sub_nonneg.mpr h) (add_nonneg (sq_nonneg _) (sq_nonneg _))).trans
      (parityGeneratorEnergy_lower C a b)

/-- For a contraction the only zero-energy vectors lie on its graph and
saturate its norm inequality at the lower-block vector. -/
theorem parityGeneratorEnergy_eq_zero_iff (C : Y →L[𝕜] X) (hC : ‖C‖ ≤ 1) (a : X) (b : Y) :
    parityGeneratorEnergy C a b = 0 ↔ a = C b ∧ ‖C b‖ = ‖b‖ := by
  rw [parityGeneratorEnergy_complete_square]
  constructor
  · intro h
    have hCb : ‖C b‖ ≤ ‖b‖ := (C.le_opNorm b).trans (by
      simpa using mul_le_mul_of_nonneg_right hC (norm_nonneg b))
    have hCbSq := (sq_le_sq₀ (norm_nonneg (C b)) (norm_nonneg b)).2 hCb
    have hs : ‖a - C b‖ ^ 2 = 0 := by
      linarith only [h, hCbSq, sq_nonneg ‖a - C b‖]
    have ha : a = C b := sub_eq_zero.mp (norm_eq_zero.mp (sq_eq_zero_iff.mp hs))
    have hr : ‖b‖ ^ 2 ≤ ‖C b‖ ^ 2 := by linarith only [h, hs]
    exact ⟨ha, le_antisymm hCb ((sq_le_sq₀ (norm_nonneg b) (norm_nonneg (C b))).1 hr)⟩
  · rintro ⟨rfl, hb⟩
    simp [hb]

theorem parityGeneratorEnergy_quotient_lower (C : Y →L[𝕜] X) (a : X) (b : Y)
    (h : 0 < ‖a‖ ^ 2 + ‖b‖ ^ 2) :
    1 - ‖C‖ ≤ parityGeneratorEnergy C a b / (‖a‖ ^ 2 + ‖b‖ ^ 2) :=
  (le_div_iff₀ h).2 (parityGeneratorEnergy_lower C a b)

/-- A nontrivial finite-dimensional lower block gives an actual minimizing
pair in the Rayleigh quotient. The upper block need not be finite dimensional. -/
theorem parityGeneratorEnergy_exists_minimal_quotient [FiniteDimensional 𝕜 Y] [Nontrivial Y]
    (C : Y →L[𝕜] X) :
    ∃ (a : X) (b : Y), 0 < ‖a‖ ^ 2 + ‖b‖ ^ 2 ∧
      parityGeneratorEnergy C a b / (‖a‖ ^ 2 + ‖b‖ ^ 2) = 1 - ‖C‖ := by
  let _ : ProperSpace Y := FiniteDimensional.proper_rclike 𝕜 Y
  have hs : (sphere (0 : Y) 1).Nonempty := by
    obtain ⟨b⟩ := NormedSpace.sphere_nonempty_rclike (E := Y) 𝕜 (r := 1) zero_le_one
    exact ⟨b, b.property⟩
  obtain ⟨b, hb, hmax⟩ :=
    (isCompact_sphere (0 : Y) 1).exists_isMaxOn hs C.continuous.norm.continuousOn
  have hbN : ‖b‖ = 1 := mem_sphere_zero_iff_norm.mp hb
  have hCb : ‖C b‖ = ‖C‖ := by
    refine le_antisymm (by simpa only [hbN, mul_one] using C.le_opNorm b) ?_
    rw [← C.sSup_sphere_eq_norm]
    apply csSup_le (hs.image _)
    rintro _ ⟨y, hy, rfl⟩
    exact isMaxOn_iff.mp hmax y hy
  by_cases hz : ‖C‖ = 0
  · have hzero : C = 0 := norm_eq_zero.mp hz
    exact ⟨0, b, by simp [hbN], by simp [parityGeneratorEnergy, hzero, hbN]⟩
  let a : X := (‖C b‖⁻¹ : 𝕜) • C b
  have hn : ‖C b‖ ≠ 0 := hCb.symm ▸ hz
  have haN : ‖a‖ = 1 := norm_smul_inv_norm (mt norm_eq_zero.mpr hn)
  have hinner : RCLike.re (inner 𝕜 a (C b)) = ‖C‖ := by
    dsimp [a]
    rw [← RCLike.ofReal_inv, inner_smul_left, RCLike.conj_ofReal, inner_self_eq_norm_sq_to_K,
      ← RCLike.ofReal_pow, ← RCLike.ofReal_mul, RCLike.ofReal_re, ← hCb]
    rw [pow_two, ← mul_assoc, inv_mul_cancel₀ hn, one_mul]
  refine ⟨a, b, by simp [haN, hbN], ?_⟩
  rw [parityGeneratorEnergy, haN, hbN, hinner]
  ring

end InverseScattering
