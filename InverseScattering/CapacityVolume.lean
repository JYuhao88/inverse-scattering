module

public import InverseScattering.LayerCapacity
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.MeasureTheory.Measure.Real
import Mathlib.Tactic.NormNum

/-! # Frequency obstruction from capacity and shell volume -/

public section

open MeasureTheory Set
open scoped ENNReal

set_option autoImplicit false

namespace InverseScattering

/-- The normalized capacity-volume upper bound and the spectral shell-volume
lower bound give a necessary lower bound on the cube of the inner pressure.
Here (c=2) is the general two-mode case and (c=4) is the mirror-axial case. -/
theorem innerPressure_cube_lower_bound_of_capacity_volume
    {Di Do : Set Space3} {k c C M : ℝ}
    (hNest : closure Di ⊆ Do) (hFinite : volume Do ≠ ∞)
    (hC : 0 ≤ C) (hMass : C ≤ M)
    (hCap : volume.real Do ≤ (4 * Real.pi / 3) * C ^ 3)
    (hShell : c * (4 * Real.pi / 3) * (Real.pi / k) ^ 3 ≤
      volume.real (Do \ closure Di)) :
    3 * volume.real (closure Di) / (4 * Real.pi) + c * (Real.pi / k) ^ 3 ≤ M ^ 3 := by
  have hVolume : volume.real Do = volume.real (Do \ closure Di) +
      volume.real (closure Di) := by
    rw [measureReal_sdiff hNest isClosed_closure.measurableSet hFinite]
    ring
  have hUpper := hCap.trans (mul_le_mul_of_nonneg_left (pow_le_pow_left₀ hC hMass 3)
    (show 0 ≤ 4 * Real.pi / 3 by positivity))
  have hCombined : volume.real (closure Di) + c * (4 * Real.pi / 3) *
      (Real.pi / k) ^ 3 ≤ (4 * Real.pi / 3) * M ^ 3 := by
    linarith only [hVolume, hUpper, hShell]
  have hPos : 0 < 4 * Real.pi / 3 := by positivity
  apply (mul_le_mul_iff_right₀ hPos).mp
  convert hCombined using 1
  field_simp [Real.pi_ne_zero]

