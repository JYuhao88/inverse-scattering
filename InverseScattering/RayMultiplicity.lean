module

public import InverseScattering.EquatorialCandidates
public import Mathlib.Analysis.Analytic.Order
public import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.Analytic.Constructions
import Mathlib.Analysis.Analytic.Linear

/-! # One-dimensional multiplicity bounds for analytic ray restrictions -/

public section

open Filter Set Topology
open scoped BigOperators

set_option autoImplicit false

namespace InverseScattering

private theorem analyticAt_finset_product_and_card_le
    {ι : Type*} (s : Finset ι) {g : ι → ℝ → ℝ} {x : ℝ}
    (hg : ∀ i ∈ s, AnalyticAt ℝ (g i) x) (hzero : ∀ i ∈ s, g i x = 0) :
    AnalyticAt ℝ (fun y => ∏ i ∈ s, g i y) x ∧
      (s.card : ℕ∞) ≤ analyticOrderAt (fun y => ∏ i ∈ s, g i y) x := by
  classical
  induction s using Finset.induction_on with
  | empty =>
    simp only [Finset.prod_empty, Finset.card_empty, Nat.cast_zero]
    exact ⟨analyticAt_const, zero_le⟩
  | @insert i s hi ih =>
    have hai := hg i (Finset.mem_insert_self i s)
    have hzi := hzero i (Finset.mem_insert_self i s)
    obtain ⟨ha, htail⟩ := ih
      (fun j hj => hg j (Finset.mem_insert_of_mem hj))
      (fun j hj => hzero j (Finset.mem_insert_of_mem hj))
    have heq : (fun y => ∏ j ∈ insert i s, g j y) =
        (g i) • (fun y => ∏ j ∈ s, g j y) := by
      funext y
      simp only [Finset.prod_insert hi, smul_eq_mul, Pi.mul_apply]
    rw [heq]
    refine ⟨hai.smul ha, ?_⟩
    have hone : 1 ≤ analyticOrderAt (g i) x :=
      Order.one_le_iff_ne_zero.mpr (hai.analyticOrderAt_ne_zero.mpr hzi)
    rw [Finset.card_insert_of_notMem hi, Nat.cast_add, Nat.cast_one, analyticOrderAt_smul hai ha]
    exact (add_le_add htail hone).trans_eq (add_comm _ _)

/-- A local product of real analytic vanishing factors contributes at least
one unit of order per factor. The cofactor and final ray restriction may be
real or complex. The geometric construction of the local factors is a
separate hypothesis. -/
theorem card_le_analyticOrderAt_of_ray_factors
    {ι E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    (s : Finset ι) {g : ι → ℝ → ℝ} {f q : ℝ → E} {x : ℝ}
    (hg : ∀ i ∈ s, AnalyticAt ℝ (g i) x) (hzero : ∀ i ∈ s, g i x = 0)
    (hq : AnalyticAt ℝ q x)
    (hLocal : f =ᶠ[𝓝 x] fun y => (∏ i ∈ s, g i y) • q y) :
    (s.card : ℕ∞) ≤ analyticOrderAt f x := by
  obtain ⟨ha, htail⟩ := analyticAt_finset_product_and_card_le s hg hzero
  change f =ᶠ[𝓝 x] (fun y => ∏ i ∈ s, g i y) • q at hLocal
  rw [analyticOrderAt_congr hLocal, analyticOrderAt_smul ha hq]
  exact htail.trans (le_add_of_nonneg_right zero_le)

/-- For a ray restriction with nonzero germ the same multiplicity bound has
a finite natural-number right-hand side. -/
theorem card_le_analyticOrderNatAt_of_ray_factors
    {ι E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    (s : Finset ι) {g : ι → ℝ → ℝ} {f q : ℝ → E} {x : ℝ}
    (hg : ∀ i ∈ s, AnalyticAt ℝ (g i) x) (hzero : ∀ i ∈ s, g i x = 0)
    (hq : AnalyticAt ℝ q x)
    (hLocal : f =ᶠ[𝓝 x] fun y => (∏ i ∈ s, g i y) • q y)
    (hNonzero : ¬ ∀ᶠ y in 𝓝 x, f y = 0) :
    s.card ≤ analyticOrderNatAt f x := by
  have hTop : analyticOrderAt f x ≠ ⊤ := fun ht => hNonzero (analyticOrderAt_eq_top.mp ht)
  have h := card_le_analyticOrderAt_of_ray_factors s hg hzero hq hLocal
  rwa [← Nat.cast_analyticOrderNatAt hTop, ENat.natCast_le_natCast] at h

/-- The squared modulus of a real-analytic complex ray field is real
analytic, including at the zeros of the field. -/
theorem analyticAt_ray_norm_sq {u : ℝ → ℂ} {x : ℝ} (hu : AnalyticAt ℝ u x) :
    AnalyticAt ℝ (fun t => ‖u t‖ ^ 2) x := by
  have hre : AnalyticAt ℝ (fun t => (u t).re) x := (Complex.reCLM.analyticAt _).comp hu
  have him : AnalyticAt ℝ (fun t => (u t).im) x := (Complex.imCLM.analyticAt _).comp hu
  simp_rw [Complex.sq_norm, Complex.normSq_apply]
  exact (hre.mul hre).add (him.mul him)

/-- A complex ray field analytic on the open ray, with no zeros sufficiently
close to either end, has only finitely many zeros there. -/
theorem finite_complex_zeros_above_of_eventually_ne_zero
    {a : ℝ} {u : ℝ → ℂ} (hu : AnalyticOnNhd ℝ u (Ioi a))
    (hnear : ∀ᶠ r in 𝓝[>] a, u r ≠ 0) (hfar : ∀ᶠ r in atTop, u r ≠ 0) :
    {r | a < r ∧ u r = 0}.Finite := by
  have ha : AnalyticOnNhd ℝ (fun t => ‖u t‖ ^ 2) (Ioi a) :=
    fun t ht => analyticAt_ray_norm_sq (hu t ht)
  have hz := finite_zeros_above_of_eventually_ne_zero ha
    (hnear.mono fun _ hr => pow_ne_zero 2 (norm_ne_zero_iff.mpr hr))
    (hfar.mono fun _ hr => pow_ne_zero 2 (norm_ne_zero_iff.mpr hr))
  simpa only [pow_eq_zero_iff (by decide : 2 ≠ 0), norm_eq_zero] using hz

end InverseScattering
