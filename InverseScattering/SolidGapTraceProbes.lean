module

public import Mathlib.Algebra.Module.LinearMap.Basic
public import Mathlib.Algebra.Module.Prod
public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Topology.Algebra.InfiniteSum.Ring
public import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-! # Weighted spectral mass from two trace probes -/

public noncomputable section

open Filter Topology
open scoped BigOperators

set_option autoImplicit false

namespace InverseScattering

/-- Cauchy–Schwarz with the reciprocal weight on the test coefficients. -/
theorem weightedSpectralPairing_sq_le {ι : Type*} (s : Finset ι)
    (weight x f : ι → ℝ) (hweight : ∀ j ∈ s, 0 < weight j) :
    (∑ j ∈ s, x j * f j) ^ 2 ≤
      (∑ j ∈ s, weight j * x j ^ 2) * (∑ j ∈ s, f j ^ 2 / weight j) := by
  apply Finset.sum_sq_le_sum_mul_sum_of_sq_le_mul
  · exact fun j hj => mul_nonneg (hweight j hj).le (sq_nonneg _)
  · exact fun j hj => div_nonneg (sq_nonneg _) (hweight j hj).le
  · intro j hj
    apply le_of_eq
    field_simp [(hweight j hj).ne']

/-- A two-probe linear combination charges the reciprocal-weight Gram
energy of its coefficients against the available weighted spectral mass. -/
theorem weightedTwoProbe_dual_sq_le {ι : Type*} (s : Finset ι)
    (weight x f₁ f₂ : ι → ℝ) (hweight : ∀ j ∈ s, 0 < weight j) (t₁ t₂ : ℝ) :
    (t₁ * (∑ j ∈ s, x j * f₁ j) + t₂ * (∑ j ∈ s, x j * f₂ j)) ^ 2 ≤
      (∑ j ∈ s, weight j * x j ^ 2) *
        (∑ j ∈ s, (t₁ * f₁ j + t₂ * f₂ j) ^ 2 / weight j) := by
  have hsum :
      (∑ j ∈ s, x j * (t₁ * f₁ j + t₂ * f₂ j)) =
        t₁ * (∑ j ∈ s, x j * f₁ j) + t₂ * (∑ j ∈ s, x j * f₂ j) := by
    rw [Finset.mul_sum, Finset.mul_sum, ← Finset.sum_add_distrib]
    exact Finset.sum_congr rfl fun j _ => by ring
  rw [← hsum]
  exact weightedSpectralPairing_sq_le s weight x (fun j => t₁ * f₁ j + t₂ * f₂ j) hweight

/-- Passing to summable spectral coefficients gives the same dual inequality
for the full spectrum, with no finite truncation assumption. -/
theorem tsum_weightedTwoProbe_dual_sq_le {ι : Type*}
    (weight x f₁ f₂ : ι → ℝ) (hweight : ∀ j, 0 < weight j) (t₁ t₂ : ℝ)
    (h₁ : Summable (fun j => x j * f₁ j)) (h₂ : Summable (fun j => x j * f₂ j))
    (hMass : Summable (fun j => weight j * x j ^ 2))
    (hDual : Summable (fun j => (t₁ * f₁ j + t₂ * f₂ j) ^ 2 / weight j)) :
    (t₁ * (∑' j, x j * f₁ j) + t₂ * (∑' j, x j * f₂ j)) ^ 2 ≤
      (∑' j, weight j * x j ^ 2) * (∑' j, (t₁ * f₁ j + t₂ * f₂ j) ^ 2 / weight j) := by
  have H₁ : Tendsto (fun s : Finset ι => ∑ j ∈ s, x j * f₁ j) atTop
      (𝓝 (∑' j, x j * f₁ j)) := h₁.hasSum
  have H₂ : Tendsto (fun s : Finset ι => ∑ j ∈ s, x j * f₂ j) atTop
      (𝓝 (∑' j, x j * f₂ j)) := h₂.hasSum
  have HM : Tendsto (fun s : Finset ι => ∑ j ∈ s, weight j * x j ^ 2) atTop
      (𝓝 (∑' j, weight j * x j ^ 2)) := hMass.hasSum
  have HD : Tendsto (fun s : Finset ι => ∑ j ∈ s, (t₁ * f₁ j + t₂ * f₂ j) ^ 2 / weight j)
      atTop (𝓝 (∑' j, (t₁ * f₁ j + t₂ * f₂ j) ^ 2 / weight j)) := hDual.hasSum
  exact le_of_tendsto_of_tendsto'
    (((tendsto_const_nhds.mul H₁).add (tendsto_const_nhds.mul H₂)).pow 2) (HM.mul HD)
    (fun s => weightedTwoProbe_dual_sq_le s weight x f₁ f₂ (fun j _ => hweight j) t₁ t₂)

/-- At the exact relative energy `energy`, adding an affine spectral energy
weight does not change the mass of the spectral coefficients. -/
theorem weightedSpectralMass_eq_of_exact_energy {ι : Type*} (s : Finset ι)
    (eig x : ι → ℝ) (energy θ : ℝ)
    (hEnergy : (∑ j ∈ s, eig j * x j ^ 2) = energy * (∑ j ∈ s, x j ^ 2)) :
    (∑ j ∈ s, (1 + θ * (eig j - energy)) * x j ^ 2) = ∑ j ∈ s, x j ^ 2 := by
  calc
    _ = ∑ j ∈ s, (x j ^ 2 + θ * (eig j * x j ^ 2 - energy * x j ^ 2)) :=
      Finset.sum_congr rfl fun j _ => by ring
    _ = _ := by
      rw [Finset.sum_add_distrib, ← Finset.mul_sum, Finset.sum_sub_distrib,
        ← Finset.mul_sum, hEnergy, sub_self, mul_zero, add_zero]

/-- A separating dual probe for every unit coefficient direction excludes
a physical two-mode combination with both measured overlaps and the stated
mass budget. The affine weight takes advantage of the exact energy identity. -/
theorem not_exists_twoProbe_trial_of_weighted_margin
    {ι : Type*} (s : Finset ι) (eig f₁ f₂ : ι → ℝ) (energy θ : ℝ)
    (hweight : ∀ j ∈ s, 0 < 1 + θ * (eig j - energy))
    (obs₁ obs₂ : (ℝ × ℝ) →ₗ[ℝ] ℝ) (massBudget : ℝ × ℝ → ℝ)
    (hMargin : ∀ a : ℝ × ℝ, a.1 ^ 2 + a.2 ^ 2 = 1 → ∃ t₁ t₂ : ℝ,
      massBudget a * (∑ j ∈ s, (t₁ * f₁ j + t₂ * f₂ j) ^ 2 / (1 + θ * (eig j - energy))) <
        (t₁ * obs₁ a + t₂ * obs₂ a) ^ 2) :
    ¬ ∃ (a : ℝ × ℝ) (x : ι → ℝ),
      a.1 ^ 2 + a.2 ^ 2 = 1 ∧
      (∑ j ∈ s, eig j * x j ^ 2) = energy * (∑ j ∈ s, x j ^ 2) ∧
      (∑ j ∈ s, x j ^ 2) ≤ massBudget a ∧
      (∑ j ∈ s, x j * f₁ j) = obs₁ a ∧
      (∑ j ∈ s, x j * f₂ j) = obs₂ a := by
  rintro ⟨a, x, ha, hEnergy, hMass, hRead₁, hRead₂⟩
  obtain ⟨t₁, t₂, ht⟩ := hMargin a ha
  let weight := fun j => 1 + θ * (eig j - energy)
  have hCS := weightedTwoProbe_dual_sq_le s weight x f₁ f₂ hweight t₁ t₂
  have hWeightedMass : (∑ j ∈ s, weight j * x j ^ 2) = ∑ j ∈ s, x j ^ 2 :=
    weightedSpectralMass_eq_of_exact_energy s eig x energy θ hEnergy
  rw [hRead₁, hRead₂, hWeightedMass] at hCS
  have hDualNonneg : 0 ≤ ∑ j ∈ s, (t₁ * f₁ j + t₂ * f₂ j) ^ 2 / weight j :=
    Finset.sum_nonneg fun j hj => div_nonneg (sq_nonneg _) (hweight j hj).le
  exact (hCS.trans (mul_le_mul_of_nonneg_right hMass hDualNonneg)).not_gt ht

end InverseScattering
