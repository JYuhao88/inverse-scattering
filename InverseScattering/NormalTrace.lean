module

public import Mathlib.Analysis.Calculus.Deriv.Add
public import Mathlib.Analysis.Calculus.Deriv.Comp
public import Mathlib.Analysis.Calculus.Deriv.Mul
public import Mathlib.Analysis.Calculus.Deriv.Slope

/-! # Matching exterior one-sided normal traces -/

public section

open Filter Set Topology

set_option autoImplicit false

namespace InverseScattering

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F]

/-- The affine ray from a boundary point in a chosen normal direction. -/
@[expose] def normalRay (x n : E) (t : ℝ) : E := x + t • n

@[simp] theorem normalRay_zero (x n : E) : normalRay x n 0 = x := by
  simp [normalRay]

theorem normalRay_hasDerivAt (x n : E) (t : ℝ) : HasDerivAt (normalRay x n) n t := by
  change HasDerivAt (fun s : ℝ => x + s • n) n t
  simpa only [one_smul] using ((hasDerivAt_id' t).smul_const n).const_add x

theorem hasDerivAt_normalRay {f : E → F} {L : E →L[ℝ] F} {x n : E}
    (hf : HasFDerivAt f L x) : HasDerivAt (f ∘ normalRay x n) (L n) 0 := by
  have h : HasFDerivAt f L (normalRay x n 0) := by simpa only [normalRay_zero] using hf
  exact h.comp_hasDerivAt 0 (normalRay_hasDerivAt x n 0)

theorem normalRay_tendstoWithin (x n : E) (s : Set ℝ) :
    Tendsto (normalRay x n) (𝓝[s] (0 : ℝ)) (𝓝 x) := by
  have h : Tendsto (normalRay x n) (𝓝[s] (0 : ℝ)) (𝓝 (normalRay x n 0)) :=
    (normalRay_hasDerivAt x n 0).continuousAt.continuousWithinAt
  simpa only [normalRay_zero] using h

/-- A Fréchet derivative taken only through one side of the boundary
determines the corresponding ray derivative. -/
theorem hasDerivWithinAt_normalRay {f : E → F} {L : E →L[ℝ] F} {U : Set E} {s : Set ℝ}
    {x n : E} (hf : HasFDerivWithinAt f L U x)
    (hU : ∀ᶠ t in 𝓝[s] (0 : ℝ), normalRay x n t ∈ U) :
    HasDerivWithinAt (f ∘ normalRay x n) (L n) s 0 := by
  have h : HasFDerivWithinAt f L U (normalRay x n 0) := by
    simpa only [normalRay_zero] using hf
  have hray : HasDerivWithinAt (normalRay x n) n s 0 :=
    (normalRay_hasDerivAt x n 0).hasDerivWithinAt
  have ht : Tendsto (normalRay x n) (𝓝[s] (0 : ℝ)) (𝓝[U] (normalRay x n 0)) :=
    tendsto_nhdsWithin_iff.mpr ⟨by simpa only [normalRay_zero] using normalRay_tendstoWithin x n s, hU⟩
  simpa using (h.comp_of_tendsto 0 hray.hasFDerivWithinAt ht).hasDerivWithinAt

/-- The ray lies on the exterior side for all sufficiently small positive
parameters. Its value at zero is the boundary point. -/
@[expose] def IsExteriorNormalRay (U : Set E) (x n : E) : Prop :=
  ∀ᶠ t in 𝓝[>] (0 : ℝ), normalRay x n t ∈ U

theorem mem_closure_of_eventually_outwardRay {U : Set E} {x n : E}
    (hU : IsExteriorNormalRay U x n) : x ∈ closure U :=
  mem_closure_of_tendsto (normalRay_tendstoWithin x n (Ioi 0)) hU

/-- The outward normal trace is the one-sided derivative of the restriction
to the normal ray, with endpoint value supplied by the boundary field. -/
@[expose] def HasOuterNormalTrace (f : E → F) (x n : E) (q : F) : Prop :=
  HasDerivWithinAt (f ∘ normalRay x n) q (Ioi 0) 0

omit [NormedSpace ℝ F] in
/-- Equal exterior fields with continuous one-sided limits have the same
value at the boundary point. -/
theorem boundary_value_eq_of_eqOn_along_normalRay {f g : E → F} {U : Set E} {x n : E}
    (heq : EqOn f g U) (hU : IsExteriorNormalRay U x n)
    (hf : ContinuousWithinAt (f ∘ normalRay x n) (Ioi 0) 0)
    (hg : ContinuousWithinAt (g ∘ normalRay x n) (Ioi 0) 0) :
    f x = g x := by
  have hfg : f ∘ normalRay x n =ᶠ[𝓝[>] (0 : ℝ)] g ∘ normalRay x n :=
    hU.mono fun t ht => heq ht
  have hf0 : Tendsto (f ∘ normalRay x n) (𝓝[>] (0 : ℝ)) (𝓝 ((f ∘ normalRay x n) 0)) := hf
  have hg0 : Tendsto (g ∘ normalRay x n) (𝓝[>] (0 : ℝ)) (𝓝 ((g ∘ normalRay x n) 0)) := hg
  simpa only [Function.comp_apply, normalRay_zero] using tendsto_nhds_unique (hf0.congr' hfg) hg0

/-- The one-sided derivative of an exterior field agrees with the normal
component of a differentiable field that is equal to it on the exterior.
Continuity along the ray supplies the endpoint equality. -/
theorem outerNormalTrace_eq_fderiv_of_eqOn {f g : E → F} {U : Set E} {x n : E} {q : F}
    (heq : EqOn f g U) (hU : IsExteriorNormalRay U x n)
    (htrace : HasOuterNormalTrace f x n q) (hg : DifferentiableAt ℝ g x) :
    q = fderiv ℝ g x n := by
  have hg' := (hasDerivAt_normalRay (n := n) hg.hasFDerivAt).hasDerivWithinAt
    (s := Ioi (0 : ℝ))
  have hfg := boundary_value_eq_of_eqOn_along_normalRay heq hU
    htrace.continuousWithinAt hg'.continuousWithinAt
  have hgf : g ∘ normalRay x n =ᶠ[𝓝[>] (0 : ℝ)] f ∘ normalRay x n :=
    hU.mono fun _ ht => (heq ht).symm
  have hmatch : HasOuterNormalTrace g x n q :=
    htrace.congr_of_eventuallyEq hgf (by simpa only [Function.comp_apply, normalRay_zero] using hfg.symm)
  have hdiff := uniqueDiffWithinAt_Ioi (0 : ℝ)
  exact (hmatch.derivWithin hdiff).symm.trans (hg'.derivWithin hdiff)

/-- Boundary value and outward normal trace matching at a sound-soft boundary.
The field (g) is the field extending differentiably across that boundary. -/
theorem outerNormalTrace_and_soft_value_of_eqOn {f g : E → F} {U : Set E} {x n : E} {q : F}
    (heq : EqOn f g U) (hU : IsExteriorNormalRay U x n)
    (hfzero : f x = 0) (htrace : HasOuterNormalTrace f x n q)
    (hg : DifferentiableAt ℝ g x) :
    g x = 0 ∧ q = fderiv ℝ g x n := by
  have hg' := hasDerivAt_normalRay (n := n) hg.hasFDerivAt
  exact ⟨(boundary_value_eq_of_eqOn_along_normalRay heq hU htrace.continuousWithinAt
      hg'.continuousAt.continuousWithinAt).symm.trans hfzero,
    outerNormalTrace_eq_fderiv_of_eqOn heq hU htrace hg⟩

private theorem eventually_pos_normalRay_secant {ρ : E → ℝ} {L : E →L[ℝ] ℝ}
    {x n : E} (hρ : HasFDerivAt ρ L x) (hzero : ρ x = 0) (hpos : 0 < L n) :
    ∀ᶠ t in 𝓝[≠] (0 : ℝ), 0 < t⁻¹ * ρ (normalRay x n t) := by
  have hs := (hasDerivAt_normalRay (n := n) hρ).tendsto_slope_zero
  simpa only [Function.comp_apply, zero_add, normalRay_zero, hzero, sub_zero, smul_eq_mul]
    using hs.eventually (eventually_gt_nhds hpos)

/-- A positive directional derivative of a defining function determines the
outward side along the ray. Only differentiability at its endpoint is needed. -/
theorem eventually_mem_outer_side_of_hasFDerivAt {ρ : E → ℝ} {L : E →L[ℝ] ℝ}
    {U : Set E} {x n : E} (hρ : HasFDerivAt ρ L x) (hzero : ρ x = 0) (hpos : 0 < L n)
    (hU : ∀ᶠ y in 𝓝 x, 0 < ρ y → y ∈ U) :
    IsExteriorNormalRay U x n := by
  have hquotient := (eventually_pos_normalRay_secant hρ hzero hpos).filter_mono (nhdsGT_le_nhdsNE 0)
  refine Filter.Eventually.mp ((normalRay_tendstoWithin x n (Ioi 0)).eventually hU) ?_
  filter_upwards [hquotient, self_mem_nhdsWithin] with t ht hgt
  intro hmem
  apply hmem
  apply lt_of_not_ge
  intro hnonpos
  exact (not_lt_of_ge (mul_nonpos_of_nonneg_of_nonpos (inv_nonneg.mpr hgt.le) hnonpos)) ht

/-- With the same orientation of the normal, negative ray parameters sample
the negative side of a defining function. -/
theorem eventually_mem_inner_side_of_hasFDerivAt {ρ : E → ℝ} {L : E →L[ℝ] ℝ}
    {U : Set E} {x n : E} (hρ : HasFDerivAt ρ L x) (hzero : ρ x = 0) (hpos : 0 < L n)
    (hU : ∀ᶠ y in 𝓝 x, ρ y < 0 → y ∈ U) :
    ∀ᶠ t in 𝓝[<] (0 : ℝ), normalRay x n t ∈ U := by
  have hquotient := (eventually_pos_normalRay_secant hρ hzero hpos).filter_mono (nhdsLT_le_nhdsNE 0)
  refine Filter.Eventually.mp ((normalRay_tendstoWithin x n (Iio 0)).eventually hU) ?_
  filter_upwards [hquotient, self_mem_nhdsWithin] with t ht hlt
  intro hmem
  apply hmem
  apply lt_of_not_ge
  intro hnonneg
  exact (not_lt_of_ge (mul_nonpos_of_nonpos_of_nonneg (inv_nonpos.mpr hlt.le) hnonneg)) ht

end InverseScattering
