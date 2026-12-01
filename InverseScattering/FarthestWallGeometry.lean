module

public import Mathlib.Analysis.Calculus.DerivativeTest
public import Mathlib.Analysis.InnerProductSpace.Calculus
import Mathlib.Tactic.Linarith

/-! # Curvature forced by a local maximum of the radius -/

public section

open Filter Set
open scoped Topology RealInnerProductSpace

namespace InverseScattering

/-- The necessary second-derivative condition at a real local maximum. -/
theorem localMax_deriv_deriv_nonpos {f : ℝ → ℝ} {t : ℝ}
    (hmax : IsLocalMax f t) (hf : DifferentiableAt ℝ f t) :
    deriv (deriv f) t ≤ 0 := by
  by_contra! hpos
  have hderiv : ∀ᶠ s in 𝓝[>] t, 0 < deriv f s :=
    deriv_pos_right_of_sign_deriv ((nhdsWithin_le_nhds : 𝓝[≠] t ≤ 𝓝 t)
      (eventually_nhdsWithin_sign_eq_of_deriv_pos hpos hmax.deriv_eq_zero))
  have hnear : ∀ᶠ s in 𝓝[>] t, 0 < deriv f s ∧ f s ≤ f t :=
    hderiv.and (nhdsWithin_le_nhds hmax)
  obtain ⟨b, htb, hb⟩ := (nhdsGT_basis t).eventually_iff.mp hnear
  let u : ℝ := (t + b) / 2
  have htu : t < u := by dsimp [u]; linarith
  have hub : u < b := by dsimp [u]; linarith
  have hdiff : ∀ s ∈ Ioo t b, DifferentiableAt ℝ f s :=
    fun s hs => differentiableAt_of_deriv_ne_zero (hb hs).1.ne'
  have hcont : ContinuousOn f (Icc t u) := by
    intro s hs
    rcases eq_or_lt_of_le hs.1 with rfl | hts
    · exact hf.continuousAt.continuousWithinAt
    · exact (hdiff s ⟨hts, hs.2.trans_lt hub⟩).continuousAt.continuousWithinAt
  have hdiff' : DifferentiableOn ℝ f (Ioo t u) := by
    intro s hs
    exact (hdiff s ⟨hs.1, hs.2.trans hub⟩).differentiableWithinAt
  obtain ⟨s, hs, hsec⟩ := exists_deriv_eq_slope f htu hcont hdiff'
  have hds : 0 < deriv f s := (hb ⟨hs.1, hs.2.trans hub⟩).1
  have hdiffpos : 0 < f u - f t :=
    (div_pos_iff_of_pos_right (sub_pos.mpr htu)).mp (hsec ▸ hds)
  linarith [(hb ⟨htu, hub⟩).2]

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

/-- A curve on which the radius has a local maximum must bend radially inward by at least
the square of its speed in the unnormalized radial inner product. -/
theorem norm_sq_speed_add_radial_acceleration_nonpos
    {γ v : ℝ → E} {t : ℝ} {a : E}
    (hγ : ∀ᶠ s in 𝓝 t, HasDerivAt γ (v s) s)
    (hv : HasDerivAt v a t)
    (hmax : IsLocalMax (fun s => ‖γ s‖ ^ 2) t) :
    ‖v t‖ ^ 2 + ⟪γ t, a⟫ ≤ 0 := by
  have hγt := hγ.self_of_nhds
  have hfirst : deriv (fun s => ‖γ s‖ ^ 2) =ᶠ[𝓝 t]
      (fun s => ⟪γ s, v s⟫ + ⟪v s, γ s⟫) := by
    filter_upwards [hγ] with s hs
    simpa only [real_inner_self_eq_norm_sq] using (hs.inner ℝ hs).deriv
  have hsecond := ((hγt.inner ℝ hv).add (hv.inner ℝ hγt)).congr_of_eventuallyEq hfirst
  have hf : DifferentiableAt ℝ (fun s => ‖γ s‖ ^ 2) t := by
    simpa only [real_inner_self_eq_norm_sq] using (hγt.inner ℝ hγt).differentiableAt
  have hn := localMax_deriv_deriv_nonpos hmax hf
  rw [hsecond.deriv, real_inner_self_eq_norm_sq, real_inner_comm (γ t) a] at hn
  linarith

