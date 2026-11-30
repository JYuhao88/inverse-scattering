module

public import Mathlib.Analysis.Calculus.Deriv.MeanValue
public import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Damped scalar comparison for normalized energies -/

public section

open Filter Set Topology

set_option autoImplicit false

namespace InverseScattering

/-- Constant forcing in a damped differential inequality gives the exact
integrating-factor bound. The inequality is needed only after the starting time. -/
theorem foldDampedComparison_le {y y' : ℝ → ℝ} {c B T₀ T : ℝ}
    (hc : 0 < c) (hT : T₀ ≤ T)
    (hDeriv : ∀ t ≥ T₀, HasDerivAt y (y' t) t)
    (hIneq : ∀ t ≥ T₀, y' t ≤ -c * y t + B) :
    y T ≤ (y T₀ - B / c) * Real.exp (-(c * (T - T₀))) + B / c := by
  let f := fun t : ℝ => Real.exp (c * (t - T₀)) * (y t - B / c)
  have hCancel : c * (B / c) = B := by field_simp
  have hf (t : ℝ) (ht : T₀ ≤ t) :
      HasDerivAt f (Real.exp (c * (t - T₀)) * (y' t + c * y t - B)) t := by
    have harg : HasDerivAt (fun s : ℝ => c * (s - T₀)) c t := by
      simpa using ((hasDerivAt_id t).sub_const T₀).const_mul c
    have hExp : HasDerivAt (fun s : ℝ => Real.exp (c * (s - T₀)))
        (Real.exp (c * (t - T₀)) * c) t := (Real.hasDerivAt_exp _).comp t harg
    convert hExp.mul ((hDeriv t ht).sub_const (B / c)) using 1
    calc
      _ = Real.exp (c * (t - T₀)) * (y' t + c * y t - c * (B / c)) := by rw [hCancel]
      _ = _ := by ring
  have hAnti : AntitoneOn f (Set.Ici T₀) := by
    have hInterior : interior (Set.Ici T₀) ⊆ Set.Ici T₀ := interior_subset
    refine antitoneOn_of_hasDerivWithinAt_nonpos (convex_Ici _)
      (fun t ht => (hf t ht).continuousAt.continuousWithinAt)
      (fun t ht => (hf t (hInterior ht)).hasDerivWithinAt) ?_
    intro t ht
    exact mul_nonpos_of_nonneg_of_nonpos (Real.exp_pos _).le (by
      linarith only [hIneq t (hInterior ht)])
  have hMul : Real.exp (c * (T - T₀)) * (y T - B / c) ≤ y T₀ - B / c := by
    simpa [f] using hAnti self_mem_Ici hT hT
  have hDiv := (le_div_iff₀ (Real.exp_pos (c * (T - T₀)))).2
    (by simpa [mul_comm] using hMul)
  rw [show (y T₀ - B / c) / Real.exp (c * (T - T₀)) =
      (y T₀ - B / c) * Real.exp (-(c * (T - T₀))) by
    simp only [Real.exp_neg, div_eq_mul_inv]] at hDiv
  linarith only [hDiv]

/-- A constant forcing upper bound keeps the solution below the larger of
its initial value and the stationary value. -/
theorem foldDampedComparison_le_max {y y' : ℝ → ℝ} {c B T₀ T : ℝ}
    (hc : 0 < c) (hT : T₀ ≤ T)
    (hDeriv : ∀ t ≥ T₀, HasDerivAt y (y' t) t)
    (hIneq : ∀ t ≥ T₀, y' t ≤ -c * y t + B) :
    y T ≤ max (y T₀) (B / c) := by
  have h := foldDampedComparison_le hc hT hDeriv hIneq
  have hE₀ := (Real.exp_pos (-(c * (T - T₀)))).le
  have hE₁ : Real.exp (-(c * (T - T₀))) ≤ 1 := by
    rw [← Real.exp_zero]
    exact Real.exp_le_exp.2 (neg_nonpos.mpr (mul_nonneg hc.le (sub_nonneg.mpr hT)))
  by_cases hInit : B / c ≤ y T₀
  · have hMul := mul_le_mul_of_nonneg_left hE₁ (sub_nonneg.mpr hInit)
    rw [max_eq_left hInit]
    linarith only [h, hMul]
  · have hInit' : y T₀ ≤ B / c := (lt_of_not_ge hInit).le
    have hMul := mul_nonpos_of_nonpos_of_nonneg (sub_nonpos.mpr hInit') hE₀
    rw [max_eq_right hInit']
    linarith only [h, hMul]

/-- Eventual nonnegativity and a uniform positive damping rate force the
normalized quantity to tend to zero when the forcing tends to zero. -/
theorem tendsto_zero_of_foldDampedComparison {y y' r : ℝ → ℝ} {c : ℝ}
    (hc : 0 < c) (hNonneg : ∀ᶠ t in atTop, 0 ≤ y t)
    (hDeriv : ∀ᶠ t in atTop, HasDerivAt y (y' t) t)
    (hIneq : ∀ᶠ t in atTop, y' t ≤ -c * y t + r t)
    (hR : Tendsto r atTop (𝓝 0)) :
    Tendsto y atTop (𝓝 0) := by
  refine tendsto_order.2 ⟨fun b hb => hNonneg.mono (fun _ ht => hb.trans_le ht), ?_⟩
  intro b hb
  let B := c * (b / 2)
  have hB : 0 < B := mul_pos hc (half_pos hb)
  have hBconst : B / c = b / 2 := by dsimp [B]; field_simp
  have hRupper : ∀ᶠ t in atTop, r t ≤ B := (hR.eventually_lt_const hB).mono (fun _ ht => ht.le)
  obtain ⟨T₀, hT₀⟩ := eventually_atTop.1 (hDeriv.and (hIneq.and hRupper))
  have hExpArg : Tendsto (fun t : ℝ => -(c * (t - T₀))) atTop atBot := by
    refine tendsto_atBot.2 fun d => ?_
    filter_upwards [eventually_ge_atTop (T₀ - d / c)] with t ht
    have hdc : -d / c ≤ t - T₀ := by rw [neg_div]; linarith
    have hm := (div_le_iff₀ hc).1 hdc
    nlinarith only [hm]
  have hExp := Real.tendsto_exp_atBot.comp hExpArg
  have hToHalf :
      Tendsto (fun t : ℝ => (y T₀ - B / c) * Real.exp (-(c * (t - T₀))) + B / c)
        atTop (𝓝 (b / 2)) := by
    simpa [hBconst] using ((hExp.const_mul (y T₀ - B / c)).add_const (B / c))
  filter_upwards [hToHalf.eventually_lt_const (half_lt_self hb), eventually_ge_atTop T₀] with t ht₁ ht₀
  exact (foldDampedComparison_le hc ht₀ (fun s hs => (hT₀ s hs).1)
    (fun s hs => by linarith only [(hT₀ s hs).2.1, (hT₀ s hs).2.2])).trans_lt ht₁

end InverseScattering
