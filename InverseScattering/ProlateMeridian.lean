module

public import InverseScattering.FarZone
import Mathlib.Tactic.Linarith

/-! # Far-field asymptotics on confocal prolate spheroids -/

public section

open Set Filter Topology
open scoped InnerProductSpace

set_option autoImplicit false

namespace InverseScattering

/-- Half of a meridional ellipse with focal half-distance f and radial
coordinate ξ. The angular coordinate η is the cosine of its parameter angle. -/
@[expose] noncomputable def prolateMeridian (f ξ : ℝ) (η : Icc (-1 : ℝ) 1) : Space3 :=
  !₂[f * Real.sqrt (ξ ^ 2 - 1) * Real.sqrt (1 - (η : ℝ) ^ 2), 0, f * ξ * (η : ℝ)]

theorem axial_planeWave_prolateMeridian (k f ξ : ℝ) (η : Icc (-1 : ℝ) 1) :
    planeWave k (EuclideanSpace.single 2 1) (prolateMeridian f ξ η) =
      Complex.exp ((k * f * ξ * (η : ℝ) : ℝ) * Complex.I) := by
  simp only [planeWave, EuclideanSpace.inner_single_left, map_one, one_mul]
  change Complex.exp ((k * (f * ξ * (η : ℝ)) : ℝ) * Complex.I) = _
  rw [← mul_assoc, ← mul_assoc]

theorem norm_sq_prolateMeridian {f ξ : ℝ} (hξ : 1 ≤ ξ) (η : Icc (-1 : ℝ) 1) :
    ‖prolateMeridian f ξ η‖ ^ 2 = f ^ 2 * (ξ ^ 2 + (η : ℝ) ^ 2 - 1) := by
  have hx : 0 ≤ ξ ^ 2 - 1 := by nlinarith
  have he : 0 ≤ 1 - (η : ℝ) ^ 2 := by
    nlinarith [mul_nonneg (sub_nonneg.mpr η.property.2) (sub_nonneg.mpr η.property.1)]
  rw [EuclideanSpace.real_norm_sq_eq, Fin.sum_univ_three]
  change (f * Real.sqrt (ξ ^ 2 - 1) * Real.sqrt (1 - (η : ℝ) ^ 2)) ^ 2 + 0 ^ 2 +
      (f * ξ * (η : ℝ)) ^ 2 = _
  rw [mul_pow, mul_pow, Real.sq_sqrt hx, Real.sq_sqrt he]
  ring

/-- The whole meridian tends to infinity, including its equatorial point. -/
theorem prolateMeridian_radius_lower_bound {f ξ : ℝ} (hf : 0 < f) (hξ : 1 ≤ ξ)
    (η : Icc (-1 : ℝ) 1) : f * (ξ - 1) ≤ ‖prolateMeridian f ξ η‖ := by
  apply (sq_le_sq₀ (mul_nonneg hf.le (sub_nonneg.mpr hξ)) (norm_nonneg _)).mp
  rw [norm_sq_prolateMeridian hξ, mul_pow]
  apply mul_le_mul_of_nonneg_left _ (sq_nonneg f)
  nlinarith [sq_nonneg (η : ℝ)]

/-- Uniform spherical decay of the scattered field gives uniform decay on
each expanding confocal meridian using the same physical far field. -/
theorem HasPhysicalFarField.eventually_small_on_prolateMeridian {k R f ε : ℝ}
    {s : Space3 → ℂ} {a : UnitSphere3 → ℂ}
    (hs : HasPhysicalFarField k s a) (hc : ContinuousOn s {x | R < ‖x‖})
    (hf : 0 < f) (hε : 0 < ε) :
    ∀ᶠ ξ : ℝ in atTop, ∀ η : Icc (-1 : ℝ) 1, ‖s (prolateMeridian f ξ η)‖ ≤ ε := by
  obtain ⟨C, B, hC, hB, hdecay⟩ := hs.exists_scatter_decay_bound hc
  let L := max B (C / ε)
  have hLB : B ≤ L := le_max_left _ _
  have hLC : C / ε ≤ L := le_max_right _ _
  have hL : 0 ≤ L := zero_le_one.trans ((le_max_right R 1).trans (hB.trans hLB))
  filter_upwards [eventually_ge_atTop (L / f + 1)] with ξ hξ η
  have hξ1 : 1 ≤ ξ := by linarith [div_nonneg hL hf.le]
  have hLξ : L ≤ f * (ξ - 1) := by
    have h := (div_le_iff₀ hf).mp (show L / f ≤ ξ - 1 by linarith)
    simpa only [mul_comm f] using h
  have hx := hLξ.trans (prolateMeridian_radius_lower_bound hf hξ1 η)
  have hpos : 0 < ‖prolateMeridian f ξ η‖ :=
    zero_lt_one.trans_le ((le_max_right R 1).trans (hB.trans (hLB.trans hx)))
  apply (hdecay _ (hLB.trans hx)).trans
  apply (div_le_iff₀ hpos).mpr
  simpa only [mul_comm ε] using (div_le_iff₀ hε).mp (hLC.trans hx)

end InverseScattering