/-- A unit-speed wall tangent at a radius maximum contributes at least \(1/R\)
to the curvature measured with the outward radial unit normal. -/
theorem farthestWall_directional_curvature_ge
    {γ v : ℝ → E} {t R : ℝ} {ν a : E} (hR : 0 < R)
    (hpoint : γ t = R • ν) (hspeed : ‖v t‖ = 1)
    (hγ : ∀ᶠ s in 𝓝 t, HasDerivAt γ (v s) s)
    (hv : HasDerivAt v a t)
    (hmax : IsLocalMax (fun s => ‖γ s‖ ^ 2) t) :
    1 / R ≤ -⟪ν, a⟫ := by
  have hn := norm_sq_speed_add_radial_acceleration_nonpos hγ hv hmax
  rw [hspeed, hpoint, real_inner_smul_left] at hn
  apply (div_le_iff₀ hR).mpr
  linarith

/-- For unit tangent curves in two orthonormal wall directions, their negative normal
accelerations sum to the signed mean-curvature trace. A radius maximum forces that
sum to be at least \(2/R\). The local radius bound can be supplied by a containing ball. -/
theorem farthestWall_curvatureTrace_ge
    {γ₁ γ₂ v₁ v₂ : ℝ → E} {t R : ℝ} {ν a₁ a₂ : E}
    (hR : 0 < R)
    (hp₁ : γ₁ t = R • ν) (hp₂ : γ₂ t = R • ν)
    (hspeed₁ : ‖v₁ t‖ = 1) (hspeed₂ : ‖v₂ t‖ = 1)
    (hγ₁ : ∀ᶠ s in 𝓝 t, HasDerivAt γ₁ (v₁ s) s)
    (hγ₂ : ∀ᶠ s in 𝓝 t, HasDerivAt γ₂ (v₂ s) s)
    (ha₁ : HasDerivAt v₁ a₁ t) (ha₂ : HasDerivAt v₂ a₂ t)
    (hmax₁ : IsLocalMax (fun s => ‖γ₁ s‖ ^ 2) t)
    (hmax₂ : IsLocalMax (fun s => ‖γ₂ s‖ ^ 2) t) :
    2 / R ≤ -⟪ν, a₁⟫ - ⟪ν, a₂⟫ := by
  have h₁ := farthestWall_directional_curvature_ge hR hp₁ hspeed₁ hγ₁ ha₁ hmax₁
  have h₂ := farthestWall_directional_curvature_ge hR hp₂ hspeed₂ hγ₂ ha₂ hmax₂
  rw [show (2 : ℝ) = 1 + 1 by norm_num, add_div]
  linarith

/-- Radius bounds for the two actual curves imply the curvature-trace bound directly. -/
theorem farthestWall_curvatureTrace_ge_of_eventually_norm_le
    {γ₁ γ₂ v₁ v₂ : ℝ → E} {t R : ℝ} {ν a₁ a₂ : E}
    (hR : 0 < R) (hν : ‖ν‖ = 1)
    (hp₁ : γ₁ t = R • ν) (hp₂ : γ₂ t = R • ν)
    (hspeed₁ : ‖v₁ t‖ = 1) (hspeed₂ : ‖v₂ t‖ = 1)
    (hγ₁ : ∀ᶠ s in 𝓝 t, HasDerivAt γ₁ (v₁ s) s)
    (hγ₂ : ∀ᶠ s in 𝓝 t, HasDerivAt γ₂ (v₂ s) s)
    (ha₁ : HasDerivAt v₁ a₁ t) (ha₂ : HasDerivAt v₂ a₂ t)
    (hbound₁ : ∀ᶠ s in 𝓝 t, ‖γ₁ s‖ ≤ R)
    (hbound₂ : ∀ᶠ s in 𝓝 t, ‖γ₂ s‖ ≤ R) :
    2 / R ≤ -⟪ν, a₁⟫ - ⟪ν, a₂⟫ := by
  have hmax (γ : ℝ → E) (hp : γ t = R • ν) (hb : ∀ᶠ s in 𝓝 t, ‖γ s‖ ≤ R) :
      IsLocalMax (fun s => ‖γ s‖ ^ 2) t := by
    change ∀ᶠ s in 𝓝 t, ‖γ s‖ ^ 2 ≤ ‖γ t‖ ^ 2
    rw [hp, norm_smul, Real.norm_eq_abs, abs_of_pos hR, hν, mul_one]
    exact hb.mono fun s hs => pow_le_pow_left₀ (norm_nonneg _) hs 2
  exact farthestWall_curvatureTrace_ge hR hp₁ hp₂ hspeed₁ hspeed₂ hγ₁ hγ₂ ha₁ ha₂
    (hmax γ₁ hp₁ hbound₁) (hmax γ₂ hp₂ hbound₂)

end InverseScattering
