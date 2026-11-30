module

public import InverseScattering.PointEvaluationMatrix
public import InverseScattering.ExteriorRellich
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas

/-! # Testing a finite-dimensional solid defect inside a prescribed region -/

public section

open Filter Set Topology
open scoped BigOperators Matrix

set_option autoImplicit false

namespace InverseScattering

/-- If a finite-dimensional function space is determined by restriction to a
region, one can preselect distinct sites in that region, exactly its dimension
many, that determine every element. For a solid eigenspace the separating
property of an interior ball comes from unique continuation. -/
theorem exists_solidDefect_samples_of_restriction
    {K X : Type*} [Field K] (W : Submodule K (X → K)) [Module.Finite K W]
    (B : Set X) (hB : ∀ f ∈ W, (∀ x ∈ B, f x = 0) → f = 0) :
    ∃ sites : Fin (Module.finrank K W) ↪ B,
      ∀ f ∈ W, (∀ i, f (sites i : X) = 0) ↔ f = 0 := by
  classical
  let b := Module.finBasis K W
  let R : W →ₗ[K] B → K := LinearMap.pi fun x => (LinearMap.proj (x : X)).comp W.subtype
  have hR : Function.Injective R := by
    apply (injective_iff_map_eq_zero R).mpr
    intro f hf
    apply Subtype.ext
    apply hB f.val f.property
    intro x hx
    exact congrFun hf (⟨x, hx⟩ : B)
  have hInd : LinearIndependent K (R ∘ b) := b.linearIndependent.map' R
    (LinearMap.ker_eq_bot_of_injective hR)
  obtain ⟨sites, hdet⟩ :=
    (linearIndependent_iff_exists_det_pointEvaluation_ne_zero (R ∘ b)).mp hInd
  let T : (B → K) →ₗ[K] Fin (Module.finrank K W) → K :=
    LinearMap.pi fun i => LinearMap.proj (sites i)
  have hSample : LinearIndependent K (fun j => T (R (b j))) :=
    Matrix.linearIndependent_cols_of_det_ne_zero hdet
  refine ⟨sites, fun f hf => ⟨?_, fun hz => by simp [hz]⟩⟩
  intro hz
  let v : W := ⟨f, hf⟩
  let S := T.comp R
  have hRel : (∑ j, b.repr v j • T (R (b j))) = 0 := by
    change (∑ j, b.repr v j • S (b j)) = 0
    simp_rw [← map_smul]
    rw [← map_sum, b.sum_repr]
    exact funext hz
  have hc := Fintype.linearIndependent_iff.mp hSample (fun j => b.repr v j) hRel
  have hv : v = 0 := by
    rw [← b.sum_repr v]
    simp only [hc, zero_smul, Finset.sum_const_zero]
  exact congrArg Subtype.val hv

/-- When the other-wall restriction has kernel `C`, one can preselect exactly
`dim W - dim C` distinct wall points whose values detect membership in `C`.
Equal dimensions give an empty family of samples. -/
theorem exists_solidDefect_samples_iff_mem_kernel
    {K W Γ : Type*} [Field K] [AddCommGroup W] [Module K W] [Module.Finite K W]
    (R : W →ₗ[K] Γ → K) (C : Submodule K W) (hKer : LinearMap.ker R = C) :
    ∃ sites : Fin (Module.finrank K W - Module.finrank K C) ↪ Γ,
      ∀ w : W, w ∈ C ↔ ∀ i, R w (sites i) = 0 := by
  have hDim : Module.finrank K (LinearMap.range R) = Module.finrank K W - Module.finrank K C := by
    have h := LinearMap.finrank_range_add_finrank_ker R
    rw [hKer] at h
    omega
  obtain ⟨sites, hSites⟩ := exists_solidDefect_samples_of_restriction
    (LinearMap.range R) (univ : Set Γ) (fun f _ h => funext fun p => h p (mem_univ p))
  rw [← hDim]
  refine ⟨⟨fun i => (sites i : Γ), Subtype.val_injective.comp sites.injective⟩, ?_⟩
  intro w
  rw [← hKer, LinearMap.mem_ker]
  exact (hSites (R w) (LinearMap.mem_range_self R w)).symm

