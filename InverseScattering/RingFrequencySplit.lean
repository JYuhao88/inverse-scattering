module

public import InverseScattering.ShellMatching
public import Mathlib.MeasureTheory.Integral.Bochner.Basic
public import Mathlib.Analysis.Real.Sqrt
public import Mathlib.Analysis.Complex.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Frequency bounds with one major-radius threshold -/

public section

set_option autoImplicit false

namespace InverseScattering

open Set MeasureTheory

/-- When the major radius dominates the fourth power of the frequency,
the expanding-band comparison error is at most a constant over the frequency. -/
theorem ringPlanarError_le_inv {R k : ℝ} (hk : 0 < k) (h : k ^ 4 ≤ R) :
    k / Real.sqrt R ≤ 1 / k := by
  have hsq : k ^ 2 ≤ Real.sqrt R := by
    calc
      k ^ 2 = Real.sqrt ((k ^ 2) ^ 2) := (Real.sqrt_sq (sq_nonneg k)).symm
      _ ≤ Real.sqrt R := Real.sqrt_le_sqrt (by nlinarith only [h])
  have hroot : 0 < Real.sqrt R := lt_of_lt_of_le (by positivity : 0 < k ^ 2) hsq
  apply (div_le_div_iff₀ hroot hk).2
  nlinarith only [hsq]

/-- Fifteen tangential integrations absorb the full cubic cost in the
major radius on the other side of the switch. -/
theorem ringRadiationError_le_inv {R k : ℝ} (hR : 0 ≤ R) (hk : 0 < k)
    (h : R ≤ k ^ 4) : R ^ 3 * k ^ 2 / k ^ 15 ≤ 1 / k := by
  have h3 : R ^ 3 ≤ (k ^ 4) ^ 3 := by gcongr
  apply (div_le_div_iff₀ (by positivity) hk).2
  calc
    R ^ 3 * k ^ 2 * k ≤ (k ^ 4) ^ 3 * k ^ 2 * k := by gcongr
    _ = 1 * k ^ 15 := by ring

/-- With a combined-field inverse available up to a linear fraction of
the major radius, six integrations suffice beyond that range. -/
theorem ringLinearRadiationError {R k A : ℝ} (hk : 0 < k) (hR : 0 ≤ R)
    (h : R ≤ A * k) : R ^ 3 * k ^ 2 / k ^ 6 ≤ A ^ 3 / k := by
  have h3 : R ^ 3 ≤ (A * k) ^ 3 := by gcongr
  apply (div_le_div_iff₀ (by positivity) hk).2
  calc
    R ^ 3 * k ^ 2 * k ≤ (A * k) ^ 3 * k ^ 2 * k := by gcongr
    _ = A ^ 3 * k ^ 6 := by ring

/-- Glue the planar and three-dimensional estimates before choosing the
frequency threshold. The planar physical test may itself differ from one. -/
theorem ringPatch_uniformError {R k C E planar radiation : ℝ}
    (hR : 0 ≤ R) (hk : 0 < k) (hC : 0 ≤ C)
    (hlow : k ^ 4 ≤ R → E ≤ planar + C * (k / Real.sqrt R))
    (hhigh : R ≤ k ^ 4 → E ≤ radiation * (R ^ 3 * k ^ 2 / k ^ 15))
    (hrad : 0 ≤ radiation) :
    E ≤ max (planar + C * (1 / k)) (radiation * (1 / k)) := by
  rcases le_total (k ^ 4) R with h | h
  · apply le_trans (hlow h)
    apply le_trans _ (le_max_left _ _)
    exact add_le_add_right (mul_le_mul_of_nonneg_left (ringPlanarError_le_inv hk h) hC) planar
  · apply le_trans (hhigh h)
    apply le_trans _ (le_max_right _ _)
    exact mul_le_mul_of_nonneg_left (ringRadiationError_le_inv hR hk h) hrad

/-- A normalized average within unit distance of one cannot come from a
vanishing total trace. The patch can depend on the tested geometry. -/
theorem ringPatch_excludes_zero {J : ℂ} (h : ‖J - 1‖ < 1) : J ≠ 0 := by
  rintro rfl
  simp at h

/-- A weighted test of the actual inner total field on one outer patch rules
out equality of the physical far fields. Only the nonzero weight needs
to be supported on the boundary, so charts can use arbitrary extensions. -/
theorem distinct_farFields_of_ringPatch
    {k R : ℝ} {d : UnitSphere3} {Di Do : Set Space3} {u v si so : Space3 → ℂ}
    {ai ao : UnitSphere3 → ℂ} {patch : ℝ → Space3} {weight : ℝ → ℂ}
    (hk : 0 < k) (hR : 0 ≤ R) (hOpen : IsOpen Do) (hInclude : Di ⊆ Do)
    (hConn : IsPreconnected (closure Do)ᶜ) (hTail : {x | R < ‖x‖} ⊆ (closure Do)ᶜ)
    (hAccessible : frontier Do ⊆ closure (closure Do)ᶜ)
    (hu : SoundSoftPlaneWaveField k d Di u si ai) (hv : SoundSoftPlaneWaveField k d Do v so ao)
    (hpatch : ∀ z, weight z ≠ 0 → patch z ∈ frontier Do)
    (havg : ‖(∫ z, weight z * u (patch z)) - 1‖ < 1) : ai ≠ ao := by
  rintro rfl
  have hzero := outer_zeroBoundary_of_same_farField hk hR hOpen hInclude hConn hTail
    hAccessible hu hv
  have hfun : (fun z => weight z * u (patch z)) = 0 := by
    funext z
    by_cases hz : weight z = 0
    · simp [hz]
    · simp [hzero (hpatch z hz)]
  exact ringPatch_excludes_zero havg (by rw [hfun]; simp)

end InverseScattering