/-- The cubic pressure estimate implies the dimensionless frequency threshold. -/
theorem wavenumber_mul_innerPressure_lower_bound
    {k c M V : ℝ} (hk : 0 < k) (hc : 0 ≤ c) (hM : 0 ≤ M) (hV : 0 ≤ V)
    (hCube : 3 * V / (4 * Real.pi) + c * (Real.pi / k) ^ 3 ≤ M ^ 3) :
    c ^ (1 / 3 : ℝ) * Real.pi ≤ k * M := by
  have hScaled := mul_le_mul_of_nonneg_left
    (le_trans (le_add_of_nonneg_left (show 0 ≤ 3 * V / (4 * Real.pi) by positivity)) hCube)
    (show 0 ≤ k ^ 3 by positivity)
  have hScaleIdentity : k ^ 3 * (c * (Real.pi / k) ^ 3) = c * Real.pi ^ 3 := by
    field_simp [hk.ne']
  rw [hScaleIdentity, ← mul_pow] at hScaled
  have hRoot : (c ^ (1 / 3 : ℝ)) ^ (3 : ℕ) = c := by
    rw [← Real.rpow_natCast, ← Real.rpow_mul hc]
    norm_num
  have hCube' : (c ^ (1 / 3 : ℝ) * Real.pi) ^ 3 ≤ (k * M) ^ 3 := by
    rwa [mul_pow, hRoot]
  exact (pow_le_pow_iff_left₀ (by positivity) (by positivity) (by decide)).mp hCube'

/-- For matching physical fields, the outer equilibrium measure and actual
inner normal density satisfy the volume and frequency bounds. The
isocapacitary and spectral volume inequalities are explicit inputs. -/
theorem capacity_volume_obstruction_of_same_farField
    {k R c : ℝ} {d : UnitSphere3} {Di Do : Set Space3} {u v si so : Space3 → ℂ}
    {a : UnitSphere3 → ℂ} (hk : 0 < k) (hR : 0 ≤ R) (hc : 0 ≤ c)
    (hOpen : IsOpen Do) (hNest : closure Di ⊆ Do) (hFinite : volume Do ≠ ∞)
    (hConn : IsPreconnected (closure Do)ᶜ) (hTail : {x | R < ‖x‖} ⊆ (closure Do)ᶜ)
    (hAccessible : frontier Do ⊆ closure (closure Do)ᶜ)
    (hu : SoundSoftPlaneWaveField k d Di u si a) (hv : SoundSoftPlaneWaveField k d Do v so a)
    (μo : Measure (frontier Do)) [IsFiniteMeasure μo] (μi : Measure (frontier Di)) [SFinite μi]
    (g : frontier Di → ℂ)
    (hRep : ∀ x : frontier Do, si x = -(∫ y : frontier Di, acousticGreen k x y * g y ∂μi))
    (hEq : ∀ y : frontier Di, (∫ x : frontier Do, (dist (x : Space3) y)⁻¹ ∂μo) = 1)
    (hInt : Integrable (fun p : frontier Do × frontier Di => (dist (p.1 : Space3) p.2)⁻¹ *
      (‖g p.2‖ / (4 * Real.pi))) (μo.prod μi))
    (hCap : volume.real Do ≤ (4 * Real.pi / 3) * (μo.real univ) ^ 3)
    (hShell : c * (4 * Real.pi / 3) * (Real.pi / k) ^ 3 ≤
      volume.real (Do \ closure Di)) :
    let M := ∫ y, ‖g y‖ / (4 * Real.pi) ∂μi
    (3 * volume.real (closure Di) / (4 * Real.pi) + c * (Real.pi / k) ^ 3 ≤ M ^ 3) ∧
      c ^ (1 / 3 : ℝ) * Real.pi ≤ k * M := by
  dsimp only
  have hC : 0 ≤ μo.real univ := ENNReal.toReal_nonneg
  have hMass := equilibriumMass_le_innerPressure_of_same_farField hk hR hOpen hNest
    hConn hTail hAccessible hu hv μo μi g hRep hEq hInt
  have hCube := innerPressure_cube_lower_bound_of_capacity_volume hNest hFinite hC hMass
    hCap hShell
  exact ⟨hCube, wavenumber_mul_innerPressure_lower_bound hk hc (hC.trans hMass)
    ENNReal.toReal_nonneg hCube⟩

/-- A uniform low-frequency bound on the actual inner normal density gives one
frequency cutoff across all incident directions and all potential outer
obstacles. Matching outer obstacles that satisfy the volume hypotheses
contradict this strict inequality by `capacity_volume_obstruction_of_same_farField`. -/
theorem exists_lowWavenumber_uniform_innerPressure_below_threshold
    {Di : Set Space3} (μi : Measure (frontier Di)) (g : ℝ → UnitSphere3 → frontier Di → ℂ)
    {c : ℝ} (hc : 0 < c)
    (hBound : ∃ k₀ M₀ : ℝ, 0 < k₀ ∧ ∀ k, 0 < k → k < k₀ →
      ∀ d, (∫ y, ‖g k d y‖ / (4 * Real.pi) ∂μi) ≤ M₀) :
    ∃ ε : ℝ, 0 < ε ∧ ∀ k, 0 < k → k < ε →
      ∀ d, k * (∫ y, ‖g k d y‖ / (4 * Real.pi) ∂μi) <
        c ^ (1 / 3 : ℝ) * Real.pi := by
  obtain ⟨k₀, M₀, hk₀, hM₀⟩ := hBound
  have hPositive : 0 < c ^ (1 / 3 : ℝ) * Real.pi := by positivity
  have hMPositive : 0 < max M₀ 1 := zero_lt_one.trans_le (le_max_right _ _)
  refine ⟨min k₀ (c ^ (1 / 3 : ℝ) * Real.pi / max M₀ 1),
    lt_min hk₀ (div_pos hPositive hMPositive), ?_⟩
  intro k hk hε d
  have hSmall := hε.trans_le (min_le_left _ _)
  have hBelow := (lt_div_iff₀ hMPositive).mp (hε.trans_le (min_le_right _ _))
  exact (mul_le_mul_of_nonneg_left ((hM₀ k hk hSmall d).trans (le_max_left _ _)) hk.le).trans_lt
    hBelow

/-- The pressure bound excludes every candidate in any family for which
matching implies the capacity-volume threshold. The family can contain
outer obstacles of arbitrary size, and the cutoff is independent of both
the candidate and the incident direction. -/
theorem exists_lowWavenumber_no_matching_of_uniform_innerPressure_bound
    {Outer : Type*} {Di : Set Space3} (μi : Measure (frontier Di))
    (g : ℝ → UnitSphere3 → frontier Di → ℂ) (Matches : ℝ → UnitSphere3 → Outer → Prop)
    {c : ℝ} (hc : 0 < c)
    (hBound : ∃ k₀ M₀ : ℝ, 0 < k₀ ∧ ∀ k, 0 < k → k < k₀ →
      ∀ d, (∫ y, ‖g k d y‖ / (4 * Real.pi) ∂μi) ≤ M₀)
    (hNecessary : ∀ k d outer, 0 < k → Matches k d outer →
      c ^ (1 / 3 : ℝ) * Real.pi ≤ k * (∫ y, ‖g k d y‖ / (4 * Real.pi) ∂μi)) :
    ∃ ε : ℝ, 0 < ε ∧ ∀ k, 0 < k → k < ε → ∀ d outer, ¬ Matches k d outer := by
  obtain ⟨ε, hε, hBelow⟩ :=
    exists_lowWavenumber_uniform_innerPressure_below_threshold μi g hc hBound
  exact ⟨ε, hε, fun k hk hSmall d outer hMatch =>
    (not_le.mpr (hBelow k hk hSmall d)) (hNecessary k d outer hk hMatch)⟩

end InverseScattering
