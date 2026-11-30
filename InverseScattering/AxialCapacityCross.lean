module

public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Analysis.Normed.Lp.MeasurableSpace
public import Mathlib.MeasureTheory.Measure.Prod
public import Mathlib.MeasureTheory.Measure.Typeclasses.Probability
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Linarith

/-! # Newtonian energy witnesses lifted from a planar cylinder projection -/

public section

open MeasureTheory Set
open scoped ENNReal

set_option autoImplicit false

namespace InverseScattering

/-- The unnormalized Newtonian kernel (1/d), including its singularity on the diagonal. -/
@[expose] noncomputable def newtonianEnergy {X : Type*} [PseudoMetricSpace X]
    [MeasurableSpace X] (μ : Measure X) : ℝ≥0∞ :=
  ∫⁻ p : X × X, (edist p.1 p.2)⁻¹ ∂(μ.prod μ)

/-- A measurable lift that preserves or increases distances decreases Newtonian energy. -/
theorem newtonianEnergy_map_le
    {X Y : Type*} [PseudoMetricSpace X] [PseudoMetricSpace Y]
    [MeasurableSpace X] [MeasurableSpace Y] [BorelSpace Y] [SecondCountableTopology Y]
    (μ : Measure X) [SFinite μ] {f : X → Y} (hf : Measurable f)
    (hd : ∀ x y, dist x y ≤ dist (f x) (f y)) :
    newtonianEnergy (μ.map f) ≤ newtonianEnergy μ := by
  have hK : Measurable (fun p : Y × Y => (edist p.1 p.2)⁻¹) :=
    (measurable_fst.edist measurable_snd).inv
  rw [newtonianEnergy, Measure.map_prod_map μ μ hf hf, lintegral_map hK (hf.prodMap hf),
    newtonianEnergy]
  apply lintegral_mono
  intro p
  change (edist (f p.1) (f p.2))⁻¹ ≤ (edist p.1 p.2)⁻¹
  exact ENNReal.inv_le_inv.mpr (by
    rw [edist_dist, edist_dist]
    exact ENNReal.ofReal_le_ofReal (hd p.1 p.2))

/-- Graph over the vertical (y,z) projection of the cylinder of radius (r). -/
@[expose] noncomputable def axialCylinderPatch (r : ℝ) (p : EuclideanSpace ℝ (Fin 2)) :
    EuclideanSpace ℝ (Fin 3) :=
  !₂[Real.sqrt (r ^ 2 - (p 0) ^ 2), p 0, p 1]

/-- The full circular band between heights zero and (h). -/
@[expose] def axialCylinderBand (r h : ℝ) : Set (EuclideanSpace ℝ (Fin 3)) :=
  {x | x 0 ^ 2 + x 1 ^ 2 = r ^ 2 ∧ x 2 ∈ Icc 0 h}

theorem continuous_axialCylinderPatch (r : ℝ) : Continuous (axialCylinderPatch r) := by
  unfold axialCylinderPatch
  apply Continuous.comp (PiLp.continuous_toLp 2 (fun _ : Fin 3 => ℝ))
  apply continuous_pi
  intro i
  fin_cases i
  · change Continuous (fun p : EuclideanSpace ℝ (Fin 2) => Real.sqrt (r ^ 2 - (p 0) ^ 2))
    fun_prop
  · exact PiLp.continuous_apply 2 (fun _ : Fin 2 => ℝ) 0
  · exact PiLp.continuous_apply 2 (fun _ : Fin 2 => ℝ) 1

/-- Orthogonal projection onto coordinates (y,z) can only reduce the pair distance. -/
theorem dist_le_dist_axialCylinderPatch (r : ℝ) (p q : EuclideanSpace ℝ (Fin 2)) :
    dist p q ≤ dist (axialCylinderPatch r p) (axialCylinderPatch r q) := by
  simp only [dist_eq_norm]
  apply (sq_le_sq₀ (norm_nonneg _) (norm_nonneg _)).mp
  simp only [EuclideanSpace.real_norm_sq_eq, Fin.sum_univ_two, Fin.sum_univ_three]
  change (p 0 - q 0) ^ 2 + (p 1 - q 1) ^ 2 ≤
    (Real.sqrt (r ^ 2 - (p 0) ^ 2) - Real.sqrt (r ^ 2 - (q 0) ^ 2)) ^ 2 +
      (p 0 - q 0) ^ 2 + (p 1 - q 1) ^ 2
  linarith [sq_nonneg (Real.sqrt (r ^ 2 - (p 0) ^ 2) - Real.sqrt (r ^ 2 - (q 0) ^ 2))]

theorem axialCylinderPatch_mem_band
    {r h : ℝ} {p : EuclideanSpace ℝ (Fin 2)}
    (hr : 0 ≤ r) (hp : |p 0| ≤ r) (hh : p 1 ∈ Icc 0 h) :
    axialCylinderPatch r p ∈ axialCylinderBand r h := by
  have hs : (p 0) ^ 2 ≤ r ^ 2 := (sq_le_sq).mpr (by simpa only [abs_of_nonneg hr] using hp)
  change (Real.sqrt (r ^ 2 - (p 0) ^ 2)) ^ 2 + (p 0) ^ 2 = r ^ 2 ∧ p 1 ∈ Icc 0 h
  rw [Real.sq_sqrt (sub_nonneg.mpr hs), sub_add_cancel]
  exact ⟨rfl, hh⟩

/-- A planar probability on the projected rectangle lifts to a probability on the
cylindrical band with no greater Newtonian energy. -/
theorem axialCylinderBand_probability_witness {r h : ℝ} (hr : 0 ≤ r)
    (μ : Measure (EuclideanSpace ℝ (Fin 2))) [IsProbabilityMeasure μ]
    (hμ : ∀ᵐ p ∂μ, |p 0| ≤ r ∧ p 1 ∈ Icc 0 h) :
    ∃ ν : Measure (EuclideanSpace ℝ (Fin 3)), IsProbabilityMeasure ν ∧
      (∀ᵐ x ∂ν, x ∈ axialCylinderBand r h) ∧ newtonianEnergy ν ≤ newtonianEnergy μ := by
  have hf := (continuous_axialCylinderPatch r).measurable
  have hprob : IsProbabilityMeasure (μ.map (axialCylinderPatch r)) :=
    (Measure.isProbabilityMeasure_map_iff hf.aemeasurable).2 inferInstance
  have hClosed : IsClosed (axialCylinderBand r h) := by
    apply IsClosed.inter
    · exact isClosed_eq (by fun_prop) continuous_const
    · exact isClosed_Icc.preimage (PiLp.continuous_apply 2 (fun _ : Fin 3 => ℝ) 2)
  refine ⟨μ.map (axialCylinderPatch r), hprob, (ae_map_iff hf.aemeasurable
    hClosed.measurableSet).2 ?_, newtonianEnergy_map_le μ hf (dist_le_dist_axialCylinderPatch r)⟩
  exact hμ.mono fun p hp => axialCylinderPatch_mem_band hr hp.1 hp.2

end InverseScattering
