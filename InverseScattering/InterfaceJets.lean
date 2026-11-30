module

public import InverseScattering.ShellMatching
public import Mathlib.Analysis.Calculus.IteratedDeriv.Lemmas
import InverseScattering.HelmholtzInteriorSmooth
import Mathlib.Analysis.Calculus.ContDiff.Comp

/-! # Higher-order traces of the physical fields at a matched outer wall -/

public section

open Filter Set Topology

set_option autoImplicit false

namespace InverseScattering

/-- Equality on an open exterior identifies the limit of every derivative
tensor of the exterior field, even with an arbitrary representative inside
the obstacle. Evaluating the tensor on fixed vectors gives mixed derivatives. -/
theorem tendsto_exterior_iteratedFDeriv_of_eqOn
    {u v : Space3 → ℂ} {X : Set Space3} {p : Space3} {n : ℕ}
    (hX : IsOpen X) (hEq : EqOn u v X) (hu : ContDiffAt ℝ n u p) :
    Tendsto (iteratedFDeriv ℝ n v) (𝓝[X] p) (𝓝 (iteratedFDeriv ℝ n u p)) := by
  have hJets : EqOn (iteratedFDeriv ℝ n u) (iteratedFDeriv ℝ n v) X := by
    intro x hx
    have hNear : u =ᶠ[𝓝 x] v := (hX.eventually_mem hx).mono fun _ hy => hEq hy
    exact (hNear.iteratedFDeriv ℝ n).eq_of_nhds
  exact (hu.continuousAt_iteratedFDeriv le_rfl).continuousWithinAt.congr'
    (hJets.eventuallyEq_of_mem self_mem_nhdsWithin)

/-- The actual closed half-rays have the same order-n normal derivative at
the origin. The exterior field needs only its physical values on the exterior
ray and its endpoint value, while the inner field is smooth across the wall. -/
theorem normalRay_iteratedDerivWithin_eq_of_exterior_eqOn
    {u v : Space3 → ℂ} {X : Set Space3} {p ν : Space3} {n : ℕ}
    (hEq : EqOn u v X) (hValue : u p = v p)
    (hRay : IsExteriorNormalRay X p ν) (hu : ContDiffAt ℝ n u p) :
    iteratedDerivWithin n (u ∘ normalRay p ν) (Iic 0) 0 =
      iteratedDerivWithin n (v ∘ normalRay p ν) (Ici 0) 0 := by
  have hRayDiff : ContDiff ℝ n (normalRay p ν) := by
    unfold normalRay
    exact contDiff_const.add (contDiff_id.smul contDiff_const)
  have hu' : ContDiffAt ℝ n u (normalRay p ν 0) := by
    rwa [normalRay_zero]
  have hComp : ContDiffAt ℝ n (u ∘ normalRay p ν) 0 :=
    hu'.comp (0 : ℝ) hRayDiff.contDiffAt
  have hEndpoint : (u ∘ normalRay p ν) 0 = (v ∘ normalRay p ν) 0 := by
    simpa only [Function.comp_apply, normalRay_zero] using hValue
  have hNear : u ∘ normalRay p ν =ᶠ[𝓝[Ici (0 : ℝ)] 0] v ∘ normalRay p ν := by
    rw [← Ioi_insert, nhdsWithin_insert, Filter.EventuallyEq, eventually_sup]
    exact ⟨by simpa only [eventually_pure] using hEndpoint, hRay.mono fun _ hx => hEq hx⟩
  calc
    iteratedDerivWithin n (u ∘ normalRay p ν) (Iic 0) 0 =
        iteratedDeriv n (u ∘ normalRay p ν) 0 :=
      iteratedDerivWithin_eq_iteratedDeriv (uniqueDiffOn_Iic _) hComp self_mem_Iic
    _ = iteratedDerivWithin n (u ∘ normalRay p ν) (Ici 0) 0 :=
      (iteratedDerivWithin_eq_iteratedDeriv (uniqueDiffOn_Ici _) hComp self_mem_Ici).symm
    _ = _ := hNear.iteratedDerivWithin_eq hEndpoint

