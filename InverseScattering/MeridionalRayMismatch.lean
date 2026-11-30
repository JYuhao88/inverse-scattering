module

public import InverseScattering.FarZone
public import InverseScattering.PositiveOrbitPolynomial
public import InverseScattering.ShellMatching
import Mathlib.Tactic.Linarith

/-! # A meridional monodromy test for distinct physical far fields -/

public section

open Filter Set Topology

set_option autoImplicit false

namespace InverseScattering

/-- An affine unit ray eventually lies in the nonvanishing region of a
physical plane-wave total field, regardless of its initial point. -/
theorem SoundSoftPlaneWaveField.eventually_ne_zero_on_unit_affine_ray
    {k R : ℝ} {d e : UnitSphere3} {D : Set Space3} {u s : Space3 → ℂ}
    {a : UnitSphere3 → ℂ} (hu : SoundSoftPlaneWaveField k d D u s a)
    (hTail : {x | R < ‖x‖} ⊆ (closure D)ᶜ) (p : Space3) :
    ∀ᶠ t : ℝ in atTop, u (normalRay p (e : Space3) t) ≠ 0 := by
  have hPlane : Continuous (planeWave k (d : Space3)) := by
    unfold planeWave
    fun_prop
  have hs : ContinuousOn s {x | R < ‖x‖} :=
    ((hu.equation.continuousOn.mono hTail).sub hPlane.continuousOn).congr fun x hx => by
      change s x = u x - planeWave k d x
      have h : u x = planeWave k d x + s x := hu.decomposition (hTail hx)
      rw [h, add_sub_cancel_left]
  obtain ⟨B, hB, hFar⟩ := hu.farField.exists_farZone_total_norm_ge_half hs d
  filter_upwards [eventually_gt_atTop (max 0 (B + ‖p‖))] with t ht
  have ht₀ : 0 ≤ t := (le_max_left 0 _).trans ht.le
  have hle : t ≤ ‖normalRay p (e : Space3) t‖ + ‖p‖ := by
    have hb := norm_sub_le (normalRay p (e : Space3) t) p
    rwa [normalRay, add_sub_cancel_left, norm_radialPoint t ht₀ e] at hb
  have hLarge : B < ‖normalRay p (e : Space3) t‖ := by
    linarith [(le_max_right 0 (B + ‖p‖)).trans_lt ht]
  have hDec := hu.decomposition (hTail (((le_max_left R 1).trans hB).trans_lt hLarge))
  change u (normalRay p (e : Space3) t) = _ + _ at hDec
  have hhalf := hFar _ hLarge.le
  rw [← hDec] at hhalf
  exact norm_pos_iff.mp (by linarith)

/-- A holomorphic disk extension that vanishes on the positive two-term
orbit gives a whole interval of zeros on its real-analytic ray restriction.
The identity theorem extends these zeros to the entire ray. -/
theorem eqOn_zero_ray_of_positive_two_term_irrational_orbit
    {g : ℝ → ℂ} {f : ℂ → ℂ} {c t₀ r a b β : ℝ} {center z₀ : ℂ} {m l : ℕ}
    (hg : AnalyticOnNhd ℝ g (Ioi c)) (ht₀ : c < t₀)
    (hf : AnalyticOnNhd ℂ f (Metric.ball center r))
    (htDisk : (t₀ : ℂ) ∈ Metric.ball center r)
    (hAgree : (fun t : ℝ => f t) =ᶠ[𝓝 t₀] g)
    (ha : 0 < a) (hb : 0 < b) (hm : 0 < m) (hβ : Irrational β)
    (hRadius : dist z₀ center + (a + b) < r)
    (hZeros : ∀ n : ℕ, f (z₀ + ((a : ℂ) * (radialMonodromyMultiplier β ^ n) ^ m +
      (b : ℂ) * (radialMonodromyMultiplier β ^ n) ^ l)) = 0) :
    EqOn g 0 (Ioi c) := by
  have hDiskZero := eqOn_zero_of_positive_two_term_irrational_orbit hf ha hb hm hβ hRadius hZeros
  have hNear : ∀ᶠ t : ℝ in 𝓝 t₀, (t : ℂ) ∈ Metric.ball center r :=
    Complex.continuous_ofReal.continuousAt.eventually (Metric.isOpen_ball.mem_nhds htDisk)
  refine hg.eqOn_zero_of_preconnected_of_eventuallyEq_zero isPreconnected_Ioi ht₀ ?_
  filter_upwards [hNear, hAgree] with t ht hEq
  exact hEq.symm.trans (hDiskZero ht)

/-- Equality of the two physical far fields forces the inner field to vanish
on the accessible outer wall. If the continued outer wall transports those
zeros around the given two-term orbit, the inner field must vanish on the
whole escaping ray, contrary to its physical far-zone amplitude.

Here `hOrbit` is the geometric monodromy input. The local complex disk,
agreement with the real ray, and analyticity of that ray are separate
continuation hypotheses. -/
theorem farField_ne_of_outer_wall_positive_two_term_irrational_orbit
    {k R : ℝ} {d e : UnitSphere3} {Di Do : Set Space3} {u v si so : Space3 → ℂ}
    {ai ao : UnitSphere3 → ℂ}
    (hk : 0 < k) (hR : 0 ≤ R) (hOpen : IsOpen Do) (hInclude : Di ⊆ Do)
    (hConn : IsPreconnected (closure Do)ᶜ) (hTail : {x | R < ‖x‖} ⊆ (closure Do)ᶜ)
    (hAccessible : frontier Do ⊆ closure (closure Do)ᶜ)
    (hu : SoundSoftPlaneWaveField k d Di u si ai)
    (hv : SoundSoftPlaneWaveField k d Do v so ao)
    {p : Space3} {f : ℂ → ℂ} {c t₀ r a b β : ℝ} {center z₀ : ℂ} {m l : ℕ}
    (hg : AnalyticOnNhd ℝ (u ∘ normalRay p (e : Space3)) (Ioi c)) (ht₀ : c < t₀)
    (hf : AnalyticOnNhd ℂ f (Metric.ball center r))
    (htDisk : (t₀ : ℂ) ∈ Metric.ball center r)
    (hAgree : (fun t : ℝ => f t) =ᶠ[𝓝 t₀] u ∘ normalRay p (e : Space3))
    (ha : 0 < a) (hb : 0 < b) (hm : 0 < m) (hβ : Irrational β)
    (hRadius : dist z₀ center + (a + b) < r)
    (hOrbit : EqOn u 0 (frontier Do) → ∀ n : ℕ,
      f (z₀ + ((a : ℂ) * (radialMonodromyMultiplier β ^ n) ^ m +
        (b : ℂ) * (radialMonodromyMultiplier β ^ n) ^ l)) = 0) :
    ai ≠ ao := by
  intro he
  subst ao
  have hWall := outer_zeroBoundary_of_same_farField hk hR hOpen hInclude
    hConn hTail hAccessible hu hv
  have hZero := eqOn_zero_ray_of_positive_two_term_irrational_orbit
    hg ht₀ hf htDisk hAgree ha hb hm hβ hRadius (hOrbit hWall)
  have hTailInner := hTail.trans (compl_subset_compl.mpr (closure_mono hInclude))
  have hFar := hu.eventually_ne_zero_on_unit_affine_ray (e := e) hTailInner p
  obtain ⟨t, ht, hNt⟩ := ((eventually_gt_atTop c).and hFar).exists
  exact hNt (hZero ht)

end InverseScattering
