module

public import Mathlib.Data.Fintype.BigOperators
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.MeasureTheory.Measure.Basic
import Mathlib.Tactic.GCongr
import Mathlib.Tactic.NormNum

/-! # Counting domain membership signatures and packing their measurable cells -/

public section

open MeasureTheory Set
open scoped BigOperators ENNReal

set_option autoImplicit false

namespace InverseScattering

variable {α ι W : Type*}

/-- A family distinguished by finitely many Boolean tests has at most one
element for each possible sequence of test results. -/
theorem card_le_two_pow_of_membership_signatures [Fintype ι] [Fintype W]
    (signature : ι → W → Bool) (hinj : Function.Injective signature) :
    Fintype.card ι ≤ 2 ^ Fintype.card W := by
  classical
  simpa only [Fintype.card_fun, Fintype.card_bool] using
    Fintype.card_le_of_injective signature hinj

/-- A finite disjoint family of measurable sets of measure at least v
packs into the containing set only if its total minimum measure fits. -/
theorem card_mul_le_measure_of_disjoint_packing [Fintype W] [MeasurableSpace α]
    (μ : Measure α) (A : W → Set α) (B : Set α) (v : ℝ≥0∞)
    (hA : ∀ w, MeasurableSet (A w))
    (hd : Pairwise fun i j => Disjoint (A i) (A j))
    (hsub : ∀ w, A w ⊆ B) (hmass : ∀ w, v ≤ μ (A w)) :
    (Fintype.card W : ℝ≥0∞) * v ≤ μ B := by
  classical
  calc
    (Fintype.card W : ℝ≥0∞) * v = ∑ w : W, v := by
      simp only [Finset.sum_const, Finset.card_univ, nsmul_eq_mul]
    _ ≤ ∑ w : W, μ (A w) := Finset.sum_le_sum fun w _ => hmass w
    _ = μ (⋃ w, A w) := by
      symm
      simpa using (measure_biUnion_finset (μ := μ) (s := (Finset.univ : Finset W))
        (f := A) (fun _ _ _ _ hne => hd hne) (fun i _ => hA i))
    _ ≤ μ B := measure_mono (iUnion_subset hsub)

/-- The portion of space realizing a given simultaneous membership pattern. -/
@[expose] def obstacleMembershipCell (D : ι → Set α) (pattern : ι → Bool) : Set α :=
  ⋂ i, if pattern i then D i else (D i)ᶜ

/-- Distinct membership cells are disjoint regardless of regularity of the domains. -/
theorem disjoint_obstacleMembershipCell (D : ι → Set α) {p q : ι → Bool} (hpq : p ≠ q) :
    Disjoint (obstacleMembershipCell D p) (obstacleMembershipCell D q) := by
  refine Set.disjoint_left.mpr fun x hp hq => hpq ?_
  funext i
  have hpi := mem_iInter.mp hp i
  have hqi := mem_iInter.mp hq i
  cases hip : p i <;> cases hiq : q i <;> simp_all

/-- The packing estimate applied to actual membership cells inside a measurable
container, with each represented pattern counted once. -/
theorem card_patterns_mul_le_measure [Fintype W] [Countable ι] [MeasurableSpace α]
    (μ : Measure α) (D : ι → Set α) (pattern : W → ι → Bool) (B : Set α) (v : ℝ≥0∞)
    (hD : ∀ i, MeasurableSet (D i)) (hB : MeasurableSet B)
    (hinj : Function.Injective pattern)
    (hmass : ∀ w, v ≤ μ (B ∩ obstacleMembershipCell D (pattern w))) :
    (Fintype.card W : ℝ≥0∞) * v ≤ μ B := by
  refine card_mul_le_measure_of_disjoint_packing μ
    (fun w => B ∩ obstacleMembershipCell D (pattern w)) B v ?_ ?_
    (fun _ => inter_subset_left) hmass
  · intro w
    apply hB.inter
    apply MeasurableSet.iInter
    intro i
    cases pattern w i <;> simp [hD i, (hD i).compl]
  · intro u w huw
    exact (disjoint_obstacleMembershipCell D (fun h => huw (hinj h))).mono
      inter_subset_right inter_subset_right

/-- If every two candidates are separated by a represented pattern and the
container cannot hold N+1 cells of the minimum measure, then there are at
most 2^N candidates. -/
theorem card_obstacles_le_two_pow_of_packed_patterns
    [Fintype ι] [Fintype W] [MeasurableSpace α]
    (μ : Measure α) (D : ι → Set α) (pattern : W → ι → Bool) (B : Set α) (v : ℝ≥0∞)
    (hD : ∀ i, MeasurableSet (D i)) (hB : MeasurableSet B)
    (hinj : Function.Injective pattern)
    (hsep : ∀ i j, i ≠ j → ∃ w, pattern w i ≠ pattern w j)
    (hmass : ∀ w, v ≤ μ (B ∩ obstacleMembershipCell D (pattern w)))
    {N : ℕ} (hbudget : μ B < ((N + 1 : ℕ) : ℝ≥0∞) * v) :
    Fintype.card ι ≤ 2 ^ N := by
  have hsignature : Function.Injective (fun i w => pattern w i) := by
    intro i j heq
    by_contra hne
    obtain ⟨w, hw⟩ := hsep i j hne
    exact hw (congrFun heq w)
  have hcards : Fintype.card ι ≤ 2 ^ Fintype.card W :=
    card_le_two_pow_of_membership_signatures _ hsignature
  have hpack := card_patterns_mul_le_measure μ D pattern B v hD hB hinj hmass
  have hW : Fintype.card W ≤ N := by
    by_contra! hlt
    have hcast : ((N + 1 : ℕ) : ℝ≥0∞) ≤ (Fintype.card W : ℝ≥0∞) := by
      exact_mod_cast Nat.succ_le_of_lt hlt
    have hmul : ((N + 1 : ℕ) : ℝ≥0∞) * v ≤ (Fintype.card W : ℝ≥0∞) * v := by
      gcongr
    exact (not_le_of_gt hbudget) (hmul.trans hpack)
  exact hcards.trans (Nat.pow_le_pow_right (by norm_num) hW)

/-- Dimension step for the parity bracket. In the application the projection
targets strictly lower modes, and the kernel injects into the span of the
two physical quadratures on a single cell by unique continuation. -/
theorem twice_cells_sub_two_le_finrank_of_projection
    {K V X Y : Type*} [Field K]
    [AddCommGroup V] [Module K V] [Module.Finite K V]
    [AddCommGroup X] [Module K X] [Module.Finite K X]
    [AddCommGroup Y] [Module K Y] [Module.Finite K Y]
    (P : V →ₗ[K] X) (J : LinearMap.ker P →ₗ[K] Y) (hJ : Function.Injective J)
    {m : ℕ} (htrial : 2 * m ≤ Module.finrank K V) (hcell : Module.finrank K Y ≤ 2) :
    2 * m - 2 ≤ Module.finrank K X := by
  have hker := (J.finrank_le_finrank_of_injective hJ).trans hcell
  have hrange : Module.finrank K (LinearMap.range P) ≤ Module.finrank K X :=
    Submodule.finrank_le _
  have hsum := P.finrank_range_add_finrank_ker
  omega

end InverseScattering
