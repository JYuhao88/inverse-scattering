module

public import InverseScattering.EscapeRay
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Topology.MetricSpace.Lipschitz

/-! # A geometric-optics amplitude estimate on an upstream ray -/

public section

open Set
open scoped NNReal

set_option autoImplicit false

namespace InverseScattering

/-- Leading demodulated amplitude with positive spreading coefficient. -/
@[expose] noncomputable def reciprocalRayAmplitude (α t : ℝ) : ℂ :=
  ((-(1 + α * t)⁻¹ : ℝ) : ℂ)

@[simp]
theorem reciprocalRayAmplitude_zero (α : ℝ) : reciprocalRayAmplitude α 0 = -1 := by
  simp [reciprocalRayAmplitude]

theorem norm_reciprocalRayAmplitude {α t : ℝ} (hα : 0 ≤ α) (ht : 0 ≤ t) :
    ‖reciprocalRayAmplitude α t‖ = 1 / (1 + α * t) := by
  have hDen : 0 < 1 + α * t := by positivity
  rw [reciprocalRayAmplitude, Complex.norm_real, norm_neg, Real.norm_eq_abs,
    abs_of_pos (inv_pos.mpr hDen), one_div]

/-- Leading profile for possibly unequal spreading coefficients in the
two principal directions. -/
@[expose] noncomputable def curvatureRayAmplitude (a b t : ℝ) : ℂ :=
  ((-(Real.sqrt ((1 + a * t) * (1 + b * t)))⁻¹ : ℝ) : ℂ)

@[simp]
theorem curvatureRayAmplitude_zero (a b : ℝ) : curvatureRayAmplitude a b 0 = -1 := by
  simp [curvatureRayAmplitude]

/-- A lower bound on both spreading coefficients gives the reciprocal envelope. -/
theorem norm_curvatureRayAmplitude_le {α a b t : ℝ} (hα : 0 ≤ α)
    (ha : α ≤ a) (hb : α ≤ b) (ht : 0 ≤ t) :
    ‖curvatureRayAmplitude a b t‖ ≤ 1 / (1 + α * t) := by
  have hDen : 0 < 1 + α * t := by positivity
  have hLeft : 1 + α * t ≤ 1 + a * t :=
    add_le_add_right (mul_le_mul_of_nonneg_right ha ht) 1
  have hRight : 1 + α * t ≤ 1 + b * t :=
    add_le_add_right (mul_le_mul_of_nonneg_right hb ht) 1
  have hProd : 0 ≤ (1 + a * t) * (1 + b * t) :=
    mul_nonneg (hDen.le.trans hLeft) (hDen.le.trans hRight)
  have hSqrt : 1 + α * t ≤ Real.sqrt ((1 + a * t) * (1 + b * t)) :=
    (Real.le_sqrt hDen.le hProd).mpr (by
      rw [pow_two]
      exact mul_le_mul hLeft hRight hDen.le (hDen.le.trans hLeft))
  rw [curvatureRayAmplitude, Complex.norm_real, norm_neg, Real.norm_eq_abs,
    abs_of_pos (inv_pos.mpr (hDen.trans_le hSqrt)), ← one_div]
  exact one_div_le_one_div_of_le hDen hSqrt

/-- The endpoint cancellation and local Lipschitz estimate control the error to first
order at the wall. The separate uniform estimate suffices beyond unit distance. -/
theorem upstreamAmplitude_margin {α : ℝ} (hα : 0 < α)
    {ε : ℝ≥0} {B L : ℝ → ℂ} (hB : B 0 = L 0)
    (hLead : ∀ t > 0, ‖L t‖ ≤ 1 / (1 + α * t))
    (hLocal : LipschitzOnWith ε (fun t => B t - L t) (Icc 0 1))
    (hFar : ∀ t ≥ 1, ‖B t - L t‖ ≤ (ε : ℝ))
    {t : ℝ} (ht : 0 < t) :
    (α / (1 + α) - (ε : ℝ)) * min t 1 ≤ 1 - ‖B t‖ := by
  have hDen : 0 < 1 + α * t := by positivity
  have hTriangle : ‖B t‖ ≤ ‖L t‖ + ‖B t - L t‖ := by
    calc
      ‖B t‖ = ‖L t + (B t - L t)‖ := by
        congr 1
        abel
      _ ≤ _ := norm_add_le _ _
  by_cases hSmall : t ≤ 1
  · have hLip := hLocal.dist_le_mul t (show t ∈ Icc (0 : ℝ) 1 from ⟨ht.le, hSmall⟩)
        0 (show (0 : ℝ) ∈ Icc (0 : ℝ) 1 from ⟨le_rfl, zero_le_one⟩)
    have hErr : ‖B t - L t‖ ≤ (ε : ℝ) * t := by
      simpa [dist_eq_norm, hB, Real.norm_of_nonneg ht.le] using hLip
    have hFrac : α / (1 + α) ≤ α / (1 + α * t) :=
      div_le_div_of_nonneg_left hα.le hDen (by nlinarith)
    have hGap : α / (1 + α * t) * t = 1 - 1 / (1 + α * t) := by
      field_simp
      ring
    have hProd := mul_le_mul_of_nonneg_right hFrac ht.le
    rw [min_eq_left hSmall, sub_mul]
    rw [hGap] at hProd
    linarith only [hTriangle, hLead t ht, hErr, hProd]
  · have hLarge : 1 ≤ t := (lt_of_not_ge hSmall).le
    have hFrac : 1 / (1 + α * t) ≤ 1 / (1 + α) :=
      div_le_div_of_nonneg_left zero_le_one (by positivity) (by nlinarith)
    have hGap : α / (1 + α) = 1 - 1 / (1 + α) := by
      field_simp
      ring
    rw [min_eq_right hLarge, mul_one, hGap]
    linarith only [hTriangle, hLead t ht, hFar t hLarge, hFrac]

