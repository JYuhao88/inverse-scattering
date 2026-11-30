module

public import InverseScattering.MeridianContactOrder
import Mathlib.Tactic.FieldSimp

/-! # Analytic lift of an ordinate contact in a power coordinate -/

public noncomputable section

open Filter Topology

set_option autoImplicit false

namespace InverseScattering

/-- For a positive analytic unit at a contact, a chosen equality of
integer exponents lifts the actual wall into the real ramified ordinate.
The sign of the root is the sign of its leading monomial. -/
theorem exists_analytic_ordinate_root {Y V : ℝ → ℝ} {h₀ a : ℝ} {J M d K : ℕ}
    (hJ : J ≠ 0) (hd : d ≠ 0) (hdegree : J * M = K * d)
    (hV : AnalyticAt ℝ V h₀) (hpos : 0 < V h₀)
    (hwall : ∀ᶠ h in 𝓝 h₀, Y h - a = (h-h₀)^M * V h) :
    ∃ q : ℝ → ℝ, AnalyticAt ℝ q 0 ∧
      ∀ᶠ t in 𝓝 (0 : ℝ), q t ^ d = Y (h₀ + t^J) - a ∧ (0 ≤ q t ↔ 0 ≤ t^K) := by
  let z := fun t : ℝ => h₀ + t^J
  have hz : AnalyticAt ℝ z 0 := analyticAt_const.add (analyticAt_id.pow J)
  have hz₀ : z 0 = h₀ := by simp [z, hJ]
  have hv := hV.fun_comp_of_eq hz hz₀
  have hv₀ : 0 < V (z 0) := hz₀ ▸ hpos
  let u := fun t : ℝ => Real.exp (Real.log (V (z t)) / (d : ℝ))
  have hu : AnalyticAt ℝ u 0 := ((hv.log hv₀).div analyticAt_const (Nat.cast_ne_zero.mpr hd)).rexp
  refine ⟨fun t => t^K * u t, (analyticAt_id.pow K).mul hu, ?_⟩
  have hmap : Tendsto z (𝓝 0) (𝓝 h₀) := hz₀ ▸ hz.continuousAt
  filter_upwards [hmap.eventually hwall, hv.continuousAt.eventually (lt_mem_nhds hv₀)]
    with t ht hvt
  have huPow : u t ^ d = V (z t) := by
    unfold u
    have hc : (d : ℝ) * (Real.log (V (z t)) / d) = Real.log (V (z t)) := by
      field_simp [Nat.cast_ne_zero.mpr hd]
    rw [← Real.exp_nat_mul, hc, Real.exp_log hvt]
  refine ⟨?_, mul_nonneg_iff_of_pos_right (Real.exp_pos _)⟩
  change (t ^ K * u t) ^ d = Y (z t) - a
  rw [ht, mul_pow, huPow, ← pow_mul, ← hdegree, pow_mul]
  simp [z]

end InverseScattering
