module

public import InverseScattering.ShellMatching
public import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.Tactic.Ring

/-! # Bounding the capacity of a matching obstacle by the inner Neumann data -/

public section

open MeasureTheory Set
open scoped ENNReal

set_option autoImplicit false

namespace InverseScattering

/-- Outgoing three-dimensional Green kernel at distinct source and target points. -/
@[expose] noncomputable def acousticGreen (k : ℝ) (x y : Space3) : ℂ :=
  Complex.exp ((k * dist x y : ℝ) * Complex.I) / ((4 * Real.pi * dist x y : ℝ) : ℂ)

private theorem norm_acousticGreen_mul (k : ℝ) (x y : Space3) (g : ℂ) :
    ‖acousticGreen k x y * g‖ = (dist x y)⁻¹ * (‖g‖ / (4 * Real.pi)) := by
  simp only [acousticGreen, norm_mul, norm_div, Complex.norm_exp_ofReal_mul_I, Complex.norm_real,
    Real.norm_of_nonneg (show 0 ≤ 4 * Real.pi * dist x y by positivity)]
  rw [one_div, mul_inv_rev, div_eq_mul_inv]
  ring

/-- On a zero of the total plane-wave field, the positive Newtonian potential
of the absolute inner normal density is at least one. The acoustic layer
representation is an explicit input. -/
theorem one_le_chargePotential_of_total_zero {Y : Type*} [MeasurableSpace Y]
    (μ : Measure Y) (source : Y → Space3) (g : Y → ℂ) {s : Space3 → ℂ}
    {d x : Space3} {k : ℝ}
    (hRep : s x = -(∫ y, acousticGreen k x (source y) * g y ∂μ))
    (hz : planeWave k d x + s x = 0) :
    1 ≤ ∫ y, (dist x (source y))⁻¹ * (‖g y‖ / (4 * Real.pi)) ∂μ := by
  have h := norm_integral_le_integral_norm (μ := μ) (fun y => acousticGreen k x (source y) * g y)
  have he : planeWave k d x = ∫ y, acousticGreen k x (source y) * g y ∂μ := by
    exact sub_eq_zero.mp (by simpa only [hRep, ← sub_eq_add_neg] using hz)
  simpa only [← he, norm_planeWave, norm_acousticGreen_mul] using h

/-- The outer equilibrium measure is normalized so that the integral of
1/distance is one on the inner sources. Its total mass then has the units
of length and equals R for the ball of radius R. Fubini gives a bound using
only the actual inner density, with no dimension assumption on shell modes. -/
theorem equilibriumMass_le_innerPressure_of_total_zero
    {X Y : Type*} [MeasurableSpace X] [MeasurableSpace Y]
    (μo : Measure X) [IsFiniteMeasure μo] (μi : Measure Y) [SFinite μi]
    (outer : X → Space3) (inner : Y → Space3) (g : Y → ℂ)
    {s : Space3 → ℂ} {k : ℝ} {d : Space3}
    (hRep : ∀ x, s (outer x) = -(∫ y, acousticGreen k (outer x) (inner y) * g y ∂μi))
    (hZero : ∀ x, planeWave k d (outer x) + s (outer x) = 0)
    (hEquilibrium : ∀ y, (∫ x, (dist (outer x) (inner y))⁻¹ ∂μo) = 1)
    (hInt : Integrable (fun p : X × Y => (dist (outer p.1) (inner p.2))⁻¹ *
      (‖g p.2‖ / (4 * Real.pi))) (μo.prod μi)) :
    μo.real univ ≤ ∫ y, ‖g y‖ / (4 * Real.pi) ∂μi := by
  let K (x : X) (y : Y) := (dist (outer x) (inner y))⁻¹ * (‖g y‖ / (4 * Real.pi))
  have hKi : Integrable (Function.uncurry K) (μo.prod μi) := hInt
  calc
    μo.real univ = ∫ _ : X, (1 : ℝ) ∂μo := by simp
    _ ≤ ∫ x, (∫ y, K x y ∂μi) ∂μo := integral_mono (integrable_const 1) hKi.integral_prod_left
      (fun x => one_le_chargePotential_of_total_zero μi inner g (hRep x) (hZero x))
    _ = ∫ y, (∫ x, K x y ∂μo) ∂μi := integral_integral_swap hKi
    _ = ∫ y, ‖g y‖ / (4 * Real.pi) ∂μi := by
      apply integral_congr_ae
      filter_upwards with y
      simp only [K, integral_mul_const, hEquilibrium, one_mul]

/-- End-to-end necessary bound for nested physical fields with the same
amplitude. The boundary single-layer formula and the equilibrium-potential
identity are the two potential-theoretic inputs. -/
theorem equilibriumMass_le_innerPressure_of_same_farField
    {k R : ℝ} {d : UnitSphere3} {Di Do : Set Space3} {u v si so : Space3 → ℂ}
    {a : UnitSphere3 → ℂ} (hk : 0 < k) (hR : 0 ≤ R)
    (hOpen : IsOpen Do) (hNest : closure Di ⊆ Do)
    (hConn : IsPreconnected (closure Do)ᶜ) (hTail : {x | R < ‖x‖} ⊆ (closure Do)ᶜ)
    (hAccessible : frontier Do ⊆ closure (closure Do)ᶜ)
    (hu : SoundSoftPlaneWaveField k d Di u si a) (hv : SoundSoftPlaneWaveField k d Do v so a)
    (μo : Measure (frontier Do)) [IsFiniteMeasure μo] (μi : Measure (frontier Di)) [SFinite μi]
    (g : frontier Di → ℂ)
    (hRep : ∀ x : frontier Do, si x = -(∫ y : frontier Di, acousticGreen k x y * g y ∂μi))
    (hEq : ∀ y : frontier Di, (∫ x : frontier Do, (dist (x : Space3) y)⁻¹ ∂μo) = 1)
    (hInt : Integrable (fun p : frontier Do × frontier Di => (dist (p.1 : Space3) p.2)⁻¹ *
      (‖g p.2‖ / (4 * Real.pi))) (μo.prod μi)) :
    μo.real univ ≤ ∫ y, ‖g y‖ / (4 * Real.pi) ∂μi := by
  have hz := outer_zeroBoundary_of_same_farField hk hR hOpen (subset_closure.trans hNest)
    hConn hTail hAccessible hu hv
  refine equilibriumMass_le_innerPressure_of_total_zero (d := (d : Space3)) μo μi
    Subtype.val Subtype.val g hRep ?_ hEq hInt
  intro x
  exact (hu.decomposition (outer_frontier_subset_inner_exterior hOpen hNest x.property)).symm.trans
    (hz x.property)

end InverseScattering
