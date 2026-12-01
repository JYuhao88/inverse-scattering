module

public import Mathlib.Analysis.SpecialFunctions.Sqrt
public import Mathlib.Order.Interval.Finset.Nat
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Interior core capacity and a shell spectral count

The spectral lemmas take min–max comparison and the outer cutoff as hypotheses.
The scalar lemmas invert the quadratic capacity bound at a strict energy gap.
-/

public section

set_option autoImplicit false

namespace InverseScattering

/-- Every resonant shell index lies between the strictly lower core prefix
and the strict outer spectral count. Indices are counted from zero. -/
theorem shell_resonantIndex_mem_of_core_prefix
    {outer shell core : ℕ → ℝ} {energy : ℝ} {corePrefix outerCount j : ℕ}
    (hOuter : ∀ i, outer i < shell i)
    (hCore : ∀ i, shell i ≤ core i)
    (hCount : ∀ i, outerCount ≤ i → energy ≤ outer i)
    (hPrefix : ∀ i < corePrefix, core i < energy)
    (hResonant : shell j = energy) :
    j ∈ Finset.Ico corePrefix outerCount := by
  refine Finset.mem_Ico.mpr ⟨?_, ?_⟩
  · by_contra! hj
    exact (not_lt_of_ge hResonant.ge) ((hCore j).trans_lt (hPrefix j hj))
  · by_contra! hj
    exact (not_lt_of_ge (hCount j hj)) ((hOuter j).trans_eq hResonant)

/-- The strict core prefix leaves at most the outer count deficit for all
shell indices at the prescribed energy, counted with multiplicity. -/
theorem shell_resonantCount_le_outer_sub_core
    {outer shell core : ℕ → ℝ} {energy : ℝ} {corePrefix outerCount : ℕ}
    (hOuter : ∀ i, outer i < shell i)
    (hCore : ∀ i, shell i ≤ core i)
    (hCount : ∀ i, outerCount ≤ i → energy ≤ outer i)
    (hPrefix : ∀ i < corePrefix, core i < energy) :
    ((Finset.range outerCount).filter fun i => shell i = energy).card ≤
      outerCount - corePrefix := by
  rw [← Nat.card_Ico]
  exact Finset.card_le_card fun i hi =>
    shell_resonantIndex_mem_of_core_prefix hOuter hCore hCount hPrefix
      (Finset.mem_filter.mp hi).2

/-- A resonant block of the given length needs at least that much room
in the outer count beyond the strict core prefix. -/
theorem core_prefix_add_le_outerCount_of_shell_block
    {outer shell core : ℕ → ℝ} {energy : ℝ}
    {corePrefix outerCount first multiplicity : ℕ}
    (hOuter : ∀ i, outer i < shell i)
    (hCore : ∀ i, shell i ≤ core i)
    (hCount : ∀ i, outerCount ≤ i → energy ≤ outer i)
    (hPrefix : ∀ i < corePrefix, core i < energy)
    (hMultiplicity : 0 < multiplicity)
    (hBlock : ∀ i < multiplicity, shell (first + i) = energy) :
    corePrefix + multiplicity ≤ outerCount := by
  have hFirst : first ∈ Finset.Ico corePrefix outerCount :=
    shell_resonantIndex_mem_of_core_prefix hOuter hCore hCount hPrefix
      (by simpa using hBlock 0 hMultiplicity)
  have hLast : first + (multiplicity - 1) ∈ Finset.Ico corePrefix outerCount :=
    shell_resonantIndex_mem_of_core_prefix hOuter hCore hCount hPrefix
      (hBlock (multiplicity - 1) (by omega))
  have hFirstBound := (Finset.mem_Ico.mp hFirst).1
  have hLastBound := (Finset.mem_Ico.mp hLast).2
  omega

