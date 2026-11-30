module

public import InverseScattering.ExteriorRellich
public import InverseScattering.SphereSymmetry
import Mathlib.Analysis.InnerProductSpace.Projection.FiniteDimensional
import Mathlib.Analysis.Normed.Module.RCLike.Real
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Tactic.FieldSimp

/-! # Incident plane waves and nonvanishing of exterior total fields -/

public section

open Filter Set Topology
open scoped InnerProductSpace

set_option autoImplicit false

namespace InverseScattering

/-- A plane wave with real wavenumber and real direction in Euclidean space. -/
@[expose] noncomputable def planeWave (k : ℝ) (d x : Space3) : ℂ :=
  Complex.exp ((k * ⟪d, x⟫_ℝ : ℝ) * Complex.I)

@[simp]
theorem norm_planeWave (k : ℝ) (d x : Space3) : ‖planeWave k d x‖ = 1 := by
  exact Complex.norm_exp_ofReal_mul_I _

/-- Pulling back a plane wave by an orthogonal map pulls back its direction. -/
theorem planeWave_isometry (k : ℝ) (d x : Space3) (A : Space3 ≃ₗᵢ[ℝ] Space3) :
    planeWave k d (A x) = planeWave k (A.symm d) x := by
  have h : ⟪d, A x⟫_ℝ = ⟪A.symm d, x⟫_ℝ := by
    simpa only [LinearIsometryEquiv.symm_symm] using (A.symm.inner_map_eq_flip d x).symm
  simp only [planeWave, h]

/-- An orthogonal transformation fixing the direction preserves the incident
wave, in particular for rotations about the incidence axis. -/
theorem planeWave_of_axis_fixed (k : ℝ) (d x : Space3) (A : Space3 ≃ₗᵢ[ℝ] Space3)
    (hA : A d = d) :
    planeWave k d (A x) = planeWave k d x := by
  have hInv : A.symm d = d := by
    conv_lhs => rw [← hA, A.symm_apply_apply]
  rw [planeWave_isometry, hInv]

/-- Reflection across a plane perpendicular to the incidence direction
changes the incident wave to its opposite direction. -/
theorem planeWave_of_axis_reversed (k : ℝ) (d x : Space3) (A : Space3 ≃ₗᵢ[ℝ] Space3)
    (hA : A d = -d) :
    planeWave k d (A x) = planeWave k (-d) x := by
  have hRev : A (-d) = d := by rw [map_neg, hA, neg_neg]
  have hInv : A.symm d = -d := by
    conv_lhs => rw [← hRev, A.symm_apply_apply]
  rw [planeWave_isometry, hInv]

/-- Reflection across the plane through the origin orthogonal to the
incidence axis. -/
noncomputable def incidenceReflection (d : Space3) : Space3 ≃ₗᵢ[ℝ] Space3 :=
  (ℝ ∙ d)ᗮ.reflection

@[simp]
theorem incidenceReflection_axis (d : Space3) : incidenceReflection d d = -d :=
  Submodule.reflection_orthogonalComplement_singleton_eq_neg (𝕜 := ℝ) d

theorem incidenceReflection_plane {d x : Space3} (h : ⟪d, x⟫_ℝ = 0) :
    incidenceReflection d x = x :=
  Submodule.reflection_mem_subspace_eq_self (Submodule.mem_orthogonal_singleton_iff_inner_right.mpr h)

theorem planeWave_incidenceReflection (k : ℝ) (d x : Space3) :
    planeWave k d (incidenceReflection d x) = planeWave k (-d) x :=
  planeWave_of_axis_reversed k d x (incidenceReflection d) (incidenceReflection_axis d)

