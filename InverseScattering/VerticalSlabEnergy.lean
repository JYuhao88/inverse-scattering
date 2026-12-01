module

public import InverseScattering.PeriodicSlabChambers
public import InverseScattering.RadialCollarPoincare
import Mathlib.MeasureTheory.Measure.Haar.InnerProductSpace
import Mathlib.MeasureTheory.Integral.Pi
import Mathlib.Tactic.Linarith

/-! # Sharp Dirichlet energy on coordinate slabs -/

public section

open MeasureTheory Set
open scoped Interval

set_option autoImplicit false

namespace InverseScattering

private def slabLine (i : Fin 3) (y : Fin 2 → ℝ) (t : ℝ) : Space3 :=
  WithLp.toLp 2 (i.insertNth t y)

private theorem slabLine_apply_coord (i : Fin 3) (y : Fin 2 → ℝ) (t : ℝ) :
    slabLine i y t i = t := by
  simp [slabLine]

private theorem slabLine_affine (i : Fin 3) (y : Fin 2 → ℝ) (t : ℝ) :
    slabLine i y t = slabLine i y 0 + t • EuclideanSpace.basisFun (Fin 3) ℝ i := by
  ext j
  by_cases hij : j = i
  · subst j
    simp [slabLine, EuclideanSpace.basisFun_apply]
  · obtain ⟨j', rfl⟩ := Fin.exists_succAbove_eq hij
    simp [slabLine, EuclideanSpace.basisFun_apply, Fin.succAbove_ne]

