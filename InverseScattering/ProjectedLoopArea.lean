module

public import Mathlib.MeasureTheory.Integral.Bochner.Set
public import Mathlib.Analysis.Real.Pi.Bounds
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-! # A single oriented loop from a signed area integral

The functions below are defined on the regular values of the field.
At a value z the finite family of loops has lengths len and signed areas
taken with reversed sign. The coarea formula, the strict energy inequality
and the plane isoperimetric inequality are inputs. -/

public section
open MeasureTheory
set_option autoImplicit false

namespace InverseScattering.ProjectedLoopArea

variable {X : Type*} [MeasurableSpace X] {μ : Measure X}

/-- A strict average rules out the pointwise length bound on every loop.
The measure may already be restricted to the regular values. -/
theorem selectLoop (s : X → Finset ℕ) (len area : X → ℕ → ℝ)
    (ha : Integrable (fun z => ∑ i ∈ s z, area z i) μ)
    (hl : Integrable (fun z => ∑ i ∈ s z, len z i) μ)
    (hm : (∫ z, ∑ i ∈ s z, area z i ∂μ) = 1 / 2)
    (he : (∫ z, ∑ i ∈ s z, len z i ∂μ) < 1) :
    ∃ z, ∃ i ∈ s z, len z i / 2 < area z i := by
  by_contra h
  have hle : (fun z => ∑ i ∈ s z, area z i) ≤
      (fun z => (1 / 2 : ℝ) * ∑ i ∈ s z, len z i) := by
    intro z
    simp only [Finset.mul_sum]
    refine Finset.sum_le_sum fun i hi => ?_
    have hi' : area z i ≤ len z i / 2 :=
      le_of_not_gt (fun hgt => h ⟨z, i, hi, hgt⟩)
    linarith
  have hbound := integral_mono ha (hl.const_mul (1 / 2)) hle
  rw [integral_const_mul] at hbound
  linarith

/-- The signed area on one such loop exceeds π in scaled coordinates. -/
theorem areaGap {len area : ℝ} (hl : 0 < len)
    (h : len / 2 < area) (hp : 4 * Real.pi * area ≤ len ^ 2) :
    2 * Real.pi < len ∧ Real.pi < area := by
  have hi : 2 * Real.pi < len := by
    apply lt_of_mul_lt_mul_right _ hl.le
    nlinarith [mul_lt_mul_of_pos_left h Real.pi_pos]
  exact ⟨hi, by linarith⟩

/-- Here μ is restricted to a value half-plane, W is minus the sum of
oriented areas, L is total length, and good is the subset with a large loop.
Positive contributions outside good cannot account for the whole integral. -/
theorem selectedMass {W L : X → ℝ} {good : Set X} {m t : ℝ}
    (hs : MeasurableSet good) (hw : Integrable W μ) (hl : Integrable L μ)
    (hn : ∀ z, 0 ≤ L z) (ht : 0 ≤ t) (hbad : ∀ z ∉ good, W z ≤ t * L z)
    (hm : m ≤ ∫ z, W z ∂μ) (hbudget : t * (∫ z, L z ∂μ) ≤ m / 2) :
    m / 2 ≤ ∫ z in good, W z ∂μ := by
  have hp : (∫ z in goodᶜ, W z ∂μ) ≤ ∫ z in goodᶜ, t * L z ∂μ :=
    setIntegral_mono_on hw.integrableOn (hl.const_mul t).integrableOn hs.compl
      (fun z hz => hbad z hz)
  have hq : (∫ z in goodᶜ, t * L z ∂μ) ≤ ∫ z, t * L z ∂μ :=
    setIntegral_le_integral (hl.const_mul t)
      (Filter.Eventually.of_forall fun z => mul_nonneg ht (hn z))
  simp only [integral_const_mul] at hp hq
  have hx := integral_add_compl hs hw
  linarith

end InverseScattering.ProjectedLoopArea