theorem norm_lt_one_of_upstreamAmplitude_error {α : ℝ} (hα : 0 < α)
    {ε : ℝ≥0} (hε : (ε : ℝ) < α / (1 + α))
    {B L : ℝ → ℂ} (hB : B 0 = L 0)
    (hLead : ∀ t > 0, ‖L t‖ ≤ 1 / (1 + α * t))
    (hLocal : LipschitzOnWith ε (fun t => B t - L t) (Icc 0 1))
    (hFar : ∀ t ≥ 1, ‖B t - L t‖ ≤ (ε : ℝ))
    {t : ℝ} (ht : 0 < t) : ‖B t‖ < 1 := by
  have hPos : 0 < (α / (1 + α) - (ε : ℝ)) * min t 1 :=
    mul_pos (sub_pos.mpr hε) (lt_min ht zero_lt_one)
  exact sub_pos.mp (hPos.trans_le (upstreamAmplitude_margin hα hB hLead hLocal hFar ht))

/-- The reflected phase along the upstream ray from the point `p`.
At the wall it agrees with the incident phase, and then advances by `k * t`. -/
@[expose] noncomputable def upstreamReflectedPhase (k : ℝ) (d : UnitSphere3)
    (p : Space3) (t : ℝ) : ℂ :=
  planeWave k d p * Complex.exp ((k * t : ℝ) * Complex.I)

@[simp]
theorem norm_upstreamReflectedPhase (k : ℝ) (d : UnitSphere3) (p : Space3) (t : ℝ) :
    ‖upstreamReflectedPhase k d p t‖ = 1 := by
  rw [upstreamReflectedPhase, norm_mul, norm_planeWave, Complex.norm_exp_ofReal_mul_I, mul_one]

/-- Extend the scattered field to the wall as total minus incident, then
remove the reflected phase. The physical upstream direction is opposite
to the incidence direction. -/
@[expose] noncomputable def upstreamDemodulatedAmplitude (k : ℝ) (d e : UnitSphere3)
    (p : Space3) (u : Space3 → ℂ) (t : ℝ) : ℂ :=
  (u (normalRay p e t) - planeWave k d (normalRay p e t)) / upstreamReflectedPhase k d p t

theorem upstreamDemodulatedAmplitude_zero
    {k : ℝ} {d e : UnitSphere3} {D : Set Space3} {u s : Space3 → ℂ}
    {a : UnitSphere3 → ℂ} (hu : SoundSoftPlaneWaveField k d D u s a)
    {p : Space3} (hp : p ∈ frontier D) :
    upstreamDemodulatedAmplitude k d e p u 0 = -1 := by
  have hPlane : planeWave k d p ≠ 0 := norm_ne_zero_iff.mp (by simp)
  have hpZero : u p = 0 := hu.zeroBoundary hp
  simp [upstreamDemodulatedAmplitude, upstreamReflectedPhase, normalRay, hpZero, hPlane]

theorem upstreamDemodulatedAmplitude_eq_scattered_div_reflectedPhase
    {k : ℝ} {d e : UnitSphere3} {D : Set Space3} {u s : Space3 → ℂ}
    {a : UnitSphere3 → ℂ} (hu : SoundSoftPlaneWaveField k d D u s a)
    {p : Space3} {t : ℝ} (hx : normalRay p e t ∈ (closure D)ᶜ) :
    upstreamDemodulatedAmplitude k d e p u t = s (normalRay p e t) /
      upstreamReflectedPhase k d p t := by
  have hDec : u (normalRay p e t) =
      planeWave k d (normalRay p e t) + s (normalRay p e t) := hu.decomposition hx
  rw [upstreamDemodulatedAmplitude, hDec, add_sub_cancel_left]