/-- For nonzero wavenumber and direction, the two opposite incident plane
waves admit only the trivial complex linear relation. -/
theorem planeWave_opposite_coeff_zero {k : ℝ} {d : Space3} (hk : k ≠ 0) (hd : d ≠ 0)
    {c₁ c₂ : ℂ} (h : ∀ x, c₁ * planeWave k d x + c₂ * planeWave k (-d) x = 0) :
    c₁ = 0 ∧ c₂ = 0 := by
  have h0 : c₁ + c₂ = 0 := by
    simpa only [planeWave, inner_zero_right, mul_zero, Complex.ofReal_zero, zero_mul,
      Complex.exp_zero, mul_one] using h 0
  let x := (Real.pi / (2 * k * ‖d‖ ^ 2)) • d
  have hPhase : k * ⟪d, x⟫_ℝ = Real.pi / 2 := by
    dsimp only [x]
    rw [real_inner_smul_right, real_inner_self_eq_norm_sq]
    field_simp [hk, norm_ne_zero_iff.mpr hd]
  have hNeg : k * ⟪-d, x⟫_ℝ = -Real.pi / 2 := by
    rw [inner_neg_left, mul_neg, hPhase, neg_div]
  have hQuarter : planeWave k d x = Complex.I := by
    simpa only [planeWave, hPhase, Complex.ofReal_div, Complex.ofReal_ofNat]
      using Complex.exp_pi_div_two_mul_I
  have hNegQuarter : planeWave k (-d) x = -Complex.I := by
    simpa only [planeWave, hNeg, Complex.ofReal_div, Complex.ofReal_neg, Complex.ofReal_ofNat]
      using Complex.exp_neg_pi_div_two_mul_I
  have h1 : (c₁ - c₂) * Complex.I = 0 := by
    rw [sub_mul, sub_eq_add_neg]
    simpa only [hQuarter, hNegQuarter, mul_neg] using h x
  have he : c₁ = c₂ := sub_eq_zero.mp ((mul_eq_zero.mp h1).resolve_right Complex.I_ne_zero)
  rw [he, ← two_mul] at h0
  have h₂ := (mul_eq_zero.mp h0).resolve_left two_ne_zero
  exact ⟨he.trans h₂, h₂⟩

/-- The physical far field transforms by the same orthogonal map on
observation directions as the spatial field. -/
theorem HasPhysicalFarField.comp_isometry {k : ℝ} {u : Space3 → ℂ}
    {a : UnitSphere3 → ℂ} (h : HasPhysicalFarField k u a) (A : Space3 ≃ₗᵢ[ℝ] Space3) :
    HasPhysicalFarField k (u ∘ A) (a ∘ sphereIsometry A) := by
  unfold HasPhysicalFarField HasFarField at h ⊢
  have hMap : Tendsto (fun p : ℝ × UnitSphere3 => (p.1, sphereIsometry A p.2))
      (atTop ×ˢ (⊤ : Filter UnitSphere3)) (atTop ×ˢ (⊤ : Filter UnitSphere3)) :=
    tendsto_fst.prodMk tendsto_top
  convert h.comp hMap using 1
  funext p
  change _ * ((p.1 : ℂ) * u (A (p.1 • (p.2 : Space3)))) - a (sphereIsometry A p.2) =
    _ * ((p.1 : ℂ) * u (p.1 • ((sphereIsometry A p.2) : Space3))) - a (sphereIsometry A p.2)
  simp only [map_smul, coe_sphereIsometry]

