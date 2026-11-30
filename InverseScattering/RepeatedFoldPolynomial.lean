module

public import Mathlib.Analysis.Calculus.Deriv.Basic
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Exact critical points of the repeated-fold example -/

public noncomputable section

open Set

set_option autoImplicit false

namespace InverseScattering

@[expose] def repeatedFoldC (t : ℝ) : ℝ :=
  (t - 1) * (t - 4)

@[expose] def repeatedFoldP (t : ℝ) : ℝ :=
  t + repeatedFoldC t ^ 2 / 1024

@[expose] def repeatedFoldG (t : ℝ) : ℝ :=
  4 * t ^ 5 - 40 * t ^ 4 + 141 * t ^ 3 + 1587 * t ^ 2 - 3740 * t - 1024

theorem hasDerivAt_repeatedFoldP (t : ℝ) :
    HasDerivAt repeatedFoldP ((t * (2 * t ^ 2 - 15 * t + 33) + 492) / 512) t := by
  have h := hasDerivAt_id' t
  have hC := (h.sub_const 1).mul (h.sub_const 4)
  apply (h.add ((hC.pow 2).div_const 1024)).congr_deriv
  simp only [Pi.mul_apply]
  ring

theorem repeatedFoldP_deriv_pos {t : ℝ} (ht : 0 ≤ t) :
    0 < deriv repeatedFoldP t := by
  rw [(hasDerivAt_repeatedFoldP t).deriv]
  apply div_pos _ (by norm_num)
  have hq : 0 < 2 * t ^ 2 - 15 * t + 33 := by
    nlinarith only [sq_nonneg (4 * t - 15)]
  linarith only [mul_nonneg ht hq.le]

theorem repeatedFoldG_factor (t : ℝ) :
    repeatedFoldG t / 256 =
      4 * t * (2 * t - 5) - repeatedFoldC t + t * repeatedFoldC t * (2 * t - 5) ^ 2 / 256 := by
  unfold repeatedFoldG repeatedFoldC
  ring

theorem repeatedFoldP_critical_factor (t : ℝ) :
    t * deriv repeatedFoldP t ^ 2 - repeatedFoldP t =
      repeatedFoldC t * repeatedFoldG t / (1024 * 256) := by
  rw [(hasDerivAt_repeatedFoldP t).deriv]
  unfold repeatedFoldP repeatedFoldC repeatedFoldG
  ring

theorem repeatedFoldG_neg_of_mem_Icc {t : ℝ} (ht : t ∈ Icc 0 2) :
    repeatedFoldG t < 0 := by
  rcases le_or_gt t 1 with h₁ | h₁
  · have ht₂ : t ^ 2 ≤ t := by
      simpa only [pow_two, mul_one] using mul_le_mul_of_nonneg_left h₁ ht.1
    have ht₃ : t ^ 3 ≤ t := by
      rw [pow_succ]
      exact (mul_le_mul_of_nonneg_right ht₂ ht.1).trans (by simpa only [pow_two] using ht₂)
    have ht₅ : t ^ 5 ≤ t :=
      (pow_le_pow_of_le_one ht.1 h₁ (by decide : 1 ≤ 5)).trans_eq (pow_one t)
    unfold repeatedFoldG
    linarith only [ht.1, ht₂, ht₃, ht₅, pow_nonneg ht.1 4]
  · have hC : repeatedFoldC t ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (sub_nonneg.mpr h₁.le) (sub_nonpos.mpr (ht.2.trans (by norm_num)))
    have hquad : 4 * t * (2 * t - 5) - repeatedFoldC t < 0 := by
      unfold repeatedFoldC
      nlinarith only [mul_nonpos_of_nonneg_of_nonpos ht.1 (sub_nonpos.mpr ht.2), ht.1]
    have hlast : t * repeatedFoldC t * (2 * t - 5) ^ 2 / 256 ≤ 0 :=
      div_nonpos_of_nonpos_of_nonneg
        (mul_nonpos_of_nonpos_of_nonneg (mul_nonpos_of_nonneg_of_nonpos ht.1 hC) (sq_nonneg _))
        (by norm_num)
    have h := repeatedFoldG_factor t
    linarith only [h, hquad, hlast]

