module

public import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Tactic.FunProp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # A lower bound for the azimuthal moment on a spherical cap -/

public section

open MeasureTheory Set

set_option autoImplicit false

namespace InverseScattering

/-- Integrating the azimuthal average of the sum of two dipole squares retains
both the pole value term and a quadratic cap-width contribution. -/
theorem pocketDipoleCapMoment_integral_ge {z u : ℝ} (hz : 0 ≤ z) (hz₁ : z ≤ 1)
    (hu : 0 ≤ u) (hu₁ : u ≤ 1 / 4) :
    (z * u + u ^ 2) / 4 ≤
      ∫ t in (1 - u)..1, z * t ^ 2 + (2 - z) * (1 - t ^ 2) / 2 := by
  let g : ℝ → ℝ := fun t ↦ z / 4 + (1 - t) / 2
  let G : ℝ → ℝ := fun t ↦ z * t / 4 + t / 2 - t ^ 2 / 4
  have hg : Continuous g := by dsimp [g]; fun_prop
  have hG (t : ℝ) : HasDerivAt G (g t) t := by
    have h := (((hasDerivAt_id t).const_mul z).div_const 4).add
      ((hasDerivAt_id t).div_const 2)
    convert h.sub (((hasDerivAt_id t).pow 2).div_const 4) using 1
    · funext x
      simp [G, Pi.add_apply, Pi.sub_apply]
    · dsimp [g]
      norm_num; ring
  calc
    _ = ∫ t in (1 - u)..1, g t := by
      rw [intervalIntegral.integral_eq_sub_of_hasDerivAt
        (fun t (_ : t ∈ uIcc (1 - u) 1) ↦ hG t) (hg.intervalIntegrable _ _)]
      dsimp [G]
      ring
    _ ≤ _ := by
      have hcont : Continuous (fun t : ℝ ↦ z * t ^ 2 + (2 - z) * (1 - t ^ 2) / 2) := by
        fun_prop
      refine intervalIntegral.integral_mono_on (by linarith) (hg.intervalIntegrable _ _)
        (hcont.intervalIntegrable _ _) ?_
      intro t ht
      have ht₀ : 0 ≤ t := by linarith [ht.1]
      have ht₂ : 1 / 4 ≤ t ^ 2 := by nlinarith [ht.1, sq_nonneg (t - 1 / 2)]
      have htprod : 0 ≤ t * (1 - t) := mul_nonneg ht₀ (sub_nonneg.mpr ht.2)
      have htsq : 0 ≤ 1 - t ^ 2 := by nlinarith [ht.2]
      dsimp [g]
      nlinarith [mul_nonneg hz (sub_nonneg.mpr ht₂),
        mul_nonneg (sub_nonneg.mpr hz₁) htsq]

end InverseScattering
