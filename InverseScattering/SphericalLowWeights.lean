module

public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.Real.Pi.Bounds
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-! # Explicit bounds on the scaled negative monopole and quadrupole weights

The weights here are the elementary sine and cosine expressions for
\(b q_0\) and \(b q_2\). Positivity of all higher even weights is a separate
spherical Bessel input when these lemmas are used in the full expansion.
-/

public section

open Set

set_option autoImplicit false

namespace InverseScattering

/-- The scaled negative part of the monopole weight. -/
@[expose] noncomputable def scaledMonopoleNegativeWeight (b : ℝ) : ℝ :=
  max 0 (-Real.sin b)

/-- Minus the signed quadrupole weight after multiplication by the frequency. -/
@[expose] noncomputable def rawScaledQuadrupoleNegativeWeight (b : ℝ) : ℝ :=
  (5 / 2) * ((1 - 3 / b ^ 2) * Real.sin b + (3 / b) * Real.cos b)

/-- The scaled negative part of the quadrupole weight. -/
@[expose] noncomputable def scaledQuadrupoleNegativeWeight (b : ℝ) : ℝ :=
  max 0 (rawScaledQuadrupoleNegativeWeight b)

theorem scaledMonopoleNegativeWeight_eq {b : ℝ} (hb : 0 < b) :
    b * max 0 (-(Real.sin b / b)) = scaledMonopoleNegativeWeight b := by
  have h : b * -(Real.sin b / b) = -Real.sin b := by field_simp [hb.ne']
  rw [mul_max_of_nonneg _ _ hb.le, mul_zero, h, scaledMonopoleNegativeWeight]

theorem scaledQuadrupoleNegativeWeight_eq {b : ℝ} (hb : 0 < b) :
    b * max 0 (-((5 / 2) * (((3 / b ^ 2 - 1) * Real.sin b - (3 / b) * Real.cos b) / b))) =
      scaledQuadrupoleNegativeWeight b := by
  rw [mul_max_of_nonneg _ _ hb.le, mul_zero, scaledQuadrupoleNegativeWeight]
  congr 1
  unfold rawScaledQuadrupoleNegativeWeight
  field_simp [hb.ne']
  ring

theorem scaledMonopoleNegativeWeight_le_one (b : ℝ) : scaledMonopoleNegativeWeight b ≤ 1 := by
  exact max_le zero_le_one (neg_le.mpr (Real.neg_one_le_sin b))

theorem scaledMonopoleNegativeWeight_eq_zero_of_le_pi {b : ℝ} (hb : 0 ≤ b)
    (hπ : b ≤ Real.pi) : scaledMonopoleNegativeWeight b = 0 :=
  max_eq_left (neg_nonpos.mpr (Real.sin_nonneg_of_nonneg_of_le_pi hb hπ))

private noncomputable def middleWeight (b : ℝ) : ℝ :=
  (3 / 2 - (15 / 2) / b ^ 2) * Real.sin b + ((15 / 2) / b) * Real.cos b

private theorem hasDerivAt_middleWeight {b : ℝ} (hb : b ≠ 0) :
    HasDerivAt middleWeight
      ((15 / b ^ 3 - (15 / 2) / b) * Real.sin b + (3 / 2 - 15 / b ^ 2) * Real.cos b) b := by
  have hA := (hasDerivAt_const b (3 / 2 : ℝ)).sub
    ((hasDerivAt_const b (15 / 2 : ℝ)).fun_div (hasDerivAt_pow 2 b) (pow_ne_zero _ hb))
  have hB := (hasDerivAt_const b (15 / 2 : ℝ)).fun_div (hasDerivAt_id' b) hb
  unfold middleWeight
  convert ((hA.mul (Real.hasDerivAt_sin b)).add (hB.mul (Real.hasDerivAt_cos b))) using 1
  simp only [Pi.sub_apply]
  field_simp [hb]
  ring

private theorem middle_sin_nonpos {b : ℝ} (hb : (17 / 3 : ℝ) ≤ b) (hπ : b ≤ 2 * Real.pi) :
    Real.sin b ≤ 0 := by
  rw [← Real.sin_sub_two_pi]
  exact Real.sin_nonpos_of_nonpos_of_neg_pi_le (by linarith) (by linarith [Real.pi_lt_d2])

private theorem middle_cos_nonneg {b : ℝ} (hb : (17 / 3 : ℝ) ≤ b) (hπ : b ≤ 2 * Real.pi) :
    0 ≤ Real.cos b := by
  rw [← Real.cos_sub_two_pi]
  exact Real.cos_nonneg_of_neg_pi_div_two_le_of_le (by linarith [Real.pi_lt_d2])
    (by linarith [Real.pi_pos])

private theorem middleWeight_monotone : MonotoneOn middleWeight (Icc (17 / 3) (2 * Real.pi)) := by
  have hDifferentiable : ∀ x ∈ Icc (17 / 3 : ℝ) (2 * Real.pi),
      DifferentiableAt ℝ middleWeight x := fun x hx =>
    (hasDerivAt_middleWeight (show x ≠ 0 by linarith [hx.1])).differentiableAt
  refine monotoneOn_of_deriv_nonneg (convex_Icc _ _)
    (fun x hx => (hDifferentiable x hx).continuousAt.continuousWithinAt)
    (fun x hx => (hDifferentiable x (interior_subset hx)).differentiableWithinAt) ?_
  intro x hx
  have hxI : x ∈ Icc (17 / 3 : ℝ) (2 * Real.pi) := interior_subset hx
  have hx0 : 0 < x := by linarith [hxI.1]
  rw [(hasDerivAt_middleWeight hx0.ne').deriv]
  have hxSq : (10 : ℝ) ≤ x ^ 2 :=
    (by norm_num : (10 : ℝ) ≤ (17 / 3 : ℝ) ^ 2).trans
      (pow_le_pow_left₀ (by norm_num) hxI.1 2)
  have hSinCoeff : 15 / x ^ 3 - (15 / 2) / x ≤ 0 := by
    rw [show 15 / x ^ 3 - (15 / 2) / x = (15 * (2 - x ^ 2)) / (2 * x ^ 3) by
      field_simp [hx0.ne']]
    exact div_nonpos_of_nonpos_of_nonneg
      (mul_nonpos_of_nonneg_of_nonpos (by norm_num) (by linarith)) (by positivity)
  have hCosCoeff : 0 ≤ 3 / 2 - 15 / x ^ 2 := by
    exact sub_nonneg.mpr ((div_le_iff₀ (pow_pos hx0 2)).mpr (by linarith))
  exact add_nonneg (mul_nonneg_of_nonpos_of_nonpos hSinCoeff (middle_sin_nonpos hxI.1 hxI.2))
    (mul_nonneg hCosCoeff (middle_cos_nonneg hxI.1 hxI.2))

/-- The joint low-mode weight on the phase band below \(2\pi\).
The bound also covers a nonnegative signed quadrupole weight, so it does
not require a first-zero assertion at the lower endpoint. -/
theorem scaledLowWeights_le_middle {b : ℝ} (hb : (17 / 3 : ℝ) ≤ b) (hπ : b ≤ 2 * Real.pi) :
    scaledMonopoleNegativeWeight b + scaledQuadrupoleNegativeWeight b ≤ 6 / 5 := by
  by_cases hSign : 0 ≤ rawScaledQuadrupoleNegativeWeight b
  · have hBound := middleWeight_monotone ⟨hb, hπ⟩ ⟨hb.trans hπ, le_rfl⟩ hπ
    have hEnd : middleWeight (2 * Real.pi) ≤ 6 / 5 := by
      simp only [middleWeight, Real.sin_two_pi, Real.cos_two_pi, mul_zero, mul_one, zero_add]
      exact (div_le_iff₀ (show 0 < 2 * Real.pi by positivity)).mpr (by linarith [Real.pi_gt_d2])
    have hEq : scaledMonopoleNegativeWeight b + scaledQuadrupoleNegativeWeight b =
        middleWeight b := by
      rw [scaledMonopoleNegativeWeight, scaledQuadrupoleNegativeWeight,
        max_eq_right (neg_nonneg.mpr (middle_sin_nonpos hb hπ)), max_eq_right hSign]
      unfold rawScaledQuadrupoleNegativeWeight middleWeight
      ring
    exact hEq.le.trans (hBound.trans hEnd)
  · rw [scaledQuadrupoleNegativeWeight, max_eq_left (le_of_not_ge hSign), add_zero]
    exact (scaledMonopoleNegativeWeight_le_one b).trans (by norm_num)

private theorem upper_sin_bounds {b : ℝ} (hb : 2 * Real.pi ≤ b)
    (hπ : b ≤ 2 * Real.pi + 1 / 20) : 0 ≤ Real.sin b ∧ Real.sin b ≤ b - 2 * Real.pi := by
  rw [← Real.sin_sub_two_pi]
  have hδ : 0 ≤ b - 2 * Real.pi := sub_nonneg.mpr hb
  exact ⟨Real.sin_nonneg_of_nonneg_of_le_pi hδ (by linarith [Real.pi_gt_three]), Real.sin_le hδ⟩

/-- On the short phase band above \(2\pi\), the monopole contributes no
negative weight and the scaled quadrupole stays below \(1657/1256\). -/
theorem scaledLowWeights_le_upper {b : ℝ} (hb : 2 * Real.pi ≤ b)
    (hπ : b ≤ 2 * Real.pi + 1 / 20) :
    scaledMonopoleNegativeWeight b + scaledQuadrupoleNegativeWeight b ≤ 1657 / 1256 := by
  have hb0 : 0 < b := by linarith [Real.pi_pos]
  obtain ⟨hSin, hSinBound⟩ := upper_sin_bounds hb hπ
  rw [scaledMonopoleNegativeWeight, max_eq_left (neg_nonpos.mpr hSin), zero_add,
    scaledQuadrupoleNegativeWeight]
  apply max_le (by norm_num)
  have hSinProd : (1 - 3 / b ^ 2) * Real.sin b ≤ b - 2 * Real.pi :=
    (mul_le_of_le_one_left hSin (sub_le_self _ (by positivity))).trans hSinBound
  have hCosProd : (3 / b) * Real.cos b ≤ 3 / b := by
    exact mul_le_of_le_one_right (by positivity) (Real.cos_le_one b)
  have hInv : (15 / 2) / b ≤ 375 / 314 :=
    (div_le_iff₀ hb0).mpr (by linarith [Real.pi_gt_d2])
  unfold rawScaledQuadrupoleNegativeWeight
  calc
    _ ≤ (5 / 2) * ((b - 2 * Real.pi) + 3 / b) :=
      mul_le_mul_of_nonneg_left (add_le_add hSinProd hCosProd) (by norm_num)
    _ = (5 / 2) * (b - 2 * Real.pi) + (15 / 2) / b := by ring
    _ ≤ _ := by linarith only [hInv, hπ]

private noncomputable def quadrupoleNumerator (b : ℝ) : ℝ :=
  (3 - b ^ 2) * Real.sin b - 3 * b * Real.cos b

private noncomputable def quadrupoleSlope (b : ℝ) : ℝ :=
  Real.sin b - b * Real.cos b

private theorem hasDerivAt_quadrupoleSlope (b : ℝ) :
    HasDerivAt quadrupoleSlope (b * Real.sin b) b := by
  unfold quadrupoleSlope
  convert ((Real.hasDerivAt_sin b).sub ((hasDerivAt_id' b).mul (Real.hasDerivAt_cos b))) using 1
  ring

private theorem hasDerivAt_quadrupoleNumerator (b : ℝ) :
    HasDerivAt quadrupoleNumerator (b * quadrupoleSlope b) b := by
  unfold quadrupoleNumerator quadrupoleSlope
  convert ((((hasDerivAt_const b (3 : ℝ)).sub (hasDerivAt_pow 2 b)).mul
    (Real.hasDerivAt_sin b)).sub (((hasDerivAt_id' b).const_mul 3).mul
    (Real.hasDerivAt_cos b))) using 1
  simp only [Pi.sub_apply]
  ring

private theorem monotoneOn_Icc_of_hasDerivAt_nonneg {f f' : ℝ → ℝ} {a b : ℝ}
    (hf : ∀ x, HasDerivAt f (f' x) x) (hSign : ∀ x ∈ Icc a b, 0 ≤ f' x) :
    MonotoneOn f (Icc a b) := by
  have hd : Differentiable ℝ f := fun x => (hf x).differentiableAt
  exact monotoneOn_of_deriv_nonneg (convex_Icc _ _) hd.continuous.continuousOn
    hd.differentiableOn fun x hx => by rw [(hf x).deriv]; exact hSign x (interior_subset hx)

private theorem antitoneOn_Icc_of_hasDerivAt_nonpos {f f' : ℝ → ℝ} {a b : ℝ}
    (hf : ∀ x, HasDerivAt f (f' x) x) (hSign : ∀ x ∈ Icc a b, f' x ≤ 0) :
    AntitoneOn f (Icc a b) := by
  have hd : Differentiable ℝ f := fun x => (hf x).differentiableAt
  exact antitoneOn_of_deriv_nonpos (convex_Icc _ _) hd.continuous.continuousOn
    hd.differentiableOn fun x hx => by rw [(hf x).deriv]; exact hSign x (interior_subset hx)

private theorem quadrupoleNumerator_at_cutoff_pos : 0 < quadrupoleNumerator (17 / 3) := by
  let δ := 2 * Real.pi - (17 / 3)
  have hδ0 : (3 / 5 : ℝ) < δ := by dsimp [δ]; linarith [Real.pi_gt_d2]
  have hδπ : δ < Real.pi / 2 := by dsimp [δ]; linarith [Real.pi_lt_d2]
  have hCos : 0 < Real.cos δ := Real.cos_pos_of_mem_Ioo ⟨by linarith [Real.pi_pos], hδπ⟩
  have hTan : (153 / 262 : ℝ) < Real.tan δ :=
    (show (153 / 262 : ℝ) < δ by linarith).trans (Real.lt_tan (by linarith) hδπ)
  rw [Real.tan_eq_sin_div_cos] at hTan
  have hMul := (lt_div_iff₀ hCos).mp hTan
  have hSinAt : Real.sin (17 / 3 : ℝ) = -Real.sin δ := by
    simpa only [δ, neg_neg] using (congrArg Neg.neg (Real.sin_two_pi_sub (17 / 3 : ℝ))).symm
  have hCosAt : Real.cos (17 / 3 : ℝ) = Real.cos δ := (Real.cos_two_pi_sub _).symm
  rw [quadrupoleNumerator, hSinAt, hCosAt]
  nlinarith only [hMul]

private theorem quadrupoleNumerator_nonneg {b : ℝ} (hb : 0 ≤ b) (hCutoff : b ≤ 17 / 3) :
    0 ≤ quadrupoleNumerator b := by
  have hPhiIncreasing : MonotoneOn quadrupoleSlope (Icc 0 Real.pi) :=
    monotoneOn_Icc_of_hasDerivAt_nonneg hasDerivAt_quadrupoleSlope fun _ hx =>
      mul_nonneg hx.1 (Real.sin_nonneg_of_nonneg_of_le_pi hx.1 hx.2)
  have hPhiZero : quadrupoleSlope 0 = 0 := by simp [quadrupoleSlope]
  have hGZero : quadrupoleNumerator 0 = 0 := by simp [quadrupoleNumerator]
  by_cases hSmall : b ≤ Real.pi
  · have hG : MonotoneOn quadrupoleNumerator (Icc 0 Real.pi) :=
      monotoneOn_Icc_of_hasDerivAt_nonneg hasDerivAt_quadrupoleNumerator fun x hx =>
        mul_nonneg hx.1 (by
          simpa only [hPhiZero] using hPhiIncreasing ⟨le_rfl, Real.pi_pos.le⟩ hx hx.1)
    simpa only [hGZero] using hG ⟨le_rfl, Real.pi_pos.le⟩ ⟨hb, hSmall⟩ hb
  have hπb : Real.pi ≤ b := le_of_not_ge hSmall
  have hCutoffUpper : (17 / 3 : ℝ) ≤ 2 * Real.pi := by linarith [Real.pi_gt_d2]
  have hPhiDecreasing : AntitoneOn quadrupoleSlope (Icc Real.pi (17 / 3)) :=
    antitoneOn_Icc_of_hasDerivAt_nonpos hasDerivAt_quadrupoleSlope fun x hx => by
      have hSin : Real.sin x ≤ 0 := by
        rw [← Real.sin_sub_two_pi]
        exact Real.sin_nonpos_of_nonpos_of_neg_pi_le
          (by linarith [hx.2, hCutoffUpper]) (by linarith [hx.1])
      exact mul_nonpos_of_nonneg_of_nonpos (Real.pi_pos.le.trans hx.1) hSin
  by_cases hSlope : 0 ≤ quadrupoleSlope b
  · have hG : MonotoneOn quadrupoleNumerator (Icc Real.pi b) :=
      monotoneOn_Icc_of_hasDerivAt_nonneg hasDerivAt_quadrupoleNumerator fun x hx =>
        mul_nonneg (Real.pi_pos.le.trans hx.1)
          (hSlope.trans (hPhiDecreasing ⟨hx.1, hx.2.trans hCutoff⟩ ⟨hπb, hCutoff⟩ hx.2))
    have hGπ : 0 ≤ quadrupoleNumerator Real.pi := by
      simp [quadrupoleNumerator, Real.sin_pi, Real.cos_pi, Real.pi_pos.le]
    exact hGπ.trans (hG ⟨le_rfl, hπb⟩ ⟨hπb, le_rfl⟩ hπb)
  · have hG : AntitoneOn quadrupoleNumerator (Icc b (17 / 3)) :=
      antitoneOn_Icc_of_hasDerivAt_nonpos hasDerivAt_quadrupoleNumerator fun x hx =>
        mul_nonpos_of_nonneg_of_nonpos (hb.trans hx.1)
          ((hPhiDecreasing ⟨hπb, hCutoff⟩ ⟨hπb.trans hx.1, hx.2⟩ hx.1).trans
            (le_of_not_ge hSlope))
    exact quadrupoleNumerator_at_cutoff_pos.le.trans
      (hG ⟨le_rfl, hCutoff⟩ ⟨hCutoff, le_rfl⟩ hCutoff)

/-- The signed quadrupole is nonnegative below \(17/3\). The proof uses
the two elementary derivatives of its numerator and endpoint values. -/
theorem scaledQuadrupoleNegativeWeight_eq_zero_of_le_cutoff {b : ℝ} (hb : 0 < b)
    (hCutoff : b ≤ 17 / 3) : scaledQuadrupoleNegativeWeight b = 0 := by
  have hQ : rawScaledQuadrupoleNegativeWeight b =
      -(5 / 2) * (quadrupoleNumerator b / b ^ 2) := by
    unfold rawScaledQuadrupoleNegativeWeight quadrupoleNumerator
    field_simp [hb.ne']
    ring
  rw [scaledQuadrupoleNegativeWeight, hQ]
  exact max_eq_left (mul_nonpos_of_nonpos_of_nonneg (by norm_num)
    (div_nonneg (quadrupoleNumerator_nonneg hb.le hCutoff) (sq_nonneg _)))

/-- The common bound on the two scaled negative weights in the entire
frequency range of the sphere estimate. Higher modes are outside this bound. -/
theorem scaledLowWeights_le_uniform {b : ℝ} (hb : 0 < b) (hπ : b ≤ 2 * Real.pi + 1 / 20) :
    scaledMonopoleNegativeWeight b + scaledQuadrupoleNegativeWeight b ≤ 1657 / 1256 := by
  by_cases hUpper : 2 * Real.pi ≤ b
  · exact scaledLowWeights_le_upper hUpper hπ
  by_cases hMiddle : 17 / 3 ≤ b
  · exact (scaledLowWeights_le_middle hMiddle (le_of_not_ge hUpper)).trans (by norm_num)
  · rw [scaledQuadrupoleNegativeWeight_eq_zero_of_le_cutoff hb (le_of_not_ge hMiddle), add_zero]
    exact (scaledMonopoleNegativeWeight_le_one b).trans (by norm_num)

/-- Given the two radial-phase bounds, the actual low angular losses use
at most \(250207/251200\) of the radial offset. The quadrupole radial estimate
is needed only when the quadrupole negative weight can contribute. -/
theorem scaledLowWeights_phaseLoss_le {b s loss₀ loss₂ : ℝ}
    (hb : 0 < b) (hπ : b ≤ 2 * Real.pi + 1 / 20) (hs : 0 ≤ s)
    (hLoss₀ : loss₀ ≤ (151 / 200) * s)
    (hLoss₂ : 17 / 3 ≤ b → loss₂ ≤ (151 / 200) * s) :
    scaledMonopoleNegativeWeight b * loss₀ + scaledQuadrupoleNegativeWeight b * loss₂ ≤
      (250207 / 251200) * s := by
  have h₀ : 0 ≤ scaledMonopoleNegativeWeight b := le_max_left _ _
  have h₂ : 0 ≤ scaledQuadrupoleNegativeWeight b := le_max_left _ _
  have hWeighted₂ :
      scaledQuadrupoleNegativeWeight b * loss₂ ≤ scaledQuadrupoleNegativeWeight b * ((151 / 200) * s) := by
    by_cases hCutoff : 17 / 3 ≤ b
    · exact mul_le_mul_of_nonneg_left (hLoss₂ hCutoff) h₂
    · rw [scaledQuadrupoleNegativeWeight_eq_zero_of_le_cutoff hb (le_of_not_ge hCutoff), zero_mul, zero_mul]
  calc
    _ ≤ (scaledMonopoleNegativeWeight b + scaledQuadrupoleNegativeWeight b) * ((151 / 200) * s) := by
      rw [add_mul]
      exact add_le_add (mul_le_mul_of_nonneg_left hLoss₀ h₀) hWeighted₂
    _ ≤ (1657 / 1256) * ((151 / 200) * s) :=
      mul_le_mul_of_nonneg_right (scaledLowWeights_le_uniform hb hπ) (by positivity)
    _ = _ := by ring

end InverseScattering
