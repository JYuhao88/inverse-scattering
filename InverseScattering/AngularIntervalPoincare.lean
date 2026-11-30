module

public import Mathlib.MeasureTheory.Integral.IntervalIntegral.AbsolutelyContinuousFun
public import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # A zero sample controls the energy on an angular interval -/

public section

open MeasureTheory Set
open scoped Interval

set_option autoImplicit false

namespace InverseScattering

private theorem intervalIntegral_sq_le_length_mul
    {g : ℝ → ℝ} {a b : ℝ} (hab : a ≤ b)
    (hg : IntervalIntegrable g volume a b)
    (hg₂ : IntervalIntegrable (fun x => g x ^ 2) volume a b) :
    (∫ x in a..b, g x) ^ 2 ≤ (b - a) * ∫ x in a..b, g x ^ 2 := by
  rcases hab.lt_or_eq with hab | rfl
  · let L := b - a
    let m := ∫ x in a..b, g x
    have hPos : 0 < L := sub_pos.mpr hab
    have hSquare : 0 ≤ ∫ x in a..b, (L * g x - m) ^ 2 :=
      intervalIntegral.integral_nonneg hab.le (fun x _ => sq_nonneg _)
    have hPoly (x : ℝ) : (L * g x - m) ^ 2 =
        L ^ 2 * g x ^ 2 - (2 * L * m) * g x + m ^ 2 := by ring
    simp_rw [hPoly] at hSquare
    rw [intervalIntegral.integral_add
      ((hg₂.const_mul (L ^ 2)).sub (hg.const_mul (2 * L * m))) intervalIntegrable_const,
      intervalIntegral.integral_sub (hg₂.const_mul _) (hg.const_mul _),
      intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul,
      intervalIntegral.integral_const, smul_eq_mul] at hSquare
    change 0 ≤ L ^ 2 * (∫ x in a..b, g x ^ 2) - (2 * L * m) * m + L * m ^ 2 at hSquare
    have hFactor : 0 ≤ L * (L * (∫ x in a..b, g x ^ 2) - m ^ 2) := by
      convert hSquare using 1
      ring
    exact sub_nonneg.mp (nonneg_of_mul_nonneg_right hFactor hPos)
  · simp