/-- A field with a physical far-field expansion tends to zero along each
fixed observation ray. -/
theorem tendsto_scatter_along_ray {k : ℝ} {u : Space3 → ℂ} {a : UnitSphere3 → ℂ}
    (h : HasPhysicalFarField k u a) (ω : UnitSphere3) :
    Tendsto (fun r : ℝ => u (r • (ω : Space3))) atTop (𝓝 0) := by
  unfold HasPhysicalFarField HasFarField at h
  have hRay : Tendsto (fun r : ℝ => (r, ω)) atTop (atTop ×ˢ (⊤ : Filter UnitSphere3)) :=
    tendsto_id.prodMk tendsto_top
  have hres : Tendsto
      (fun r : ℝ => inverseOutgoingPhase k r * ((r : ℂ) * u (r • (ω : Space3))) - a ω)
      atTop (𝓝 0) := by
    simpa only [Function.comp_def] using h.comp hRay
  have hc : Tendsto (fun _ : ℝ => a ω) atTop (𝓝 (a ω)) := tendsto_const_nhds
  have hscaled : Tendsto
      (fun r : ℝ => inverseOutgoingPhase k r * ((r : ℂ) * u (r • (ω : Space3))))
      atTop (𝓝 (a ω)) := by
    simpa only [sub_add_cancel, zero_add] using hres.add hc
  have hnorm : Tendsto (fun r : ℝ => ‖(r : ℂ) * u (r • (ω : Space3))‖)
      atTop (𝓝 ‖a ω‖) := by
    simpa only [norm_mul, norm_inverseOutgoingPhase, one_mul] using hscaled.norm
  have hinv : Tendsto (fun r : ℝ => r⁻¹) atTop (𝓝 0) := tendsto_inv_atTop_zero
  have hproduct := hinv.mul hnorm
  rw [zero_mul] at hproduct
  apply tendsto_zero_iff_norm_tendsto_zero.mpr
  refine hproduct.congr' ?_
  filter_upwards [eventually_gt_atTop (0 : ℝ)] with r hr
  simp only [norm_mul, Complex.norm_real, Real.norm_of_nonneg hr.le]
  rw [← mul_assoc, inv_mul_cancel₀ hr.ne', one_mul]

/-- The field of a plane wave plus its decaying scattered field is eventually
nonzero along every fixed ray. -/
theorem eventually_planeWave_add_scatter_ne_zero {k : ℝ} {u : Space3 → ℂ}
    {a : UnitSphere3 → ℂ} (h : HasPhysicalFarField k u a) (d : Space3) (ω : UnitSphere3) :
    ∀ᶠ r : ℝ in atTop, planeWave k d (r • (ω : Space3)) + u (r • (ω : Space3)) ≠ 0 := by
  have hNorm := tendsto_zero_iff_norm_tendsto_zero.mp (tendsto_scatter_along_ray h ω)
  have hSmall := hNorm.eventually_lt_const zero_lt_one
  filter_upwards [hSmall] with r hr
  intro hz
  have heq := eq_neg_of_add_eq_zero_right hz
  rw [heq, norm_neg, norm_planeWave] at hr
  exact (lt_irrefl 1) hr

/-- A plane wave plus its scattered field is nontrivial outside every ball. -/
theorem exists_planeWave_add_scatter_ne_zero_outside {k : ℝ} {u : Space3 → ℂ}
    {a : UnitSphere3 → ℂ} (h : HasPhysicalFarField k u a) (d : Space3) (R : ℝ) :
    ∃ x : Space3, R < ‖x‖ ∧ planeWave k d x + u x ≠ 0 := by
  obtain ⟨e, he⟩ := exists_norm_eq Space3 (c := 1) zero_le_one
  let ω : UnitSphere3 := ⟨e, by simpa only [Metric.mem_sphere, dist_zero_right] using he⟩
  have hTail :
      ∀ᶠ r : ℝ in atTop, max R 0 < r ∧ planeWave k d (r • (ω : Space3)) + u (r • (ω : Space3)) ≠ 0 :=
    (eventually_gt_atTop (max R 0)).and (eventually_planeWave_add_scatter_ne_zero h d ω)
  obtain ⟨r, hr, hne⟩ := hTail.exists
  refine ⟨r • (ω : Space3), ?_, hne⟩
  rw [norm_radialPoint r ((le_max_right R 0).trans hr.le) ω]
  exact (le_max_left R 0).trans_lt hr

/-- Unique continuation transfers exterior nontriviality to each nonempty
open subset of a connected exterior. -/
theorem exists_ne_zero_on_open_of_totalPlaneWave
    {k R : ℝ} {d : Space3} {u s : Space3 → ℂ} {a : UnitSphere3 → ℂ} {U V : Set Space3}
    (hk : 0 < k) (hUopen : IsOpen U) (hUconn : IsPreconnected U)
    (hTail : {x : Space3 | R < ‖x‖} ⊆ U)
    (hSolves : SolvesHelmholtzOn k u U)
    (hTotal : EqOn u (fun x => planeWave k d x + s x) U)
    (hFar : HasPhysicalFarField k s a)
    (hVopen : IsOpen V) (hVnonempty : V.Nonempty) (hVU : V ⊆ U) :
    ∃ x ∈ V, u x ≠ 0 := by
  by_contra! hzero
  obtain ⟨x₀, hx₀⟩ := hVnonempty
  have hNear : ∀ᶠ x in 𝓝 x₀, u x = 0 :=
    (hVopen.eventually_mem hx₀).mono (fun _ hx => hzero _ hx)
  have hAll := eqOn_zero_of_helmholtz_of_eventuallyEq_zero hk hUopen hUconn hSolves (hVU hx₀) hNear
  obtain ⟨x, hx, hne⟩ := exists_planeWave_add_scatter_ne_zero_outside hFar d R
  have hxU := hTail (show x ∈ {x : Space3 | R < ‖x‖} from hx)
  exact hne ((hTotal hxU).symm.trans (hAll hxU))

end InverseScattering
