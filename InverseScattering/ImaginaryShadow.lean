module

public import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
public import Mathlib.Analysis.SpecialFunctions.PolarCoord
public import Mathlib.Analysis.SpecialFunctions.Sqrt
public import Mathlib.MeasureTheory.Integral.DominatedConvergence
public import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # The transverse Yukawa integral and the imaginary-frequency shadow limit -/

public section

open MeasureTheory MeasureTheory.Measure Set Filter
open scoped Topology

set_option autoImplicit false

namespace InverseScattering

/-- Compact interior and exterior pointwise limits suffice when the ambiguous
projected edge is null. The bound is integrable on the whole observation plane. -/
theorem imaginaryShadow_tendsto_integral {X : Type*} [MeasurableSpace X] {μ : Measure X}
    {shadow closedShadow : Set X} (hshadow : MeasurableSet shadow)
    (hedge : μ (closedShadow \ shadow) = 0) {p : ℝ → X → ℝ} {majorant : X → ℝ}
    (hmeas : ∀ᶠ τ in atTop, AEStronglyMeasurable (p τ) μ)
    (hdom : ∀ᶠ τ in atTop, ∀ᵐ x ∂μ, ‖p τ x‖ ≤ majorant x)
    (hint : Integrable majorant μ)
    (hinside : ∀ x ∈ shadow, Tendsto (fun τ => p τ x) atTop (𝓝 1))
    (houtside : ∀ x ∉ closedShadow, Tendsto (fun τ => p τ x) atTop (𝓝 0)) :
    Tendsto (fun τ => ∫ x, p τ x ∂μ) atTop (𝓝 (μ.real shadow)) := by
  have hgood : ∀ᵐ x ∂μ, x ∉ closedShadow \ shadow := by
    apply ae_iff.mpr
    simp only [not_not]
    exact hedge
  have hlim : ∀ᵐ x ∂μ, Tendsto (fun τ => p τ x) atTop
      (𝓝 (shadow.indicator (fun _ : X => (1 : ℝ)) x)) := by
    filter_upwards [hgood] with x hx
    by_cases hx' : x ∈ shadow
    · simpa [hx'] using hinside x hx'
    · have hout : x ∉ closedShadow := fun h => hx ⟨h, hx'⟩
      simpa [hx'] using houtside x hout
  have hi : (∫ x, shadow.indicator (fun _ : X => (1 : ℝ)) x ∂μ) = μ.real shadow :=
    integral_indicator_one hshadow
  rw [← hi]
  exact tendsto_integral_filter_of_dominated_convergence majorant hmeas hdom hint hlim

/-- An eventual plane-integral identity transfers the physical shadow limit to
the rescaled forward amplitude. -/
theorem imaginaryShadow_tendsto_forward {X : Type*} [MeasurableSpace X] {μ : Measure X}
    {p : ℝ → X → ℝ} {amplitude : ℝ → ℝ} {area : ℝ}
    (hp : Tendsto (fun τ => ∫ x, p τ x ∂μ) atTop (𝓝 area))
    (hplane : (fun τ => ∫ x, p τ x ∂μ) =ᶠ[atTop]
       fun τ => -(2 * Real.pi / τ) * amplitude τ) :
    Tendsto (fun τ => -(2 * Real.pi / τ) * amplitude τ) atTop (𝓝 area) :=
  hp.congr' hplane

/-- Actual change of variables (u=\sqrt{r^2+a^2}) in the radial
Yukawa integral. This is the radial factor of the plane integral. -/
theorem imaginaryShadow_integral_radial_yukawa {τ a : ℝ} (hτ : 0 < τ) (ha : 0 ≤ a) :
    (∫ r in Ioi (0 : ℝ),
      r * (Real.exp (-τ * Real.sqrt (r ^ 2 + a ^ 2)) / Real.sqrt (r ^ 2 + a ^ 2))) =
      Real.exp (-τ * a) / τ := by
  let f (r : ℝ) : ℝ := Real.sqrt (r ^ 2 + a ^ 2)
  have hfpos (r : ℝ) (hr : 0 < r) : 0 < r ^ 2 + a ^ 2 :=
    add_pos_of_pos_of_nonneg (sq_pos_of_pos hr) (sq_nonneg _)
  have hfderiv (r : ℝ) (hr : r ∈ Ioi (0 : ℝ)) :
      HasDerivWithinAt f (r / f r) (Ioi (0 : ℝ)) r := by
    have hd : HasDerivAt (fun x : ℝ => x ^ 2 + a ^ 2) (2 * r) r := by
      simpa using ((hasDerivAt_id r).pow 2).add_const (a ^ 2)
    have hs : HasDerivAt f (2 * r / (2 * f r)) r := hd.sqrt (hfpos r hr).ne'
    have he : 2 * r / (2 * f r) = r / f r := by ring
    rw [he] at hs
    exact hs.hasDerivWithinAt
  have hfstrict : StrictMonoOn f (Ioi (0 : ℝ)) := by
    intro r hr s hs hrs
    exact Real.sqrt_lt_sqrt (by positivity) (by
      change 0 < r at hr
      nlinarith [mul_pos (sub_pos.mpr hrs) (show 0 < r + s from add_pos hr hs)])
  have hfimage : f '' Ioi (0 : ℝ) = Ioi a := by
    ext u
    constructor
    · rintro ⟨r, hr, rfl⟩
      change a < Real.sqrt (r ^ 2 + a ^ 2)
      exact Real.lt_sqrt_of_sq_lt (lt_add_of_pos_left _ (sq_pos_of_pos hr))
    · intro hu
      have hu' : a < u := hu
      have hdiff : 0 < u ^ 2 - a ^ 2 := by
        nlinarith [mul_pos (sub_pos.mpr hu') (add_pos_of_pos_of_nonneg (ha.trans_lt hu') ha)]
      refine ⟨Real.sqrt (u ^ 2 - a ^ 2), Real.sqrt_pos.2 hdiff, ?_⟩
      simp only [f, Real.sq_sqrt hdiff.le, sub_add_cancel, Real.sqrt_sq (ha.trans hu'.le)]
  have hsub := integral_image_eq_integral_abs_deriv_smul measurableSet_Ioi hfderiv
    hfstrict.injOn (fun u => Real.exp (-τ * u))
  rw [hfimage, integral_exp_mul_Ioi (neg_neg_of_pos hτ)] at hsub
  calc
    _ = ∫ r in Ioi (0 : ℝ), |r / f r| • Real.exp (-τ * f r) := by
      apply setIntegral_congr_fun measurableSet_Ioi
      intro r hr
      have hf₀ : 0 ≤ f r := Real.sqrt_nonneg _
      change r * (Real.exp (-τ * f r) / f r) = |r / f r| • Real.exp (-τ * f r)
      rw [abs_of_nonneg (div_nonneg (mem_Ioi.mp hr).le hf₀), smul_eq_mul]
      ring
    _ = _ := by rw [← hsub]; ring

/-- The complete Yukawa integral on the transverse plane, represented as
the complex plane with its usual two-dimensional Lebesgue measure. -/
theorem imaginaryShadow_integral_plane_yukawa {τ a : ℝ} (hτ : 0 < τ) (ha : 0 ≤ a) :
    (∫ ξ : ℂ, Real.exp (-τ * Real.sqrt (‖ξ‖ ^ 2 + a ^ 2)) /
      Real.sqrt (‖ξ‖ ^ 2 + a ^ 2)) = (2 * Real.pi / τ) * Real.exp (-τ * a) := by
  calc
    _ = ∫ p in Ioi (0 : ℝ) ×ˢ Ioo (-Real.pi) Real.pi,
        (p.1 * (Real.exp (-τ * Real.sqrt (p.1 ^ 2 + a ^ 2)) /
          Real.sqrt (p.1 ^ 2 + a ^ 2))) * (1 : ℝ) := by
      rw [← Complex.integral_comp_polarCoord_symm, polarCoord_target]
      simp_rw [Complex.norm_polarCoord_symm, sq_abs, smul_eq_mul, mul_one]
    _ = (∫ r in Ioi (0 : ℝ), r * (Real.exp (-τ * Real.sqrt (r ^ 2 + a ^ 2)) /
          Real.sqrt (r ^ 2 + a ^ 2))) *
        (∫ _ in Ioo (-Real.pi) Real.pi, (1 : ℝ)) := by
      rw [← setIntegral_prod_mul, volume_eq_prod]
    _ = _ := by
      rw [imaginaryShadow_integral_radial_yukawa hτ ha, setIntegral_const]
      rw [Real.volume_real_Ioo_of_le (by linarith [Real.pi_nonneg] : -Real.pi ≤ Real.pi)]
      simp only [smul_eq_mul, mul_one]
      ring

/-- The exponential transverse tail used for domination is integrable,
including its harmless singularity at the origin in two dimensions. -/
theorem imaginaryShadow_integrable_plane_tail :
    Integrable (fun ξ : ℂ => Real.exp (-‖ξ‖) / ‖ξ‖) := by
  apply Integrable.of_integral_ne_zero
  have h := imaginaryShadow_integral_plane_yukawa (τ := 1) (a := 0) zero_lt_one le_rfl
  simp only [zero_pow (by decide : (2 : ℕ) ≠ 0), add_zero,
    Real.sqrt_sq (norm_nonneg _), neg_one_mul, mul_zero, Real.exp_zero,
    div_one, mul_one] at h
  rw [h]
  exact (mul_pos zero_lt_two Real.pi_pos).ne'

/-- The transverse shadow of an open body strictly exceeds that of a compact
strictly contained inner body. The plane is identified with the complex plane. -/
theorem imaginaryShadow_projection_area_lt {K D : Set (ℂ × ℝ)}
    (hK : IsCompact K) (hD : IsOpen D) (hDne : D.Nonempty)
    (hDcomp : IsCompact (closure D)) (hsub : K ⊆ D) :
    volume.real (Prod.fst '' K : Set ℂ) < volume.real (Prod.fst '' D : Set ℂ) := by
  let U : Set ℂ := Prod.fst '' D
  let C : Set ℂ := Prod.fst '' K
  have hUopen : IsOpen U := isOpenMap_fst D hD
  have hUne : U.Nonempty := hDne.image _
  have hCclosed : IsClosed C := (hK.image continuous_fst).isClosed
  have hCU : C ⊆ U := image_mono hsub
  have hproj : IsCompact (Prod.fst '' closure D : Set ℂ) := hDcomp.image continuous_fst
  have hUsub : U ⊆ Prod.fst '' closure D := image_mono subset_closure
  have hDproper : U ≠ univ := by
    intro he
    have hall : (univ : Set ℂ) ⊆ Prod.fst '' closure D := by simpa only [he] using hUsub
    have hn : ¬ CompactSpace ℂ := not_compactSpace_iff.mpr inferInstance
    apply hn
    apply isCompact_univ_iff.mp
    rw [← eq_univ_of_univ_subset hall]
    exact hproj
  have hUneC : (U \ C).Nonempty := by
    by_contra! he
    have heq : U = C := le_antisymm (fun x hx => by
      by_contra hn
      have hm : x ∈ U \ C := ⟨hx, hn⟩
      rw [he] at hm
      exact hm) hCU
    have hc : IsClosed U := by rw [heq]; exact hCclosed
    exact hDproper (IsClopen.eq_univ ⟨hc, hUopen⟩ hUne)
  have hUf : (volume : Measure ℂ) U ≠ ⊤ :=
    measure_ne_top_of_subset hUsub hproj.measure_ne_top
  have hdiff := (hUopen.sdiff hCclosed).measure_pos (volume : Measure ℂ) hUneC
  have hreal : 0 < volume.real (U \ C) :=
    ENNReal.toReal_pos hdiff.ne' (measure_ne_top_of_subset sdiff_subset hUf)
  rw [measureReal_sdiff hCU hCclosed.measurableSet hUf] at hreal
  exact sub_pos.mp hreal

end InverseScattering
