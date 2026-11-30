module

public import Mathlib.Analysis.Analytic.Order
public import Mathlib.Analysis.SpecialFunctions.Complex.Analytic
public import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-! # Vanishing order at a finite meridian cusp -/

public noncomputable section

set_option autoImplicit false

open Filter
open scoped Topology

namespace InverseScattering

/-- If the parametrized height is locally an analytic function of the radius, its centered
analytic order is the radius order times the order of the centered graph function. -/
theorem meridianGraph_order
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {radius height graph : 𝕜 → 𝕜} {a : 𝕜}
    (hRadius : AnalyticAt 𝕜 radius a) (hGraph : AnalyticAt 𝕜 graph (radius a))
    (hEq : height =ᶠ[𝓝 a] graph ∘ radius) :
    analyticOrderAt (fun t ↦ height t - height a) a =
      analyticOrderAt (fun t ↦ graph t - graph (radius a)) (radius a) *
        analyticOrderAt (fun t ↦ radius t - radius a) a := by
  have hAt : height a = graph (radius a) := hEq.self_of_nhds
  have hCentered :
      (fun t ↦ height t - height a) =ᶠ[𝓝 a]
        (fun t ↦ graph t - graph (radius a)) ∘ radius := by
    filter_upwards [hEq] with t ht
    rw [hAt]
    exact congrArg (fun x ↦ x - graph (radius a)) ht
  rw [analyticOrderAt_congr hCentered]
  exact (hGraph.sub analyticAt_const).analyticOrderAt_comp hRadius

/-- For finite orders, the radius order divides the height order on an analytic graph. -/
theorem meridianGraph_order_dvd
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {radius height graph : 𝕜 → 𝕜} {a : 𝕜} {m n : ℕ}
    (hRadius : AnalyticAt 𝕜 radius a) (hGraph : AnalyticAt 𝕜 graph (radius a))
    (hEq : height =ᶠ[𝓝 a] graph ∘ radius)
    (hr : analyticOrderAt (fun t ↦ radius t - radius a) a = m)
    (hh : analyticOrderAt (fun t ↦ height t - height a) a = n) :
    m ∣ n := by
  have h := meridianGraph_order hRadius hGraph hEq
  rw [hr, hh] at h
  have hNat := congrArg ENat.toNat h
  rw [ENat.toNat_mul, ENat.toNat_natCast, ENat.toNat_natCast] at hNat
  exact ⟨_, hNat.trans (Nat.mul_comm _ _)⟩

