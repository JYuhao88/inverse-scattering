module

public import InverseScattering.HelmholtzInteriorSmooth
public import InverseScattering.NormalTrace
import Mathlib.Analysis.Calculus.IteratedDeriv.Defs
import Mathlib.Analysis.Calculus.FDeriv.Symmetric

/-! # Differentiating a classical Helmholtz solution in a fixed direction -/

public noncomputable section

open Filter Set Topology
open scoped ContDiff Laplacian

set_option autoImplicit false

namespace InverseScattering

@[expose] def helmholtzDirectionalDeriv (e : Space3) (u : Space3 → ℂ) : Space3 → ℂ :=
  fun x => fderiv ℝ u x e

@[expose] def helmholtzIteratedDirectionalDeriv (e : Space3) (n : ℕ)
    (u : Space3 → ℂ) : Space3 → ℂ :=
  (helmholtzDirectionalDeriv e)^[n] u

@[simp] theorem helmholtzIteratedDirectionalDeriv_zero (e : Space3) (u : Space3 → ℂ) :
    helmholtzIteratedDirectionalDeriv e 0 u = u := rfl

theorem helmholtzIteratedDirectionalDeriv_succ (e : Space3) (n : ℕ) (u : Space3 → ℂ) :
    helmholtzIteratedDirectionalDeriv e (n + 1) u =
      helmholtzDirectionalDeriv e (helmholtzIteratedDirectionalDeriv e n u) := by
  rw [helmholtzIteratedDirectionalDeriv, Function.iterate_succ_apply']
  rfl

private theorem contDiffAt_helmholtzDirectionalDeriv {u : Space3 → ℂ} {x : Space3}
    (hu : ContDiffAt ℝ ∞ u x) (e : Space3) :
    ContDiffAt ℝ ∞ (helmholtzDirectionalDeriv e u) x :=
  (hu.fderiv_right (by simp : (∞ : ℕ∞ω) + 1 ≤ ∞)).clm_apply contDiffAt_const

private theorem helmholtzDirectionalDeriv_twice {u : Space3 → ℂ} {x : Space3}
    (hu : ContDiffAt ℝ ∞ u x) (b e : Space3) :
    helmholtzDirectionalDeriv b (helmholtzDirectionalDeriv e u) x =
      fderiv ℝ (fderiv ℝ u) x b e := by
  have h := (hu.fderiv_right (by simp : (1 : ℕ∞ω) + 1 ≤ ∞)).differentiableAt (by simp)
  have hcomp := (ContinuousLinearMap.apply ℝ ℂ e).hasFDerivAt.comp x h.hasFDerivAt
  exact congrArg (fun L : Space3 →L[ℝ] ℂ => L b) hcomp.fderiv

private theorem helmholtzDirectionalDeriv_comm {u : Space3 → ℂ} {x : Space3}
    (hu : ContDiffAt ℝ ∞ u x) (b e : Space3) :
    helmholtzDirectionalDeriv b (helmholtzDirectionalDeriv e u) x =
      helmholtzDirectionalDeriv e (helmholtzDirectionalDeriv b u) x := by
  rw [helmholtzDirectionalDeriv_twice hu b e, helmholtzDirectionalDeriv_twice hu e b]
  exact (hu.isSymmSndFDerivAt (by simp)).eq b e

private theorem laplacian_eq_sum_directionalDeriv {u : Space3 → ℂ} {x : Space3}
    (hu : ContDiffAt ℝ ∞ u x) :
    Δ u x = ∑ i, helmholtzDirectionalDeriv (stdOrthonormalBasis ℝ Space3 i)
      (helmholtzDirectionalDeriv (stdOrthonormalBasis ℝ Space3 i) u) x := by
  rw [InnerProductSpace.laplacian_eq_iteratedFDeriv_stdOrthonormalBasis]
  apply Finset.sum_congr rfl
  intro i _
  rw [iteratedFDeriv_two_apply, helmholtzDirectionalDeriv_twice hu]
  rfl

private theorem laplacian_helmholtzDirectionalDeriv_comm {u : Space3 → ℂ} {U : Set Space3}
    {x : Space3} (hU : IsOpen U) (hx : x ∈ U)
    (hu : ∀ y ∈ U, ContDiffAt ℝ ∞ u y) (e : Space3) :
    Δ (helmholtzDirectionalDeriv e u) x = helmholtzDirectionalDeriv e (Δ u) x := by
  let b := stdOrthonormalBasis ℝ Space3
  have heLap : (Δ u) =ᶠ[𝓝 x] (fun y => ∑ i, helmholtzDirectionalDeriv (b i)
      (helmholtzDirectionalDeriv (b i) u) y) :=
    (hU.eventually_mem hx).mono fun y hy => laplacian_eq_sum_directionalDeriv (hu y hy)
  have hDiff (i : Fin (Module.finrank ℝ Space3)) :
      DifferentiableAt ℝ (helmholtzDirectionalDeriv (b i)
        (helmholtzDirectionalDeriv (b i) u)) x :=
    (contDiffAt_helmholtzDirectionalDeriv
      (contDiffAt_helmholtzDirectionalDeriv (hu x hx) (b i)) (b i)).differentiableAt (by simp)
  have hDiffLap : helmholtzDirectionalDeriv e (Δ u) x =
      ∑ i, helmholtzDirectionalDeriv e
        (helmholtzDirectionalDeriv (b i) (helmholtzDirectionalDeriv (b i) u)) x := by
    unfold helmholtzDirectionalDeriv
    rw [heLap.fderiv_eq, fderiv_fun_sum (fun i _ => hDiff i)]
    simp only [sum_apply]
    rfl
  rw [laplacian_eq_sum_directionalDeriv (contDiffAt_helmholtzDirectionalDeriv (hu x hx) e),
    hDiffLap]
  apply Finset.sum_congr rfl
  intro i _
  have hNear : helmholtzDirectionalDeriv (b i) (helmholtzDirectionalDeriv e u) =ᶠ[𝓝 x]
      helmholtzDirectionalDeriv e (helmholtzDirectionalDeriv (b i) u) :=
    (hU.eventually_mem hx).mono fun y hy => helmholtzDirectionalDeriv_comm (hu y hy) (b i) e
  change helmholtzDirectionalDeriv (b i)
      (helmholtzDirectionalDeriv (b i) (helmholtzDirectionalDeriv e u)) x = _
  calc
    _ = helmholtzDirectionalDeriv (b i)
        (helmholtzDirectionalDeriv e (helmholtzDirectionalDeriv (b i) u)) x :=
      congrArg (fun L : Space3 →L[ℝ] ℂ => L (b i)) hNear.fderiv_eq
    _ = _ := helmholtzDirectionalDeriv_comm (contDiffAt_helmholtzDirectionalDeriv (hu x hx) (b i)) _ _

/-- A fixed Euclidean directional derivative preserves the interior
Helmholtz equation. -/
theorem SolvesHelmholtzOn.directionalDeriv
    {k : ℝ} {U : Set Space3} {u : Space3 → ℂ}
    (hu : SolvesHelmholtzOn k u U) (hk : 0 < k) (hU : IsOpen U) (e : Space3) :
    SolvesHelmholtzOn k (helmholtzDirectionalDeriv e u) U := by
  have hs (y : Space3) (hy : y ∈ U) := hu.contDiffAt_interior hk hU hy
  intro x hx
  refine ⟨(contDiffAt_helmholtzDirectionalDeriv (hs x hx) e).of_le (by simp), ?_⟩
  have hNear : (Δ u) =ᶠ[𝓝 x] (fun y => (-(k : ℂ) ^ 2) * u y) :=
    (hU.eventually_mem hx).mono fun y hy => by
      simpa only [neg_mul] using eq_neg_of_add_eq_zero_left (hu y hy).2
  rw [laplacian_helmholtzDirectionalDeriv_comm hU hx hs e]
  unfold helmholtzDirectionalDeriv
  have hd := (hs x hx).differentiableAt (by simp)
  rw [hNear.fderiv_eq, fderiv_const_mul hd]
  simp [neg_mul]

theorem SolvesHelmholtzOn.iteratedDirectionalDeriv
    {k : ℝ} {U : Set Space3} {u : Space3 → ℂ}
    (hu : SolvesHelmholtzOn k u U) (hk : 0 < k) (hU : IsOpen U) (e : Space3) (n : ℕ) :
    SolvesHelmholtzOn k (helmholtzIteratedDirectionalDeriv e n u) U := by
  induction n with
  | zero => simpa using hu
  | succ n ih =>
    rw [helmholtzIteratedDirectionalDeriv_succ]
    exact ih.directionalDeriv hk hU e

/-- The ordinary real derivative on an affine ray is the corresponding
ambient fixed-direction derivative at every order. -/
theorem iteratedDeriv_normalRay_eq_helmholtzIteratedDirectionalDeriv
    {k : ℝ} {U : Set Space3} {u : Space3 → ℂ}
    (hu : SolvesHelmholtzOn k u U) (hk : 0 < k) (hU : IsOpen U)
    (p e : Space3) (n : ℕ) {t : ℝ} (ht : normalRay p e t ∈ U) :
    iteratedDeriv n (u ∘ normalRay p e) t =
      helmholtzIteratedDirectionalDeriv e n u (normalRay p e t) := by
  have hRay : Continuous (normalRay p e) := by
    unfold normalRay
    exact continuous_const.add (continuous_id.smul continuous_const)
  induction n generalizing t with
  | zero => simp
  | succ n ih =>
    have hNear : iteratedDeriv n (u ∘ normalRay p e) =ᶠ[𝓝 t]
        helmholtzIteratedDirectionalDeriv e n u ∘ normalRay p e :=
      (hRay.continuousAt.eventually (hU.eventually_mem ht)).mono fun y hy => ih hy
    rw [iteratedDeriv_succ, hNear.deriv_eq, helmholtzIteratedDirectionalDeriv_succ]
    have hd := ((hu.iteratedDirectionalDeriv hk hU e n) _ ht).1.differentiableAt (by simp)
    exact (hd.hasFDerivAt.comp_hasDerivAt t (normalRay_hasDerivAt p e t)).deriv

end InverseScattering
