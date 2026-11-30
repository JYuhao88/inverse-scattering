module

public import Mathlib.Analysis.Calculus.IteratedDeriv.Lemmas
public import Mathlib.Analysis.Calculus.TangentCone.Real
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Real.Sqrt
public import Mathlib.RingTheory.PowerSeries.Basic
import Mathlib.Topology.Order.DenselyOrdered
import Mathlib.Tactic.NormNum
import Lean.Elab.Tactic.Omega

/-! # Odd characteristic coefficients on the diagonal of a double fold -/

public noncomputable section

open Filter Finset Set Topology
open scoped BigOperators

set_option autoImplicit false

namespace InverseScattering

/-- On setting both characteristic variables equal, the coefficient in degree `n`
is the sum of the entries on their total-degree antidiagonal. -/
@[expose] def foldDiagonalSeries {R : Type*} [Semiring R] (a : ℕ → ℕ → R) : PowerSeries R :=
  PowerSeries.mk fun n => ∑ ij ∈ Finset.antidiagonal n, a ij.1 ij.2

theorem foldDiagonalSeries_coeff {R : Type*} [Semiring R] (a : ℕ → ℕ → R) (n : ℕ) :
    PowerSeries.coeff n (foldDiagonalSeries a) =
      ∑ ij ∈ Finset.antidiagonal n, a ij.1 ij.2 := PowerSeries.coeff_mk _ _

private theorem odd_fst_or_snd {n : ℕ} {ij : ℕ × ℕ}
    (hn : Odd n) (hij : ij ∈ Finset.antidiagonal n) : Odd ij.1 ∨ Odd ij.2 := by
  rw [Finset.mem_antidiagonal] at hij
  rcases Nat.even_or_odd ij.1 with hi | hi
  · rcases Nat.even_or_odd ij.2 with hk | hk
    · exact False.elim (Nat.not_even_iff_odd.mpr hn (hij ▸ hi.add hk))
    · exact Or.inr hk
  · exact Or.inl hi

/-- In an odd total degree, once the lower odd rows and columns vanish, the
only coefficients contributing on the diagonal are the two pure powers. -/
theorem foldDiagonalSeries_coeff_odd {R : Type*} [Semiring R] {a : ℕ → ℕ → R} {n : ℕ}
    (hn : Odd n) (hRow : ∀ i < n, Odd i → ∀ j, a i j = 0)
    (hCol : ∀ j < n, Odd j → ∀ i, a i j = 0) :
    PowerSeries.coeff n (foldDiagonalSeries a) = a n 0 + a 0 n := by
  classical
  rw [foldDiagonalSeries_coeff]
  let edges : Finset (ℕ × ℕ) := {(n, 0), (0, n)}
  have hEdges : edges ⊆ Finset.antidiagonal n := by
    simp [edges, Finset.insert_subset_iff, Finset.mem_antidiagonal]
  have hRest (ij : ℕ × ℕ) (hij : ij ∈ Finset.antidiagonal n) (hnij : ij ∉ edges) :
      a ij.1 ij.2 = 0 := by
    have hOdd := odd_fst_or_snd hn hij
    rw [Finset.mem_antidiagonal] at hij
    have hi : ij.1 < n := by
      by_contra! hh
      have hiEq : ij.1 = n := by omega
      have hjEq : ij.2 = 0 := by omega
      exact hnij (by rcases ij with ⟨i, j⟩; simp_all [edges])
    have hj : ij.2 < n := by
      by_contra! hh
      have hiEq : ij.1 = 0 := by omega
      have hjEq : ij.2 = n := by omega
      exact hnij (by rcases ij with ⟨i, j⟩; simp_all [edges])
    exact hOdd.elim (fun h => hRow _ hi h _) (fun h => hCol _ hj h _)
  rw [← Finset.sum_subset hEdges hRest]
  have hnz : n ≠ 0 := fun h => Nat.not_even_iff_odd.mpr hn (by simp [h])
  have hne : (n, 0) ≠ (0, n) := fun h => hnz (congrArg Prod.fst h)
  simp [edges, Finset.sum_pair hne]

/-- The two equal first odd edge coefficients add on the diagonal.
All smaller odd diagonal coefficients vanish. -/
theorem foldDiagonalSeries_firstOdd {a : ℕ → ℕ → ℂ} {n : ℕ} {c : ℂ}
    (hn : Odd n) (hRow : ∀ i < n, Odd i → ∀ j, a i j = 0)
    (hCol : ∀ j < n, Odd j → ∀ i, a i j = 0)
    (hLeft : a n 0 = c) (hRight : a 0 n = c) :
    (∀ m < n, Odd m → PowerSeries.coeff m (foldDiagonalSeries a) = 0) ∧
      PowerSeries.coeff n (foldDiagonalSeries a) = 2 * c := by
  refine ⟨fun m hm hOdd => ?_, ?_⟩
  · rw [foldDiagonalSeries_coeff_odd hOdd
      (fun i hi => hRow i (hi.trans hm)) (fun j hj => hCol j (hj.trans hm)),
      hRow m hm hOdd, hCol m hm hOdd, add_zero]
  · rw [foldDiagonalSeries_coeff_odd hn hRow hCol, hLeft, hRight, two_mul]

