module

public import InverseScattering.Helmholtz
public import InverseScattering.NormalTrace
import Mathlib.Analysis.Calculus.FDeriv.Symmetric

/-! # Wall jets forced by zero Cauchy data -/

public section

open Set Filter Topology
open scoped InnerProductSpace Laplacian

set_option autoImplicit false

namespace InverseScattering

variable {E F : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F]

/-- A unit normal and local wall curves that realize every direction orthogonal
to it. The curves need only be differentiable at their marked point. -/
structure HasWallTangents (W : Set E) (ν : E → E) : Prop where
  unit : ∀ x ∈ W, ‖ν x‖ = 1
  curves : ∀ x ∈ W, ∀ v : E, ⟪ν x, v⟫_ℝ = 0 →
    ∃ γ : ℝ → E, γ 0 = x ∧ HasDerivAt γ v 0 ∧ ∀ᶠ t in 𝓝 0, γ t ∈ W

/-- Localizing to an open patch preserves the tangent-curve condition. -/
theorem HasWallTangents.inter_open_left {W U : Set E} {ν : E → E}
    (hWall : HasWallTangents W ν) (hU : IsOpen U) :
    HasWallTangents (U ∩ W) ν := by
  refine ⟨fun x hx => hWall.unit x hx.2, ?_⟩
  intro x hx v hv
  obtain ⟨γ, hAt, hDeriv, hNear⟩ := hWall.curves x hx.2 v hv
  have hCont : Tendsto γ (𝓝 (0 : ℝ)) (𝓝 x) := hAt ▸ hDeriv.continuousAt.tendsto
  exact ⟨γ, hAt, hDeriv, (hCont.eventually (hU.eventually_mem hx.1)).and hNear⟩

private theorem derivative_apply_eq_zero_on_wall_curve
    {W : Set E} {f : E → F} {L : E →L[ℝ] F} {x v : E} {γ : ℝ → E}
    (hf : HasFDerivAt f L x) (hZero : EqOn f 0 W)
    (hAt : γ 0 = x) (hDeriv : HasDerivAt γ v 0) (hWall : ∀ᶠ t in 𝓝 0, γ t ∈ W) :
    L v = 0 := by
  have hDiff : HasDerivAt (f ∘ γ) (L v) 0 :=
    hf.comp_hasDerivAt_of_eq 0 hDeriv hAt.symm
  have hConst : HasDerivAt (f ∘ γ) 0 0 :=
    (hasDerivAt_const (0 : ℝ) (0 : F)).congr_of_eventuallyEq
      (hWall.mono fun _ ht => hZero ht)
  exact hDiff.deriv.symm.trans hConst.deriv

private theorem wallTangent_sub_normal {n : E} (hn : ‖n‖ = 1) (v : E) :
    ⟪n, v - ⟪n, v⟫_ℝ • n⟫_ℝ = 0 := by
  rw [inner_sub_right, real_inner_smul_right, real_inner_self_eq_norm_sq, hn]
  simp

private theorem clm_eq_normal_smul_of_zero_tangents
    {n : E} (hn : ‖n‖ = 1) (L : E →L[ℝ] F)
    (hL : ∀ v, ⟪n, v⟫_ℝ = 0 → L v = 0) (v : E) :
    L v = ⟪n, v⟫_ℝ • L n := by
  have h := hL _ (wallTangent_sub_normal hn v)
  rwa [map_sub, map_smul, sub_eq_zero] at h

/-- Differentiating the zero Dirichlet trace kills every tangent component.
The zero normal derivative then kills the full differential. -/
theorem fderiv_eqOn_zero_of_wall_cauchy
    {W : Set E} {ν : E → E} {f : E → F} (hWall : HasWallTangents W ν)
    (hf : ∀ x ∈ W, DifferentiableAt ℝ f x) (hZero : EqOn f 0 W)
    (hNormal : ∀ x ∈ W, fderiv ℝ f x (ν x) = 0) :
    EqOn (fderiv ℝ f) 0 W := by
  intro x hx
  apply ContinuousLinearMap.ext
  intro v
  have hTan (w : E) (hw : ⟪ν x, w⟫_ℝ = 0) : fderiv ℝ f x w = 0 := by
    obtain ⟨γ, hAt, hDeriv, hNear⟩ := hWall.curves x hx w hw
    exact derivative_apply_eq_zero_on_wall_curve (hf x hx).hasFDerivAt hZero hAt hDeriv hNear
  change fderiv ℝ f x v = 0
  rw [clm_eq_normal_smul_of_zero_tangents (hWall.unit x hx) _ hTan v, hNormal x hx, smul_zero]

