module

public import Mathlib.Analysis.Convex.Deriv
public import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-! # One-dimensional exponential comparison in a thin shell -/

public section

open Set Filter Topology

set_option autoImplicit false

namespace InverseScattering

/-- A classical subsolution of the one-dimensional shifted Laplacian
with nonpositive endpoint values is nonpositive on the closed interval. -/
theorem forbiddenStrip_nonpos {f f₁ f₂ : ℝ → ℝ} {a b γ : ℝ}
    (hab : a ≤ b) (hγ : 0 < γ) (hf : ContinuousOn f (Icc a b))
    (h₁ : ∀ t ∈ Ioo a b, HasDerivAt f (f₁ t) t)
    (h₂ : ∀ t ∈ Ioo a b, HasDerivAt f₁ (f₂ t) t)
    (hineq : ∀ t ∈ Ioo a b, γ ^ 2 * f t ≤ f₂ t)
    (ha : f a ≤ 0) (hb : f b ≤ 0) :
    ∀ x ∈ Icc a b, f x ≤ 0 := by
  intro x hx
  by_contra! hpos
  obtain ⟨t, ht, hmax⟩ := isCompact_Icc.exists_isMaxOn (nonempty_Icc.mpr hab) hf
  have htpos := hpos.trans_le (hmax hx)
  have htI : t ∈ Ioo a b := by
    refine ⟨lt_of_le_of_ne ht.1 ?_, lt_of_le_of_ne ht.2 ?_⟩
    · intro he
      exact (not_lt_of_ge ha) (he ▸ htpos)
    · intro he
      exact (not_lt_of_ge hb) (he ▸ htpos)
  have hnear : ∀ᶠ y in 𝓝 t, y ∈ Ioo a b := Ioo_mem_nhds htI.1 htI.2
  have hloc : ∀ᶠ y in 𝓝 t, y ∈ Ioo a b ∧ 0 < f y :=
    hnear.and (continuousAt_const.eventually_lt (h₁ t htI).continuousAt htpos)
  obtain ⟨l, r, hlr, hsmall⟩ := hloc.exists_Ioo_subset
  have hin (y : ℝ) (hy : y ∈ Ioo l r) : y ∈ Ioo a b := (hsmall hy).1
  have hsecond (y : ℝ) (hy : y ∈ Ioo l r) : (deriv^[2] f) y = f₂ y := by
    have hnear' : ∀ᶠ z in 𝓝 y, z ∈ Ioo a b := Ioo_mem_nhds (hin y hy).1 (hin y hy).2
    have heq : deriv f =ᶠ[𝓝 y] f₁ := hnear'.mono fun z hz => (h₁ z hz).deriv
    change deriv (deriv f) y = f₂ y
    exact ((h₂ y (hin y hy)).congr_of_eventuallyEq heq).deriv
  have hconvex : StrictConvexOn ℝ (Ioo l r) f :=
    strictConvexOn_of_deriv2_pos' (convex_Ioo l r)
      (hf.mono fun y hy => ⟨(hin y hy).1.le, (hin y hy).2.le⟩) fun y hy => by
      rw [hsecond y hy]
      exact (mul_pos (pow_pos hγ 2) (hsmall hy).2).trans_le (hineq y (hin y hy))
  let δ := min (t - l) (r - t) / 2
  have hδ : 0 < δ := half_pos (lt_min (sub_pos.mpr hlr.1) (sub_pos.mpr hlr.2))
  have hδl : δ ≤ (t - l) / 2 := div_le_div_of_nonneg_right (min_le_left _ _) (by norm_num)
  have hδr : δ ≤ (r - t) / 2 := div_le_div_of_nonneg_right (min_le_right _ _) (by norm_num)
  have hleft : t - δ ∈ Ioo l r := ⟨by linarith [hlr.1], by linarith [hlr.2]⟩
  have hright : t + δ ∈ Ioo l r := ⟨by linarith [hlr.1], by linarith [hlr.2]⟩
  have hhalf : 0 < (1 / 2 : ℝ) := by norm_num
  have hlt := hconvex.2 hleft hright (by linarith : t - δ ≠ t + δ)
    hhalf hhalf (by norm_num)
  rw [show (1 / 2 : ℝ) • (t - δ) + (1 / 2 : ℝ) • (t + δ) = t by
    simp only [smul_eq_mul]; ring] at hlt
  simp only [smul_eq_mul] at hlt
  have hlmax := hmax (show t - δ ∈ Icc a b from
    ⟨(hin _ hleft).1.le, (hin _ hleft).2.le⟩)
  have hrmax := hmax (show t + δ ∈ Icc a b from
    ⟨(hin _ hright).1.le, (hin _ hright).2.le⟩)
  change f (t - δ) ≤ f t at hlmax
  change f (t + δ) ≤ f t at hrmax
  linarith only [hlt, hlmax, hrmax]

