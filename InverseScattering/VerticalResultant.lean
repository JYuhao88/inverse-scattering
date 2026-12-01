module

public import Mathlib.Analysis.Analytic.IsolatedZeros
public import Mathlib.Analysis.Analytic.Constructions
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.RingTheory.Polynomial.Resultant.Basic
public import InverseScattering.MeridionalProjection
import Mathlib.Analysis.Complex.Polynomial.Basic

/-! # Excluding an analytic curve of simultaneous zeros by one vertical fiber -/

public section

open Filter Polynomial Set
open scoped Topology

set_option autoImplicit false

namespace InverseScattering

/-- For Weierstrass polynomials with analytic coefficient functions, the vertical
resultant is analytic, including at specializations where the degree drops. -/
theorem analyticOnNhd_vertical_resultant
    {P Q : ℂ → ℂ[X]} {D : Set ℂ} (m n : ℕ)
    (hP : ∀ i, AnalyticOnNhd ℂ (fun z => (P z).coeff i) D)
    (hQ : ∀ i, AnalyticOnNhd ℂ (fun z => (Q z).coeff i) D) :
    AnalyticOnNhd ℂ (fun z => (P z).resultant (Q z) m n) D := by
  classical
  intro z hz
  have entry (i j : Fin (m+n)) :
      AnalyticAt ℂ (fun w => (P w).sylvester (Q w) m n i j) z := by
    induction j using Fin.addCases <;>
      simp only [sylvester, Matrix.of_apply, Fin.addCases_left, Fin.addCases_right] <;>
      split_ifs <;> first | exact analyticAt_const | apply hP _ z hz | apply hQ _ z hz
  simp only [resultant, Matrix.det_apply']
  apply Finset.analyticAt_fun_sum
  intro σ _
  apply AnalyticAt.mul analyticAt_const
  exact Finset.analyticAt_fun_prod _ fun i _ => entry _ i

/-- A single nonzero resultant in a connected base rules out accumulating
projected common roots anywhere in that base. This applies on the half-plane
of the logarithmic coordinate without any bound on its imaginary part. -/
theorem eventually_no_common_vertical_root
    {P Q : ℂ → ℂ[X]} {D : Set ℂ} {m n : ℕ} (hD : IsPreconnected D)
    (hP : ∀ i, AnalyticOnNhd ℂ (fun z => (P z).coeff i) D)
    (hQ : ∀ i, AnalyticOnNhd ℂ (fun z => (Q z).coeff i) D)
    (hp : ∀ z ∈ D, (P z).natDegree ≤ m) (hq : ∀ z ∈ D, (Q z).natDegree ≤ n)
    (hDegree : m ≠ 0 ∨ n ≠ 0) {w z : ℂ} (hw : w ∈ D) (hz : z ∈ D)
    (hWitness : (P w).resultant (Q w) m n ≠ 0) :
    ∀ᶠ x in 𝓝[≠] z, x ∈ D → ¬ ∃ y, (P x).eval y = 0 ∧ (Q x).eval y = 0 := by
  by_contra! h
  have hFrequent : ∃ᶠ x in 𝓝[≠] z, (P x).resultant (Q x) m n = 0 := by
    apply h.mono
    rintro x ⟨hx, y, hyP, hyQ⟩
    obtain ⟨a, b, -, -, he⟩ := exists_mul_add_mul_eq_C_resultant
      (P x) (Q x) (hp x hx) (hq x hx) hDegree
    have hEval := congrArg (fun T : ℂ[X] => T.eval y) he
    simpa [hyP, hyQ] using hEval.symm
  have hAnalytic := analyticOnNhd_vertical_resultant m n hP hQ
  exact hWitness (hAnalytic.eqOn_zero_of_preconnected_of_frequently_eq_zero hD hz hFrequent hw)

/-- For a pair of complex polynomials, with the first polynomial monic, the
resultant at the actual degrees precisely detects a simultaneous complex root. -/
theorem vertical_resultant_eq_zero_iff_common_root (P Q : ℂ[X]) (hm : P.Monic) :
    P.resultant Q = 0 ↔ ∃ y, P.eval y = 0 ∧ Q.eval y = 0 := by
  rw [resultant_eq_zero_iff, and_iff_right (Or.inl hm.ne_zero),
    Polynomial.isCoprime_iff_aeval_ne_zero_of_isAlgClosed ℂ ℂ]
  simp only [aeval_def, eval₂_id, Algebra.algebraMap_self]
  push Not
  rfl

/-- A single missing fiber excludes accumulation throughout a connected base
even if the vertical Weierstrass polynomials are only given in local charts.
The preparation and enclosure of all roots in those charts are explicit inputs. -/
theorem no_accumulation_of_locally_prepared_projection {D S : Set ℂ}
    (hD : IsPreconnected D) (hSD : S ⊆ D) {w : ℂ} (hw : w ∈ D) (hEmpty : w ∉ S)
    (hPrep : ∀ z ∈ D, ∃ (P Q : ℂ → ℂ[X]) (m n : ℕ),
      (∀ i, AnalyticAt ℂ (fun x => (P x).coeff i) z) ∧
      (∀ i, AnalyticAt ℂ (fun x => (Q x).coeff i) z) ∧
      ∀ᶠ x in 𝓝 z, (P x).Monic ∧ (P x).natDegree = m ∧ (Q x).natDegree = n ∧
        (x ∈ S ↔ ∃ y, (P x).eval y = 0 ∧ (Q x).eval y = 0)) :
    ∀ z ∈ D, ∀ᶠ x in 𝓝[≠] z, x ∉ S := by
  apply (meridional_analytic_image_eq_or_discrete hD hSD ?_).resolve_left
  · intro h
    exact hEmpty (h ▸ hw)
  · intro z hz
    obtain ⟨P, Q, m, n, hP, hQ, hLocal⟩ := hPrep z hz
    have atBase {f : ℂ → ℂ} (hf : AnalyticAt ℂ f z) : AnalyticOnNhd ℂ f {z} := by
      simpa only [AnalyticOnNhd, Set.mem_singleton_iff, forall_eq] using hf
    refine ⟨_, analyticOnNhd_vertical_resultant m n (fun i => atBase (hP i))
      (fun i => atBase (hQ i)) z (Set.mem_singleton z), ?_⟩
    filter_upwards [hLocal] with x hx
    rw [← hx.2.1, ← hx.2.2.1]
    exact hx.2.2.2.trans (vertical_resultant_eq_zero_iff_common_root _ _ hx.1).symm

end InverseScattering