/-- A curve given by integrating its derivative from a zero sample has mass at
most the squared interval length times the derivative energy. The integral
representation permits absolutely continuous slices. The zero can occur
anywhere in the interval, including at either endpoint. -/
theorem intervalPoincare_norm_sq_of_integral_from_zero
    {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    {f g : ℝ → E} {a b z : ℝ} (hz : z ∈ Icc a b)
    (hg : IntervalIntegrable g volume a b)
    (hg₂ : IntervalIntegrable (fun x => ‖g x‖ ^ 2) volume a b)
    (hf₂ : IntervalIntegrable (fun x => ‖f x‖ ^ 2) volume a b)
    (hPrimitive : ∀ x ∈ Icc a b, f x = ∫ t in z..x, g t) :
    (∫ x in a..b, ‖f x‖ ^ 2) ≤ (b - a) ^ 2 * ∫ x in a..b, ‖g x‖ ^ 2 := by
  have hab : a ≤ b := hz.1.trans hz.2
  let G := ∫ x in a..b, ‖g x‖
  have hG : 0 ≤ G := intervalIntegral.integral_nonneg hab (fun _ _ => norm_nonneg _)
  have hNorm (x : ℝ) (hx : x ∈ Icc a b) : ‖f x‖ ≤ G := by
    have hSub {s t : ℝ} (hs : a ≤ s) (hst : s ≤ t) (ht : t ≤ b) :
        ‖∫ u in s..t, g u‖ ≤ G := by
      calc
        _ ≤ ∫ u in s..t, ‖g u‖ := intervalIntegral.norm_integral_le_integral_norm hst
        _ ≤ G := intervalIntegral.integral_mono_interval hs hst ht
          (Filter.Eventually.of_forall fun _ => norm_nonneg _) hg.norm
    rw [hPrimitive x hx]
    rcases le_total z x with hzx | hxz
    · exact hSub hz.1 hzx hx.2
    · rw [intervalIntegral.integral_symm x z, norm_neg]
      exact hSub hx.1 hxz hz.2
  have hMass : (∫ x in a..b, ‖f x‖ ^ 2) ≤ (b - a) * G ^ 2 := by
    rw [← smul_eq_mul, ← intervalIntegral.integral_const]
    exact intervalIntegral.integral_mono_on hab hf₂ intervalIntegrable_const
      (fun x hx => sq_le_sq' (by linarith [norm_nonneg (f x)]) (hNorm x hx))
  calc
    _ ≤ _ := hMass
    _ ≤ (b - a) * ((b - a) * ∫ x in a..b, ‖g x‖ ^ 2) :=
      mul_le_mul_of_nonneg_left (intervalIntegral_sq_le_length_mul hab hg.norm hg₂)
        (sub_nonneg.mpr hab)
    _ = _ := by ring

/-- The one-zero Poincaré estimate for a continuously differentiable angular
slice, with the fundamental theorem of calculus discharged here. -/
theorem intervalPoincare_norm_sq_of_hasDerivAt_of_zero
    {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    {f g : ℝ → E} {a b z : ℝ} (hz : z ∈ Icc a b) (hzero : f z = 0)
    (hDeriv : ∀ x ∈ Icc a b, HasDerivAt f (g x) x)
    (hCont : ContinuousOn g (Icc a b)) :
    (∫ x in a..b, ‖f x‖ ^ 2) ≤ (b - a) ^ 2 * ∫ x in a..b, ‖g x‖ ^ 2 := by
  have hab : a ≤ b := hz.1.trans hz.2
  have hFCont : ContinuousOn f (Icc a b) := fun x hx =>
    (hDeriv x hx).continuousAt.continuousWithinAt
  apply intervalPoincare_norm_sq_of_integral_from_zero hz
    (hCont.intervalIntegrable_of_Icc hab) ((hCont.norm.pow 2).intervalIntegrable_of_Icc hab)
    ((hFCont.norm.pow 2).intervalIntegrable_of_Icc hab)
  intro x hx
  have hSub : uIcc z x ⊆ Icc a b := fun _ hy =>
    ⟨(le_min hz.1 hx.1).trans hy.1, hy.2.trans (max_le hz.2 hx.2)⟩
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt (fun t ht => hDeriv t (hSub ht))
    ((hCont.mono hSub).intervalIntegrable), hzero, sub_zero]

/-- The direct scalar Sobolev-slice version uses the absolutely continuous
representative and its square-integrable derivative. -/
theorem intervalPoincare_sq_of_absolutelyContinuous_of_zero
    {f : ℝ → ℝ} {a b z : ℝ} (hz : z ∈ Icc a b) (hzero : f z = 0)
    (hAC : AbsolutelyContinuousOnInterval f a b)
    (hEnergy : IntervalIntegrable (fun x => deriv f x ^ 2) volume a b) :
    (∫ x in a..b, f x ^ 2) ≤ (b - a) ^ 2 * ∫ x in a..b, deriv f x ^ 2 := by
  have hab : a ≤ b := hz.1.trans hz.2
  have hCont : ContinuousOn f (Icc a b) := by
    simpa only [uIcc_of_le hab] using hAC.continuousOn
  have hEnergy' : IntervalIntegrable (fun x => ‖deriv f x‖ ^ 2) volume a b := by
    simpa only [Real.norm_eq_abs, sq_abs] using hEnergy
  have hPrimitive (x : ℝ) (hx : x ∈ Icc a b) : f x = ∫ t in z..x, deriv f t := by
    have hSub : uIcc z x ⊆ uIcc a b := by
      rw [uIcc_of_le hab]
      exact fun _ hy =>
        ⟨(le_min hz.1 hx.1).trans hy.1, hy.2.trans (max_le hz.2 hx.2)⟩
    rw [(hAC.mono hSub).integral_deriv_eq_sub, hzero, sub_zero]
  simpa only [Real.norm_eq_abs, sq_abs] using
    intervalPoincare_norm_sq_of_integral_from_zero hz hAC.intervalIntegrable_deriv
      hEnergy' ((hCont.norm.pow 2).intervalIntegrable_of_Icc hab) hPrimitive

/-- A finite collection of angular cells each containing a zero sample
has total mass bounded by the squared mesh size times total derivative energy. -/
theorem sum_intervalPoincare_norm_sq_of_mesh
    {E ι : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    (cells : Finset ι) {f g : ℝ → E} {a b z : ι → ℝ} {mesh : ℝ}
    (hMesh : 0 ≤ mesh)
    (hz : ∀ i ∈ cells, z i ∈ Icc (a i) (b i))
    (hLength : ∀ i ∈ cells, b i - a i ≤ mesh)
    (hg : ∀ i ∈ cells, IntervalIntegrable g volume (a i) (b i))
    (hg₂ : ∀ i ∈ cells, IntervalIntegrable (fun x => ‖g x‖ ^ 2) volume (a i) (b i))
    (hf₂ : ∀ i ∈ cells, IntervalIntegrable (fun x => ‖f x‖ ^ 2) volume (a i) (b i))
    (hPrimitive : ∀ i ∈ cells, ∀ x ∈ Icc (a i) (b i),
      f x = ∫ t in z i..x, g t) :
    (∑ i ∈ cells, ∫ x in a i..b i, ‖f x‖ ^ 2) ≤
      mesh ^ 2 * ∑ i ∈ cells, ∫ x in a i..b i, ‖g x‖ ^ 2 := by
  rw [Finset.mul_sum]
  apply Finset.sum_le_sum
  intro i hi
  have hab : a i ≤ b i := (hz i hi).1.trans (hz i hi).2
  have hSq : (b i - a i) ^ 2 ≤ mesh ^ 2 :=
    sq_le_sq' (by linarith [sub_nonneg.mpr hab]) (hLength i hi)
  exact (intervalPoincare_norm_sq_of_integral_from_zero (hz i hi)
    (hg i hi) (hg₂ i hi) (hf₂ i hi) (hPrimitive i hi)).trans
    (mul_le_mul_of_nonneg_right hSq
      (intervalIntegral.integral_nonneg hab (fun _ _ => sq_nonneg _)))

end InverseScattering
