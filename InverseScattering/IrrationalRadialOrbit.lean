module

public import Mathlib.Analysis.Analytic.IsolatedZeros
public import Mathlib.Analysis.SpecialFunctions.Complex.Log
public import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Analysis.Normed.Module.Convex
import Mathlib.Tactic.Ring

/-! # Irrational radial monodromy and the analytic identity theorem -/

public noncomputable section

open Filter Set Topology

set_option autoImplicit false

namespace InverseScattering

/-- The multiplier obtained after one positive winding for a real exponent. -/
@[expose] def radialMonodromyMultiplier (β : ℝ) : ℂ :=
  Complex.exp (((2 * Real.pi * β : ℝ) : ℂ) * Complex.I)

@[simp] theorem norm_radialMonodromyMultiplier (β : ℝ) :
    ‖radialMonodromyMultiplier β‖ = 1 :=
  Complex.norm_exp_ofReal_mul_I (2 * Real.pi * β)

/-- No two winding numbers give the same multiplier for an irrational
exponent. The period lattice of the complex exponential gives the
contradictory rational expression for the exponent. -/
theorem radialMonodromyMultiplier_pow_injective {β : ℝ} (hβ : Irrational β) :
    Function.Injective (fun n : ℕ => radialMonodromyMultiplier β ^ n) := by
  intro m n h
  by_contra hmn
  unfold radialMonodromyMultiplier at h
  dsimp only at h
  rw [← Complex.exp_nat_mul, ← Complex.exp_nat_mul] at h
  obtain ⟨a, ha⟩ := Complex.exp_eq_exp_iff_exists_int.mp h
  let period : ℂ := 2 * Real.pi * Complex.I
  have hfact (j : ℕ) :
      (j : ℂ) * (((2 * Real.pi * β : ℝ) : ℂ) * Complex.I) =
        ((((j : ℝ) * β : ℝ) : ℂ)) * period := by
    push_cast
    dsimp [period]
    ring
  rw [hfact m, hfact n] at ha
  have hmul : (((((m : ℝ) - (n : ℝ)) * β : ℝ) : ℂ)) * period = (a : ℂ) * period := by
    calc
      _ = ((((m : ℝ) * β : ℝ) : ℂ)) * period - ((((n : ℝ) * β : ℝ) : ℂ)) * period := by
        push_cast
        ring
      _ = _ := by
        change _ = _ + (a : ℂ) * period at ha
        rw [ha]
        ring
  have hr : ((m : ℝ) - (n : ℝ)) * β = (a : ℝ) := by
    have hc := mul_right_cancel₀ (show period ≠ 0 from Complex.two_pi_I_ne_zero) hmul
    exact_mod_cast hc
  have hdiff : (m : ℤ) - (n : ℤ) ≠ 0 :=
    sub_ne_zero.mpr (by exact_mod_cast hmn)
  refine (irrational_iff_ne_rational β).mp hβ a ((m : ℤ) - (n : ℤ)) hdiff ?_
  rw [Int.cast_sub, Int.cast_natCast, Int.cast_natCast]
  have hdiff' : (m : ℝ) - (n : ℝ) ≠ 0 :=
    sub_ne_zero.mpr (by exact_mod_cast hmn)
  exact (eq_div_iff hdiff').mpr ((mul_comm _ _).trans hr)

/-- A nondegenerate orbit of distinct unit-modulus powers on a circle
inside an analytic disk gives an accumulation of zeros inside that disk. -/
theorem radialOrbit_eqOn_zero_of_injective_powers
    {f : ℂ → ℂ} {center z₀ b ω : ℂ} {r : ℝ}
    (hf : AnalyticOnNhd ℂ f (Metric.ball center r))
    (hb : b ≠ 0) (hω : ‖ω‖ = 1)
    (hinj : Function.Injective (fun n : ℕ => ω ^ n))
    (hCircle : Metric.sphere z₀ ‖b‖ ⊆ Metric.ball center r)
    (hZeros : ∀ n : ℕ, f (z₀ + b * ω ^ n) = 0) :
    EqOn f 0 (Metric.ball center r) := by
  let orbit : ℕ → ℂ := fun n => z₀ + b * ω ^ n
  have hOrbitInj : Function.Injective orbit := by
    intro m n h
    exact hinj (mul_left_cancel₀ hb (add_left_cancel h))
  have hSubset : range orbit ⊆ Metric.sphere z₀ ‖b‖ := by
    rintro _ ⟨n, rfl⟩
    rw [Metric.mem_sphere, dist_eq_norm]
    simp only [orbit, add_sub_cancel_left, norm_mul, norm_pow, hω, one_pow, mul_one]
  obtain ⟨x, hx, hacc⟩ :=
    (infinite_range_of_injective hOrbitInj).exists_accPt_of_subset_isCompact
      (isCompact_sphere z₀ ‖b‖) hSubset
  have hfreq : ∃ᶠ z in 𝓝[≠] x, f z = 0 := by
    apply (accPt_iff_frequently_nhdsNE.mp hacc).mono
    rintro _ ⟨n, rfl⟩
    exact hZeros n
  exact hf.eqOn_zero_of_preconnected_of_frequently_eq_zero
    (convex_ball center r).isPreconnected (hCircle hx) hfreq

/-- The entire irrational radial orbit forces analyticity to propagate its
zeros across the disk. The radius hypothesis keeps the orbit's compact
circle strictly inside the analytic domain. -/
theorem radialOrbit_eqOn_zero_of_irrational
    {f : ℂ → ℂ} {center z₀ b : ℂ} {r β : ℝ}
    (hf : AnalyticOnNhd ℂ f (Metric.ball center r))
    (hb : b ≠ 0) (hβ : Irrational β)
    (hRadius : dist z₀ center + ‖b‖ < r)
    (hZeros : ∀ n : ℕ, f (z₀ + b * radialMonodromyMultiplier β ^ n) = 0) :
    EqOn f 0 (Metric.ball center r) := by
  refine radialOrbit_eqOn_zero_of_injective_powers hf hb
    (norm_radialMonodromyMultiplier β) (radialMonodromyMultiplier_pow_injective hβ) ?_ hZeros
  intro x hx
  rw [Metric.mem_sphere] at hx
  rw [Metric.mem_ball]
  calc
    dist x center ≤ dist x z₀ + dist z₀ center := dist_triangle _ _ _
    _ = dist z₀ center + ‖b‖ := by rw [hx, add_comm]
    _ < r := hRadius

end InverseScattering
