module

public import InverseScattering.CylindricalHelmholtz
public import InverseScattering.HelmholtzSymmetry
public import InverseScattering.ShellMatching
public import InverseScattering.WallCauchyJets
import Mathlib.Topology.Connected.LocallyPathConnected
import Mathlib.Analysis.Normed.Algebra.Exponential
import Mathlib.Analysis.Normed.Module.Connected
import Mathlib.Tactic.NormNum

/-! # Infinitesimal axial symmetry inherited from the physical far field -/

public section

open Filter Metric Set Topology NormedSpace
open scoped InnerProductSpace

set_option autoImplicit false

namespace InverseScattering

private theorem isPreconnected_farNorm {R : ℝ} (hR : 0 ≤ R) :
    IsPreconnected {x : Space3 | R < ‖x‖} := by
  have hdim : 1 < Module.rank ℝ Space3 := by
    rw [← Module.finrank_eq_rank, finrank_euclideanSpace_fin]
    norm_num
  let polar : ℝ × Space3 → Space3 := fun p => p.1 • p.2
  have hc : Continuous polar := continuous_fst.smul continuous_snd
  have hdom : IsPreconnected (Ioi R ×ˢ sphere (0 : Space3) 1) :=
    isPreconnected_Ioi.prod (isPreconnected_sphere hdim (0 : Space3) 1)
  have hpc := hdom.image polar hc.continuousOn
  have heq : polar '' (Ioi R ×ˢ sphere (0 : Space3) 1) = {x | R < ‖x‖} := by
    ext x
    constructor
    · rintro ⟨p, hp, rfl⟩
      have hp₂ : ‖p.2‖ = 1 := by simpa only [mem_sphere, dist_zero_right] using hp.2
      have hp₁ : R < p.1 := hp.1
      simpa only [mem_ofPred_eq, polar, norm_smul, Real.norm_of_nonneg (hR.trans hp₁.le),
        hp₂, mul_one] using hp₁
    · intro hx
      have hx0 := hR.trans_lt hx
      have hn : ‖x‖ ≠ 0 := hx0.ne'
      refine ⟨(‖x‖, ‖x‖⁻¹ • x), ⟨hx, ?_⟩, ?_⟩
      · rw [mem_sphere, dist_zero_right, norm_smul,
          Real.norm_of_nonneg (inv_nonneg.mpr hx0.le), inv_mul_cancel₀ hn]
      · simp only [polar, smul_smul, mul_inv_cancel₀ hn, one_smul]
  rwa [heq] at hpc

/-- An isometry fixing the incident direction and preserving the far-field
pattern preserves the total field throughout the far exterior. This does
not require invariance of the obstacle itself. -/
theorem total_eqOn_farExterior_of_invariant_farField
    {k R : ℝ} {d : UnitSphere3} {D : Set Space3} {u s : Space3 → ℂ}
    {a : UnitSphere3 → ℂ} (hk : 0 < k) (hR : 0 ≤ R)
    (hTail : {x | R < ‖x‖} ⊆ (closure D)ᶜ)
    (hu : SoundSoftPlaneWaveField k d D u s a)
    (A : Space3 ≃ₗᵢ[ℝ] Space3) (hAxis : A (d : Space3) = d)
    (hFar : a ∘ sphereIsometry A = a) :
    EqOn (u ∘ A) u {x | R < ‖x‖} := by
  let V : Set Space3 := {x | R < ‖x‖}
  have hV : IsOpen V := isOpen_lt continuous_const continuous_norm
  have hMap : MapsTo A V V := fun x hx => by
    change R < ‖A x‖
    rwa [A.norm_map]
  have hPDE : SolvesHelmholtzOn k (u ∘ A) V :=
    (hu.equation.comp_isometry A).mono fun _ hx => hTail (hMap hx)
  have hTotal : EqOn (u ∘ A) (planeWave k d + s ∘ A) V := by
    intro x hx
    have h := hu.decomposition (hTail (hMap hx))
    simp only [Function.comp_apply, Pi.add_apply] at h ⊢
    rwa [planeWave_of_axis_fixed k (d : Space3) x A hAxis] at h
  exact eqOn_total_of_same_scattered_farField hk hR hV (isPreconnected_farNorm hR)
    Subset.rfl hPDE (hu.equation.mono hTail) hTotal (hu.decomposition.mono hTail)
    (hFar ▸ hu.farField.comp_isometry A) hu.farField

