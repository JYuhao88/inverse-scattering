module

public import InverseScattering.CylinderDirichletGap
public import InverseScattering.CommonExteriorChamber
import Mathlib.Analysis.InnerProductSpace.Dual
import Mathlib.MeasureTheory.Integral.Pi
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # The cylinder energy gap in the physical scattering coordinates -/

public section

open MeasureTheory Set

noncomputable section
namespace InverseScattering

/-- Delete the axial coordinate from three-space. -/
def cylinderHorizontal (i : Fin 3) : Space3 →L[ℝ] CylinderPlane :=
  (show Space3 →ₗ[ℝ] CylinderPlane from
    { toFun := fun x => WithLp.toLp 2 (fun j => x (i.succAbove j))
      map_add' := by intro x y; ext; rfl
      map_smul' := by intro r x; ext; rfl }).toContinuousLinearMap

private def cylinderHorizontalInclusion (i : Fin 3) : CylinderPlane →L[ℝ] Space3 :=
  (show CylinderPlane →ₗ[ℝ] Space3 from
    { toFun := fun x => WithLp.toLp 2 (i.insertNth 0 (WithLp.ofLp x))
      map_add' := by
        intro x y
        ext j
        by_cases h : j = i
        · subst j
          simp
        · obtain ⟨j, rfl⟩ := Fin.exists_succAbove_eq h
          simp [Fin.insertNth_apply_succAbove]
      map_smul' := by
        intro r x
        ext j
        by_cases h : j = i
        · subst j
          simp
        · obtain ⟨j, rfl⟩ := Fin.exists_succAbove_eq h
          simp [Fin.insertNth_apply_succAbove] }).toContinuousLinearMap

private theorem cylinderHorizontalInclusion_norm (i : Fin 3) (y : CylinderPlane) :
    ‖cylinderHorizontalInclusion i y‖ = ‖y‖ := by
  apply (sq_le_sq₀ (norm_nonneg _) (norm_nonneg _)).mp ?_ |>.antisymm
    ((sq_le_sq₀ (norm_nonneg _) (norm_nonneg _)).mp ?_)
  all_goals
    rw [EuclideanSpace.real_norm_sq_eq, EuclideanSpace.real_norm_sq_eq]
    simp [cylinderHorizontalInclusion, Fin.sum_univ_succAbove _ i]

private def cylinderMerge (i : Fin 3) : CylinderPlane × ℝ ≃ᵐ Space3 :=
  (MeasurableEquiv.prodComm : CylinderPlane × ℝ ≃ᵐ ℝ × CylinderPlane).trans
    (((MeasurableEquiv.refl ℝ).prodCongr
      (MeasurableEquiv.toLp 2 (Fin 2 → ℝ)).symm).trans
        ((MeasurableEquiv.piFinSuccAbove (fun _ : Fin 3 => ℝ) i).symm.trans
          (MeasurableEquiv.toLp 2 (Fin 3 → ℝ))))

private theorem cylinderMerge_measurePreserving (i : Fin 3) :
    MeasurePreserving (cylinderMerge i) := by
  have hSwap : MeasurePreserving
      (MeasurableEquiv.prodComm : CylinderPlane × ℝ ≃ᵐ ℝ × CylinderPlane) := by
    rw [Measure.volume_eq_prod, Measure.volume_eq_prod]
    exact Measure.measurePreserving_swap
  have hLp : MeasurePreserving ((MeasurableEquiv.refl ℝ).prodCongr
      (MeasurableEquiv.toLp 2 (Fin 2 → ℝ)).symm) := by
    rw [Measure.volume_eq_prod, Measure.volume_eq_prod]
    exact (MeasurePreserving.id volume).prod ((PiLp.volume_preserving_toLp (Fin 2)).symm _)
  exact hSwap.trans (hLp.trans
    (((volume_preserving_piFinSuccAbove (fun _ : Fin 3 => ℝ) i).symm _).trans
      (PiLp.volume_preserving_toLp (Fin 3))))

private theorem cylinderMerge_affine (i : Fin 3) (y : CylinderPlane) (z : ℝ) :
    cylinderMerge i (y, z) =
      z • EuclideanSpace.basisFun (Fin 3) ℝ i + cylinderHorizontalInclusion i y := by
  ext j
  by_cases h : j = i
  · subst j
    simp [cylinderMerge, cylinderHorizontalInclusion, EuclideanSpace.basisFun_apply,
      MeasurableEquiv.piFinSuccAbove_symm_apply, Fin.insertNthEquiv]
    rfl
  · obtain ⟨j, rfl⟩ := Fin.exists_succAbove_eq h
    simp [cylinderMerge, cylinderHorizontalInclusion, EuclideanSpace.basisFun_apply,
      MeasurableEquiv.piFinSuccAbove_symm_apply, Fin.insertNthEquiv, Fin.succAbove_ne]
    rfl

private theorem cylinderHorizontal_merge (i : Fin 3) (y : CylinderPlane) (z : ℝ) :
    cylinderHorizontal i (cylinderMerge i (y, z)) = y := by
  ext j
  simp [cylinderHorizontal, cylinderMerge, MeasurableEquiv.piFinSuccAbove_symm_apply,
    Fin.insertNthEquiv]
  rfl

/-- Three-dimensional Dirichlet energy on a cylinder about coordinate axis i. -/
theorem coordinateCylinderDirichletGap_real (i : Fin 3) {R : ℝ} (hR : 0 < R)
    (φ : Space3 → ℝ) (hφ : ContDiff ℝ 1 φ) (hCompact : HasCompactSupport φ)
    (hSupp : tsupport φ ⊆ cylinderHorizontal i ⁻¹' Metric.ball 0 R) :
    ((577 / 100) / R ^ 2) *
        (∫ x in cylinderHorizontal i ⁻¹' Metric.ball 0 R, φ x ^ 2) ≤
      ∫ x in cylinderHorizontal i ⁻¹' Metric.ball 0 R,
        ∑ j : Fin 3, (fderiv ℝ φ x (EuclideanSpace.basisFun (Fin 3) ℝ j)) ^ 2 := by
  let S : Set Space3 := cylinderHorizontal i ⁻¹' Metric.ball 0 R
  let e := cylinderMerge i
  let B := cylinderHorizontalInclusion i
  let F := fderiv ℝ φ
  let u : CylinderPlane × ℝ → ℝ := φ ∘ e
  let D : CylinderPlane × ℝ → CylinderPlane →L[ℝ] ℝ := fun X => (F (e X)).comp B
  have he := cylinderMerge_measurePreserving i
  have hec : Continuous e := by
    rw [show (e : CylinderPlane × ℝ → Space3) = fun X =>
      X.2 • EuclideanSpace.basisFun (Fin 3) ℝ i + B X.1 by
        ext1 X
        exact cylinderMerge_affine i X.1 X.2]
    exact (continuous_snd.smul continuous_const).add (B.continuous.comp continuous_fst)
  have hDc : Continuous D :=
    ((hφ.continuous_fderiv one_ne_zero).comp hec).clm_comp continuous_const
  have hDeriv (x : CylinderPlane) (z : ℝ) :
      HasFDerivAt (fun y => u (y, z)) (D (x, z)) x := by
    have hAffine : HasFDerivAt (fun y => e (y, z)) B x := by
      change HasFDerivAt (fun y => cylinderMerge i (y, z)) B x
      simp_rw [cylinderMerge_affine i _ z]
      exact B.hasFDerivAt.const_add _
    exact (hφ.differentiable one_ne_zero _).hasFDerivAt.comp x hAffine
  have hSlice (z : ℝ) : tsupport (fun x => u (x, z)) ⊆ Metric.ball 0 R := by
    intro x hx
    have hcx : Continuous (fun y : CylinderPlane => e (y, z)) :=
      hec.comp (continuous_id.prodMk continuous_const)
    have hy := tsupport_comp_subset_preimage φ hcx hx
    exact (cylinderHorizontal_merge i x z) ▸ hSupp hy
  have hm : Integrable (fun x => φ x ^ 2) volume := by
    apply (hφ.continuous.pow 2).integrable_of_hasCompactSupport
    simpa only [pow_two, Pi.mul_apply] using (show HasCompactSupport (φ * φ) from hCompact.mul_right)
  have hf : Integrable (fun x => ‖F x‖ ^ 2) volume := by
    apply ((hφ.continuous_fderiv one_ne_zero).norm.pow 2).integrable_of_hasCompactSupport
    have hc : HasCompactSupport (fun x => ‖F x‖) := (hCompact.fderiv ℝ).norm
    simpa only [pow_two, Pi.mul_apply] using
      (show HasCompactSupport ((fun x => ‖F x‖) * (fun x => ‖F x‖)) from hc.mul_right)
  have hmp : Integrable (fun X => u X ^ 2) volume :=
    (he.integrable_comp_emb e.measurableEmbedding).mpr hm
  have hfp : Integrable (fun X => ‖F (e X)‖ ^ 2) volume :=
    (he.integrable_comp_emb e.measurableEmbedding).mpr hf
  have hBD (X : CylinderPlane × ℝ) : ‖D X‖ ≤ ‖F (e X)‖ := by
    apply ContinuousLinearMap.opNorm_le_bound _ (norm_nonneg _)
    intro y
    change ‖F (e X) (B y)‖ ≤ ‖F (e X)‖ * ‖y‖
    rw [← cylinderHorizontalInclusion_norm i y]
    exact (F (e X)).le_opNorm (B y)
  have hsq (X : CylinderPlane × ℝ) : ‖D X‖ ^ 2 ≤ ‖F (e X)‖ ^ 2 :=
    pow_le_pow_left₀ (norm_nonneg _) (hBD X) _
  have hdInt : Integrable (fun X => ‖D X‖ ^ 2) volume :=
    hfp.mono (hDc.norm.pow 2).aestronglyMeasurable (.of_forall fun X => by
      rw [Real.norm_eq_abs, Real.norm_eq_abs, abs_of_nonneg (sq_nonneg ‖D X‖),
        abs_of_nonneg (sq_nonneg ‖F (e X)‖)]
      exact hsq X)
  have hGap := (cylinderDirichletGap_real hR u D hDeriv hDc hSlice hmp hdInt).trans
    (integral_mono hdInt hfp hsq)
  have hM : (∫ X, u X ^ 2) = ∫ x, φ x ^ 2 :=
    he.integral_comp e.measurableEmbedding (fun x => φ x ^ 2)
  have hE : (∫ X, ‖F (e X)‖ ^ 2) = ∫ x, ‖F x‖ ^ 2 :=
    he.integral_comp e.measurableEmbedding (fun x => ‖F x‖ ^ 2)
  rw [hM, hE] at hGap
  have hN (x : Space3) :
      ‖F x‖ ^ 2 = ∑ j : Fin 3, (F x (EuclideanSpace.basisFun (Fin 3) ℝ j)) ^ 2 :=
    (EuclideanSpace.basisFun (Fin 3) ℝ).norm_dual (F x)
  have hφZero (x : Space3) (hx : x ∉ S) : φ x ^ 2 = 0 := by
    simp [image_eq_zero_of_notMem_tsupport (fun h => hx (hSupp h))]
  have hFZero (x : Space3) (hx : x ∉ S) : ‖F x‖ ^ 2 = 0 := by
    simp [F, fderiv_of_notMem_tsupport ℝ (fun h => hx (hSupp h))]
  rw [← setIntegral_eq_integral_of_forall_compl_eq_zero hφZero,
    ← setIntegral_eq_integral_of_forall_compl_eq_zero hFZero] at hGap
  simpa only [hN] using hGap

/-- A common far field determines two bounded physical obstacles confined to
one coordinate cylinder with kR ≤ 12/5, including crossing obstacles. -/
theorem eq_obstacles_of_same_farField_of_small_coordinateCylinder
    {k R : ℝ} {d : UnitSphere3} {Di Do : Set Space3}
    {u v su sv : Space3 → ℂ} {a : UnitSphere3 → ℂ}
    (hk : 0 < k) (hR : 0 < R) (hkr : k * R ≤ 12 / 5) (i : Fin 3)
    (hDi : interior (closure Di) = Di) (hDo : interior (closure Do) = Do)
    (hConnDi : IsPreconnected (closure Di)ᶜ) (hConnDo : IsPreconnected (closure Do)ᶜ)
    (hBoundDi : Bornology.IsBounded (closure Di)) (hBoundDo : Bornology.IsBounded (closure Do))
    (hCylDi : closure Di ⊆ cylinderHorizontal i ⁻¹' Metric.closedBall 0 R)
    (hCylDo : closure Do ⊆ cylinderHorizontal i ⁻¹' Metric.closedBall 0 R)
    (hu : SoundSoftPlaneWaveField k d Di u su a)
    (hv : SoundSoftPlaneWaveField k d Do v sv a) : Di = Do := by
  obtain ⟨r, hr⟩ := (hBoundDi.union hBoundDo).subset_closedBall (0 : Space3)
  let K : Set Space3 := Metric.closedBall (0 : Space3) r ∩
    (cylinderHorizontal i ⁻¹' Metric.closedBall 0 R)
  let R' : ℝ := (2401 / 2400) * R
  have hRR' : R < R' := by dsimp [R']; linarith
  have hR' : 0 < R' := hR.trans hRR'
  let S : Set Space3 := cylinderHorizontal i ⁻¹' Metric.ball 0 R'
  have hKBound : Bornology.IsBounded K :=
    (Metric.isBounded_closedBall (x := (0 : Space3)) (r := r)).subset inter_subset_left
  have hKConvex : Convex ℝ K :=
    (convex_closedBall _ _).inter ((convex_closedBall _ _).linear_preimage
      (cylinderHorizontal i).toLinearMap)
  have hIK : closure Di ⊆ K := fun _ hx => ⟨hr (Or.inl hx), hCylDi hx⟩
  have hOK : closure Do ⊆ K := fun _ hx => ⟨hr (Or.inr hx), hCylDo hx⟩
  have hKS : K ⊆ S := by
    intro x hx
    have hproj : cylinderHorizontal i x ∈ Metric.closedBall (0 : CylinderPlane) R := hx.2
    change cylinderHorizontal i x ∈ Metric.ball (0 : CylinderPlane) R'
    exact (Metric.closedBall_subset_ball (x := (0 : CylinderPlane)) hRR') hproj
  have hSk : MeasurableSet S :=
    (Metric.isOpen_ball.preimage (cylinderHorizontal i).continuous).measurableSet
  have hkr' : k * R' ≤ (2401 / 1000 : ℝ) := by
    dsimp [R']
    nlinarith only [hkr]
  have hGap : k ^ 2 < (577 / 100) / R' ^ 2 := by
    apply (lt_div_iff₀ (sq_pos_of_pos hR')).mpr
    rw [← mul_pow]
    exact (pow_le_pow_left₀ (mul_nonneg hk.le hR'.le) hkr' 2).trans_lt (by norm_num)
  exact eq_obstacles_of_same_farField_of_enclosingSet_energy_gap
    (K := K) (S := S) (gap := (577 / 100) / R' ^ 2) hk hDi hDo hConnDi hConnDo
    hKBound (isPreconnected_compl_of_bounded_convex hKBound hKConvex) hIK hOK hu hv
    hSk hKS hGap (coordinateCylinderDirichletGap_real i hR')

end InverseScattering
