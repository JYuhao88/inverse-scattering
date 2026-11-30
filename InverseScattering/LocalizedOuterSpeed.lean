module

public import Mathlib.Analysis.Analytic.Uniqueness

/-! # An analytic product obstructs a localized outer velocity -/

public section

open Filter Set Topology

set_option autoImplicit false

namespace InverseScattering

/-- Suppose an inner response `w` and physical normal trace `g` are analytic
on one connected wall chart. If `w = h • g` there for a continuous
speed `h` that vanishes on a nonempty open patch, then a nontrivial
physical trace forces the entire speed and response to vanish. -/
theorem eqOn_zero_of_localized_analytic_speed
    {X E : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X]
    [NormedAddCommGroup E] [NormedSpace ℝ E] {U patch : Set X}
    {g w : X → E} {h : X → ℝ}
    (hU : IsOpen U) (hConn : IsPreconnected U)
    (hPatch : IsOpen patch) (hSub : patch ⊆ U) (hPatchNe : patch.Nonempty)
    (hg : AnalyticOnNhd ℝ g U) (hw : AnalyticOnNhd ℝ w U)
    (hCont : ContinuousOn h U) (hgNonzero : ∃ x ∈ U, g x ≠ 0)
    (hProduct : EqOn w (fun x => h x • g x) U) (hZero : EqOn h 0 patch) :
    EqOn h 0 U ∧ EqOn w 0 U := by
  obtain ⟨p, hp⟩ := hPatchNe
  have hwNear : w =ᶠ[𝓝 p] 0 := by
    filter_upwards [hPatch.mem_nhds hp] with x hx
    rw [hProduct (hSub hx)]
    have h0 : h x = 0 := hZero hx
    change h x • g x = 0
    rw [h0, zero_smul]
  have hwZero := hw.eqOn_zero_of_preconnected_of_eventuallyEq_zero hConn (hSub hp) hwNear
  refine ⟨?_, hwZero⟩
  intro x hx
  by_contra hne
  have hNonzeroNear : ∀ᶠ y in 𝓝 x, h y ≠ 0 :=
    ((hCont x hx).continuousAt (hU.mem_nhds hx)).eventually_ne (show h x ≠ 0 from hne)
  have hgNear : g =ᶠ[𝓝 x] 0 := by
    filter_upwards [hNonzeroNear, hU.mem_nhds hx] with y hy hU'
    have hprod : h y • g y = 0 := (hProduct hU').symm.trans (hwZero hU')
    exact (smul_eq_zero.mp hprod).resolve_left hy
  have hgZero := hg.eqOn_zero_of_preconnected_of_eventuallyEq_zero hConn hx hgNear
  obtain ⟨y, hy, hgy⟩ := hgNonzero
  exact hgy (hgZero hy)

end InverseScattering
