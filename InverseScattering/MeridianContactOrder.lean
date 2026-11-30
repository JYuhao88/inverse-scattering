module

public import InverseScattering.MeridianCuspOrder
import Mathlib.Tactic.Positivity

/-! # The characteristic contact order of a positive square-root wall -/

public noncomputable section

open Filter Topology

set_option autoImplicit false

namespace InverseScattering

/-- A centered power in the squared radius gives the same exact order of
contact in the actual characteristic abscissa, at a positive wall height.
The coefficient may be any analytic unit. -/
theorem meridianSqrt_sub_height_order {a : ℝ} {d : ℕ} {V : ℝ → ℝ}
    (ha : 0 < a) (hd : d ≠ 0) (hV : AnalyticAt ℝ V a) (hVa : V a ≠ 0) :
    analyticOrderAt (fun h : ℝ => Real.sqrt (h^2 + (h-a)^d * V h) - h) a = d := by
  let P := fun h : ℝ => h^2 + (h-a)^d * V h
  have hP : AnalyticAt ℝ P a :=
    (analyticAt_id.pow 2).add (((analyticAt_id.sub analyticAt_const).pow d).mul hV)
  have hPa : P a = a^2 := by simp [P, hd]
  have hpos : 0 < P a := by rw [hPa]; positivity
  have hnear := hP.continuousAt.eventually (lt_mem_nhds hpos)
  let F := fun h : ℝ => Real.sqrt (P h)
  have hF : AnalyticAt ℝ F a := by
    have hExp : AnalyticAt ℝ (fun h => Real.exp (Real.log (P h) * (1 / 2))) a :=
      ((hP.log hpos).mul analyticAt_const).rexp
    apply hExp.congr
    filter_upwards [hnear] with h hh
    simp only [F, Real.sqrt_eq_rpow, Real.rpow_def_of_pos hh]
  have hFa : F a = a := by simp only [F, hPa, Real.sqrt_sq ha.le]
  have hden : F a + a ≠ 0 := by rw [hFa]; positivity
  apply ((hF.sub analyticAt_id).analyticOrderAt_eq_natCast).2
  refine ⟨fun h => V h / (F h + h), hV.div (hF.add analyticAt_id) hden,
    div_ne_zero hVa hden, ?_⟩
  have hdenNear := (hF.add analyticAt_id).continuousAt.eventually_ne hden
  filter_upwards [hnear, hdenNear] with h hph hnh
  change F h - h = (h-a)^d * (V h / (F h + h))
  rw [← mul_div_assoc]
  apply (eq_div_iff (show F h + h ≠ 0 from hnh)).2
  have hsq : F h ^ 2 = h^2 + (h-a)^d * V h := Real.sq_sqrt hph.le
  nlinarith only [hsq]

end InverseScattering