/-- Angular projection error plus the squared moduli of the selected
solid-defect values. The values can come from a separated layer formula. -/
noncomputable def solidDefectResidual {X : Type*} {B : Set X} {m : ℕ}
    (angular : ℝ) (defect : X → ℂ) (sites : Fin m → B) : ℝ :=
  angular + ∑ j, ‖defect (sites j : X)‖ ^ 2

theorem solidDefectResidual_nonneg {X : Type*} {B : Set X} {m : ℕ}
    {angular : ℝ} (hAngular : 0 ≤ angular) (defect : X → ℂ) (sites : Fin m → B) :
    0 ≤ solidDefectResidual angular defect sites :=
  add_nonneg hAngular (Finset.sum_nonneg fun _ _ => sq_nonneg _)

theorem solidDefectResidual_eq_zero_iff {X : Type*} {B : Set X} {m : ℕ}
    {angular : ℝ} (hAngular : 0 ≤ angular) (defect : X → ℂ) (sites : Fin m → B) :
    solidDefectResidual angular defect sites = 0 ↔
      angular = 0 ∧ ∀ j, defect (sites j : X) = 0 := by
  rw [solidDefectResidual, add_eq_zero_iff_of_nonneg hAngular
    (Finset.sum_nonneg fun _ _ => sq_nonneg _)]
  simp [Finset.sum_eq_zero_iff_of_nonneg (fun _ _ => sq_nonneg _)]

@[simp] theorem solidDefectResidual_zero_index {X : Type*} {B : Set X}
    (angular : ℝ) (defect : X → ℂ) (sites : Fin 0 → B) :
    solidDefectResidual angular defect sites = angular := by
  simp [solidDefectResidual]

/-- If zero angular error together with membership in the nonradiating
adjustment space characterizes a full match, the preselected wall probes
provide a single nonnegative residual for that match. -/
theorem exists_solidDefectResidual_on_wall_iff_fullMatch
    {W Γ A : Type*} [AddCommGroup W] [Module ℂ W] [Module.Finite ℂ W]
    (R : W →ₗ[ℂ] Γ → ℂ) (C : Submodule ℂ W) (hKer : LinearMap.ker R = C)
    (angular : A → ℝ) (defect : A → W) (fullMatch : A → Prop)
    (hAngular : ∀ a, 0 ≤ angular a)
    (hFull : ∀ a, fullMatch a ↔ angular a = 0 ∧ defect a ∈ C) :
    ∃ sites : Fin (Module.finrank ℂ W - Module.finrank ℂ C) ↪ Γ,
      ∀ a, let residual := angular a + ∑ i, ‖R (defect a) (sites i)‖ ^ 2
        0 ≤ residual ∧ (residual = 0 ↔ fullMatch a) := by
  obtain ⟨sites, hSites⟩ := exists_solidDefect_samples_iff_mem_kernel R C hKer
  let q (i : Fin (Module.finrank ℂ W - Module.finrank ℂ C)) : (univ : Set Γ) :=
    ⟨sites i, mem_univ _⟩
  refine ⟨sites, fun a => ⟨solidDefectResidual_nonneg (hAngular a) (R (defect a)) q, ?_⟩⟩
  change solidDefectResidual (angular a) (R (defect a)) q = 0 ↔ fullMatch a
  rw [solidDefectResidual_eq_zero_iff (hAngular a), hFull a, hSites (defect a)]

