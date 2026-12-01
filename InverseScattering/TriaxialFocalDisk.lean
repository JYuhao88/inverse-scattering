module

public import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Calculus.Deriv.Add
import Mathlib.Analysis.Calculus.Deriv.Comp
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.Calculus.Deriv.Prod
public import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Tactic.Module
import Mathlib.Tactic.Ring

/-! # The regular radial coordinate at a triaxial focal disk -/

public section

set_option autoImplicit false

namespace InverseScattering

/-- The factor of the confocal cubic left after removing its simple root.
The parameters are the gaps between the largest focal parameter and the other two. -/
@[expose] def triaxialFocalFactor (a b s : ℝ) : ℝ :=
  (s ^ 2 + a) * (s ^ 2 + b)

/-- Derivative of the regular factor in the signed coordinate. -/
@[expose] def triaxialFocalFactorDeriv (a b s : ℝ) : ℝ :=
  2 * s * (2 * s ^ 2 + a + b)

theorem hasDerivAt_triaxialFocalFactor (a b s : ℝ) :
    HasDerivAt (triaxialFocalFactor a b) (triaxialFocalFactorDeriv a b s) s := by
  have hs : HasDerivAt (fun x : ℝ => x ^ 2) (2 * s) s := by
    simpa using (hasDerivAt_id' s).fun_pow 2
  unfold triaxialFocalFactor triaxialFocalFactorDeriv
  convert HasDerivAt.fun_mul (HasDerivAt.add_const a hs) (HasDerivAt.add_const b hs) using 1
  ring

theorem triaxialFocalFactor_pos {a b : ℝ} (ha : 0 < a) (hb : 0 < b) (s : ℝ) :
    0 < triaxialFocalFactor a b s :=
  mul_pos (add_pos_of_nonneg_of_pos (sq_nonneg s) ha)
    (add_pos_of_nonneg_of_pos (sq_nonneg s) hb)

/-- Chain rule for the first two jets after substituting \(\lambda=a_0+s^2\).
The derivative of the first jet is the actual derivative of the composed
first-derivative function. -/
theorem triaxialFocalDisk_signed_jets
    {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]
    {u du : ℝ → F} {ddu : F} {a₀ s : ℝ}
    (hu : HasDerivAt u (du (a₀ + s ^ 2)) (a₀ + s ^ 2))
    (hdu : HasDerivAt du ddu (a₀ + s ^ 2)) :
    HasDerivAt (fun t : ℝ => u (a₀ + t ^ 2)) ((2 * s) • du (a₀ + s ^ 2)) s ∧
    HasDerivAt (fun t : ℝ => (2 * t) • du (a₀ + t ^ 2))
      ((2 : ℝ) • du (a₀ + s ^ 2) + (4 * s ^ 2) • ddu) s := by
  have hs : HasDerivAt (fun t : ℝ => a₀ + t ^ 2) (2 * s) s := by
    simpa using HasDerivAt.const_add a₀ ((hasDerivAt_id' s).fun_pow 2)
  refine ⟨HasDerivAt.scomp s hu hs, ?_⟩
  have hl : HasDerivAt (fun t : ℝ => 2 * t) 2 s := by
    simpa using (hasDerivAt_id' s).const_mul 2
  have he : (2 * s) * (2 * s) = 4 * s ^ 2 := by ring
  simpa only [Function.comp_apply, smul_smul, he, add_comm] using
    hl.fun_smul (HasDerivAt.scomp s hdu hs)

/-- Actual radial jets transform the cubic Lamé operator into a regular
second-order operator in the signed coordinate. The parameters are the largest
focal parameter and its two gaps. The original confocal variable is
\(\lambda=a_0+s^2\). There is no division by the signed coordinate. -/
theorem triaxialFocalDisk_regularized_ODE
    {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]
    {u du : ℝ → F} {ddu : F} {a₀ a b s c : ℝ}
    (hu : HasDerivAt u (du (a₀ + s ^ 2)) (a₀ + s ^ 2))
    (hdu : HasDerivAt du ddu (a₀ + s ^ 2))
    (hODE :
      (s ^ 2 * triaxialFocalFactor a b s) • ddu +
      ((triaxialFocalFactor a b s + s ^ 2 * (2 * s ^ 2 + a + b)) / 2) •
        du (a₀ + s ^ 2) + c • u (a₀ + s ^ 2) = 0) :
    ∃ v₁ v₂ : F,
      HasDerivAt (fun t : ℝ => u (a₀ + t ^ 2)) v₁ s ∧
      HasDerivAt (fun t : ℝ => (2 * t) • du (a₀ + t ^ 2)) v₂ s ∧
      (triaxialFocalFactor a b s / 4) • v₂ +
        (triaxialFocalFactorDeriv a b s / 8) • v₁ +
        c • u (a₀ + s ^ 2) = 0 := by
  obtain ⟨hv₁, hv₂⟩ := triaxialFocalDisk_signed_jets hu hdu
  refine ⟨_, _, hv₁, hv₂, ?_⟩
  rw [← hODE]
  unfold triaxialFocalFactorDeriv
  module

/-- Cartesian chart in the signed square-root coordinate, in a principal frame. -/
@[expose] noncomputable def triaxialSignedChart (a b s : ℝ) (ω : ℝ × ℝ × ℝ) :
    ℝ × ℝ × ℝ :=
  (Real.sqrt (a + s ^ 2) * ω.1, Real.sqrt (b + s ^ 2) * ω.2.1, s * ω.2.2)

/-- The two positive-radius charts on either side of the focal disk become
one chart after reflecting the angular point when changing the radial sign. -/
theorem triaxialSignedChart_neg (a b s : ℝ) (ω : ℝ × ℝ × ℝ) :
    triaxialSignedChart a b (-s) ω = triaxialSignedChart a b s (ω.1, ω.2.1, -ω.2.2) := by
  simp [triaxialSignedChart]

/-- At the disk the signed radial tangent is axial, with speed equal to
the signed third angular coordinate. -/
theorem hasDerivAt_triaxialSignedChart_zero {a b : ℝ} (ha : 0 < a) (hb : 0 < b)
    (ω : ℝ × ℝ × ℝ) :
    HasDerivAt (fun s : ℝ => triaxialSignedChart a b s ω) (0, 0, ω.2.2) 0 := by
  have hs : HasDerivAt (fun s : ℝ => s ^ 2) 0 0 := by
    simpa using (hasDerivAt_id' (0 : ℝ)).fun_pow 2
  have hroot (c : ℝ) (hc : 0 < c) (v : ℝ) :
      HasDerivAt (fun s : ℝ => Real.sqrt (c + s ^ 2) * v) 0 0 := by
    have h := (HasDerivAt.const_add c hs).sqrt (by simpa using hc.ne')
    simpa using h.mul_const v
  have hz : HasDerivAt (fun s : ℝ => s * ω.2.2) ω.2.2 0 := by
    simpa using (hasDerivAt_id' (0 : ℝ)).mul_const ω.2.2
  exact (hroot a ha ω.1).prodMk ((hroot b hb ω.2.1).prodMk hz)

end InverseScattering