/-- If a continuous family of isometries starts at the identity and the
field is invariant on a fixed open anchor set, each point of a connected
exterior inherits invariance for all sufficiently small parameters.
Compactness of a joining path keeps it in the overlap of the two PDE
domains during those small motions. -/
theorem eventually_total_eq_of_far_isometry_invariance
    {k : ℝ} {U V : Set Space3} {u : Space3 → ℂ}
    (hk : 0 < k) (hU : IsOpen U) (hConn : IsPreconnected U)
    (hu : SolvesHelmholtzOn k u U)
    (A : ℝ → Space3 ≃ₗᵢ[ℝ] Space3)
    (hA : Continuous (fun p : ℝ × Space3 => A p.1 p.2)) (h0 : ∀ x, A 0 x = x)
    (hV : IsOpen V) (hVU : V ⊆ U) (hNe : V.Nonempty)
    (hEq : ∀ t, EqOn (u ∘ A t) u V) {x : Space3} (hx : x ∈ U) :
    ∀ᶠ t in 𝓝 (0 : ℝ), u (A t x) = u x := by
  obtain ⟨p, hp⟩ := hNe
  have hpc : IsPathConnected U :=
    hU.isConnected_iff_isPathConnected.mp ⟨⟨p, hVU hp⟩, hConn⟩
  have hJoin := hpc.joinedIn p (hVU hp) x hx
  let γ := hJoin.somePath
  have hK : IsCompact (range γ) := isCompact_range γ.continuous
  have hKU : range γ ⊆ U := range_subset_iff.mpr hJoin.somePath_mem
  have hKeep : ∀ᶠ t in 𝓝 (0 : ℝ), ∀ y ∈ range γ, A t y ∈ U :=
    hK.eventually_forall_of_forall_eventually fun y hy =>
      (hU.preimage hA).eventually_mem (show A 0 y ∈ U by rw [h0]; exact hKU hy)
  filter_upwards [hKeep] with t ht
  let W := U ∩ A t ⁻¹' U
  let G := connectedComponentIn W p
  have hW : IsOpen W := hU.inter (hU.preimage (A t).continuous)
  have hGOpen : IsOpen G := hW.connectedComponentIn
  have hKW : range γ ⊆ W := fun y hy => ⟨hKU hy, ht y hy⟩
  have hG : G ⊆ W := connectedComponentIn_subset _ _
  have hpW : p ∈ W := hKW γ.source_mem_range
  have hxG : x ∈ G :=
    (isPreconnected_range γ.continuous).subset_connectedComponentIn γ.source_mem_range
      hKW γ.target_mem_range
  have hw : SolvesHelmholtzOn k (u ∘ A t - u) G :=
    ((hu.comp_isometry (A t)).mono (hG.trans inter_subset_right)).sub
      (hu.mono (hG.trans inter_subset_left))
  have hzero : ∀ᶠ y in 𝓝 p, (u ∘ A t - u) y = 0 :=
    (hV.eventually_mem hp).mono (fun _ hy => sub_eq_zero.mpr (hEq t hy))
  exact sub_eq_zero.mp (eqOn_zero_of_helmholtz_of_eventuallyEq_zero hk hGOpen
    isPreconnected_connectedComponentIn hw (mem_connectedComponentIn hpW) hzero hxG)

private theorem axialRotation_joint_continuous :
    Continuous (fun p : ℝ × Space3 => axialRotation p.1 p.2) := by
  let : NormedAlgebra ℚ (Space3 →L[ℝ] Space3) :=
    NormedAlgebra.restrictScalars ℚ ℝ (Space3 →L[ℝ] Space3)
  simp only [axialRotation_apply_exp]
  exact (exp_continuous.comp (continuous_fst.smul continuous_const)).clm_apply continuous_snd