/-- A single system of sites works for all exact observations from the known
obstacle. The PDE input is that zero angular error puts its defect in the
solid eigenspace and that zero angular error together with zero defect
characterizes the full physical match. The test also covers a zero-dimensional
solid eigenspace, with an empty sum of samples. -/
theorem exists_solidDefectResidual_iff_fullMatch
    {X A : Type*} (W : Submodule ℂ (X → ℂ)) [Module.Finite ℂ W]
    (B : Set X) (hB : ∀ f ∈ W, (∀ x ∈ B, f x = 0) → f = 0)
    (angular : A → ℝ) (defect : A → X → ℂ) (fullMatch : A → Prop)
    (hAngular : ∀ a, 0 ≤ angular a)
    (hMeasured : ∀ a, angular a = 0 → defect a ∈ W)
    (hFull : ∀ a, fullMatch a ↔ angular a = 0 ∧ defect a = 0) :
    ∃ sites : Fin (Module.finrank ℂ W) ↪ B, ∀ a,
      0 ≤ solidDefectResidual (angular a) (defect a) sites ∧
      (solidDefectResidual (angular a) (defect a) sites = 0 ↔ fullMatch a) := by
  obtain ⟨sites, hsites⟩ := exists_solidDefect_samples_of_restriction W B hB
  refine ⟨sites, fun a => ⟨solidDefectResidual_nonneg (hAngular a) _ _, ?_⟩⟩
  rw [solidDefectResidual_eq_zero_iff (hAngular a), hFull a]
  constructor
  · rintro ⟨hzero, hvalues⟩
    exact ⟨hzero, (hsites (defect a) (hMeasured a hzero)).mp hvalues⟩
  · rintro ⟨hzero, hdefect⟩
    exact ⟨hzero, by simp [hdefect]⟩

/-- Interior probes for an actual solid, whose fields are functions on the
solid subtype. Ambient Helmholtz representatives give the separating property
of any prescribed interior ball by unique continuation. -/
theorem exists_solidDefectResidual_on_ball_iff_fullMatch
    {A : Type*} {k r : ℝ} {U : Set Space3} {c : Space3}
    (hk : 0 < k) (hr : 0 < r) (hOpen : IsOpen U) (hConn : IsPreconnected U)
    (hBall : Metric.ball c r ⊆ U)
    (W : Submodule ℂ (U → ℂ)) [Module.Finite ℂ W]
    (hModes : ∀ f ∈ W, ∃ v : Space3 → ℂ, SolvesHelmholtzOn k v U ∧
      ∀ x : U, v x = f x)
    (angular : A → ℝ) (defect : A → U → ℂ) (fullMatch : A → Prop)
    (hAngular : ∀ a, 0 ≤ angular a)
    (hMeasured : ∀ a, angular a = 0 → defect a ∈ W)
    (hFull : ∀ a, fullMatch a ↔ angular a = 0 ∧ defect a = 0) :
    ∃ sites : Fin (Module.finrank ℂ W) ↪ {x : U | (x : Space3) ∈ Metric.ball c r},
      ∀ a, 0 ≤ solidDefectResidual (angular a) (defect a) sites ∧
      (solidDefectResidual (angular a) (defect a) sites = 0 ↔ fullMatch a) := by
  apply exists_solidDefectResidual_iff_fullMatch W _ _ angular defect fullMatch
    hAngular hMeasured hFull
  intro f hf hz
  obtain ⟨v, hv, hrep⟩ := hModes f hf
  have hc : c ∈ Metric.ball c r := Metric.mem_ball_self hr
  have hNear : ∀ᶠ x in 𝓝 c, v x = 0 :=
    (Metric.isOpen_ball.eventually_mem hc).mono fun x hx =>
      (hrep ⟨x, hBall hx⟩).trans (hz ⟨x, hBall hx⟩ hx)
  have hzero := eqOn_zero_of_helmholtz_of_eventuallyEq_zero hk hOpen hConn hv (hBall hc) hNear
  funext x
  exact (hrep x).symm.trans (hzero x.property)

end InverseScattering