theorem hasDerivAt_repeatedFoldG (t : ℝ) :
    HasDerivAt repeatedFoldG
      (20 * t ^ 2 * (t - 4) ^ 2 + 103 * t ^ 2 + 3174 * t - 3740) t := by
  have h := hasDerivAt_id' t
  apply (((((h.pow 5).const_mul 4).sub ((h.pow 4).const_mul 40)).add
    ((h.pow 3).const_mul 141)).add ((h.pow 2).const_mul 1587)
    |>.sub (h.const_mul 3740) |>.sub_const 1024).congr_deriv
  ring

theorem repeatedFoldG_strictMonoOn : StrictMonoOn repeatedFoldG (Ici 2) := by
  refine strictMonoOn_of_deriv_pos (convex_Ici _)
    (fun t _ => (hasDerivAt_repeatedFoldG t).continuousAt.continuousWithinAt) ?_
  intro t ht
  have h₂ : 2 < t := by simpa only [interior_Ici, mem_Ioi] using ht
  rw [(hasDerivAt_repeatedFoldG t).deriv]
  have hfirst : 0 ≤ 20 * t ^ 2 * (t - 4) ^ 2 :=
    mul_nonneg (mul_nonneg (by norm_num) (sq_nonneg _)) (sq_nonneg _)
  linarith only [h₂, hfirst, sq_nonneg t]

/-- There is one positive root, located strictly between two and three. -/
theorem repeatedFoldG_unique_nonnegative_root :
    ∃ r ∈ Ioo (2 : ℝ) 3, ∀ t : ℝ, 0 ≤ t → (repeatedFoldG t = 0 ↔ t = r) := by
  have h₂ : repeatedFoldG 2 < 0 := by norm_num [repeatedFoldG]
  have h₃ : 0 < repeatedFoldG 3 := by norm_num [repeatedFoldG]
  have hcont : ContinuousOn repeatedFoldG (Icc (2 : ℝ) 3) :=
    fun t _ => (hasDerivAt_repeatedFoldG t).continuousAt.continuousWithinAt
  obtain ⟨r, hr, hr₀⟩ := intermediate_value_Icc (by norm_num : (2 : ℝ) ≤ 3) hcont
    (show (0 : ℝ) ∈ Icc (repeatedFoldG 2) (repeatedFoldG 3) from ⟨h₂.le, h₃.le⟩)
  have hri : r ∈ Ioo 2 3 := by
    refine ⟨lt_of_le_of_ne hr.1 ?_, lt_of_le_of_ne hr.2 ?_⟩
    · intro he
      rw [← he] at hr₀
      exact h₂.ne hr₀
    · intro he
      rw [he] at hr₀
      exact h₃.ne' hr₀
  refine ⟨r, hri, fun t ht => ⟨fun hz => ?_, fun ht => ht ▸ hr₀⟩⟩
  have ht₂ : 2 ≤ t := by
    by_contra! h
    exact (repeatedFoldG_neg_of_mem_Icc ⟨ht, h.le⟩).ne hz
  exact repeatedFoldG_strictMonoOn.injOn ht₂ hri.1.le (hz.trans hr₀.symm)

/-- The scalar critical-point equation has exactly the two parameters with
equal characteristic minimum and one intervening root. -/
theorem repeatedFoldP_critical_roots :
    ∃ r ∈ Ioo (2 : ℝ) 3, ∀ t : ℝ, 0 ≤ t →
      (t * deriv repeatedFoldP t ^ 2 - repeatedFoldP t = 0 ↔ t = 1 ∨ t = r ∨ t = 4) := by
  obtain ⟨r, hr, h⟩ := repeatedFoldG_unique_nonnegative_root
  refine ⟨r, hr, fun t ht => ?_⟩
  rw [repeatedFoldP_critical_factor, div_eq_zero_iff, mul_eq_zero, h t ht, repeatedFoldC,
    mul_eq_zero, sub_eq_zero, sub_eq_zero]
  norm_num
  tauto