theorem norm_upstreamDemodulatedAmplitude_eq_norm_scattered
    {k : ℝ} {d e : UnitSphere3} {D : Set Space3} {u s : Space3 → ℂ}
    {a : UnitSphere3 → ℂ} (hu : SoundSoftPlaneWaveField k d D u s a)
    {p : Space3} {t : ℝ} (hx : normalRay p e t ∈ (closure D)ᶜ) :
    ‖upstreamDemodulatedAmplitude k d e p u t‖ = ‖s (normalRay p e t)‖ := by
  rw [upstreamDemodulatedAmplitude_eq_scattered_div_reflectedPhase hu hx, norm_div,
    norm_upstreamReflectedPhase, div_one]

/-- Uniform bounds for any amplitude with the physical scattered modulus
exclude a match with a strictly enclosing obstacle at the given wavenumber. -/
theorem false_of_enclosing_match_of_rayAmplitude
    {k R α : ℝ} {ε : ℝ≥0} {d e : UnitSphere3} {Di Do : Set Space3}
    {u v si so : Space3 → ℂ} {a : UnitSphere3 → ℂ}
    (hk : 0 < k) (hR : 0 ≤ R) (hα : 0 < α) (hε : (ε : ℝ) < α / (1 + α))
    (hOpen : IsOpen Do) (hNest : closure Di ⊆ Do)
    (hConn : IsPreconnected (closure Do)ᶜ)
    (hTail : {x | R < ‖x‖} ⊆ (closure Do)ᶜ)
    (hAccessible : frontier Do ⊆ closure (closure Do)ᶜ)
    (hu : SoundSoftPlaneWaveField k d Di u si a)
    (hv : SoundSoftPlaneWaveField k d Do v so a)
    {p : Space3} (hp : p ∈ closure Di)
    {B L : ℝ → ℂ} (hB : B 0 = L 0)
    (hNorm : ∀ t > 0, normalRay p e t ∈ (closure Di)ᶜ → ‖B t‖ = ‖si (normalRay p e t)‖)
    (hLead : ∀ t > 0, ‖L t‖ ≤ 1 / (1 + α * t))
    (hLocal : LipschitzOnWith ε (fun t => B t - L t) (Icc 0 1))
    (hFar : ∀ t ≥ 1, ‖B t - L t‖ ≤ (ε : ℝ)) : False := by
  obtain ⟨t, ht, hfr, hz⟩ := exists_ray_zero_of_same_farField hk hR hOpen hNest
    hConn hTail hAccessible hu hv hp e
  have hx : normalRay p e t ∈ (closure Di)ᶜ := fun h =>
    (hOpen.frontier_eq ▸ hfr).2 (hNest h)
  have hDec : u (normalRay p e t) =
      planeWave k d (normalRay p e t) + si (normalRay p e t) := hu.decomposition hx
  have hSc : si (normalRay p e t) = -planeWave k d (normalRay p e t) := by
    linear_combination hz - hDec
  have hLt := norm_lt_one_of_upstreamAmplitude_error hα hε hB hLead hLocal hFar ht
  rw [hNorm t ht hx, hSc, norm_neg, norm_planeWave] at hLt
  exact lt_irrefl _ hLt

/-- Physical form for the reflected-phase amplitude. A general leading
profile is permitted when its modulus has the reciprocal upper bound. -/
theorem false_of_enclosing_match_of_upstreamAmplitude
    {k R α : ℝ} {ε : ℝ≥0} {d e : UnitSphere3} {Di Do : Set Space3}
    {u v si so : Space3 → ℂ} {a : UnitSphere3 → ℂ}
    (hk : 0 < k) (hR : 0 ≤ R) (hα : 0 < α) (hε : (ε : ℝ) < α / (1 + α))
    (hOpen : IsOpen Do) (hNest : closure Di ⊆ Do)
    (hConn : IsPreconnected (closure Do)ᶜ)
    (hTail : {x | R < ‖x‖} ⊆ (closure Do)ᶜ)
    (hAccessible : frontier Do ⊆ closure (closure Do)ᶜ)
    (hu : SoundSoftPlaneWaveField k d Di u si a)
    (hv : SoundSoftPlaneWaveField k d Do v so a)
    {p : Space3} (hp : p ∈ frontier Di)
    {L : ℝ → ℂ} (hL0 : L 0 = -1)
    (hLead : ∀ t > 0, ‖L t‖ ≤ 1 / (1 + α * t))
    (hLocal : LipschitzOnWith ε (fun t => upstreamDemodulatedAmplitude k d e p u t - L t)
      (Icc 0 1))
    (hFar : ∀ t ≥ 1, ‖upstreamDemodulatedAmplitude k d e p u t - L t‖ ≤ (ε : ℝ)) :
    False :=
  false_of_enclosing_match_of_rayAmplitude hk hR hα hε hOpen hNest hConn hTail
    hAccessible hu hv (frontier_subset_closure hp)
    ((upstreamDemodulatedAmplitude_zero hu hp).trans hL0.symm)
    (fun _ _ hx => norm_upstreamDemodulatedAmplitude_eq_norm_scattered hu hx) hLead hLocal hFar

end InverseScattering
