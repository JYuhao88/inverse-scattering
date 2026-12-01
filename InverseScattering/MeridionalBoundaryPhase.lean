module

public import Mathlib.Analysis.Calculus.Deriv.MeanValue
public import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.LinearCombination

/-! # Boundary phase and the cubic meridional stream term -/

public section

set_option autoImplicit false

namespace InverseScattering

open Filter Set
open scoped Topology

private theorem tendsto_div_of_right_derivative {f : ℝ → ℝ} {a : ℝ}
    (hzero : f 0 = 0) (hder : HasDerivWithinAt f a (Ioi 0) 0) :
    Tendsto (fun t => f t / t) (𝓝[>] 0) (𝓝 a) := by
  have h := (hasDerivWithinAt_iff_tendsto_slope' self_notMem_Ioi).1 hder
  convert h using 1
  funext t
  rw [slope_def_field, hzero, sub_zero, sub_zero]

/-- The normalized tangential current tends to the determinant of the
normal trace quadratures and their tangential derivatives. Here `u,v` are
the quadratures on a normal slice and `s,t` their tangential derivatives. -/
theorem tendsto_meridionalBoundaryCurrent_div_sq
    {u v s t : ℝ → ℝ} {a b c d : ℝ}
    (hu0 : u 0 = 0) (hv0 : v 0 = 0) (hs0 : s 0 = 0) (ht0 : t 0 = 0)
    (hu : HasDerivWithinAt u a (Ioi 0) 0) (hv : HasDerivWithinAt v b (Ioi 0) 0)
    (hs : HasDerivWithinAt s c (Ioi 0) 0) (ht : HasDerivWithinAt t d (Ioi 0) 0) :
    Tendsto (fun r => (u r * t r - v r * s r) / r ^ 2) (𝓝[>] 0) (𝓝 (a * d - b * c)) := by
  have hlim := ((tendsto_div_of_right_derivative hu0 hu).mul
    (tendsto_div_of_right_derivative ht0 ht)).sub
    ((tendsto_div_of_right_derivative hv0 hv).mul (tendsto_div_of_right_derivative hs0 hs))
  convert hlim using 1
  funext r
  rw [div_mul_div_comm, div_mul_div_comm, ← sub_div, pow_two]

/-- Cauchy's mean-value theorem supplies the actual cubic stream
coefficient from the one-sided quadratic derivative coefficient. -/
theorem tendsto_meridionalStream_sub_div_cube
    {Ψ d : ℝ → ℝ} {R A : ℝ} (hR : 0 < R)
    (hcont : ContinuousAt Ψ 0) (hder : ∀ t ∈ Ioo 0 R, HasDerivAt Ψ (d t) t)
    (hlim : Tendsto (fun t => d t / t ^ 2) (𝓝[>] 0) (𝓝 A)) :
    Tendsto (fun t => (Ψ t - Ψ 0) / t ^ 3) (𝓝[>] 0) (𝓝 (A / 3)) := by
  apply Metric.tendsto_nhds.2
  intro ε hε
  have hthree : (0 : ℝ) < 3 := by norm_num
  obtain ⟨δ, hδ, hnear⟩ := (nhdsGT_basis 0).eventually_iff.mp
    (Metric.tendsto_nhds.1 hlim (3 * ε) (mul_pos hthree hε))
  refine (nhdsGT_basis 0).eventually_iff.mpr ⟨min δ R, lt_min hδ hR, ?_⟩
  intro t ht
  have htR : t < R := ht.2.trans_le (min_le_right _ _)
  have hcont' : ContinuousOn Ψ (Icc 0 t) := by
    intro x hx
    rcases eq_or_lt_of_le hx.1 with heq | hx0
    · subst x
      exact hcont.continuousWithinAt
    · exact (hder x ⟨hx0, hx.2.trans_lt htR⟩).continuousAt.continuousWithinAt
  have hdiff : ∀ x ∈ Ioo 0 t, HasDerivAt Ψ (d x) x :=
    fun x hx => hder x ⟨hx.1, hx.2.trans htR⟩
  have hpow : ∀ x ∈ Ioo 0 t, HasDerivAt (fun r : ℝ => r ^ 3) (3 * x ^ 2) x := by
    intro x _
    simpa using hasDerivAt_pow 3 x
  obtain ⟨x, hx, hMVT⟩ := exists_ratio_hasDerivAt_eq_ratio_slope Ψ d ht.1 hcont' hdiff
    (fun r : ℝ => r ^ 3) (fun r : ℝ => 3 * r ^ 2)
    ((continuous_id.pow 3).continuousOn) hpow
  have heq : (Ψ t - Ψ 0) / t ^ 3 = (d x / x ^ 2) / 3 := by
    simp only [zero_pow (by decide : (3 : ℕ) ≠ 0), sub_zero] at hMVT
    field_simp [ht.1.ne', hx.1.ne']
    linear_combination -hMVT
  rw [heq, Real.dist_eq, ← sub_div, abs_div, abs_of_pos hthree, div_lt_iff₀ hthree]
  simpa only [Real.dist_eq, mul_comm] using
    (hnear ⟨hx.1, (hx.2.trans ht.2).trans_le (min_le_left _ _)⟩)

/-- A positive cubic coefficient gives strictly larger stream values in
the inward collar. -/
theorem eventually_lt_of_tendsto_meridionalStream_deriv_div_sq
    {Ψ d : ℝ → ℝ} {R A : ℝ} (hR : 0 < R) (hA : 0 < A)
    (hcont : ContinuousAt Ψ 0) (hder : ∀ t ∈ Ioo 0 R, HasDerivAt Ψ (d t) t)
    (hlim : Tendsto (fun t => d t / t ^ 2) (𝓝[>] 0) (𝓝 A)) :
    ∀ᶠ t in 𝓝[>] (0 : ℝ), Ψ 0 < Ψ t := by
  have hthree : (0 : ℝ) < 3 := by norm_num
  have hv := tendsto_meridionalStream_sub_div_cube hR hcont hder hlim
  filter_upwards [self_mem_nhdsWithin, hv.eventually (Ioi_mem_nhds (div_pos hA hthree))]
    with t ht h
  exact sub_pos.mp ((div_pos_iff_of_pos_right (pow_pos ht 3)).mp h)

/-- A negative cubic coefficient gives strictly smaller stream values in
the inward collar. -/
theorem eventually_gt_of_tendsto_meridionalStream_deriv_div_sq
    {Ψ d : ℝ → ℝ} {R A : ℝ} (hR : 0 < R) (hA : A < 0)
    (hcont : ContinuousAt Ψ 0) (hder : ∀ t ∈ Ioo 0 R, HasDerivAt Ψ (d t) t)
    (hlim : Tendsto (fun t => d t / t ^ 2) (𝓝[>] 0) (𝓝 A)) :
    ∀ᶠ t in 𝓝[>] (0 : ℝ), Ψ t < Ψ 0 := by
  have hlim' : Tendsto (fun t => -d t / t ^ 2) (𝓝[>] 0) (𝓝 (-A)) := by
    simpa only [neg_div] using hlim.neg
  simpa only [Pi.neg_apply, neg_lt_neg_iff] using
    (eventually_lt_of_tendsto_meridionalStream_deriv_div_sq hR (neg_pos.mpr hA)
      hcont.neg (fun t ht => (hder t ht).neg) hlim')

end InverseScattering
