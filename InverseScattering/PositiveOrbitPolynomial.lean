module

public import InverseScattering.IrrationalRadialOrbit
public import Mathlib.Algebra.Polynomial.Roots
import Mathlib.Analysis.Normed.Module.Convex

/-! # A positive two-term monodromy orbit -/

public noncomputable section

open Filter Set Topology
open Polynomial

set_option autoImplicit false

namespace InverseScattering

/-- A nonconstant polynomial sends an infinite set to an infinite set, since
each fiber is the root set of a nonzero polynomial. -/
theorem infinite_image_polynomial_eval {p : Polynomial ℂ} {s : Set ℂ}
    (hp : ∀ c : ℂ, p ≠ C c) (hs : s.Infinite) :
    (p.eval '' s).Infinite := by
  intro hfinite
  apply hs
  refine (hfinite.preimage' (f := p.eval) ?_).subset ?_
  · intro c _
    have hsub : p - C c ≠ 0 := sub_ne_zero.mpr (hp c)
    simpa only [Set.preimage_singleton, Polynomial.IsRoot, eval_sub, eval_C, sub_eq_zero]
      using finite_setOfPred_isRoot hsub
  · exact fun x hx => ⟨x, hx, rfl⟩

/-- A positive sum of two powers has infinite range along injective powers of
the multiplier. The second power can be constant or coincide with the first. -/
theorem infinite_range_positive_two_term_orbit
    {a b : ℝ} (ha : 0 < a) (hb : 0 < b) {m l : ℕ} (hm : 0 < m)
    {ω : ℂ} (hω : Function.Injective (fun n : ℕ => ω ^ n)) :
    (range (fun n : ℕ => (a : ℂ) * (ω ^ n) ^ m +
      (b : ℂ) * (ω ^ n) ^ l)).Infinite := by
  let p : Polynomial ℂ := C (a : ℂ) * X ^ m + C (b : ℂ) * X ^ l
  have hp (c : ℂ) : p ≠ C c := by
    intro heq
    have hcoeff := congrArg (fun q : Polynomial ℂ => (q.coeff m).re) heq
    dsimp [p] at hcoeff
    rw [coeff_add, coeff_C_mul_X_pow, coeff_C_mul_X_pow, coeff_C, ite_eq_right hm.ne'] at hcoeff
    by_cases hl : m = l
    · simp [hl] at hcoeff
      exact (ne_of_gt (add_pos ha hb)) hcoeff
    · simp [hl] at hcoeff
      exact ha.ne' hcoeff
  have himage := infinite_image_polynomial_eval hp (infinite_range_of_injective hω)
  apply himage.mono
  rintro _ ⟨_, ⟨n, rfl⟩, rfl⟩
  exact ⟨n, by simp [p]⟩

/-- A holomorphic function whose zeros contain the shifted positive two-term
orbit vanishes throughout the disk if the orbit fits in a smaller closed ball.
The two exponents are winding counts, and at least the first is positive. -/
theorem eqOn_zero_of_positive_two_term_irrational_orbit
    {f : ℂ → ℂ} {center z₀ : ℂ} {r a b β : ℝ} {m l : ℕ}
    (hf : AnalyticOnNhd ℂ f (Metric.ball center r)) (ha : 0 < a) (hb : 0 < b)
    (hm : 0 < m) (hβ : Irrational β) (hRadius : dist z₀ center + (a + b) < r)
    (hZeros : ∀ n : ℕ, f (z₀ + ((a : ℂ) * (radialMonodromyMultiplier β ^ n) ^ m +
      (b : ℂ) * (radialMonodromyMultiplier β ^ n) ^ l)) = 0) :
    EqOn f 0 (Metric.ball center r) := by
  let ω := radialMonodromyMultiplier β
  let orbit : ℕ → ℂ := fun n => (a : ℂ) * (ω ^ n) ^ m + (b : ℂ) * (ω ^ n) ^ l
  let shifted : ℕ → ℂ := fun n => z₀ + orbit n
  have hinf : (range orbit).Infinite :=
    infinite_range_positive_two_term_orbit ha hb hm (radialMonodromyMultiplier_pow_injective hβ)
  have hShiftInf : (range shifted).Infinite := by
    have hImg := hinf.image (f := fun z => z₀ + z)
      (show InjOn (fun z => z₀ + z) (range orbit) from fun _ _ _ _ h => add_left_cancel h)
    apply hImg.mono
    rintro _ ⟨_, ⟨n, rfl⟩, rfl⟩
    exact ⟨n, rfl⟩
  have hω : ‖ω‖ = 1 := norm_radialMonodromyMultiplier β
  have hSubset : range shifted ⊆ Metric.closedBall z₀ (a + b) := by
    rintro _ ⟨n, rfl⟩
    rw [Metric.mem_closedBall, dist_eq_norm]
    change ‖z₀ + orbit n - z₀‖ ≤ a + b
    rw [add_sub_cancel_left]
    dsimp only [orbit]
    exact (norm_add_le _ _).trans_eq (by
      simp [norm_pow, hω, Complex.norm_real, Real.norm_eq_abs, abs_of_pos ha,
        abs_of_pos hb])
  obtain ⟨x, hx, hacc⟩ := hShiftInf.exists_accPt_of_subset_isCompact
    (isCompact_closedBall z₀ (a + b)) hSubset
  have hxIn : x ∈ Metric.ball center r := by
    rw [Metric.mem_closedBall] at hx
    rw [Metric.mem_ball]
    calc
      dist x center ≤ dist x z₀ + dist z₀ center := dist_triangle _ _ _
      _ ≤ dist z₀ center + (a + b) := by simpa only [add_comm] using add_le_add_right hx (dist z₀ center)
      _ < r := hRadius
  have hfreq : ∃ᶠ z in 𝓝[≠] x, f z = 0 := by
    apply (accPt_iff_frequently_nhdsNE.mp hacc).mono
    rintro _ ⟨n, rfl⟩
    exact hZeros n
  exact hf.eqOn_zero_of_preconnected_of_frequently_eq_zero
    (convex_ball center r).isPreconnected hxIn hfreq

end InverseScattering