/-- With a zero differential on the wall, differentiating its trace kills
each tangential row of the Hessian. Symmetry leaves only the normal-normal
entry, which equals the Laplacian. -/
theorem secondFDeriv_eqOn_zero_of_wall_firstJet_and_laplacian
    [FiniteDimensional ℝ E] {W : Set E} {ν : E → E} {f : E → F}
    (hWall : HasWallTangents W ν) (hf : ∀ x ∈ W, ContDiffAt ℝ 2 f x)
    (hFirst : EqOn (fderiv ℝ f) 0 W) (hLaplace : EqOn (Δ f) 0 W) :
    EqOn (fderiv ℝ (fderiv ℝ f)) 0 W := by
  intro x hx
  let H := fderiv ℝ (fderiv ℝ f) x
  have hD : DifferentiableAt ℝ (fderiv ℝ f) x :=
    ((hf x hx).fderiv_right (m := 1) (by decide)).differentiableAt_one
  have hTan (v : E) (hv : ⟪ν x, v⟫_ℝ = 0) : H v = 0 := by
    obtain ⟨γ, hAt, hDeriv, hNear⟩ := hWall.curves x hx v hv
    exact derivative_apply_eq_zero_on_wall_curve hD.hasFDerivAt hFirst hAt hDeriv hNear
  have hRow (v : E) : H v = ⟪ν x, v⟫_ℝ • H (ν x) :=
    clm_eq_normal_smul_of_zero_tangents (hWall.unit x hx) H hTan v
  have hSym (v w : E) : H v w = H w v :=
    ((hf x hx).isSymmSndFDerivAt (by simp)).eq v w
  have hForm (v w : E) : H v w = (⟪ν x, v⟫_ℝ * ⟪ν x, w⟫_ℝ) • H (ν x) (ν x) := by
    have hRight : H (ν x) w = ⟪ν x, w⟫_ℝ • H (ν x) (ν x) := by
      rw [hSym (ν x) w, hRow w, smul_apply]
    rw [hRow v, smul_apply, hRight, smul_smul]
  let b := stdOrthonormalBasis ℝ E
  have hParseval : (∑ i, ⟪ν x, b i⟫_ℝ ^ 2) = 1 := by
    simpa [Real.norm_eq_abs, sq_abs, hWall.unit x hx] using b.sum_sq_norm_inner_left (ν x)
  have hTrace : Δ f x = H (ν x) (ν x) := by
    rw [InnerProductSpace.laplacian_eq_iteratedFDeriv_orthonormalBasis f b]
    change (∑ i, iteratedFDeriv ℝ 2 f x ![b i, b i]) = H (ν x) (ν x)
    simp only [iteratedFDeriv_two_apply, Matrix.cons_val_zero, Matrix.cons_val_one]
    change (∑ i, H (b i) (b i)) = H (ν x) (ν x)
    calc
      _ = ∑ i, (⟪ν x, b i⟫_ℝ ^ 2) • H (ν x) (ν x) :=
        Finset.sum_congr rfl fun i _ => by rw [hForm, pow_two]
      _ = _ := by rw [← Finset.sum_smul, hParseval, one_smul]
  have hNormal : H (ν x) (ν x) = 0 := hTrace.symm.trans (hLaplace hx)
  apply ContinuousLinearMap.ext
  intro v
  apply ContinuousLinearMap.ext
  intro w
  change H v w = 0
  rw [hForm, hNormal, smul_zero]

/-- A complex classical Helmholtz solution with zero Dirichlet and normal
traces on a regular wall has zero derivatives through order two there. -/
theorem helmholtz_zero_jet_of_wall_cauchy
    [FiniteDimensional ℝ E] {k : ℝ} {U W : Set E} {ν : E → E} {f : E → ℂ}
    (hWall : HasWallTangents W ν) (hWU : W ⊆ U) (hf : SolvesHelmholtzOn k f U)
    (hZero : EqOn f 0 W) (hNormal : ∀ x ∈ W, fderiv ℝ f x (ν x) = 0) :
    ∀ x ∈ W, f x = 0 ∧ fderiv ℝ f x = 0 ∧ fderiv ℝ (fderiv ℝ f) x = 0 := by
  have hDiff (x : E) (hx : x ∈ W) := (hf x (hWU hx)).1
  have hFirst := fderiv_eqOn_zero_of_wall_cauchy hWall
    (fun x hx => (hDiff x hx).differentiableAt (by decide)) hZero hNormal
  have hLaplace : EqOn (Δ f) 0 W := by
    intro x hx
    have hEq := (hf x (hWU hx)).2
    simpa only [show f x = 0 from hZero hx, mul_zero, add_zero, Pi.zero_apply] using hEq
  have hSecond := secondFDeriv_eqOn_zero_of_wall_firstJet_and_laplacian hWall hDiff hFirst hLaplace
  exact fun x hx => ⟨hZero hx, hFirst hx, hSecond hx⟩

/-- The outward one-sided normal trace gives the same normal differential
when the field is already differentiable across the wall. -/
theorem fderiv_normal_eq_of_outerNormalTrace
    {f : E → F} {x n : E} {q : F} (hf : DifferentiableAt ℝ f x)
    (hTrace : HasOuterNormalTrace f x n q) : fderiv ℝ f x n = q := by
  have hRay := (hasDerivAt_normalRay (n := n) hf.hasFDerivAt).hasDerivWithinAt
    (s := Ioi (0 : ℝ))
  exact (hRay.derivWithin (uniqueDiffWithinAt_Ioi 0)).symm.trans
    (hTrace.derivWithin (uniqueDiffWithinAt_Ioi 0))

/-- Version of the zero-jet theorem using the physical one-sided ray trace. -/
theorem helmholtz_zero_jet_of_wall_outerNormalTrace
    [FiniteDimensional ℝ E] {k : ℝ} {U W : Set E} {ν : E → E} {f : E → ℂ}
    (hWall : HasWallTangents W ν) (hWU : W ⊆ U) (hf : SolvesHelmholtzOn k f U)
    (hZero : EqOn f 0 W) (hNormal : ∀ x ∈ W, HasOuterNormalTrace f x (ν x) 0) :
    ∀ x ∈ W, f x = 0 ∧ fderiv ℝ f x = 0 ∧ fderiv ℝ (fderiv ℝ f) x = 0 :=
  helmholtz_zero_jet_of_wall_cauchy hWall hWU hf hZero fun x hx =>
    fderiv_normal_eq_of_outerNormalTrace ((hf x (hWU hx)).1.differentiableAt (by decide)) (hNormal x hx)

end InverseScattering
