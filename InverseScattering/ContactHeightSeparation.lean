module

public import Mathlib.Analysis.Calculus.Deriv.Basic
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # A sharp curvature condition for two ordinate-contact heights -/

public section

open Set

set_option autoImplicit false

namespace InverseScattering

/-- A turning characteristic that spans the two prescribed abscissas has
the exact second derivative of the quadratic Taylor remainder somewhere
between the turn and the second contact. -/
theorem contactHeight_exists_neg_second
    {X DX DDX : ℝ → ℝ} {H₁ s H₂ a : ℝ} (hs : s < H₂)
    (hX : ∀ t ∈ Icc s H₂, HasDerivAt X (DX t) t)
    (hDX : ∀ t ∈ Icc s H₂, HasDerivAt DX (DDX t) t)
    (hTurn : DX s = 0) (h₁ : X s = a - 2 * H₁) (h₂ : X H₂ = a - 2 * H₂) :
    ∃ ξ ∈ Ioo s H₂, -DDX ξ = 4 * (H₂ - H₁) / (H₂ - s) ^ 2 := by
  let g := fun t : ℝ => (t - s) ^ 2
  have hg (t : ℝ) : HasDerivAt g (2 * (t - s)) t := by
    have ht := (hasDerivAt_id' t).sub_const s
    simpa only [g, pow_two, one_mul, mul_one, two_mul] using ht.fun_mul ht
  obtain ⟨u, hu, he⟩ := exists_ratio_hasDerivAt_eq_ratio_slope X DX hs
    (fun t ht => (hX t ht).continuousAt.continuousWithinAt)
    (fun t ht => hX t (Ioo_subset_Icc_self ht)) g (fun t => 2 * (t - s))
    (fun t _ => (hg t).continuousAt.continuousWithinAt) (fun t _ => hg t)
  have he' : (H₂ - s) ^ 2 * DX u = (X H₂ - X s) * (2 * (u - s)) := by
    simpa [g] using he
  obtain ⟨ξ, hξ, hval⟩ := exists_hasDerivAt_eq_slope DX DDX hu.1
    (fun t ht => (hDX t (Icc_subset_Icc_right hu.2.le ht)).continuousAt.continuousWithinAt)
    (fun t ht => hDX t (Icc_subset_Icc_right hu.2.le (Ioo_subset_Icc_self ht)))
  have hD : DX u = DDX ξ * (u - s) := by
    rw [hTurn, sub_zero] at hval
    exact ((eq_div_iff (sub_ne_zero.mpr hu.1.ne')).mp hval).symm
  have hMul : ((H₂ - s) ^ 2 * DDX ξ) * (u - s) =
      (-4 * (H₂ - H₁)) * (u - s) := calc
    _ = (H₂ - s) ^ 2 * DX u := by rw [hD, mul_assoc]
    _ = (X H₂ - X s) * (2 * (u - s)) := he'
    _ = _ := by rw [h₁, h₂]; ring
  have hCancel := mul_right_cancel₀ (sub_ne_zero.mpr hu.1.ne') hMul
  refine ⟨ξ, ⟨hξ.1, hξ.2.trans hu.2⟩, (eq_div_iff (pow_ne_zero _ (sub_ne_zero.mpr hs.ne'))).mpr ?_⟩
  linarith only [hCancel]

/-- The sharp witness expressed directly in terms of the wall radius
(F), for which the characteristic is (X(h)=F(h)-h). -/
theorem contactHeight_exists_neg_radius_second
    {F DF DDF : ℝ → ℝ} {H₁ s H₂ a : ℝ} (hs : s < H₂)
    (hF : ∀ t ∈ Icc s H₂, HasDerivAt F (DF t) t)
    (hDF : ∀ t ∈ Icc s H₂, HasDerivAt DF (DDF t) t)
    (hTurn : DF s = 1) (h₁ : F s - s = a - 2 * H₁) (h₂ : F H₂ - H₂ = a - 2 * H₂) :
    ∃ ξ ∈ Ioo s H₂, -DDF ξ = 4 * (H₂ - H₁) / (H₂ - s) ^ 2 :=
  contactHeight_exists_neg_second hs
    (fun t ht => (hF t ht).fun_sub (hasDerivAt_id' t))
    (fun t ht => (hDF t ht).sub_const 1)
    (sub_eq_zero.mpr hTurn) h₁ h₂

/-- A lower curvature bound suffices for the sharp quadratic remainder
inequality and a strict minimum separation of the contacts. -/
theorem contactHeight_lower_curvature_separation
    {X DX DDX : ℝ → ℝ} {H₁ s H₂ a M : ℝ} (h₁s : H₁ < s) (hs₂ : s < H₂)
    (hX : ∀ t ∈ Icc s H₂, HasDerivAt X (DX t) t)
    (hDX : ∀ t ∈ Icc s H₂, HasDerivAt DX (DDX t) t)
    (hTurn : DX s = 0) (h₁ : X s = a - 2 * H₁) (h₂ : X H₂ = a - 2 * H₂)
    (hM : ∀ t ∈ Icc s H₂, -DDX t ≤ M) :
    4 * (H₂ - H₁) ≤ M * (H₂ - s) ^ 2 ∧ 4 < M * (H₂ - H₁) := by
  obtain ⟨ξ, hξ, hc⟩ := contactHeight_exists_neg_second hs₂ hX hDX hTurn h₁ h₂
  have hB := hM ξ (Ioo_subset_Icc_self hξ)
  rw [hc] at hB
  have hGap : 0 < H₂ - H₁ := sub_pos.mpr (h₁s.trans hs₂)
  have hSquare : 0 < (H₂ - s) ^ 2 := pow_pos (sub_pos.mpr hs₂) _
  have hMPos : 0 < M := (div_pos (mul_pos (by norm_num) hGap) hSquare).trans_le hB
  have hUpper := (div_le_iff₀ hSquare).mp hB
  refine ⟨hUpper, (mul_lt_mul_iff_right₀ hGap).mp ?_⟩
  have hPow : (H₂ - s) ^ 2 < (H₂ - H₁) ^ 2 :=
    pow_lt_pow_left₀ (sub_lt_sub_left h₁s H₂) (sub_nonneg.mpr hs₂.le) (by decide)
  calc
    (H₂ - H₁) * 4 ≤ M * (H₂ - s) ^ 2 := by simpa only [mul_comm (H₂ - H₁) 4] using hUpper
    _ < M * (H₂ - H₁) ^ 2 := mul_lt_mul_of_pos_left hPow hMPos
    _ = _ := by ring

/-- The absolute curvature version of the separation test. -/
theorem contactHeight_curvature_separation
    {X DX DDX : ℝ → ℝ} {H₁ s H₂ a M : ℝ} (h₁s : H₁ < s) (hs₂ : s < H₂)
    (hX : ∀ t ∈ Icc s H₂, HasDerivAt X (DX t) t)
    (hDX : ∀ t ∈ Icc s H₂, HasDerivAt DX (DDX t) t)
    (hTurn : DX s = 0) (h₁ : X s = a - 2 * H₁) (h₂ : X H₂ = a - 2 * H₂)
    (hM : ∀ t ∈ Icc s H₂, |DDX t| ≤ M) :
    4 * (H₂ - H₁) ≤ M * (H₂ - s) ^ 2 ∧ 4 < M * (H₂ - H₁) :=
  contactHeight_lower_curvature_separation h₁s hs₂ hX hDX hTurn h₁ h₂
    (fun t ht => (neg_le_abs _).trans (hM t ht))

end InverseScattering
