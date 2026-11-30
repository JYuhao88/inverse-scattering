module

public import Mathlib.Analysis.InnerProductSpace.PiL2
public import InverseScattering.ForbiddenStripComparison
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Finite angular modes and the two-wall Mathieu cutoff -/

public section

open Filter Set Topology
open scoped InnerProductSpace

set_option autoImplicit false

namespace InverseScattering

section AngularProjection

variable {𝕜 E ι X : Type*} [RCLike 𝕜] [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [Fintype ι] {W : Submodule 𝕜 E} [W.HasOrthogonalProjection] {l : Filter X}

/-- Vanishing pairings with the individual modes make the actual finite
orthogonal projection tend to zero in norm. -/
theorem tendsto_finite_angularProjection_zero
    (b : OrthonormalBasis ι 𝕜 W) {u : X → E}
    (h : ∀ i, Tendsto (fun t => ⟪(b i : E), u t⟫_𝕜) l (𝓝 0)) :
    Tendsto (fun t => W.orthogonalProjectionOnto (u t)) l (𝓝 0) := by
  classical
  have hsum : Tendsto (fun t => ∑ i, ⟪(b i : E), u t⟫_𝕜 • b i) l
      (𝓝 (∑ i, (0 : 𝕜) • b i)) :=
    tendsto_finsetSum Finset.univ fun i _ => (h i).smul tendsto_const_nhds
  simpa only [← b.orthogonalProjectionOnto_apply_eq_sum, zero_smul, Finset.sum_const_zero]
    using hsum

/-- An incident profile of norm bounded below and with vanishing finite
angular pairings cannot, after a norm-small scattered correction, eventually
belong to that finite-dimensional space. -/
theorem not_eventually_mem_finite_angularProfile [NeBot l]
    (b : OrthonormalBasis ι 𝕜 W) {u scattered : X → E} {c : ℝ}
    (hc : 0 < c)
    (hLarge : ∀ᶠ t in l, c ≤ ‖u t‖)
    (h : ∀ i, Tendsto (fun t => ⟪(b i : E), u t⟫_𝕜) l (𝓝 0))
    (hSmall : Tendsto scattered l (𝓝 0)) :
    ¬ ∀ᶠ t in l, u t + scattered t ∈ W := by
  intro hmem
  have hu := tendsto_finite_angularProjection_zero b h
  have hs : Tendsto (fun t => W.orthogonalProjectionOnto (scattered t)) l (𝓝 0) := by
    simpa only [Function.comp_def, map_zero] using
      (W.orthogonalProjectionOnto.continuous.tendsto 0).comp hSmall
  have htotal : Tendsto (fun t => W.orthogonalProjectionOnto (u t + scattered t)) l (𝓝 0) := by
    simpa only [map_add, add_zero] using hu.add hs
  have hnorm₁ : Tendsto (fun t => ‖W.orthogonalProjectionOnto (u t + scattered t)‖) l (𝓝 0) := by
    simpa only [norm_zero] using htotal.norm
  have hnorm₂ : Tendsto (fun t => ‖scattered t‖) l (𝓝 0) := by
    simpa only [norm_zero] using hSmall.norm
  have hfalse : ∀ᶠ t in l, False := by
    filter_upwards [hLarge, hmem, hnorm₁.eventually_lt_const (half_pos hc),
      hnorm₂.eventually_lt_const (half_pos hc)] with t ht hm h1 h2
    change ‖W.orthogonalProjectionOnto (⟨u t + scattered t, hm⟩ : W)‖ < c / 2 at h1
    rw [Submodule.orthogonalProjectionOnto_mem_subspace_eq_self] at h1
    change ‖u t + scattered t‖ < c / 2 at h1
    have htri : ‖u t‖ ≤ ‖u t + scattered t‖ + ‖scattered t‖ := by
      simpa only [add_sub_cancel_right] using norm_sub_le (u t + scattered t) (scattered t)
    linarith
  exact hfalse.exists.choose_spec

end AngularProjection

private theorem real_radial_eqOn_zero_of_pos_potential
    {u du V : ℝ → ℝ} {a b γ : ℝ}
    (hab : a ≤ b) (hγ : 0 < γ) (hc : ContinuousOn u (Icc a b))
    (h₁ : ∀ t ∈ Ioo a b, HasDerivAt u (du t) t)
    (h₂ : ∀ t ∈ Ioo a b, HasDerivAt du (V t * u t) t)
    (hV : ∀ t ∈ Ioo a b, γ ^ 2 ≤ 2 * V t)
    (ha : u a = 0) (hb : u b = 0) : EqOn u 0 (Icc a b) := by
  have hs₁ (t : ℝ) (ht : t ∈ Ioo a b) :
      HasDerivAt (fun x => u x ^ 2) (2 * u t * du t) t := by
    simpa using (h₁ t ht).fun_pow 2
  have hs₂ (t : ℝ) (ht : t ∈ Ioo a b) :
      HasDerivAt (fun x => 2 * u x * du x) (2 * du t ^ 2 + 2 * V t * u t ^ 2) t := by
    convert ((h₁ t ht).const_mul 2).mul (h₂ t ht) using 1
    ring
  have hineq (t : ℝ) (ht : t ∈ Ioo a b) : γ ^ 2 * u t ^ 2 ≤
      2 * du t ^ 2 + 2 * V t * u t ^ 2 := by
    have hmul := mul_le_mul_of_nonneg_right (hV t ht) (sq_nonneg (u t))
    nlinarith only [hmul, sq_nonneg (du t)]
  have hsq := forbiddenStrip_nonpos hab hγ (hc.pow 2) hs₁ hs₂ hineq
    (by simp [ha]) (by simp [hb])
  intro t ht
  change u t = 0
  exact sq_eq_zero_iff.mp (le_antisymm (hsq t ht) (sq_nonneg _))

/-- A complex modified Mathieu radial coefficient above the outer-wall
angular threshold and zero at both radial walls vanishes throughout the shell. -/
theorem mathieuRadial_eqOn_zero_of_two_walls
    {u du : ℝ → ℂ} {a b q Λ : ℝ}
    (ha : 0 ≤ a) (hab : a ≤ b) (hq : 0 ≤ q) (hΛ : 2 * q * Real.cosh (2 * b) < Λ)
    (hc : ContinuousOn u (Icc a b))
    (h₁ : ∀ t ∈ Ioo a b, HasDerivAt u (du t) t)
    (h₂ : ∀ t ∈ Ioo a b, HasDerivAt du ((Λ - 2 * q * Real.cosh (2 * t)) • u t) t)
    (hza : u a = 0) (hzb : u b = 0) : EqOn u 0 (Icc a b) := by
  let V := fun t : ℝ => Λ - 2 * q * Real.cosh (2 * t)
  let γ := Real.sqrt (2 * V b)
  have hVb : 0 < V b := sub_pos.mpr hΛ
  have hγ : 0 < γ := Real.sqrt_pos.2 (by positivity)
  have hV (t : ℝ) (ht : t ∈ Ioo a b) : γ ^ 2 ≤ 2 * V t := by
    have ht0 : 0 ≤ t := ha.trans ht.1.le
    have hb0 : 0 ≤ b := ha.trans hab
    have hcosh : Real.cosh (2 * t) ≤ Real.cosh (2 * b) := Real.cosh_le_cosh.mpr (by
      rw [abs_of_nonneg (by positivity : 0 ≤ 2 * t), abs_of_nonneg (by positivity : 0 ≤ 2 * b)]
      linarith [ht.2])
    have hmul := mul_le_mul_of_nonneg_left hcosh (show 0 ≤ 2 * q by positivity)
    rw [show γ ^ 2 = 2 * V b from Real.sq_sqrt (by positivity)]
    dsimp [V]
    linarith
  have hRe := real_radial_eqOn_zero_of_pos_potential hab hγ
    (Complex.continuous_re.comp_continuousOn hc)
    (fun t ht => Complex.reCLM.hasFDerivAt.comp_hasDerivAt t (h₁ t ht))
    (fun t ht => by
      simpa only [V, Function.comp_def, Complex.reCLM_apply, Complex.smul_re, smul_eq_mul] using
        Complex.reCLM.hasFDerivAt.comp_hasDerivAt t (h₂ t ht))
    hV (by simp [hza]) (by simp [hzb])
  have hIm := real_radial_eqOn_zero_of_pos_potential hab hγ
    (Complex.continuous_im.comp_continuousOn hc)
    (fun t ht => Complex.imCLM.hasFDerivAt.comp_hasDerivAt t (h₁ t ht))
    (fun t ht => by
      simpa only [V, Function.comp_def, Complex.imCLM_apply, Complex.smul_im, smul_eq_mul] using
        Complex.imCLM.hasFDerivAt.comp_hasDerivAt t (h₂ t ht))
    hV (by simp [hza]) (by simp [hzb])
  intro t ht
  exact Complex.ext (by simpa using hRe ht) (by simpa using hIm ht)

end InverseScattering