/-- The physical total field has zero infinitesimal axial rotation
throughout an arbitrary connected candidate exterior when its far field
and incidence are invariant under those rotations. -/
theorem angularDerivative_axial_eq_zero_of_invariant_farField
    {k R : ℝ} {d : UnitSphere3} {D : Set Space3} {u s : Space3 → ℂ}
    {a : UnitSphere3 → ℂ} (hk : 0 < k) (hR : 0 ≤ R)
    (hConn : IsPreconnected (closure D)ᶜ) (hTail : {x | R < ‖x‖} ⊆ (closure D)ᶜ)
    (hu : SoundSoftPlaneWaveField k d D u s a)
    (hAxis : ∀ t, axialRotation t (d : Space3) = d)
    (hFar : ∀ t, a ∘ sphereIsometry (axialRotation t) = a) :
    EqOn (angularDerivative 0 1 u) 0 (closure D)ᶜ := by
  have hNe : {x : Space3 | R < ‖x‖}.Nonempty := by
    obtain ⟨p, hp⟩ := exists_norm_eq Space3 (c := R + 1) (add_nonneg hR zero_le_one)
    exact ⟨p, by simpa only [mem_ofPred_eq, hp] using lt_add_one R⟩
  intro x hx
  have hev := eventually_total_eq_of_far_isometry_invariance hk
    isClosed_closure.isOpen_compl hConn hu.equation axialRotation axialRotation_joint_continuous
    axialRotation_zero (isOpen_lt continuous_const continuous_norm) hTail hNe
    (fun t => total_eqOn_farExterior_of_invariant_farField hk hR hTail hu
      (axialRotation t) (hAxis t) (hFar t)) hx
  have hd := (hu.equation x hx).1.differentiableAt (by decide)
  have hDerivative := hd.hasFDerivAt.comp_hasDerivAt_of_eq 0
    (axialRotation_hasDerivAt_zero x) (axialRotation_zero x).symm
  have heq : (fun _ : ℝ => u x) =ᶠ[𝓝 0] (u ∘ fun t => axialRotation t x) :=
    hev.mono fun _ h => h.symm
  have hConst := hDerivative.congr_of_eventuallyEq heq
  exact hConst.unique (hasDerivAt_const 0 (u x))

/-- Vanishing of the axial derivative in the exterior propagates to its
accessible wall under a differentiable ambient representative. A zero
Dirichlet trace and dense nonvanishing normal derivative then force the
rotation generator to be tangent everywhere on the wall. -/
theorem axialGenerator_tangent_of_dense_nonzero_normal {D : Set Space3}
    {u : Space3 → ℂ} {ν : Space3 → Space3}
    (hAccess : frontier D ⊆ closure (closure D)ᶜ)
    (hWall : HasWallTangents (frontier D) ν)
    (hν : ContinuousOn ν (frontier D))
    (hReg : ∀ x ∈ frontier D, ContDiffAt ℝ 1 u x)
    (hDir : EqOn u 0 (frontier D))
    (hAngular : EqOn (angularDerivative 0 1 u) 0 (closure D)ᶜ)
    (hDense : frontier D ⊆ closure {x ∈ frontier D | fderiv ℝ u x (ν x) ≠ 0}) :
    ∀ x ∈ frontier D, ⟪ν x, planeGenerator 0 1 x⟫_ℝ = 0 := by
  let J := planeGenerator 0 1
  let S := {x ∈ frontier D | fderiv ℝ u x (ν x) ≠ 0}
  have hTan (x : Space3) (hx : x ∈ S) : ⟪ν x, J x⟫_ℝ = 0 := by
    have hDiff := (hReg x hx.1).differentiableAt_one
    have hNorm := hWall.unit x hx.1
    let w := J x - ⟪ν x, J x⟫_ℝ • ν x
    have hw : ⟪ν x, w⟫_ℝ = 0 := by
      dsimp only [w]
      rw [inner_sub_right, real_inner_smul_right, real_inner_self_eq_norm_sq, hNorm]
      simp
    obtain ⟨γ, hAt, hDeriv, hNear⟩ := hWall.curves x hx.1 w hw
    have hDer := hDiff.hasFDerivAt.comp_hasDerivAt_of_eq 0 hDeriv hAt.symm
    have hConst : HasDerivAt (u ∘ γ) 0 0 :=
      (hasDerivAt_const (0 : ℝ) (0 : ℂ)).congr_of_eventuallyEq
        (hNear.mono fun _ ht => hDir ht)
    have hW : fderiv ℝ u x w = 0 := hDer.unique hConst
    have hAngularCont : ContinuousAt (angularDerivative 0 1 u) x :=
      ((hReg x hx.1).continuousAt_fderiv (by decide)).clm_apply J.continuous.continuousAt
    have hAz : fderiv ℝ u x (J x) = 0 :=
      hAngularCont.continuousWithinAt.eq_const_of_mem_closure (hAccess hx.1) hAngular
    dsimp only [w] at hW
    rw [map_sub, map_smul, hAz, zero_sub, neg_eq_zero] at hW
    exact (smul_eq_zero.mp hW).resolve_right hx.2
  intro x hx
  have hC : ContinuousWithinAt (fun y => ⟪ν y, J y⟫_ℝ) S x :=
    ((hν x hx).mono (fun _ hy => hy.1)).inner J.continuous.continuousWithinAt
  exact hC.eq_const_of_mem_closure (hDense hx) hTan

end InverseScattering