/-- Compare a classical subsolution with the sum of the two decreasing
exponentials launched from the endpoints. -/
theorem forbiddenStrip_le_exp_barrier {f f₁ f₂ : ℝ → ℝ} {a b γ M : ℝ}
    (hab : a ≤ b) (hγ : 0 < γ) (hM : 0 ≤ M) (hf : ContinuousOn f (Icc a b))
    (h₁ : ∀ t ∈ Ioo a b, HasDerivAt f (f₁ t) t)
    (h₂ : ∀ t ∈ Ioo a b, HasDerivAt f₁ (f₂ t) t)
    (hineq : ∀ t ∈ Ioo a b, γ ^ 2 * f t ≤ f₂ t)
    (ha : f a ≤ M) (hb : f b ≤ M) {x : ℝ} (hx : x ∈ Icc a b) :
    f x ≤ M * (Real.exp (-(γ * (x - a))) + Real.exp (-(γ * (b - x)))) := by
  let A := fun t : ℝ => Real.exp (-(γ * (t - a)))
  let B := fun t : ℝ => Real.exp (-(γ * (b - t)))
  let W := fun t : ℝ => M * (A t + B t)
  let W₁ := fun t : ℝ => M * (-γ * A t + γ * B t)
  have hA (t : ℝ) : HasDerivAt A (-γ * A t) t := by
    have harg : HasDerivAt (fun x : ℝ => -(γ * (x - a))) (-γ) t := by
      simpa [neg_mul] using ((hasDerivAt_id t).sub_const a).const_mul (-γ)
    simpa [A, mul_comm] using harg.exp
  have hB (t : ℝ) : HasDerivAt B (γ * B t) t := by
    have harg : HasDerivAt (fun x : ℝ => -(γ * (b - x))) γ t := by
      simpa [neg_mul] using ((hasDerivAt_id t).const_sub b).const_mul (-γ)
    simpa [B, mul_comm] using harg.exp
  have hW (t : ℝ) : HasDerivAt W (W₁ t) t :=
    ((hA t).add (hB t)).const_mul M
  have hW₁ (t : ℝ) : HasDerivAt W₁ (γ ^ 2 * W t) t := by
    convert (((hA t).const_mul (-γ)).add ((hB t).const_mul γ)).const_mul M using 1
    simp only [W]; ring
  have hWa : M ≤ W a := by
    dsimp [W, A, B]
    simp only [sub_self, mul_zero, neg_zero, Real.exp_zero]
    have hp := mul_nonneg hM (Real.exp_pos (-(γ * (b - a)))).le
    linarith only [hp]
  have hWb : M ≤ W b := by
    dsimp [W, A, B]
    simp only [sub_self, mul_zero, neg_zero, Real.exp_zero]
    have hp := mul_nonneg hM (Real.exp_pos (-(γ * (b - a)))).le
    linarith only [hp]
  refine sub_nonpos.mp (forbiddenStrip_nonpos hab hγ
    (f := fun t => f t - W t) (f₁ := fun t => f₁ t - W₁ t)
    (f₂ := fun t => f₂ t - γ ^ 2 * W t)
    (hf.sub (fun t _ => (hW t).continuousAt.continuousWithinAt))
    (fun t ht => (h₁ t ht).sub (hW t)) (fun t ht => (h₂ t ht).sub (hW₁ t))
    (fun t ht => ?_) (sub_nonpos.mpr (ha.trans hWa)) (sub_nonpos.mpr (hb.trans hWb)) x hx)
  calc
    γ ^ 2 * (f t - W t) = γ ^ 2 * f t - γ ^ 2 * W t := by ring
    _ ≤ f₂ t - γ ^ 2 * W t := sub_le_sub_right (hineq t ht) _

/-- A point at distance at least L from both ends has a single exponential
upper bound with decay rate γ. -/
theorem forbiddenStrip_le_exp_interior {f f₁ f₂ : ℝ → ℝ} {a b γ M L x : ℝ}
    (hγ : 0 < γ) (hM : 0 ≤ M) (hL : 0 ≤ L)
    (hf : ContinuousOn f (Icc a b))
    (h₁ : ∀ t ∈ Ioo a b, HasDerivAt f (f₁ t) t)
    (h₂ : ∀ t ∈ Ioo a b, HasDerivAt f₁ (f₂ t) t)
    (hineq : ∀ t ∈ Ioo a b, γ ^ 2 * f t ≤ f₂ t)
    (ha : f a ≤ M) (hb : f b ≤ M)
    (hx₁ : L ≤ x - a) (hx₂ : L ≤ b - x) :
    f x ≤ 2 * M * Real.exp (-(γ * L)) := by
  have hx : x ∈ Icc a b := ⟨by linarith, by linarith⟩
  refine (forbiddenStrip_le_exp_barrier (hx.1.trans hx.2) hγ hM hf h₁ h₂ hineq ha hb hx).trans ?_
  have le₁ := Real.exp_le_exp.mpr (neg_le_neg (mul_le_mul_of_nonneg_left hx₁ hγ.le))
  have le₂ := Real.exp_le_exp.mpr (neg_le_neg (mul_le_mul_of_nonneg_left hx₂ hγ.le))
  calc
    _ ≤ M * (Real.exp (-(γ * L)) + Real.exp (-(γ * L))) :=
      mul_le_mul_of_nonneg_left (add_le_add le₁ le₂) hM
    _ = _ := by ring

end InverseScattering