/-- The local orders in the two-thirds-power example follow even if the two analytic unit
factors are left arbitrary. -/
theorem meridianCusp_order_two {F B : ℝ → ℝ}
    (hF : AnalyticAt ℝ F 0) (hB : AnalyticAt ℝ B 0) (hF₀ : F 0 ≠ 0) (hB₀ : B 0 ≠ 0) :
    analyticOrderAt (fun t ↦ F (t ^ 3) * (1 + t ^ 2 * B (t ^ 3)) - F 0) 0 = 2 := by
  have hPow (n : ℕ) : analyticOrderAt (fun t : ℝ ↦ t ^ n) 0 = n := by
    apply (AnalyticAt.analyticOrderAt_eq_natCast (by fun_prop)).2
    refine ⟨fun _ ↦ 1, analyticAt_const, one_ne_zero, ?_⟩
    exact Filter.Eventually.of_forall fun t ↦ by simp [smul_eq_mul]
  let cube : ℝ → ℝ := fun t ↦ t ^ 3
  have hCube : AnalyticAt ℝ cube 0 := by unfold cube; fun_prop
  have hCube₀ : cube 0 = 0 := by simp [cube]
  have hFcube := (show AnalyticAt ℝ F (cube 0) by rwa [hCube₀]).comp hCube
  have hBcube := (show AnalyticAt ℝ B (cube 0) by rwa [hCube₀]).comp hCube
  let left : ℝ → ℝ := fun t ↦ F (t ^ 3) - F 0
  have hComp :
      analyticOrderAt left 0 = analyticOrderAt (fun t ↦ F t - F 0) 0 * 3 := by
    have hCentered : AnalyticAt ℝ (fun t ↦ F t - F 0) (cube 0) := by
      rw [hCube₀]
      exact hF.sub analyticAt_const
    simpa [left, cube, Function.comp_def, hPow 3] using hCentered.analyticOrderAt_comp hCube
  have hLeft : (3 : ℕ∞) ≤ analyticOrderAt left 0 := by
    have hNonzero : analyticOrderAt (fun t ↦ F t - F 0) 0 ≠ 0 :=
      (hF.sub analyticAt_const).analyticOrderAt_ne_zero.mpr (sub_self _)
    rw [hComp, mul_comm]
    exact ENat.self_le_mul_right 3 hNonzero
  let unit : ℝ → ℝ := fun t ↦ F (t ^ 3) * B (t ^ 3)
  have hUnit : AnalyticAt ℝ unit 0 := hFcube.mul hBcube
  have hUnitOrder : analyticOrderAt unit 0 = 0 := by
    exact hUnit.analyticOrderAt_eq_zero.mpr (by simpa [unit] using mul_ne_zero hF₀ hB₀)
  have hRight : analyticOrderAt ((fun t : ℝ ↦ t ^ 2) * unit) 0 = 2 := by
    rw [analyticOrderAt_mul (by fun_prop) hUnit, hPow 2, hUnitOrder, add_zero]
    rfl
  have hSum : analyticOrderAt (left + (fun t : ℝ ↦ t ^ 2) * unit) 0 = 2 := by
    rw [analyticOrderAt_add_eq_right_of_lt, hRight]
    rw [hRight]
    exact lt_of_lt_of_le (by decide : (2 : ℕ∞) < 3) hLeft
  rw [← hSum]
  congr 1
  funext t
  simp only [left, unit, Pi.add_apply, Pi.mul_apply]
  ring

/-- The orders two and three rule out an analytic height graph of the radius. -/
theorem meridianCusp_two_thirds_no_graph {F B : ℝ → ℝ}
    (hF : AnalyticAt ℝ F 0) (hB : AnalyticAt ℝ B 0) (hF₀ : F 0 ≠ 0) (hB₀ : B 0 ≠ 0)
    {graph : ℝ → ℝ} (hGraph : AnalyticAt ℝ graph (F 0)) :
    ¬ (fun t : ℝ ↦ 1 - t ^ 3) =ᶠ[𝓝[>] (0 : ℝ)]
      graph ∘ (fun t ↦ F (t ^ 3) * (1 + t ^ 2 * B (t ^ 3))) := by
  intro hEq
  let radius : ℝ → ℝ := fun t ↦ F (t ^ 3) * (1 + t ^ 2 * B (t ^ 3))
  have hr₀ : radius 0 = F 0 := by simp [radius]
  let cube : ℝ → ℝ := fun t ↦ t ^ 3
  have hCube : AnalyticAt ℝ cube 0 := by unfold cube; fun_prop
  have hCube₀ : cube 0 = 0 := by simp [cube]
  have hFcube := (show AnalyticAt ℝ F (cube 0) by rwa [hCube₀]).comp hCube
  have hBcube := (show AnalyticAt ℝ B (cube 0) by rwa [hCube₀]).comp hCube
  have hrA : AnalyticAt ℝ radius 0 :=
    hFcube.mul (analyticAt_const.add ((analyticAt_id.pow 2).mul hBcube))
  have hr : analyticOrderAt (fun t ↦ radius t - radius 0) 0 = (2 : ℕ) := by
    rw [hr₀]
    exact meridianCusp_order_two hF hB hF₀ hB₀
  have hh : analyticOrderAt (fun t : ℝ ↦ (1 - t ^ 3) - (1 - 0 ^ 3)) 0 = (3 : ℕ) := by
    apply (AnalyticAt.analyticOrderAt_eq_natCast (by fun_prop)).2
    refine ⟨fun _ ↦ -1, analyticAt_const, by norm_num, ?_⟩
    exact Filter.Eventually.of_forall fun t ↦ by simp [smul_eq_mul]
  have hGraphA : AnalyticAt ℝ graph (radius 0) := by rwa [hr₀]
  have hLe : 𝓝[>] (0 : ℝ) ≤ 𝓝[≠] (0 : ℝ) :=
    nhdsWithin_mono _ (fun _ ht ↦ ne_of_gt ht)
  have hBoth :
      (fun t : ℝ ↦ 1 - t ^ 3) =ᶠ[𝓝 (0 : ℝ)] graph ∘ radius :=
    (AnalyticAt.frequently_eq_iff_eventually_eq (by fun_prop) (hGraphA.comp hrA)).mp
      (hEq.frequently.filter_mono hLe)
  have h := meridianGraph_order_dvd hrA hGraphA hBoth hr hh
  exact (by decide : ¬ (2 : ℕ) ∣ 3) h

