module

public import Mathlib.Analysis.Analytic.IsolatedZeros
import Mathlib.Analysis.Analytic.Constructions
import Mathlib.Topology.Order.DenselyOrdered
import Mathlib.Tactic.Linarith

/-! One-dimensional obstruction in the Newton kernel test of round 1199. -/

public section
open Filter Set Topology
set_option autoImplicit false
namespace InverseScattering.NewtonGerm

/-- An analytic numerator divisible by the absolute value in analytic germs
must vanish. No equality at the singular point is assumed. -/
theorem abs_factor {f g : ℝ → ℝ}
    (hf : AnalyticAt ℝ f 0) (hg : AnalyticAt ℝ g 0)
    (h : ∀ᶠ t in 𝓝[≠] (0 : ℝ), f t = |t| * g t) :
    ∀ᶠ t in 𝓝 (0 : ℝ), f t = 0 := by
  have ha : AnalyticAt ℝ (fun t : ℝ => t * g t) 0 := analyticAt_id.mul hg
  have hp : f =ᶠ[𝓝[>] (0 : ℝ)] fun t => t * g t := by
    filter_upwards [h.filter_mono (nhdsGT_le_nhdsNE 0), self_mem_nhdsWithin] with t ht hpos
    exact ht.trans (by rw [abs_of_pos (show 0 < t from hpos)])
  have hn : f =ᶠ[𝓝[<] (0 : ℝ)] fun t => -(t * g t) := by
    filter_upwards [h.filter_mono (nhdsLT_le_nhdsNE 0), self_mem_nhdsWithin] with t ht hneg
    exact ht.trans (by rw [abs_of_neg (show t < 0 from hneg), neg_mul])
  have h₁ := (hf.frequently_eq_iff_eventually_eq ha).mp
    (hp.frequently.filter_mono (nhdsGT_le_nhdsNE 0))
  have h₂ := (hf.frequently_eq_iff_eventually_eq ha.fun_neg).mp
    (hn.frequently.filter_mono (nhdsLT_le_nhdsNE 0))
  filter_upwards [h₁, h₂] with t ht hu
  change f t = t * g t at ht
  change f t = -(t * g t) at hu
  linarith

/-- A nonzero germ divided by the Newton distance cannot cancel an
analytic remainder with a nonzero real coefficient. -/
theorem coefficient {f g : ℝ → ℝ} {a : ℝ}
    (hf : AnalyticAt ℝ f 0) (hg : AnalyticAt ℝ g 0)
    (h₀ : ∃ᶠ t in 𝓝 (0 : ℝ), f t ≠ 0)
    (h : ∀ᶠ t in 𝓝[≠] (0 : ℝ), a * f t / |t| = g t) :
    a = 0 := by
  have he : ∀ᶠ t in 𝓝[≠] (0 : ℝ), a * f t = |t| * g t := by
    filter_upwards [h, self_mem_nhdsWithin] with t ht hne
    have hn : t ≠ 0 := hne
    rw [mul_comm |t|]
    exact (div_eq_iff (abs_ne_zero.mpr hn)).mp ht
  have hz := abs_factor (f := fun t => a * f t) (analyticAt_const.mul hf) hg he
  obtain ⟨t, ht, heq⟩ := (h₀.and_eventually hz).exists
  exact (mul_eq_zero.mp heq).resolve_right ht

end InverseScattering.NewtonGerm
