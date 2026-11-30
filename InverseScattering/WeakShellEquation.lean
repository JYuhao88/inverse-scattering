module

public import InverseScattering.ShellMatching
import Mathlib.Analysis.Calculus.LineDeriv.IntegrationByParts
import Mathlib.MeasureTheory.Integral.Bochner.Set

/-! # The weak interior equation of a classical shell mode -/

public section

open Set MeasureTheory Filter
open scoped Laplacian Topology

set_option autoImplicit false

namespace InverseScattering

private theorem integrable_mul_of_continuousAt_tsupport {f g : Space3 → ℂ}
    (hf : ∀ x ∈ tsupport g, ContinuousAt f x) (hg : Continuous g)
    (hgc : HasCompactSupport g) :
    Integrable (fun x => f x * g x) := by
  apply Continuous.integrable_of_hasCompactSupport
  · apply continuous_iff_continuousAt.mpr
    intro x
    by_cases hx : x ∈ tsupport g
    · exact (hf x hx).mul hg.continuousAt
    · have hZero : g =ᶠ[𝓝 x] 0 := notMem_tsupport_iff_eventuallyEq.mp hx
      have hProduct : (0 : Space3 → ℂ) =ᶠ[𝓝 x] fun y => f y * g y :=
        hZero.mono fun y hy => by simp [hy]
      exact continuousAt_const.congr hProduct
  · exact hgc.mono' ((Function.support_mul_subset_right _ _).trans subset_closure)

/-- A classical Helmholtz field satisfies the weak bilinear energy identity for
compactly supported interior tests. No regularity of the ambient representative
outside the open region is needed. -/
theorem SolvesHelmholtzOn.weak_energy {k : ℝ} {Ω : Set Space3} {u φ : Space3 → ℂ}
    (hu : SolvesHelmholtzOn k u Ω) (hΩ : IsOpen Ω) (hφ : ContDiff ℝ 1 φ)
    (hφc : HasCompactSupport φ) (hφΩ : tsupport φ ⊆ Ω) :
    (∫ x in Ω, ∑ i : Fin 3, fderiv ℝ u x (EuclideanSpace.basisFun (Fin 3) ℝ i) *
        fderiv ℝ φ x (EuclideanSpace.basisFun (Fin 3) ℝ i)) =
      ∫ x in Ω, (k : ℂ) ^ 2 * u x * φ x := by
  let b := EuclideanSpace.basisFun (Fin 3) ℝ
  let du (i : Fin 3) (x : Space3) := fderiv ℝ u x (b i)
  let dφ (i : Fin 3) (x : Space3) := fderiv ℝ φ x (b i)
  let ddu (i : Fin 3) (x : Space3) := fderiv ℝ (du i) x (b i)
  change (∫ x in Ω, ∑ i : Fin 3, du i x * dφ i x) = _
  have hdu (i : Fin 3) (x : Space3) (hx : x ∈ Ω) : ContDiffAt ℝ 1 (du i) x := by
    exact ((hu x hx).1.fderiv_right (m := 1) (by decide)).clm_apply contDiffAt_const
  have hdφc (i : Fin 3) : HasCompactSupport (dφ i) := hφc.fderiv_apply ℝ (b i)
  have hdφΩ (i : Fin 3) : tsupport (dφ i) ⊆ Ω :=
    (tsupport_fderiv_apply_subset ℝ (b i)).trans hφΩ
  have hduφ (i : Fin 3) : Integrable (fun x => du i x * φ x) :=
    integrable_mul_of_continuousAt_tsupport (fun x hx => (hdu i x (hφΩ hx)).continuousAt)
      hφ.continuous hφc
  have hddφ (i : Fin 3) : Integrable (fun x => ddu i x * φ x) :=
    integrable_mul_of_continuousAt_tsupport
      (fun x hx => ((hdu i x (hφΩ hx)).continuousAt_fderiv one_ne_zero).clm_apply
        continuousAt_const) hφ.continuous hφc
  have hdudφ (i : Fin 3) : Integrable (fun x => du i x * dφ i x) :=
    integrable_mul_of_continuousAt_tsupport (fun x hx => (hdu i x (hdφΩ i hx)).continuousAt)
      ((hφ.continuous_fderiv one_ne_zero).clm_apply continuous_const) (hdφc i)
  have hparts (i : Fin 3) :
      (∫ x, du i x * dφ i x) = -∫ x, ddu i x * φ x :=
    integral_mul_fderiv_eq_neg_fderiv_mul_of_integrable
      (hddφ i) (hdudφ i) (hduφ i)
      (fun x hx => (hdu i x (hφΩ hx)).differentiableAt one_ne_zero)
      (fun x _ => hφ.differentiable one_ne_zero x)
  have hlap (x : Space3) (hx : x ∈ Ω) : ∑ i : Fin 3, ddu i x = Δ u x := by
    rw [InnerProductSpace.laplacian_eq_iteratedFDeriv_orthonormalBasis u b]
    apply Finset.sum_congr rfl
    intro i _
    rw [iteratedFDeriv_two_apply]
    simp only [ddu, du]
    rw [fderiv_clm_apply
      (((hu x hx).1.fderiv_right (m := 1) (by decide)).differentiableAt one_ne_zero)
      (differentiableAt_const (b i))]
    simp
  calc
    (∫ x in Ω, ∑ i : Fin 3, du i x * dφ i x) =
        ∫ x, ∑ i : Fin 3, du i x * dφ i x := by
      apply setIntegral_eq_integral_of_forall_compl_eq_zero
      intro x hx
      apply Finset.sum_eq_zero
      intro i _
      rw [image_eq_zero_of_notMem_tsupport (fun hi => hx (hdφΩ i hi)), mul_zero]
    _ = ∑ i : Fin 3, ∫ x, du i x * dφ i x :=
      integral_finsetSum Finset.univ (fun i _ => hdudφ i)
    _ = ∑ i : Fin 3, -∫ x, ddu i x * φ x := by
      apply Finset.sum_congr rfl
      exact fun i _ => hparts i
    _ = -∫ x, ∑ i : Fin 3, ddu i x * φ x := by
      rw [integral_finsetSum Finset.univ (fun i _ => hddφ i), Finset.sum_neg_distrib]
    _ = -∫ x in Ω, ∑ i : Fin 3, ddu i x * φ x := by
      congr 1
      symm
      apply setIntegral_eq_integral_of_forall_compl_eq_zero
      intro x hx
      rw [image_eq_zero_of_notMem_tsupport (fun hi => hx (hφΩ hi))]
      simp
    _ = ∫ x in Ω, (k : ℂ) ^ 2 * u x * φ x := by
      rw [← integral_neg]
      apply setIntegral_congr_fun hΩ.measurableSet
      intro x hx
      change -(∑ i : Fin 3, ddu i x * φ x) = (k : ℂ) ^ 2 * u x * φ x
      rw [← Finset.sum_mul, hlap x hx, ← neg_mul]
      congr 1
      exact neg_eq_of_add_eq_zero_left (by simpa only [add_comm] using (hu x hx).2)

