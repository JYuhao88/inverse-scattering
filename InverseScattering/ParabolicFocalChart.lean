module

public import InverseScattering.HolomorphicLayer
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Parabolic variables near the positive focus of a prolate spheroid -/

public noncomputable section

open Filter Set Topology

set_option autoImplicit false

namespace InverseScattering

@[expose] def parabolicFocalHeight (c p q : ℂ) : ℂ := c + (p + q) / 2

@[expose] def parabolicNearFocus (p q : ℂ) : ℂ := (p - q) / 2

@[expose] def parabolicFarFocusSquared (c p q : ℂ) : ℂ :=
  (2 * c + (p + q) / 2) ^ 2 - p * q

@[expose] def parabolicFarFocus (c p q : ℂ) : ℂ :=
  parabolicFarFocusSquared c p q ^ ((1 : ℂ) / 2)

@[expose] def parabolicProlateXi (c p q : ℂ) : ℂ :=
  (parabolicFarFocus c p q + parabolicNearFocus p q) / (2 * c)

@[expose] def parabolicProlateEta (c p q : ℂ) : ℂ :=
  (parabolicFarFocus c p q - parabolicNearFocus p q) / (2 * c)

@[expose] def parabolicXiDenominator (c p q : ℂ) : ℂ :=
  parabolicFarFocus c p q + 2 * c - parabolicNearFocus p q

theorem parabolicNearFocus_sq (c p q : ℂ) :
    parabolicNearFocus p q ^ 2 = (parabolicFocalHeight c p q - c) ^ 2 - p * q := by
  unfold parabolicNearFocus parabolicFocalHeight
  ring

theorem parabolicFarFocusSquared_sub_near_sq (c p q : ℂ) :
    parabolicFarFocusSquared c p q - parabolicNearFocus p q ^ 2 =
      4 * c * parabolicFocalHeight c p q := by
  unfold parabolicFarFocusSquared parabolicNearFocus parabolicFocalHeight
  ring

/-- Rationalizing the radial coordinate exposes an exact factor of p. -/
theorem parabolicProlateXi_sub_one_eq {c p q : ℂ} (hc : c ≠ 0)
    (hSlit : parabolicFarFocusSquared c p q ∈ Complex.slitPlane)
    (hDen : parabolicXiDenominator c p q ≠ 0) :
    parabolicProlateXi c p q - 1 = 2 * p / parabolicXiDenominator c p q := by
  have hSq := (principalSqrt_sq_and_re_pos hSlit).1
  change parabolicFarFocus c p q ^ 2 = parabolicFarFocusSquared c p q at hSq
  unfold parabolicProlateXi parabolicXiDenominator at *
  field_simp [hc, hDen]
  rw [show (parabolicFarFocus c p q + parabolicNearFocus p q - 2 * c) *
      (parabolicFarFocus c p q + 2 * c - parabolicNearFocus p q) =
      parabolicFarFocus c p q ^ 2 - (2 * c - parabolicNearFocus p q) ^ 2 by ring, hSq]
  unfold parabolicFarFocusSquared parabolicNearFocus
  ring

/-- The associated spheroidal chart gives exactly the original height and
squared transverse radius. -/
theorem parabolicProlate_inverse {c p q : ℂ} (hc : c ≠ 0)
    (hSlit : parabolicFarFocusSquared c p q ∈ Complex.slitPlane) :
    c * parabolicProlateXi c p q * parabolicProlateEta c p q = parabolicFocalHeight c p q ∧
    c ^ 2 * (parabolicProlateXi c p q ^ 2 - 1) * (1 - parabolicProlateEta c p q ^ 2) =
      -(p * q) := by
  have hSq := (principalSqrt_sq_and_re_pos hSlit).1
  change parabolicFarFocus c p q ^ 2 = parabolicFarFocusSquared c p q at hSq
  let ξ := parabolicProlateXi c p q
  let η := parabolicProlateEta c p q
  let r := parabolicFarFocus c p q
  let d := parabolicNearFocus p q
  have hξη : c * ξ * η = parabolicFocalHeight c p q := by
    calc
      c * ξ * η = (r ^ 2 - d ^ 2) / (4 * c) := by
        dsimp [ξ, η, r, d, parabolicProlateXi, parabolicProlateEta]
        field_simp [hc]
        ring
      _ = _ := by
        change (parabolicFarFocus c p q ^ 2 - parabolicNearFocus p q ^ 2) / (4*c) = _
        rw [hSq, parabolicFarFocusSquared_sub_near_sq, mul_div_cancel_left₀]
        exact mul_ne_zero (by norm_num) hc
  have hsum : c ^ 2 * (ξ ^ 2 + η ^ 2) = (r ^ 2 + d ^ 2) / 2 := by
    dsimp [ξ, η, r, d, parabolicProlateXi, parabolicProlateEta]
    field_simp [hc]
    ring
  refine ⟨hξη, ?_⟩
  change c ^ 2 * (ξ ^ 2 - 1) * (1 - η ^ 2) = -(p * q)
  calc
    _ = c ^ 2 * (ξ ^ 2 + η ^ 2) - c ^ 2 - (c * ξ * η) ^ 2 := by ring
    _ = _ := by
      rw [hsum, hξη]
      change (parabolicFarFocus c p q ^ 2 + parabolicNearFocus p q ^ 2) / 2 - c ^ 2 -
        parabolicFocalHeight c p q ^ 2 = _
      rw [hSq, parabolicNearFocus_sq]
      unfold parabolicFarFocusSquared parabolicFocalHeight
      ring

