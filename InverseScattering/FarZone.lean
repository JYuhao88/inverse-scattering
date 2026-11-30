module

public import InverseScattering.PlaneWaveExterior
import Mathlib.Tactic.Linarith

/-! # Uniform far-zone decay and exclusion of distant nodal points -/

public section

open Filter Set Topology

set_option autoImplicit false

namespace InverseScattering

private theorem HasPhysicalFarField.uniform_error {k : ℝ} {u : Space3 → ℂ} {a : UnitSphere3 → ℂ}
    (h : HasPhysicalFarField k u a) {ε : ℝ} (hε : 0 < ε) :
    ∃ R : ℝ, ∀ r : ℝ, R ≤ r → ∀ ω : UnitSphere3,
      ‖inverseOutgoingPhase k r * ((r : ℂ) * u (r • (ω : Space3))) - a ω‖ < ε := by
  unfold HasPhysicalFarField HasFarField at h
  exact tendsto_zero_uniform_iff.mp h ε hε

private theorem norm_normalized_scatter (k r : ℝ) (hr : 0 ≤ r) (u : Space3 → ℂ) (ω : UnitSphere3) :
    ‖inverseOutgoingPhase k r * ((r : ℂ) * u (r • (ω : Space3)))‖ =
      r * ‖u (r • (ω : Space3))‖ := by
  simp only [norm_mul, norm_inverseOutgoingPhase, one_mul, Complex.norm_real, Real.norm_of_nonneg hr]

/-- Uniform convergence and one continuous angular slice imply boundedness of
the far-field amplitude. No continuity assumption on the amplitude is needed. -/
theorem HasPhysicalFarField.exists_amplitude_bound {k R : ℝ} {u : Space3 → ℂ}
    {a : UnitSphere3 → ℂ} (h : HasPhysicalFarField k u a)
    (hu : ContinuousOn u {x | R < ‖x‖}) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ ω : UnitSphere3, ‖a ω‖ ≤ C := by
  obtain ⟨L, hL⟩ := h.uniform_error zero_lt_one
  let r := max (max R 0) L + 1
  have hRr : R < r := ((le_max_left R 0).trans (le_max_left (max R 0) L)).trans_lt (lt_add_one _)
  have hr : 0 ≤ r :=
    (((le_max_right R 0).trans (le_max_left (max R 0) L)).trans_lt (lt_add_one _)).le
  have hLr : L ≤ r := ((le_max_right (max R 0) L).trans_lt (lt_add_one _)).le
  have hc : Continuous (fun ω : UnitSphere3 => u (r • (ω : Space3))) := by
    refine hu.comp_continuous (continuous_radialPoint r) fun ω => ?_
    simpa only [mem_ofPred_eq, norm_radialPoint r hr ω] using hRr
  let f : C(UnitSphere3, ℂ) := ⟨_, hc⟩
  refine ⟨r * ‖f‖ + 1, add_nonneg (mul_nonneg hr (norm_nonneg _)) zero_le_one, ?_⟩
  intro ω
  let z := inverseOutgoingPhase k r * ((r : ℂ) * u (r • (ω : Space3)))
  have he : ‖z - a ω‖ < 1 := hL r hLr ω
  have hz : ‖z‖ ≤ r * ‖f‖ :=
    (norm_normalized_scatter k r hr u ω).le.trans (mul_le_mul_of_nonneg_left (f.norm_coe_le_norm ω) hr)
  calc
    ‖a ω‖ = ‖z - (z - a ω)‖ := by rw [sub_sub_cancel]
    _ ≤ ‖z‖ + ‖z - a ω‖ := norm_sub_le _ _
    _ ≤ r * ‖f‖ + 1 := add_le_add hz he.le