/-- At a strictly enclosing sound-soft wall, equality of physical far-field
amplitudes forces both physical one-sided fields to approach the same order-n
derivative tensor and to have the same one-sided normal jet. Interior
Helmholtz smoothness supplies all orders from the classical PDE data. -/
theorem interfaceJets_of_same_farField
    {k R : ℝ} {d : UnitSphere3} {inner outer : Set Space3}
    {u v su sv : Space3 → ℂ} {ν : Space3 → Space3} {a : UnitSphere3 → ℂ} {n : ℕ}
    (hk : 0 < k) (hR : 0 ≤ R) (hOuter : IsOpen outer)
    (hNested : closure inner ⊆ outer) (hConn : IsPreconnected (closure outer)ᶜ)
    (hTail : {x | R < ‖x‖} ⊆ (closure outer)ᶜ)
    (hu : SoundSoftPlaneWaveField k d inner u su a) (hv : SoundSoftPlaneWaveField k d outer v sv a)
    (hOutside : ∀ p ∈ frontier outer, IsExteriorNormalRay (closure outer)ᶜ p (ν p))
    (hInside : ∀ p ∈ frontier outer, ∀ᶠ t in 𝓝[<] (0 : ℝ), normalRay p (ν p) t ∈ outer) :
    ∀ p ∈ frontier outer,
      (u p = 0 ∧ v p = 0) ∧
      (∀ᶠ t in 𝓝[<] (0 : ℝ), normalRay p (ν p) t ∈ obstacleShell inner outer) ∧
      HasOuterNormalTrace v p (ν p) (fderiv ℝ u p (ν p)) ∧
      Tendsto (iteratedFDeriv ℝ n u) (𝓝[obstacleShell inner outer] p)
        (𝓝 (iteratedFDeriv ℝ n u p)) ∧
      Tendsto (iteratedFDeriv ℝ n v) (𝓝[(closure outer)ᶜ] p)
        (𝓝 (iteratedFDeriv ℝ n u p)) ∧
      iteratedDerivWithin n (u ∘ normalRay p (ν p)) (Iic 0) 0 =
        iteratedDerivWithin n (v ∘ normalRay p (ν p)) (Ici 0) 0 := by
  have hExterior := isClosed_closure.isOpen_compl (s := closure outer)
  have hExt : (closure outer)ᶜ ⊆ (closure inner)ᶜ :=
    compl_subset_compl.mpr (hNested.trans subset_closure)
  have hEq := eqOn_total_of_same_scattered_farField hk hR hExterior hConn
    hTail (hu.equation.mono hExt) hv.equation (hu.decomposition.mono hExt) hv.decomposition
    hu.farField hv.farField
  have hZero := outer_zeroBoundary_of_exterior_eqOn hOuter hNested hu.equation hv.continuousUpTo
    hv.zeroBoundary (fun p hp => mem_closure_of_eventually_outwardRay (hOutside p hp)) hEq
  intro p hp
  have hpExt := outer_frontier_subset_inner_exterior hOuter hNested hp
  have hReg : ContDiffAt ℝ n u p :=
    (hu.equation.contDiffAt_interior hk isClosed_closure.isOpen_compl hpExt).of_le (by simp)
  have hNear := (hInside p hp).and ((normalRay_tendstoWithin p (ν p) (Iio 0)).eventually
    (isClosed_closure.isOpen_compl.eventually_mem hpExt))
  have hValue : u p = v p := (hZero hp).trans (hv.zeroBoundary hp).symm
  have hDiff := ((hu.equation p hpExt).1.differentiableAt (by decide)).hasFDerivAt
  have hTrace : HasOuterNormalTrace v p (ν p) (fderiv ℝ u p (ν p)) := by
    apply (hasDerivAt_normalRay (n := ν p) hDiff).hasDerivWithinAt.congr_of_eventuallyEq
    · exact (hOutside p hp).mono fun _ ht => (hEq ht).symm
    · simpa only [Function.comp_apply, normalRay_zero] using hValue.symm
  exact ⟨⟨hZero hp, hv.zeroBoundary hp⟩, hNear, hTrace,
    (hReg.continuousAt_iteratedFDeriv le_rfl).continuousWithinAt,
    tendsto_exterior_iteratedFDeriv_of_eqOn hExterior hEq hReg,
    normalRay_iteratedDerivWithin_eq_of_exterior_eqOn hEq hValue (hOutside p hp) hReg⟩

end InverseScattering