/-- The weak interior identity for the classical mode forced by shell matching. -/
theorem ClassicalDirichletMode.weak_energy {k : ℝ} {Ω : Set Space3} {u φ : Space3 → ℂ}
    (hu : ClassicalDirichletMode k Ω u) (hΩ : IsOpen Ω) (hφ : ContDiff ℝ 1 φ)
    (hφc : HasCompactSupport φ) (hφΩ : tsupport φ ⊆ Ω) :
    (∫ x in Ω, ∑ i : Fin 3, fderiv ℝ u x (EuclideanSpace.basisFun (Fin 3) ℝ i) *
        fderiv ℝ φ x (EuclideanSpace.basisFun (Fin 3) ℝ i)) =
      ∫ x in Ω, (k : ℂ) ^ 2 * u x * φ x :=
  hu.equation.weak_energy hΩ hφ hφc hφΩ

/-- The weak Dirichlet energy identity in its sesquilinear form. -/
theorem ClassicalDirichletMode.weak_energy_conj {k : ℝ} {Ω : Set Space3}
    {u φ : Space3 → ℂ} (hu : ClassicalDirichletMode k Ω u) (hΩ : IsOpen Ω)
    (hφ : ContDiff ℝ 1 φ) (hφc : HasCompactSupport φ) (hφΩ : tsupport φ ⊆ Ω) :
    (∫ x in Ω, ∑ i : Fin 3, fderiv ℝ u x (EuclideanSpace.basisFun (Fin 3) ℝ i) *
        star (fderiv ℝ φ x (EuclideanSpace.basisFun (Fin 3) ℝ i))) =
      ∫ x in Ω, (k : ℂ) ^ 2 * u x * star (φ x) := by
  let C : ℂ →L[ℝ] ℂ := Complex.conjCLE
  let ψ : Space3 → ℂ := C ∘ φ
  have hψ : ContDiff ℝ 1 ψ := C.contDiff.comp hφ
  have hs : Function.support ψ ⊆ Function.support φ := by
    intro x hx
    change ψ x ≠ 0 at hx
    change φ x ≠ 0
    intro h
    exact hx (by simp [ψ, h])
  have hd (x : Space3) :
      fderiv ℝ ψ x = C.comp (fderiv ℝ φ x) :=
    (C.hasFDerivAt.comp x (hφ.differentiable one_ne_zero x).hasFDerivAt).fderiv
  have h := hu.weak_energy hΩ hψ (hφc.mono' (hs.trans subset_closure)) ((closure_mono hs).trans hφΩ)
  simp only [hd, ContinuousLinearMap.comp_apply] at h
  simpa only [ψ, Function.comp_apply, C, ContinuousLinearEquiv.coe_coe, Complex.conjCLE_apply,
    Complex.star_def] using h

end InverseScattering