private theorem exists_unitDirection_of_pos_norm {x : Space3} (hx : 0 < ‖x‖) :
    ∃ ω : UnitSphere3, ‖x‖ • (ω : Space3) = x := by
  let ω : UnitSphere3 := ⟨‖x‖⁻¹ • x, by
    rw [Metric.mem_sphere, dist_zero_right, norm_smul_of_nonneg (inv_nonneg.mpr hx.le),
      inv_mul_cancel₀ hx.ne']⟩
  refine ⟨ω, ?_⟩
  change ‖x‖ • ‖x‖⁻¹ • x = x
  rw [smul_smul, mul_inv_cancel₀ hx.ne', one_smul]

/-- A classical scattered field with a uniform far-field expansion is
uniformly (O(1/r)) in the exterior. -/
theorem HasPhysicalFarField.exists_scatter_decay_bound {k R : ℝ} {u : Space3 → ℂ}
    {a : UnitSphere3 → ℂ} (h : HasPhysicalFarField k u a)
    (hu : ContinuousOn u {x | R < ‖x‖}) :
    ∃ C B : ℝ, 0 < C ∧ max R 1 ≤ B ∧ ∀ x : Space3, B ≤ ‖x‖ → ‖u x‖ ≤ C / ‖x‖ := by
  obtain ⟨A, hA, ha⟩ := h.exists_amplitude_bound hu
  obtain ⟨L, hL⟩ := h.uniform_error zero_lt_one
  refine ⟨A + 1, max (max R 1) L, add_pos_of_nonneg_of_pos hA zero_lt_one,
    le_max_left _ _, ?_⟩
  intro x hx
  have hr : 0 < ‖x‖ :=
    zero_lt_one.trans_le ((le_max_right R 1).trans ((le_max_left (max R 1) L).trans hx))
  obtain ⟨ω, hω⟩ := exists_unitDirection_of_pos_norm hr
  let q := inverseOutgoingPhase k ‖x‖ * ((‖x‖ : ℂ) * u (‖x‖ • (ω : Space3)))
  have he : ‖q - a ω‖ < 1 := hL _ ((le_max_right (max R 1) L).trans hx) ω
  have hq : ‖q‖ ≤ A + 1 := by
    calc
      ‖q‖ = ‖(q - a ω) + a ω‖ := by rw [sub_add_cancel]
      _ ≤ ‖q - a ω‖ + ‖a ω‖ := norm_add_le _ _
      _ ≤ A + 1 := by linarith [ha ω, he.le]
  have hweighted : ‖x‖ * ‖u x‖ ≤ A + 1 := by
    change ‖inverseOutgoingPhase k ‖x‖ * ((‖x‖ : ℂ) * u (‖x‖ • (ω : Space3)))‖ ≤ A + 1 at hq
    rwa [norm_normalized_scatter k ‖x‖ hr.le u ω, hω] at hq
  exact (le_div_iff₀ hr).mpr (by simpa only [mul_comm ‖u x‖ ‖x‖] using hweighted)

/-- The total field is bounded away from zero on every sufficiently distant
sphere, uniformly in observation direction. -/
theorem HasPhysicalFarField.exists_farZone_total_norm_ge_half {k R : ℝ} {u : Space3 → ℂ}
    {a : UnitSphere3 → ℂ} (h : HasPhysicalFarField k u a)
    (hu : ContinuousOn u {x | R < ‖x‖}) (d : Space3) :
    ∃ B : ℝ, max R 1 ≤ B ∧ ∀ x : Space3, B ≤ ‖x‖ →
      (1 / 2 : ℝ) ≤ ‖planeWave k d x + u x‖ := by
  obtain ⟨C, B, _, hB, hDecay⟩ := h.exists_scatter_decay_bound hu
  refine ⟨max B (2 * C), hB.trans (le_max_left _ _), ?_⟩
  intro x hx
  have hBx : B ≤ ‖x‖ := (le_max_left B (2 * C)).trans hx
  have hr : 0 < ‖x‖ := zero_lt_one.trans_le ((le_max_right R 1).trans (hB.trans hBx))
  have hs : ‖u x‖ ≤ 1 / 2 := (hDecay x hBx).trans <|
    (div_le_iff₀ hr).mpr (by linarith [(le_max_right B (2 * C)).trans hx])
  have hT : ‖planeWave k d x‖ ≤ ‖planeWave k d x + u x‖ + ‖u x‖ := by
    calc
      ‖planeWave k d x‖ = ‖(planeWave k d x + u x) - u x‖ := by rw [add_sub_cancel_right]
      _ ≤ ‖planeWave k d x + u x‖ + ‖u x‖ := norm_sub_le _ _
  rw [norm_planeWave] at hT
  linarith

/-- The plane wave plus its scattered field is eventually nonzero at every
direction simultaneously. -/
theorem HasPhysicalFarField.eventually_total_ne_zero_uniformly {k R : ℝ} {u : Space3 → ℂ}
    {a : UnitSphere3 → ℂ} (h : HasPhysicalFarField k u a)
    (hu : ContinuousOn u {x | R < ‖x‖}) (d : Space3) :
    ∀ᶠ r : ℝ in atTop, ∀ ω : UnitSphere3,
      planeWave k d (r • (ω : Space3)) + u (r • (ω : Space3)) ≠ 0 := by
  obtain ⟨B, hB, hb⟩ := h.exists_farZone_total_norm_ge_half hu d
  refine eventually_atTop.mpr ⟨B, fun r hr ω => ?_⟩
  have hr₀ : 0 ≤ r := zero_le_one.trans ((le_max_right R 1).trans (hB.trans hr))
  have hhalf := hb (r • (ω : Space3)) (by rwa [norm_radialPoint r hr₀ ω])
  intro hz
  rw [hz, norm_zero] at hhalf
  linarith

/-- A boundary point beyond a verified far-zone threshold cannot lie on
a sound-soft nodal surface for this total field. -/
theorem not_eqOn_zero_of_farZone_point {k B : ℝ} {u : Space3 → ℂ} {d x : Space3}
    {Γ : Set Space3} (hB : ∀ y : Space3, B ≤ ‖y‖ → (1 / 2 : ℝ) ≤ ‖planeWave k d y + u y‖)
    (hx : x ∈ Γ) (hfar : B ≤ ‖x‖) :
    ¬ EqOn (planeWave k d + u) 0 Γ := by
  intro hzero
  have h := hB x hfar
  have hz : planeWave k d x + u x = 0 := hzero hx
  rw [hz, norm_zero] at h
  linarith

/-- A candidate sound-soft boundary point strictly beyond the threshold
precludes equality on its accessible exterior. This also covers a field
that is only continuous up to the boundary from the exterior side. -/
theorem not_exterior_eqOn_of_farZone_soft_point {k B : ℝ} {u v : Space3 → ℂ}
    {d x : Space3} {U : Set Space3}
    (hB : ∀ y : Space3, B ≤ ‖y‖ → (1 / 2 : ℝ) ≤ ‖planeWave k d y + u y‖)
    (hxU : x ∈ closure U) (hfar : B < ‖x‖) (hv : ContinuousWithinAt v U x)
    (hvzero : v x = 0) :
    ¬ EqOn (planeWave k d + u) v U := by
  intro he
  have : NeBot (𝓝[U] x) := mem_closure_iff_nhdsWithin_neBot.mp hxU
  have hvNorm : Tendsto (fun y => ‖v y‖) (𝓝[U] x) (𝓝 ‖v x‖) := hv.norm
  rw [hvzero, norm_zero] at hvNorm
  have hsmall := hvNorm.eventually_lt_const (by norm_num : (0 : ℝ) < 1 / 2)
  have hRadius : Tendsto (fun y : Space3 => ‖y‖) (𝓝[U] x) (𝓝 ‖x‖) :=
    continuous_norm.continuousAt.continuousWithinAt
  have hlarge := hRadius.eventually (eventually_gt_nhds hfar)
  have hNear : ∀ᶠ y in 𝓝[U] x, y ∈ U := self_mem_nhdsWithin
  obtain ⟨y, hy, hylarge, hysmall⟩ := (hNear.and (hlarge.and hsmall)).exists
  have hyEq : planeWave k d y + u y = v y := he hy
  have hyNorm := hB y hylarge.le
  rw [hyEq] at hyNorm
  exact (not_lt_of_ge hyNorm) hysmall

end InverseScattering
