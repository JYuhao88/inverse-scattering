module

public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-! # A global linear bound for the loss in the real part of a phase -/

public section

set_option autoImplicit false

namespace InverseScattering

private theorem nonneg_of_antiderivative {f g : ℝ → ℝ}
    (hf : ∀ x, HasDerivAt f (g x) x) (h0 : f 0 = 0)
    (hg : ∀ x, 0 ≤ x → 0 ≤ g x) {s : ℝ} (hs : 0 ≤ s) : 0 ≤ f s := by
  have hd : Differentiable ℝ f := fun x => (hf x).differentiableAt
  have hm : MonotoneOn f (Set.Ici 0) :=
    monotoneOn_of_deriv_nonneg (convex_Ici _) hd.continuous.continuousOn
      hd.differentiableOn fun x hx => by
        rw [(hf x).deriv]
        exact hg x (interior_subset hx)
  simpa only [h0] using hm (show (0 : ℝ) ∈ Set.Ici 0 from le_rfl) hs hs

private theorem cos_taylor_six_lower {s : ℝ} (hs : 0 ≤ s) :
    1 - s ^ 2 / 2 + s ^ 4 / 24 - s ^ 6 / 720 ≤ Real.cos s := by
  -- Integrate the known quadratic lower bound four times from zero.
  have h3 (x : ℝ) (hx : 0 ≤ x) : 0 ≤ Real.sin x - x + x ^ 3 / 6 := by
    refine nonneg_of_antiderivative
      (f := fun t => Real.sin t - t + t ^ 3 / 6)
      (g := fun t => Real.cos t - (1 - t ^ 2 / 2)) ?_ (by simp) ?_ hx
    · intro t
      convert (((Real.hasDerivAt_sin t).sub (hasDerivAt_id' t)).add
        ((hasDerivAt_pow 3 t).div_const 6)) using 1
      ring
    · intro t _
      exact sub_nonneg.mpr Real.one_sub_sq_div_two_le_cos
  have h4 (x : ℝ) (hx : 0 ≤ x) : 0 ≤ 1 - x ^ 2 / 2 + x ^ 4 / 24 - Real.cos x := by
    refine nonneg_of_antiderivative
      (f := fun t => 1 - t ^ 2 / 2 + t ^ 4 / 24 - Real.cos t)
      (g := fun t => Real.sin t - t + t ^ 3 / 6) ?_ (by simp) h3 hx
    intro t
    convert ((((hasDerivAt_const t (1 : ℝ)).sub ((hasDerivAt_pow 2 t).div_const 2)).add
      ((hasDerivAt_pow 4 t).div_const 24)).sub (Real.hasDerivAt_cos t)) using 1
    ring
  have h5 (x : ℝ) (hx : 0 ≤ x) : 0 ≤ x - x ^ 3 / 6 + x ^ 5 / 120 - Real.sin x := by
    refine nonneg_of_antiderivative
      (f := fun t => t - t ^ 3 / 6 + t ^ 5 / 120 - Real.sin t)
      (g := fun t => 1 - t ^ 2 / 2 + t ^ 4 / 24 - Real.cos t) ?_ (by simp) h4 hx
    intro t
    convert ((((hasDerivAt_id' t).sub ((hasDerivAt_pow 3 t).div_const 6)).add
      ((hasDerivAt_pow 5 t).div_const 120)).sub (Real.hasDerivAt_sin t)) using 1
    ring
  apply sub_nonneg.mp
  refine nonneg_of_antiderivative
    (f := fun t => Real.cos t - (1 - t ^ 2 / 2 + t ^ 4 / 24 - t ^ 6 / 720))
    (g := fun t => t - t ^ 3 / 6 + t ^ 5 / 120 - Real.sin t) ?_ (by simp) h5 hs
  intro t
  convert ((Real.hasDerivAt_cos t).sub ((((hasDerivAt_const t (1 : ℝ)).sub
    ((hasDerivAt_pow 2 t).div_const 2)).add ((hasDerivAt_pow 4 t).div_const 24)).sub
      ((hasDerivAt_pow 6 t).div_const 720))) using 1
  ring

private theorem taylor_quotient_le {s : ℝ} (hs : 0 ≤ s) (hs' : s ≤ 3) :
    s / 2 - s ^ 3 / 24 + s ^ 5 / 720 ≤ 147 / 200 := by
  let a := Real.sqrt 6
  have ha : 0 ≤ a := Real.sqrt_nonneg _
  have ha2 : a ^ 2 = 6 := Real.sq_sqrt (by norm_num)
  have hab : a ≤ 49 / 20 := by
    by_contra! h
    have := mul_pos (sub_pos.mpr h) (show 0 < a + 49 / 20 by linarith)
    nlinarith only [ha2, this]
  have hs2 : s ^ 2 ≤ 9 := by nlinarith [mul_nonneg (sub_nonneg.mpr hs') (show 0 ≤ 3 + s by linarith)]
  have hprod : 0 ≤ (s - a) ^ 2 * (a * (36 - 2 * s ^ 2) + s * (12 - s ^ 2)) :=
    mul_nonneg (sq_nonneg _) (add_nonneg
      (mul_nonneg ha (by linarith)) (mul_nonneg hs (by linarith)))
  -- The difference from the polynomial at √6 has a double root at √6.
  have hfactor :
      (s - a) ^ 2 * (a * (36 - 2 * s ^ 2) + s * (12 - s ^ 2)) =
        216 * a - 360 * s + 30 * s ^ 3 - s ^ 5 := by
    calc
      _ = (a ^ 2 - 6) * (-2 * a * s ^ 2 + 36 * a + 3 * s ^ 3 - 60 * s) +
          (216 * a - 360 * s + 30 * s ^ 3 - s ^ 5) := by ring
      _ = _ := by rw [ha2]; ring
  rw [hfactor] at hprod
  linarith

/-- A linear upper bound for the loss in the real part of a nonnegative phase. -/
theorem one_sub_cos_le_mul {s : ℝ} (hs : 0 ≤ s) : 1 - Real.cos s ≤ (147 / 200) * s := by
  by_cases hs' : s ≤ 3
  · have hb := mul_le_mul_of_nonneg_right (taylor_quotient_le hs hs') hs
    linarith [cos_taylor_six_lower hs, show
      (s / 2 - s ^ 3 / 24 + s ^ 5 / 720) * s =
        s ^ 2 / 2 - s ^ 4 / 24 + s ^ 6 / 720 by ring]
  · linarith [Real.neg_one_le_cos s]

/-- Mode loss when the normalized radius decreases by at most \(s/50\)
and the phase accumulated is at most \(s\). -/
theorem one_sub_mul_cos_le_of_radius_phase {s R θ : ℝ}
    (hR : R ≤ 1) (hθ : 0 ≤ θ) (hθs : θ ≤ s)
    (hRs : 1 - R ≤ s / 50) :
    1 - R * Real.cos θ ≤ (151 / 200) * s := by
  have hcos := (one_sub_cos_le_mul hθ).trans
    (mul_le_mul_of_nonneg_left hθs (by norm_num : (0 : ℝ) ≤ 147 / 200))
  have hmul := mul_le_mul_of_nonneg_right hR (sub_nonneg.mpr (Real.cos_le_one θ))
  linarith

end InverseScattering
