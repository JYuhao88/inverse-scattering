module

public import InverseScattering.PlaneWaveExterior
public import Mathlib.MeasureTheory.Measure.CharacteristicFunction.Basic
public import Mathlib.Analysis.InnerProductSpace.Symmetric
import Mathlib.Tactic.LinearCombination

/-! # Herglotz incidence, uniqueness of angular measures and ellipsoid reciprocity -/

public section

open MeasureTheory
open scoped InnerProductSpace ComplexConjugate

set_option autoImplicit false

namespace InverseScattering

/-- The entire incident wave of a finite positive angular measure. Complex
angular charges can be written as two differences of positive measures. -/
@[expose] noncomputable def angularMeasureWave (k : ℝ) (μ : Measure UnitSphere3) (x : Space3) : ℂ :=
  ∫ ω : UnitSphere3, planeWave k ω x ∂μ

theorem angularMeasureWave_eq_charFun (k : ℝ) (μ : Measure UnitSphere3) (x : Space3) :
    angularMeasureWave k μ x = charFun (μ.map (Subtype.val : UnitSphere3 → Space3)) (k • x) := by
  rw [charFun_apply, integral_map measurable_subtype_coe.aemeasurable (by fun_prop)]
  simp [angularMeasureWave, planeWave, real_inner_smul_right]

/-- Equality on the whole of real space recovers a finite angular measure,
including purely atomic measures, at any nonzero wavenumber. -/
theorem angularMeasure_eq_of_wave_eq {k : ℝ} (hk : k ≠ 0)
    {μ ν : Measure UnitSphere3} [IsFiniteMeasure μ] [IsFiniteMeasure ν]
    (h : ∀ x, angularMeasureWave k μ x = angularMeasureWave k ν x) : μ = ν := by
  apply (MeasurableEmbedding.subtype_coe (Metric.isClosed_sphere (x := (0 : Space3)) (ε := 1)).measurableSet).map_injective
  apply Measure.ext_of_charFun
  funext x
  simpa only [angularMeasureWave_eq_charFun, smul_smul, mul_inv_cancel₀ hk, one_smul]
    using h (k⁻¹ • x)

/-- Fourier uniqueness for a complex angular charge written in real and
imaginary Jordan components, without a density with respect to sphere area. -/
theorem angularMeasure_pairs_eq_of_complex_wave_zero {k : ℝ} (hk : k ≠ 0)
    {μ ν σ τ : Measure UnitSphere3} [IsFiniteMeasure μ] [IsFiniteMeasure ν]
    [IsFiniteMeasure σ] [IsFiniteMeasure τ]
    (h : ∀ x, (angularMeasureWave k μ x - angularMeasureWave k ν x) +
      Complex.I * (angularMeasureWave k σ x - angularMeasureWave k τ x) = 0) :
    μ = ν ∧ σ = τ := by
  have hneg (m : Measure UnitSphere3) (x : Space3) :
      angularMeasureWave k m (-x) = conj (angularMeasureWave k m x) := by
    simp only [angularMeasureWave_eq_charFun, smul_neg, charFun_neg]
  have both (x : Space3) : angularMeasureWave k μ x = angularMeasureWave k ν x ∧
      angularMeasureWave k σ x = angularMeasureWave k τ x := by
    have hminus := congrArg (fun z : ℂ => conj z) (h (-x))
    simp only [hneg, map_add, map_sub, map_mul, Complex.conj_I, RingHomCompTriple.comp_apply,
      RingHom.id_apply, map_zero] at hminus
    have hre : (2 : ℂ) * (angularMeasureWave k μ x - angularMeasureWave k ν x) = 0 := by
      linear_combination h x + hminus
    have him : (2 * Complex.I) * (angularMeasureWave k σ x - angularMeasureWave k τ x) = 0 := by
      linear_combination h x - hminus
    exact ⟨sub_eq_zero.mp ((mul_eq_zero.mp hre).resolve_left (by norm_num)),
      sub_eq_zero.mp ((mul_eq_zero.mp him).resolve_left (mul_ne_zero (by norm_num) Complex.I_ne_zero))⟩
  exact ⟨angularMeasure_eq_of_wave_eq hk (fun x => (both x).1),
    angularMeasure_eq_of_wave_eq hk (fun x => (both x).2)⟩

/-- On a wall parametrized by a real symmetric linear map, the plane-wave
kernel interchanges the direction and the boundary parameter. -/
theorem planeWave_symmetric_wall (k : ℝ) (M : Space3 →ₗ[ℝ] Space3) (hM : M.IsSymmetric)
    (d ω : Space3) : planeWave k ω (M d) = planeWave k d (M ω) := by
  simp only [planeWave, ← hM ω d, real_inner_comm (M ω) d]

/-- The Green orthogonality of a pulled-back boundary density gives zero
Dirichlet values of the Herglotz wave on the same ellipsoid. -/
theorem ellipsoid_herglotz_trace_zero_of_green (k : ℝ) (M : Space3 →ₗ[ℝ] Space3)
    (hM : M.IsSymmetric) (g : UnitSphere3 → ℂ)
    (hGreen : ∀ d : UnitSphere3, (∫ ω : UnitSphere3, planeWave k d (M ω) * g ω
      ∂(volume : Measure Space3).toSphere) = 0) (d : UnitSphere3) :
    (∫ ω : UnitSphere3, planeWave k ω (M d) * g ω ∂(volume : Measure Space3).toSphere) = 0 := by
  simpa only [fun ω : UnitSphere3 => planeWave_symmetric_wall k M hM d ω] using hGreen d

end InverseScattering