/-- The original characteristic parameters are products of the prolate
coordinates shifted from their focal values. -/
theorem parabolicProlate_parameters {c p q : ℂ} (hc : c ≠ 0)
    (hSlit : parabolicFarFocusSquared c p q ∈ Complex.slitPlane) :
    p = c * (parabolicProlateXi c p q - 1) * (parabolicProlateEta c p q + 1) ∧
    q = c * (parabolicProlateXi c p q + 1) * (parabolicProlateEta c p q - 1) := by
  have hProd := (parabolicProlate_inverse hc hSlit).1
  have hDiff : c * (parabolicProlateXi c p q - parabolicProlateEta c p q) =
      parabolicNearFocus p q := by
    unfold parabolicProlateXi parabolicProlateEta
    field_simp [hc]
    ring
  constructor
  · calc
      p = parabolicFocalHeight c p q - c + parabolicNearFocus p q := by
        unfold parabolicFocalHeight parabolicNearFocus
        ring
      _ = _ := by rw [← hProd, ← hDiff]; ring
  · calc
      q = parabolicFocalHeight c p q - c - parabolicNearFocus p q := by
        unfold parabolicFocalHeight parabolicNearFocus
        ring
      _ = _ := by rw [← hProd, ← hDiff]; ring

/-- At a fixed nonzero p the prolate radial coordinate uniquely determines
the original q on the focal chart. -/
theorem parabolicProlateXi_injective_q {c p : ℂ} (hc : c ≠ 0) (hp : p ≠ 0) :
    Set.InjOn (parabolicProlateXi c p) {q | parabolicFarFocusSquared c p q ∈ Complex.slitPlane} := by
  intro q₁ hq₁ q₂ hq₂ hXi
  have h₁ := parabolicProlate_parameters hc hq₁
  have h₂ := parabolicProlate_parameters hc hq₂
  have hC : c * (parabolicProlateXi c p q₁ - 1) ≠ 0 := by
    intro he
    exact hp (by rw [h₁.1, he, zero_mul])
  have hEta : parabolicProlateEta c p q₁ = parabolicProlateEta c p q₂ := by
    apply add_right_cancel (b := (1 : ℂ))
    apply mul_left_cancel₀ hC
    rw [← hXi] at h₂
    exact h₁.1.symm.trans h₂.1
  rw [h₁.2, h₂.2, hXi, hEta]

private theorem parabolicFarFocus_zero {c : ℝ} (hc : 0 < c) :
    parabolicFarFocus (c : ℂ) 0 0 = 2 * (c : ℂ) := by
  unfold parabolicFarFocus parabolicFarFocusSquared
  simp only [add_zero, zero_div, mul_zero, sub_zero, one_div]
  apply Complex.sq_cpow_two_inv
  rw [← Complex.ofReal_ofNat, ← Complex.ofReal_mul, Complex.ofReal_re]
  positivity