/-- The continued wall's first characteristic coordinate. -/
@[expose] def repeatedFoldX (h : ℝ) : ℝ :=
  Real.sqrt (repeatedFoldP (h ^ 2)) - h

/-- The scalar critical equation is equivalent to a critical point of the
actual wall coordinate at a positive parameter. -/
theorem repeatedFoldX_deriv_eq_zero_iff {h : ℝ} (hh : 0 < h) :
    deriv repeatedFoldX h = 0 ↔
      h ^ 2 * deriv repeatedFoldP (h ^ 2) ^ 2 - repeatedFoldP (h ^ 2) = 0 := by
  have hp : 0 < repeatedFoldP (h ^ 2) :=
    add_pos_of_pos_of_nonneg (pow_pos hh 2) (div_nonneg (sq_nonneg _) (by norm_num))
  have hs := Real.sqrt_pos.mpr hp
  have hSquare : HasDerivAt (fun t : ℝ => t ^ 2) (2 * h) h := by
    simpa using hasDerivAt_pow 2 h
  have hP' : HasDerivAt repeatedFoldP (deriv repeatedFoldP (h ^ 2)) (h ^ 2) :=
    (hasDerivAt_repeatedFoldP (h ^ 2)).differentiableAt.hasDerivAt
  have hComp : HasDerivAt (fun t => repeatedFoldP (t ^ 2))
      (deriv repeatedFoldP (h ^ 2) * (2 * h)) h := by
    exact hP'.comp_of_eq h hSquare rfl
  have hformula : deriv repeatedFoldX h =
      h * deriv repeatedFoldP (h ^ 2) / Real.sqrt (repeatedFoldP (h ^ 2)) - 1 := by
    apply HasDerivAt.deriv
    apply ((hComp.sqrt hp.ne').fun_sub (hasDerivAt_id' h)).congr_deriv
    field_simp [hs.ne']
  have hn := mul_pos hh (repeatedFoldP_deriv_pos (sq_nonneg h))
  rw [hformula, sub_eq_zero, div_eq_iff hs.ne', one_mul,
    ← sq_eq_sq₀ hn.le hs.le, Real.sq_sqrt hp.le, mul_pow]
  exact sub_eq_zero.symm

theorem repeatedFoldX_nonneg {h : ℝ} (hh : 0 ≤ h) : 0 ≤ repeatedFoldX h := by
  apply sub_nonneg.mpr
  calc
    h = Real.sqrt (h ^ 2) := (Real.sqrt_sq hh).symm
    _ ≤ Real.sqrt (repeatedFoldP (h ^ 2)) :=
      Real.sqrt_le_sqrt (le_add_of_nonneg_right (div_nonneg (sq_nonneg _) (by norm_num)))

theorem repeatedFoldX_at_repeated_minima :
    repeatedFoldX 1 = 0 ∧ repeatedFoldX 2 = 0 := by
  have h₁ : repeatedFoldP (1 ^ 2) = 1 ^ 2 := by
    norm_num [repeatedFoldP, repeatedFoldC]
  have h₂ : repeatedFoldP (2 ^ 2) = 2 ^ 2 := by
    norm_num [repeatedFoldP, repeatedFoldC]
  unfold repeatedFoldX
  rw [h₁, h₂, Real.sqrt_sq (by norm_num : 0 ≤ (1 : ℝ)),
    Real.sqrt_sq (by norm_num : 0 ≤ (2 : ℝ)), sub_self, sub_self]
  exact ⟨rfl, rfl⟩

end InverseScattering
