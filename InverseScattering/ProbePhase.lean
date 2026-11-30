module

public import InverseScattering.ExteriorRellich

/-! # Real-phase obstruction for outgoing probes -/

public section

open Filter Set Topology

set_option autoImplicit false

namespace InverseScattering

/-- A classical outgoing Helmholtz field which is real outside a ball
vanishes on the whole connected source-free region. The Sommerfeld
condition uses its actual radial derivative, computed from the spatial
Fréchet derivative. No separate phase assumption on that derivative is needed. -/
theorem eqOn_zero_of_real_outgoing_exterior
    {k R : ℝ} {U : Set Space3} {u : Space3 → ℂ}
    (hk : 0 < k) (hR : 0 ≤ R) (hOpen : IsOpen U) (hU : IsPreconnected U)
    (hExt : {x | R < ‖x‖} ⊆ U) (hu : SolvesHelmholtzOn k u U)
    (hout : SatisfiesSommerfeld (atTop ×ˢ (⊤ : Filter UnitSphere3)) Prod.fst k
      (fun p => u (p.1 • (p.2 : Space3)))
      (fun p => fderiv ℝ u (p.1 • (p.2 : Space3)) (p.2 : Space3)))
    (hre : ∀ x, R < ‖x‖ → (u x).im = 0) :
    EqOn u 0 U := by
  have hd {x : Space3} (hx : R < ‖x‖) (v : Space3) : (fderiv ℝ u x v).im = 0 := by
    have hNear : (fun y => (u y).im) =ᶠ[𝓝 x] fun _ => 0 := by
      filter_upwards [(isOpen_lt continuous_const continuous_norm).eventually_mem hx] with y hy
      exact hre y hy
    have hDer := Complex.imCLM.hasFDerivAt.comp x
      ((hu x (hExt hx)).1.differentiableAt (by decide)).hasFDerivAt
    have hEq := hDer.unique ((hasFDerivAt_const (0 : ℝ) x).congr_of_eventuallyEq hNear)
    exact congrArg (fun f : Space3 →L[ℝ] ℝ => f v) hEq
  have hNear : ∀ᶠ p : ℝ × UnitSphere3 in atTop ×ˢ (⊤ : Filter UnitSphere3),
      (u (p.1 • (p.2 : Space3))).im = 0 ∧
      (fderiv ℝ u (p.1 • (p.2 : Space3)) (p.2 : Space3)).im = 0 := by
    filter_upwards [tendsto_fst.eventually (eventually_gt_atTop R)] with p hp
    have hx : R < ‖p.1 • (p.2 : Space3)‖ := by
      rwa [norm_radialPoint p.1 (hR.trans hp.le) p.2]
    exact ⟨hre _ hx, hd hx _⟩
  have hWeighted := hasZeroFarField_iff_weighted_decay.mp
    (zeroFarField_of_real_sommerfeld hk.ne' hout hNear)
  exact eqOn_zero_of_surfaceDecay_on_connected_exterior hk hR hOpen hU hExt hu
    (sphereIntegral_tendsto_zero_of_exterior_uniform_weighted_decay hR
      (hu.continuousOn.mono hExt) hWeighted)

/-- A nonzero outgoing probe on a connected source-free region has a point
with nonzero imaginary part beyond every enclosing radius. Apply to a
constant phase multiple to test an arbitrary fixed phase line. -/
theorem exists_nonreal_outgoing_probe_outside
    {k R : ℝ} {U : Set Space3} {u : Space3 → ℂ}
    (hk : 0 < k) (hR : 0 ≤ R) (hOpen : IsOpen U) (hU : IsPreconnected U)
    (hExt : {x | R < ‖x‖} ⊆ U) (hu : SolvesHelmholtzOn k u U)
    (hout : SatisfiesSommerfeld (atTop ×ˢ (⊤ : Filter UnitSphere3)) Prod.fst k
      (fun p => u (p.1 • (p.2 : Space3)))
      (fun p => fderiv ℝ u (p.1 • (p.2 : Space3)) (p.2 : Space3)))
    (hnonzero : ∃ x ∈ U, u x ≠ 0) : ∃ x, R < ‖x‖ ∧ (u x).im ≠ 0 := by
  by_contra! hz
  obtain ⟨x, hx, hne⟩ := hnonzero
  exact hne (eqOn_zero_of_real_outgoing_exterior hk hR hOpen hU hExt hu hout hz hx)

end InverseScattering