/-- Rationalize the positive root of the capacity quadratic. The denominator
stays strictly positive even when the mixed-term coefficient is zero. -/
theorem sqrt_capacity_ge_of_spectral_gap
    {k μ B D capacity : ℝ}
    (hGap : μ < k ^ 2) (hB : 0 < B) (hD : 0 ≤ D) (hCapacity : 0 < capacity)
    (hError : k ^ 2 - μ ≤ B ^ 2 * capacity + 2 * B * D * Real.sqrt capacity) :
    (k ^ 2 - μ) / (B * (Real.sqrt (D ^ 2 + (k ^ 2 - μ)) + D)) ≤ Real.sqrt capacity := by
  let gap := k ^ 2 - μ
  let root := Real.sqrt (D ^ 2 + gap)
  let x := B * Real.sqrt capacity
  have hGapPos : 0 < gap := sub_pos.mpr hGap
  have hRootArg : 0 < D ^ 2 + gap := add_pos_of_nonneg_of_pos (sq_nonneg D) hGapPos
  have hRootPos : 0 < root := Real.sqrt_pos.mpr hRootArg
  have hRootSq : root ^ 2 = D ^ 2 + gap := Real.sq_sqrt hRootArg.le
  have hXNonneg : 0 ≤ x := mul_nonneg hB.le (Real.sqrt_nonneg _)
  have hXSq : x ^ 2 = B ^ 2 * capacity := by
    dsimp [x]
    rw [mul_pow, Real.sq_sqrt hCapacity.le]
  have hQuadratic : gap ≤ x ^ 2 + 2 * D * x := by
    rw [hXSq]
    dsimp [gap, x]
    nlinarith [hError]
  have hRootLe : root ≤ x + D := by
    apply (sq_le_sq₀ hRootPos.le (add_nonneg hXNonneg hD)).mp
    rw [hRootSq]
    nlinarith [hQuadratic]
  have hDenom : 0 < B * (root + D) := mul_pos hB (add_pos_of_pos_of_nonneg hRootPos hD)
  change gap / (B * (root + D)) ≤ Real.sqrt capacity
  apply (div_le_iff₀ hDenom).mpr
  calc
    gap = (root - D) * (root + D) := by nlinarith [hRootSq]
    _ ≤ x * (root + D) :=
      mul_le_mul_of_nonneg_right (sub_le_iff_le_add.mpr hRootLe)
        (add_nonneg hRootPos.le hD)
    _ = Real.sqrt capacity * (B * (root + D)) := by dsimp [x]; ring

/-- Below the explicit cutoff the spectral gap cannot be absorbed by the
capacity error bound. -/
theorem capacity_error_lt_spectral_gap_of_below_cutoff
    {k μ B D capacity : ℝ}
    (hGap : μ < k ^ 2) (hB : 0 < B) (hD : 0 ≤ D) (hCapacity : 0 < capacity)
    (hBelow :
      Real.sqrt capacity <
        (k ^ 2 - μ) / (B * (Real.sqrt (D ^ 2 + (k ^ 2 - μ)) + D))) :
    B ^ 2 * capacity + 2 * B * D * Real.sqrt capacity < k ^ 2 - μ := by
  by_contra! hError
  exact (not_lt_of_ge (sqrt_capacity_ge_of_spectral_gap hGap hB hD hCapacity hError)) hBelow

/-- A shell resonance block exceeding the expected count deficit forces
a positive core capacity once the first core eigenvalues have the same
capacity error upper bound. -/
theorem sqrt_capacity_ge_of_shell_block
    {outer shell core : ℕ → ℝ} {k μ B D capacity : ℝ}
    {corePrefix outerCount first multiplicity : ℕ}
    (hOuter : ∀ i, outer i < shell i)
    (hCore : ∀ i, shell i ≤ core i)
    (hCount : ∀ i, outerCount ≤ i → k ^ 2 ≤ outer i)
    (hGap : μ < k ^ 2) (hB : 0 < B) (hD : 0 ≤ D) (hCapacity : 0 < capacity)
    (hApprox : ∀ i < corePrefix,
      core i ≤ μ + B ^ 2 * capacity + 2 * B * D * Real.sqrt capacity)
    (hMultiplicity : 0 < multiplicity)
    (hBlock : ∀ i < multiplicity, shell (first + i) = k ^ 2)
    (hDeficit : outerCount < corePrefix + multiplicity) :
    (k ^ 2 - μ) / (B * (Real.sqrt (D ^ 2 + (k ^ 2 - μ)) + D)) ≤ Real.sqrt capacity := by
  by_contra! hBelow
  have hError := capacity_error_lt_spectral_gap_of_below_cutoff hGap hB hD hCapacity hBelow
  have hPrefix : ∀ i < corePrefix, core i < k ^ 2 := by
    intro i hi
    linarith [hApprox i hi]
  exact (not_le_of_gt hDeficit)
    (core_prefix_add_le_outerCount_of_shell_block hOuter hCore hCount hPrefix
      hMultiplicity hBlock)

end InverseScattering