private theorem cusp_analyticAt_rpow {f : ℝ → ℝ} (hf : AnalyticAt ℝ f 0)
    (hf₀ : 0 < f 0) (p : ℝ) : AnalyticAt ℝ (fun x ↦ f x ^ p) 0 := by
  refine ((hf.log hf₀).mul (analyticAt_const (v := p))).rexp'.congr ?_
  filter_upwards [continuousAt_const.eventually_lt hf.continuousAt hf₀] with x hx
  exact (Real.rpow_def_of_pos hx p).symm

/-- An analytic height graph is impossible even on the one-sided physical Puiseux branch
of the explicit profile with exponent two thirds and endpoint height one. -/
theorem meridianCusp_explicit_two_thirds_no_graph {graph : ℝ → ℝ}
    (hGraph : AnalyticAt ℝ graph (4 * Real.sqrt 2)) :
    ¬ (fun t : ℝ ↦ 1 - t ^ 3) =ᶠ[𝓝[>] (0 : ℝ)]
      graph ∘ (fun t ↦
        4 * Real.sqrt (1 + (1 - t ^ 3) ^ 2) *
          (1 + (1 - (1 - t ^ 3) ^ 2) ^ (2 / 3 : ℝ))) := by
  let F : ℝ → ℝ := fun s ↦ 4 * Real.sqrt (1 + (1 - s) ^ 2)
  let B : ℝ → ℝ := fun s ↦ (2 - s) ^ (2 / 3 : ℝ)
  have hF : AnalyticAt ℝ F 0 := by
    unfold F
    simp only [Real.sqrt_eq_rpow]
    exact analyticAt_const.mul (cusp_analyticAt_rpow (by fun_prop) (by norm_num) _)
  have hB : AnalyticAt ℝ B 0 := cusp_analyticAt_rpow (by fun_prop) (by norm_num) _
  have hF₀ : F 0 ≠ 0 := by simp [F]
  have hB₀ : B 0 ≠ 0 := by simp [B]
  have hFValue : F 0 = 4 * Real.sqrt 2 := by norm_num [F]
  have hG : AnalyticAt ℝ graph (F 0) := by rwa [hFValue]
  intro hEq
  apply meridianCusp_two_thirds_no_graph hF hB hF₀ hB₀ hG
  have hN : ∀ᶠ t in 𝓝 (0 : ℝ), t < 1 := Iio_mem_nhds (by norm_num)
  have hLt : ∀ᶠ t in 𝓝[>] (0 : ℝ), t < 1 := hN.filter_mono nhdsWithin_le_nhds
  filter_upwards [hEq, self_mem_nhdsWithin, hLt] with t ht ht₀ htlt
  have htpos : 0 < t := ht₀
  have hPos : 0 ≤ 2 - t ^ 3 :=
    sub_nonneg.mpr ((pow_lt_one₀ htpos.le htlt (by decide : (3 : ℕ) ≠ 0)).trans
      (by norm_num : (1 : ℝ) < 2)).le
  have hSplit : 1 - (1 - t ^ 3) ^ 2 = t ^ 3 * (2 - t ^ 3) := by ring
  have hCube : (t ^ 3) ^ (2 / 3 : ℝ) = t ^ (2 : ℕ) := by
    rw [← Real.rpow_natCast_mul htpos.le, ← Real.rpow_natCast,
      show ((3 : ℕ) : ℝ) * (2 / 3) = ↑(2 : ℕ) by norm_num]
  simpa [Function.comp_def, F, B, hSplit, Real.mul_rpow (pow_nonneg htpos.le 3) hPos, hCube]
    using ht

end InverseScattering