/-- Near the positive focal corner, all slices with small positive real p
stay in the radial half-plane and have radial advance bounded linearly in p.
A prescribed real outer radial level b > 1 stays separated from the chart. -/
theorem exists_parabolicProlateXi_right_halfPlane {c b : ℝ} (hc : 0 < c) (hb : 1 < b) :
    ∃ δ > 0, ∀ p : ℝ, 0 < p → p < δ → ∀ q : ℂ, ‖q‖ < δ →
      parabolicFarFocusSquared (c : ℂ) (p : ℂ) q ∈ Complex.slitPlane ∧
      1 < (parabolicProlateXi (c : ℂ) (p : ℂ) q).re ∧
      ‖parabolicProlateXi (c : ℂ) (p : ℂ) q - 1‖ ≤ 2 * p / (3 * c) ∧
      ‖parabolicProlateXi (c : ℂ) (p : ℂ) q - 1‖ < (b - 1) / 2 := by
  let F (w : ℂ × ℂ) := parabolicFarFocusSquared (c : ℂ) w.1 w.2
  let D (w : ℂ × ℂ) := parabolicXiDenominator (c : ℂ) w.1 w.2
  have hF : Continuous F := by
    unfold F parabolicFarFocusSquared
    fun_prop
  have hF₀ : F 0 = (2 * (c : ℂ)) ^ 2 := by simp [F, parabolicFarFocusSquared]
  have hSlit : F 0 ∈ Complex.slitPlane := by
    apply Complex.mem_slitPlane_iff.mpr
    left
    rw [hF₀, ← Complex.ofReal_ofNat, ← Complex.ofReal_mul, ← Complex.ofReal_pow, Complex.ofReal_re]
    positivity
  have hNearSlit : ∀ᶠ w in 𝓝 (0 : ℂ × ℂ), F w ∈ Complex.slitPlane :=
    hF.continuousAt.eventually (Complex.isOpen_slitPlane.eventually_mem hSlit)
  have hSqrt : AnalyticAt ℂ (fun z : ℂ => z ^ ((1 : ℂ) / 2)) (F 0) :=
    analyticAt_id.cpow analyticAt_const hSlit
  have hD : ContinuousAt D 0 := by
    have hR : ContinuousAt (fun w => parabolicFarFocus (c : ℂ) w.1 w.2)
        (0 : ℂ × ℂ) := hSqrt.continuousAt.comp hF.continuousAt
    have hNear : ContinuousAt (fun w => parabolicNearFocus w.1 w.2) (0 : ℂ × ℂ) := by
      unfold parabolicNearFocus
      fun_prop
    exact (hR.add continuousAt_const).sub hNear
  have hD₀ : D 0 = ((4 * c : ℝ) : ℂ) := by
    simp [D, parabolicXiDenominator, parabolicNearFocus, parabolicFarFocus_zero hc]
    ring
  have hNearD : ∀ᶠ w in 𝓝 (0 : ℂ × ℂ), ‖D w - ((4 * c : ℝ) : ℂ)‖ < c := by
    have hBall : Metric.ball (D 0) c ∈ 𝓝 (D 0) := Metric.ball_mem_nhds _ hc
    have h := hD.eventually hBall
    simpa only [Metric.mem_ball, dist_eq_norm, hD₀] using h
  obtain ⟨r, hr, hBall⟩ := Metric.eventually_nhds_iff.mp (hNearSlit.and hNearD)
  let δ := min r (3 * c * (b - 1) / 4)
  have hδ : 0 < δ := lt_min hr (by positivity)
  refine ⟨δ, hδ, ?_⟩
  intro p hp hpδ q hqδ
  have hw : dist ((p : ℂ), q) (0 : ℂ × ℂ) < r := by
    rw [Prod.dist_eq, max_lt_iff]
    exact ⟨by simpa only [Prod.fst_zero, dist_zero_right, Complex.norm_real,
        Real.norm_of_nonneg hp.le] using hpδ.trans_le (min_le_left _ _),
      by simpa only [Prod.snd_zero, dist_zero_right] using hqδ.trans_le (min_le_left _ _)⟩
  have hBoth := hBall hw
  have hDenRe : 3 * c < (D ((p : ℂ), q)).re := by
    have hre := (abs_le.mp (Complex.abs_re_le_norm
      (D ((p : ℂ), q) - ((4 * c : ℝ) : ℂ)))).1
    rw [Complex.sub_re, Complex.ofReal_re] at hre
    linarith only [hre, hBoth.2]
  have hDenPos : 0 < (D ((p : ℂ), q)).re := (by positivity : 0 < 3 * c).trans hDenRe
  have hDen : D ((p : ℂ), q) ≠ 0 := fun he => by simp [he] at hDenPos
  have hRat := parabolicProlateXi_sub_one_eq (c := (c : ℂ)) (p := (p : ℂ)) (q := q)
    (Complex.ofReal_ne_zero.mpr hc.ne') hBoth.1 hDen
  have hCast : 2 * (p : ℂ) = ((2 * p : ℝ) : ℂ) := by push_cast; rfl
  rw [hCast] at hRat
  have hPos : 0 < (parabolicProlateXi (c : ℂ) (p : ℂ) q - 1).re := by
    rw [hRat, Complex.div_re, Complex.ofReal_re, Complex.ofReal_im, zero_mul, zero_div, add_zero]
    exact div_pos (mul_pos (by positivity) hDenPos) (Complex.normSq_pos.mpr hDen)
  have hNorm : ‖parabolicProlateXi (c : ℂ) (p : ℂ) q - 1‖ ≤ 2 * p / (3 * c) := by
    rw [hRat, norm_div, Complex.norm_real, Real.norm_of_nonneg (by positivity)]
    exact div_le_div_of_nonneg_left (by positivity) (by positivity)
      (hDenRe.le.trans (Complex.re_le_norm _))
  refine ⟨hBoth.1, ?_, hNorm, hNorm.trans_lt ?_⟩
  · simpa only [Complex.sub_re, Complex.one_re, sub_pos] using hPos
  · apply (div_lt_iff₀ (by positivity : 0 < 3 * c)).mpr
    have hh := hpδ.trans_le (min_le_right r (3 * c * (b - 1) / 4))
    linarith only [hh]

end InverseScattering