/-- If an analytic germ agrees from the left with a `C^n` function of
`a + t²`, its odd coefficient of degree `n` vanishes. -/
theorem foldHalfPower_odd_coeff_zero_of_left_factor
    {w g : ℝ → ℂ} {P : FormalMultilinearSeries ℝ ℝ ℂ} {a : ℝ} {n : ℕ}
    (hw : HasFPowerSeriesAt w P 0) (hg : ContDiffWithinAt ℝ n g (Set.Ici a) a) (hn : Odd n)
    (hmatch : ∀ᶠ t in 𝓝[<] (0 : ℝ), w t = g (a + t ^ 2)) :
    P n (fun _ => 1) = 0 := by
  let f : ℝ → ℂ := fun t => g (a + t ^ 2)
  have hdw : ContDiffAt ℝ n w 0 := hw.analyticAt.contDiffAt
  have hdf : ContDiffAt ℝ n f 0 := by
    have hg' : ContDiffWithinAt ℝ n g (Set.Ici a) (a + (0 : ℝ) ^ 2) := by
      simpa using hg
    have harg : ContDiffAt ℝ n (fun t : ℝ => a + t ^ 2) 0 :=
      contDiffAt_const.add (contDiffAt_id.pow 2)
    rw [← contDiffWithinAt_univ]
    exact hg'.comp 0 harg.contDiffWithinAt (fun t _ => le_add_of_nonneg_right (sq_nonneg t))
  let _ : NeBot (𝓝[<] (0 : ℝ)) := nhdsLT_neBot_of_exists_lt ⟨-1, by norm_num⟩
  have h0 : w 0 = f 0 := tendsto_nhds_unique_of_eventuallyEq
    (hdw.continuousAt.tendsto.mono_left nhdsWithin_le_nhds)
    (hdf.continuousAt.tendsto.mono_left nhdsWithin_le_nhds) hmatch
  have hclosed : w =ᶠ[𝓝[Set.Iic (0 : ℝ)] (0 : ℝ)] f := by
    rw [Filter.EventuallyEq, ← Set.Iio_insert, nhdsWithin_insert, eventually_sup, eventually_pure]
    exact ⟨h0, hmatch⟩
  have hderiv := hclosed.iteratedFDerivWithin_eq (𝕜 := ℝ) h0 n
  rw [iteratedFDerivWithin_eq_iteratedFDeriv (uniqueDiffOn_Iic _) hdw self_mem_Iic,
    iteratedFDerivWithin_eq_iteratedFDeriv (uniqueDiffOn_Iic _) hdf self_mem_Iic] at hderiv
  have heq : (fun t : ℝ => f (-t)) = f := by
    funext t
    simp [f]
  have hs := iteratedDeriv_comp_neg n f (0 : ℝ)
  rw [heq, hn.neg_one_pow, neg_zero, neg_smul, one_smul] at hs
  have hzero := add_self_eq_zero.mp (eq_neg_iff_add_eq_zero.mp hs)
  obtain ⟨r, hp⟩ := hw
  have hCoeff := hp.factorial_smul (1 : ℝ) n
  change n.factorial • P n (fun _ => 1) = iteratedDeriv n w 0 at hCoeff
  rw [iteratedDeriv, hderiv, ← iteratedDeriv, hzero, nsmul_eq_mul] at hCoeff
  exact (mul_eq_zero.mp hCoeff).resolve_left (Nat.cast_ne_zero.mpr n.factorial_ne_zero)

/-- On the physical incoming square-root branch, a nonzero odd Taylor
coefficient prevents `C^n` regularity up to the endpoint in the unfolded real radius. -/
theorem foldHalfPower_no_contDiffWithinAt
    {w g : ℝ → ℂ} {P : FormalMultilinearSeries ℝ ℝ ℂ} {a : ℝ} {n : ℕ}
    (hw : HasFPowerSeriesAt w P 0) (hn : Odd n) (hnz : P n (fun _ => 1) ≠ 0)
    (hmatch : ∀ᶠ r in 𝓝[>] a, g r = w (-Real.sqrt (r - a))) :
    ¬ ContDiffWithinAt ℝ n g (Set.Ici a) a := by
  intro hg
  apply hnz (foldHalfPower_odd_coeff_zero_of_left_factor hw hg hn ?_)
  have hcont : Tendsto (fun t : ℝ => a + t ^ 2) (𝓝 (0 : ℝ)) (𝓝 a) := by
    have h : Continuous (fun t : ℝ => a + t ^ 2) := continuous_const.add (continuous_id.pow 2)
    simpa using h.continuousAt.tendsto (x := (0 : ℝ))
  have hInto : Tendsto (fun t : ℝ => a + t ^ 2) (𝓝[<] (0 : ℝ)) (𝓝[>] a) := by
    apply tendsto_nhdsWithin_of_tendsto_nhds_of_eventually_within _
      (hcont.mono_left nhdsWithin_le_nhds)
    filter_upwards [self_mem_nhdsWithin] with t ht
    have ht' : t < 0 := ht
    exact lt_add_of_pos_right _ (sq_pos_of_ne_zero ht'.ne)
  filter_upwards [hInto.eventually hmatch, self_mem_nhdsWithin] with t ht ht'
  have hneg : t < 0 := ht'
  simpa only [add_sub_cancel_left, Real.sqrt_sq_eq_abs, abs_of_neg hneg, neg_neg] using ht.symm

/-- In particular the incoming square-root branch admits no analytic extension. -/
theorem foldHalfPower_no_analytic_extension
    {w g : ℝ → ℂ} {P : FormalMultilinearSeries ℝ ℝ ℂ} {a : ℝ} {n : ℕ}
    (hw : HasFPowerSeriesAt w P 0) (hn : Odd n) (hnz : P n (fun _ => 1) ≠ 0)
    (hmatch : ∀ᶠ r in 𝓝[>] a, g r = w (-Real.sqrt (r - a))) :
    ¬ AnalyticAt ℝ g a :=
  fun hg => foldHalfPower_no_contDiffWithinAt hw hn hnz hmatch hg.contDiffAt.contDiffWithinAt

end InverseScattering