private theorem hasDerivAt_slabLine (i : Fin 3) (y : Fin 2 → ℝ) (t : ℝ) :
    HasDerivAt (slabLine i y) (EuclideanSpace.basisFun (Fin 3) ℝ i) t := by
  have h := ((hasDerivAt_id' t).smul_const (EuclideanSpace.basisFun (Fin 3) ℝ i)).const_add
    (slabLine i y 0)
  simpa only [← slabLine_affine, one_smul] using h

private theorem integral_space3_eq_slabSlices (i : Fin 3) {F : Space3 → ℝ}
    (hF : Integrable F volume) :
    Integrable (fun y : Fin 2 → ℝ => ∫ t : ℝ, F (slabLine i y t)) volume ∧
      (∫ x : Space3, F x) = ∫ y : Fin 2 → ℝ, ∫ t : ℝ, F (slabLine i y t) := by
  let e : ℝ × (Fin 2 → ℝ) ≃ᵐ Space3 :=
    (MeasurableEquiv.piFinSuccAbove (fun _ : Fin 3 => ℝ) i).symm.trans
      (MeasurableEquiv.toLp 2 (Fin 3 → ℝ))
  have he : MeasurePreserving e :=
    ((volume_preserving_piFinSuccAbove (fun _ : Fin 3 => ℝ) i).symm _).trans
      (PiLp.volume_preserving_toLp (Fin 3))
  have hAt (y : ℝ × (Fin 2 → ℝ)) : e y = slabLine i y.2 y.1 := by
    simp [e, slabLine, MeasurableEquiv.piFinSuccAbove_symm_apply, Fin.insertNthEquiv]
  have hP : Integrable (fun st : ℝ × (Fin 2 → ℝ) => F (slabLine i st.2 st.1))
      ((volume : Measure ℝ).prod volume) := by
    rw [← Measure.volume_eq_prod]
    rw [show (fun st : ℝ × (Fin 2 → ℝ) => F (slabLine i st.2 st.1)) = F ∘ e from
      funext fun st => congrArg F (hAt st).symm]
    exact (he.integrable_comp_emb e.measurableEmbedding).mpr hF
  constructor
  · exact hP.integral_prod_right
  calc
    (∫ x : Space3, F x) = ∫ st : ℝ × (Fin 2 → ℝ), F (e st) :=
      (he.integral_comp e.measurableEmbedding F).symm
    _ = ∫ y : Fin 2 → ℝ, ∫ t : ℝ, F (slabLine i y t) := by
      simp only [Measure.volume_eq_prod, hAt]
      exact integral_prod_symm _ hP

/-- Compact real C¹ tests in a coordinate slab of width b−a satisfy the
sharp one-dimensional Dirichlet energy bound in the normal coordinate.
The full three-dimensional gradient energy only increases the right side. -/
theorem coordinateSlabDirichletGap_real (i : Fin 3) {a b : ℝ} (hab : a < b)
    (φ : Space3 → ℝ) (hφ : ContDiff ℝ 1 φ) (hCompact : HasCompactSupport φ)
    (hSupport : tsupport φ ⊆ (EuclideanSpace.proj (𝕜 := ℝ) i) ⁻¹' Ioo a b) :
    (Real.pi / (b - a)) ^ 2 *
        (∫ x in (EuclideanSpace.proj (𝕜 := ℝ) i) ⁻¹' Ioo a b, φ x ^ 2) ≤
      ∫ x in (EuclideanSpace.proj (𝕜 := ℝ) i) ⁻¹' Ioo a b,
        ∑ j : Fin 3, (fderiv ℝ φ x (EuclideanSpace.basisFun (Fin 3) ℝ j)) ^ 2 := by
  classical
  let S : Set Space3 := (EuclideanSpace.proj (𝕜 := ℝ) i) ⁻¹' Ioo a b
  let e := EuclideanSpace.basisFun (Fin 3) ℝ
  let D (j : Fin 3) (x : Space3) := fderiv ℝ φ x (e j)
  let m (x : Space3) := φ x ^ 2
  let g (x : Space3) := D i x ^ 2
  let q := (Real.pi / (b - a)) ^ 2
  have hDCont (j : Fin 3) : Continuous (D j) :=
    (hφ.continuous_fderiv one_ne_zero).clm_apply continuous_const
  have hφZero (x : Space3) (hx : x ∉ S) : φ x = 0 :=
    image_eq_zero_of_notMem_tsupport (fun h => hx (hSupport h))
  have hDZero (x : Space3) (hx : x ∉ S) (j : Fin 3) : D j x = 0 := by
    unfold D
    rw [fderiv_of_notMem_tsupport ℝ (fun h => hx (hSupport h))]
    rfl
  have hIntD (j : Fin 3) : Integrable (fun x => D j x ^ 2) volume := by
    have hc : HasCompactSupport (D j) := hCompact.fderiv_apply ℝ (e j)
    exact ((hDCont j).pow 2).integrable_of_hasCompactSupport (by
      simpa only [pow_two, Pi.mul_apply] using (show HasCompactSupport (D j * D j) from hc.mul_right))
  have hIntM : Integrable m volume :=
    (hφ.continuous.pow 2).integrable_of_hasCompactSupport (by
      simpa only [pow_two, Pi.mul_apply] using (show HasCompactSupport (φ * φ) from hCompact.mul_right))
  have hIntG : Integrable g volume := hIntD i
  have hInequal (y : Fin 2 → ℝ) :
      q * (∫ t : ℝ, m (slabLine i y t)) ≤ ∫ t : ℝ, g (slabLine i y t) := by
    let f (t : ℝ) := φ (slabLine i y t)
    let f' (t : ℝ) := D i (slabLine i y t)
    have hLine (t : ℝ) : (slabLine i y t ∈ S) ↔ t ∈ Ioo a b := by
      change (slabLine i y t i ∈ Ioo a b) ↔ _
      rw [slabLine_apply_coord]
    have hfa : f a = 0 := hφZero _ (fun h => lt_irrefl a ((hLine a).mp h).1)
    have hfb : f b = 0 := hφZero _ (fun h => lt_irrefl b ((hLine b).mp h).2)
    have hDeriv (t : ℝ) : HasDerivAt f (f' t) t :=
      (hφ.differentiable one_ne_zero _).hasFDerivAt.comp_hasDerivAt _
        (hasDerivAt_slabLine i y t)
    have hC : ContinuousOn f' (Icc a b) :=
      ((hDCont i).comp (continuous_iff_continuousAt.mpr
        (fun t => (hasDerivAt_slabLine i y t).continuousAt))).continuousOn
    have hh := radialCollar_poincare_dirichlet hab hfa hfb (fun t _ => hDeriv t) hC
    simp only [Real.norm_eq_abs, sq_abs, intervalIntegral.integral_of_le hab.le,
      integral_Ioc_eq_integral_Ioo] at hh
    change q * (∫ t in Ioo a b, m (slabLine i y t)) ≤ ∫ t in Ioo a b, g (slabLine i y t) at hh
    rw [setIntegral_eq_integral_of_forall_compl_eq_zero
      (fun t ht => by simp [m, hφZero _ (fun h => ht ((hLine t).mp h))]),
      setIntegral_eq_integral_of_forall_compl_eq_zero
      (fun t ht => by simp [g, hDZero _ (fun h => ht ((hLine t).mp h)) i])] at hh
    exact hh
  have hm := integral_space3_eq_slabSlices i hIntM
  have hg := integral_space3_eq_slabSlices i hIntG
  have hWhole : q * (∫ x : Space3, m x) ≤ ∫ x : Space3, g x := by
    rw [hm.2, hg.2, ← integral_const_mul]
    exact integral_mono (hm.1.const_mul q) hg.1 hInequal
  have hMassEq : (∫ x in S, m x) = ∫ x : Space3, m x :=
    setIntegral_eq_integral_of_forall_compl_eq_zero fun x hx => by simp [m, hφZero x hx]
  have hGradEq : (∫ x in S, g x) = ∫ x : Space3, g x :=
    setIntegral_eq_integral_of_forall_compl_eq_zero fun x hx => by simp [g, hDZero x hx i]
  change q * (∫ x in S, m x) ≤ ∫ x in S, ∑ j : Fin 3, D j x ^ 2
  rw [← hMassEq, ← hGradEq] at hWhole
  refine hWhole.trans (integral_mono hIntG.integrableOn ?_ fun x => ?_)
  · exact (integrable_finsetSum _ fun j _ => hIntD j).integrableOn
  · exact Finset.single_le_sum (fun j _ => sq_nonneg (D j x)) (Finset.mem_univ i)

/-- Same physical far field gives equality if both solids are confined to
disjoint coordinate slabs of a common maximal width strictly below π/k.
This convenience theorem supplies the three-dimensional energy gap. -/
theorem eq_obstacles_of_same_farField_of_thin_coordinate_slabs
    {k R w : ℝ} {d : UnitSphere3} {D C : Set Space3}
    {u v su sv : Space3 → ℂ} {A : UnitSphere3 → ℂ} {p : Space3}
    (hk : 0 < k) (hR : 0 ≤ R)
    (hD : interior (closure D) = D) (hC : interior (closure C) = C)
    (hConnD : IsPreconnected (closure D)ᶜ) (hConnC : IsPreconnected (closure C)ᶜ)
    (hp : p ∈ (closure D)ᶜ ∩ (closure C)ᶜ)
    (hTail : {x : Space3 | R < ‖x‖} ⊆
      connectedComponentIn ((closure D)ᶜ ∩ (closure C)ᶜ) p)
    (hu : SoundSoftPlaneWaveField k d D u su A) (hv : SoundSoftPlaneWaveField k d C v sv A)
    (i : Fin 3) {ι : Type*} (a b : ι → ℝ)
    (hDis : Pairwise (fun j l => Disjoint (Ioo (a j) (b j)) (Ioo (a l) (b l))))
    (hDHeight : closure D ⊆ (EuclideanSpace.proj (𝕜 := ℝ) i) ⁻¹' (⋃ j, Ioo (a j) (b j)))
    (hCHeight : closure C ⊆ (EuclideanSpace.proj (𝕜 := ℝ) i) ⁻¹' (⋃ j, Ioo (a j) (b j)))
    (hBounds : ∀ j, a j < b j ∧ b j - a j ≤ w)
    (hw : 0 < w) (hSmall : k * w < Real.pi) : D = C := by
  let j := i.succAbove (0 : Fin 2)
  let e := EuclideanSpace.basisFun (Fin 3) ℝ
  have hj : j ≠ i := Fin.succAbove_ne i 0
  have he : e j ≠ 0 := e.toBasis.ne_zero j
  have hHorizontal : (EuclideanSpace.proj (𝕜 := ℝ) i) (e j) = 0 := by
    have hij := Ne.symm hj
    simp [e, EuclideanSpace.basisFun_apply, hij]
  have hGap : k ^ 2 < (Real.pi / w) ^ 2 :=
    pow_lt_pow_left₀ ((lt_div_iff₀ hw).mpr hSmall) hk.le (by decide)
  refine eq_obstacles_of_same_farField_of_separated_slab_gaps hk hR hD hC hConnD
    hConnC hp hTail hu hv (EuclideanSpace.proj (𝕜 := ℝ) i) he hHorizontal
    (fun l => Ioo (a l) (b l)) (fun _ => isOpen_Ioo) hDis hDHeight hCHeight hGap ?_
  intro l φ hφ hφc hSupport
  have hab := (hBounds l).1
  have hDiv : Real.pi / w ≤ Real.pi / (b l - a l) :=
    div_le_div_of_nonneg_left Real.pi_pos.le (sub_pos.mpr hab) (hBounds l).2
  have hPow : (Real.pi / w) ^ 2 ≤ (Real.pi / (b l - a l)) ^ 2 :=
    pow_le_pow_left₀ (div_nonneg Real.pi_pos.le hw.le) hDiv _
  exact (mul_le_mul_of_nonneg_right hPow (integral_nonneg fun x => sq_nonneg (φ x))).trans
    (coordinateSlabDirichletGap_real i hab φ hφ hφc hSupport)

end InverseScattering
