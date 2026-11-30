module

public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Complex.Trigonometric
import Mathlib.Tactic.Ring

/-! # Sommerfeld radiation and the three-dimensional far-field normalization -/

public section

open Filter Topology

set_option autoImplicit false

namespace InverseScattering

/-- The inverse outgoing phase at a real radius. -/
noncomputable def inverseOutgoingPhase (k r : ℝ) : ℂ :=
  Complex.exp ((-(k * r) : ℝ) * Complex.I)

@[simp]
theorem norm_inverseOutgoingPhase (k r : ℝ) : ‖inverseOutgoingPhase k r‖ = 1 :=
  Complex.norm_exp_ofReal_mul_I (-(k * r))

/-- The far-field expansion in three dimensions. The filter can run along a
ray, or over all pairs of a radius tending to infinity and a direction. In
the latter case, use the product of `atTop` with the top direction filter and
take `amplitude` to depend only on direction. A uniform `O(r⁻²)` remainder
in the expansion of the unnormalized field implies this convergence. -/
@[expose] def HasFarField {X : Type*} (l : Filter X) (radius : X → ℝ) (k : ℝ)
    (u amplitude : X → ℂ) : Prop :=
  Tendsto
    (fun x => inverseOutgoingPhase k (radius x) * ((radius x : ℂ) * u x) - amplitude x)
    l (𝓝 0)

/-- Changing a field away from infinity does not change its far field. -/
theorem HasFarField.congr_field {X : Type*} {l : Filter X} {radius : X → ℝ} {k : ℝ}
    {u v a : X → ℂ} (hu : HasFarField l radius k u a) (huv : u =ᶠ[l] v) :
    HasFarField l radius k v a := by
  unfold HasFarField at hu ⊢
  apply hu.congr'
  filter_upwards [huv] with x hx
  rw [hx]

/-- The three-dimensional Sommerfeld condition. For a concrete spatial field,
`du` is its radial derivative. The same filter can encode uniformity over the
observation directions. -/
@[expose] def SatisfiesSommerfeld {X : Type*} (l : Filter X) (radius : X → ℝ) (k : ℝ)
    (u du : X → ℂ) : Prop :=
  Tendsto (fun x => (radius x : ℂ) * (du x - (k : ℂ) * Complex.I * u x)) l (𝓝 0)

/-- A limit over the radius-direction product gives one radial threshold for
every direction at a given error tolerance. -/
theorem tendsto_zero_uniform_iff {S : Type*} {f : ℝ × S → ℂ} :
    Tendsto f (atTop ×ˢ (⊤ : Filter S)) (𝓝 0) ↔
      ∀ ε : ℝ, 0 < ε → ∃ R : ℝ, ∀ r : ℝ, R ≤ r → ∀ ω : S, ‖f (r, ω)‖ < ε := by
  rw [Metric.tendsto_nhds]
  simp only [dist_zero_right]
  constructor
  · intro h ε hε
    obtain ⟨p, hp, q, hq, hpq⟩ := eventually_prod_iff.mp (h ε hε)
    obtain ⟨R, hR⟩ := eventually_atTop.mp hp
    exact ⟨R, fun r hr ω => hpq (hR r hr) (eventually_top.mp hq ω)⟩
  · intro h ε hε
    obtain ⟨R, hR⟩ := h ε hε
    refine eventually_prod_iff.mpr
      ⟨(R ≤ ·), eventually_atTop.mpr ⟨R, fun _ hr => hr⟩,
        fun _ => True, eventually_top.mpr (fun _ => trivial), ?_⟩
    intro r hr ω _
    exact hR r hr ω

/-- Equal amplitudes cancel when taking the difference of two fields. -/
theorem farField_sub {X : Type*} {l : Filter X} {radius : X → ℝ} {k : ℝ}
    {u v a b : X → ℂ} (hu : HasFarField l radius k u a) (hv : HasFarField l radius k v b) :
    HasFarField l radius k (fun x => u x - v x) (fun x => a x - b x) := by
  unfold HasFarField at hu hv ⊢
  have h := hu.sub hv
  rw [sub_zero] at h
  exact h.congr (fun x => by ring)

/-- A zero far field is exactly the decay of the field after multiplying by the
radius. Removing the outgoing phase does not change the norm. -/
theorem hasZeroFarField_iff_weighted_decay
    {X : Type*} {l : Filter X} {radius : X → ℝ} {k : ℝ} {u : X → ℂ} :
    HasFarField l radius k u (fun _ => 0) ↔
      Tendsto (fun x => (radius x : ℂ) * u x) l (𝓝 0) := by
  unfold HasFarField
  simp only [sub_zero]
  conv_lhs => rw [tendsto_zero_iff_norm_tendsto_zero]
  conv_rhs => rw [tendsto_zero_iff_norm_tendsto_zero]
  simp only [norm_mul, norm_inverseOutgoingPhase, one_mul]

/-- Equal far fields give weighted decay for the difference. For the
radius-direction product filter this is uniform in the direction. -/
theorem weighted_decay_sub_of_same_farField
    {X : Type*} {l : Filter X} {radius : X → ℝ} {k : ℝ}
    {u v a : X → ℂ} (hu : HasFarField l radius k u a) (hv : HasFarField l radius k v a) :
    Tendsto (fun x => (radius x : ℂ) * (u x - v x)) l (𝓝 0) := by
  apply hasZeroFarField_iff_weighted_decay.mp
  simpa only [sub_self] using farField_sub hu hv

/-- At a nonzero wavenumber, a real field with real radial derivative and
outgoing Sommerfeld asymptotics has zero far field. -/
theorem zeroFarField_of_real_sommerfeld
    {X : Type*} {l : Filter X} {radius : X → ℝ} {k : ℝ} {u du : X → ℂ}
    (hk : k ≠ 0) (outgoing : SatisfiesSommerfeld l radius k u du)
    (realNearInfinity : ∀ᶠ x in l, (u x).im = 0 ∧ (du x).im = 0) :
    HasFarField l radius k u (fun _ => 0) := by
  apply hasZeroFarField_iff_weighted_decay.mpr
  have imResidual : Tendsto
      (fun x => ((radius x : ℂ) * (du x - (k : ℂ) * Complex.I * u x)).im)
      l (𝓝 0) := by
    simpa only [Function.comp_def, Complex.zero_im] using
      (Complex.continuous_im.continuousAt (x := 0)).tendsto.comp outgoing
  have imScaled : Tendsto (fun x => (-k) * (radius x * (u x).re)) l (𝓝 0) := by
    apply imResidual.congr'
    filter_upwards [realNearInfinity] with x hx
    simp [Complex.mul_im, Complex.mul_re, Complex.sub_im, hx.2]
    ring
  have reDecay : Tendsto (fun x => radius x * (u x).re) l (𝓝 0) := by
    have scaled := imScaled.const_mul (-k)⁻¹
    rw [mul_zero] at scaled
    exact scaled.congr (fun x => by
      rw [← mul_assoc, inv_mul_cancel₀ (neg_ne_zero.mpr hk), one_mul])
  have complexDecay : Tendsto (fun x => (↑(radius x * (u x).re) : ℂ)) l (𝓝 0) := by
    simpa only [Function.comp_def, Complex.ofReal_zero] using
      (Complex.continuous_ofReal.continuousAt (x := 0)).tendsto.comp reDecay
  apply complexDecay.congr'
  filter_upwards [realNearInfinity] with x hx
  apply Complex.ext <;> simp [Complex.mul_re, Complex.mul_im, hx.1]

end InverseScattering
