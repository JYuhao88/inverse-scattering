module

public import Mathlib.Analysis.SpecialFunctions.ExpDeriv
public import Mathlib.Analysis.Real.Sqrt
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # An explicit exponential barrier on a characteristic cone -/

public noncomputable section

open Set Topology

set_option autoImplicit false

namespace InverseScattering

/-- The two exponential waves share their value on the line y = p q s + M. -/
@[expose] def schwarzConeBarrier (lam p q M s y : ℝ) : ℝ :=
  Real.exp (lam * (p * s + (y - M) / p)) -
    Real.exp (lam * (q * s + (y - M) / q))

private theorem coneExponent_sub {lam p q M s y : ℝ} (hp : p ≠ 0) (hq : q ≠ 0) :
    lam * (p * s + (y - M) / p) - lam * (q * s + (y - M) / q) =
      lam * (q - p) / (p * q) * (y - (p * q * s + M)) := by
  field_simp
  ring

/-- The barrier is nonnegative on the closed cone and is strictly positive
away from its lower face. -/
theorem schwarzConeBarrier_pos_iff {lam p q M s y : ℝ}
    (hlam : 0 < lam) (hp : 0 < p) (hpq : p < q) :
    0 < schwarzConeBarrier lam p q M s y ↔ p * q * s + M < y := by
  have hq := hp.trans hpq
  have hfactor : 0 < lam * (q - p) / (p * q) :=
    div_pos (mul_pos hlam (sub_pos.mpr hpq)) (mul_pos hp hq)
  rw [schwarzConeBarrier, sub_pos, Real.exp_lt_exp, ← sub_pos,
    coneExponent_sub hp.ne' hq.ne', mul_pos_iff_of_pos_left hfactor, sub_pos]

theorem schwarzConeBarrier_nonneg {lam p q M s y : ℝ}
    (hlam : 0 < lam) (hp : 0 < p) (hpq : p < q) (hy : p * q * s + M ≤ y) :
    0 ≤ schwarzConeBarrier lam p q M s y := by
  have hq := hp.trans hpq
  rw [schwarzConeBarrier, sub_nonneg, Real.exp_le_exp, ← sub_nonneg,
    coneExponent_sub hp.ne' hq.ne']
  exact mul_nonneg (by positivity) (sub_nonneg.mpr hy)

theorem schwarzConeBarrier_eq_zero_on_face {lam p q M s : ℝ}
    (hp : p ≠ 0) (hq : q ≠ 0) :
    schwarzConeBarrier lam p q M s (p * q * s + M) = 0 := by
  rw [schwarzConeBarrier, sub_eq_zero]
  congr 1
  apply sub_eq_zero.mp
  rw [coneExponent_sub hp hq, sub_self, mul_zero]

private theorem hasDerivAt_coneWave_y (lam p M s y : ℝ) :
    HasDerivAt (fun t => Real.exp (lam * (p * s + (t - M) / p)))
      ((lam / p) * Real.exp (lam * (p * s + (y - M) / p))) y := by
  have h := ((((hasDerivAt_id' y).sub_const M).div_const p).const_add (p * s)).const_mul lam
  convert h.exp using 1
  simp only [div_eq_mul_inv]
  ring

private theorem hasDerivAt_coneWave_s (lam p M s y : ℝ) :
    HasDerivAt (fun t => Real.exp (lam * (p * t + (y - M) / p)))
      ((lam * p) * Real.exp (lam * (p * s + (y - M) / p))) s := by
  have h := (((hasDerivAt_id' s).const_mul p).add_const ((y - M) / p)).const_mul lam
  convert h.exp using 1
  simp only [mul_one]
  ring

/-- The derivative in y exists at every point as an ordinary real derivative. -/
theorem hasDerivAt_schwarzConeBarrier_y (lam p q M s y : ℝ) :
    HasDerivAt (fun t => schwarzConeBarrier lam p q M s t)
      ((lam / p) * Real.exp (lam * (p * s + (y - M) / p)) -
        (lam / q) * Real.exp (lam * (q * s + (y - M) / q))) y :=
  (hasDerivAt_coneWave_y lam p M s y).sub (hasDerivAt_coneWave_y lam q M s y)

/-- Above the cone face the vertical derivative is bounded below by a
positive explicit multiple of the first wave. -/
theorem schwarzConeBarrier_deriv_y_ge {lam p q M s y : ℝ}
    (hlam : 0 < lam) (hp : 0 < p) (hpq : p < q) (hy : p * q * s + M ≤ y) :
    lam * (1 / p - 1 / q) * Real.exp (lam * (p * s + (y - M) / p)) ≤
      deriv (schwarzConeBarrier lam p q M s) y := by
  have hq := hp.trans hpq
  have hh := schwarzConeBarrier_nonneg hlam hp hpq hy
  rw [schwarzConeBarrier, sub_nonneg] at hh
  rw [(hasDerivAt_schwarzConeBarrier_y lam p q M s y).deriv]
  have hStep := mul_le_mul_of_nonneg_left hh (div_nonneg hlam.le hq.le)
  calc
    _ = (lam / p) * Real.exp (lam * (p * s + (y - M) / p)) -
        (lam / q) * Real.exp (lam * (p * s + (y - M) / p)) := by ring
    _ ≤ _ := sub_le_sub_left hStep _

/-- The actual mixed derivative of the barrier is lam² times its value. -/
theorem hasDerivAt_deriv_schwarzConeBarrier_y
    {lam p q M s y : ℝ} (hp : p ≠ 0) (hq : q ≠ 0) :
    HasDerivAt (fun t => deriv (fun u => schwarzConeBarrier lam p q M t u) y)
      (lam ^ 2 * schwarzConeBarrier lam p q M s y) s := by
  have hEq : (fun t => deriv (fun u => schwarzConeBarrier lam p q M t u) y) =
      fun t => (lam / p) * Real.exp (lam * (p * t + (y - M) / p)) -
        (lam / q) * Real.exp (lam * (q * t + (y - M) / q)) :=
    funext fun t => (hasDerivAt_schwarzConeBarrier_y lam p q M t y).deriv
  rw [hEq]
  apply (((hasDerivAt_coneWave_s lam p M s y).const_mul (lam / p)).sub
    ((hasDerivAt_coneWave_s lam q M s y).const_mul (lam / q))).congr_deriv
  unfold schwarzConeBarrier
  field_simp

private theorem weighted_amgm_sqrt {s y g : ℝ} (hs : 0 ≤ s) (hy : 0 ≤ y) (hg : 0 < g) :
    2 * Real.sqrt (s * y) ≤ g * s + y / g := by
  apply (mul_le_mul_iff_right₀ hg).mp
  rw [Real.sqrt_mul hs, mul_add, mul_div_cancel₀ _ hg.ne']
  have hSq : (g * Real.sqrt s) ^ 2 = g * (g * s) := by
    rw [mul_pow, Real.sq_sqrt hs]
    ring
  nlinarith only [sq_nonneg (g * Real.sqrt s - Real.sqrt y), hSq, Real.sq_sqrt hy]

/-- The two coefficients in the uniform comparison are the margin on the
lower face and the margin of the vertical slopes. -/
theorem schwarzCone_exponent_gap_with_height
    {s y p θ g A : ℝ} (hs : 0 ≤ s) (hy : 0 ≤ y)
    (hp : p ≠ 0) (hg : 0 < g) (hA : 0 ≤ A) :
    (p * θ + g ^ 2 / p - 2 * A * g) * s + (1 / p - A / g) * (y - g ^ 2 * s) ≤
      p * θ * s + y / p - 2 * A * Real.sqrt (s * y) := by
  have hgn := hg.ne'
  have h1 := mul_le_mul_of_nonneg_left (weighted_amgm_sqrt hs hy hg) hA
  have hid :
      p * θ * s + y / p - A * (g * s + y / g) =
        (p * θ + g ^ 2 / p - 2 * A * g) * s + (1 / p - A / g) * (y - g ^ 2 * s) := by
    field_simp
    ring
  rw [← hid]
  linarith

/-- A nonnegative slope margin leaves at least the lower-face margin. -/
theorem schwarzCone_exponent_gap
    {s y p θ g A : ℝ} (hs : 0 ≤ s) (hy : g ^ 2 * s ≤ y)
    (hp : 0 < p) (hg : 0 < g) (hA : 0 ≤ A) (hSlope : A * p ≤ g) :
    (p * θ + g ^ 2 / p - 2 * A * g) * s ≤
      p * θ * s + y / p - 2 * A * Real.sqrt (s * y) := by
  have hy0 : 0 ≤ y := (mul_nonneg (sq_nonneg _) hs).trans hy
  have hCoef : 0 ≤ 1 / p - A / g := by
    apply sub_nonneg.mpr
    exact (div_le_div_iff₀ hg hp).mpr (by simpa only [one_mul] using hSlope)
  exact (le_add_of_nonneg_right (mul_nonneg hCoef (sub_nonneg.mpr hy))).trans
    (schwarzCone_exponent_gap_with_height hs hy0 hp.ne' hg hA)

/-- Two strictly positive comparison margins give a positive exponential
gap proportional to the sum of height and horizontal distance. -/
theorem schwarzCone_exponent_uniform_gap
    {p θ g A : ℝ} (hp : 0 < p) (hg : 0 < g) (hA : 0 ≤ A)
    (hFace : 0 < p * θ + g ^ 2 / p - 2 * A * g) (hHeight : 0 < 1 / p - A / g) :
    ∃ η : ℝ, 0 < η ∧ ∀ s y : ℝ, 0 ≤ s → g ^ 2 * s ≤ y →
      η * (s + y) ≤ p * θ * s + y / p - 2 * A * Real.sqrt (s * y) := by
  let F := p * θ + g ^ 2 / p - 2 * A * g
  let H := 1 / p - A / g
  let η := min (F / (1 + g ^ 2)) H
  have hη : 0 < η := lt_min (div_pos hFace (by positivity)) hHeight
  have hηF : η * (1 + g ^ 2) ≤ F := (le_div_iff₀ (by positivity)).mp (min_le_left _ _)
  have hηH : η ≤ H := min_le_right _ _
  refine ⟨η, hη, fun s y hs hy => ?_⟩
  have hy0 : 0 ≤ y := (mul_nonneg (sq_nonneg _) hs).trans hy
  calc
    _ = (η * (1 + g ^ 2)) * s + η * (y - g ^ 2 * s) := by ring
    _ ≤ F * s + H * (y - g ^ 2 * s) := add_le_add
      (mul_le_mul_of_nonneg_right hηF hs) (mul_le_mul_of_nonneg_right hηH (sub_nonneg.mpr hy))
    _ ≤ _ := schwarzCone_exponent_gap_with_height hs hy0 hp.ne' hg hA

/-- The strict exponential comparison in the cone, with the scale of the
Volterra bound written as B and the incident scale written as lam. -/
theorem schwarzCone_exponent_gt
    {s y p θ γ B lam : ℝ} (hs : 0 < s) (hγ : 0 < γ) (hy : γ * s ≤ y)
    (hp : 0 < p) (hB : 0 ≤ B) (hlam : 0 < lam)
    (hSlope : (Real.sqrt B / lam) * p ≤ Real.sqrt γ)
    (hMargin : 2 * (Real.sqrt B / lam) * Real.sqrt γ < p * θ + γ / p) :
    2 * Real.sqrt (B * s * y) / lam < p * θ * s + y / p := by
  have hγsq := Real.sq_sqrt hγ.le
  have hy' : Real.sqrt γ ^ 2 * s ≤ y := by rwa [hγsq]
  have h := schwarzCone_exponent_gap (θ := θ) (g := Real.sqrt γ) (A := Real.sqrt B / lam)
    hs.le hy' hp (Real.sqrt_pos.mpr hγ) (div_nonneg (Real.sqrt_nonneg _) hlam.le) hSlope
  rw [hγsq] at h
  have hStrict := (mul_pos (sub_pos.mpr hMargin) hs).trans_le h
  rw [mul_assoc B s y, Real.sqrt_mul hB]
  nlinarith only [hStrict, show 2 * (Real.sqrt B * Real.sqrt (s * y)) / lam =
    2 * (Real.sqrt B / lam) * Real.sqrt (s * y) by ring]

/-- For any limiting cone slope g² greater than one, the admissible
parameters can be chosen with both comparison margins strictly positive. -/
theorem exists_schwarzCone_parameters {g : ℝ} (hg : 1 < g) :
    ∃ gLower b p θ A : ℝ,
      1 < gLower ∧ gLower < g ∧ g ^ 2 < b ∧ 1 < p ∧ p ^ 2 < b ∧
      0 < θ ∧ θ < gLower ^ 2 / b ∧ 1 < A ∧
      0 < p * θ + gLower ^ 2 / p - 2 * A * gLower ∧ 0 < 1 / p - A / gLower := by
  let F (e : ℝ) := (1 + e) ^ 2 * (g - e) ^ 2 * (1 - e) +
    (g - e) ^ 2 * (g + e) ^ 2 - 2 * (1 + e) ^ 2 * (g - e) * (g + e) ^ 2
  let H (e : ℝ) := g - e - (1 + e) ^ 2
  have hFc : Continuous F := by unfold F; fun_prop
  have hHc : Continuous H := by unfold H; fun_prop
  have hF0 : 0 < F 0 := by
    have hEq : F 0 = g ^ 2 * (g - 1) ^ 2 := by dsimp [F]; ring
    rw [hEq]
    exact mul_pos (sq_pos_of_pos (by linarith)) (sq_pos_of_pos (by linarith))
  have hH0 : 0 < H 0 := by simpa [H] using sub_pos.mpr hg
  have hOpen : IsOpen ({e | 0 < F e ∧ 0 < H e} : Set ℝ) :=
    (isOpen_lt continuous_const hFc).inter (isOpen_lt continuous_const hHc)
  obtain ⟨r, hr, hBall⟩ := Metric.mem_nhds_iff.mp (hOpen.mem_nhds ⟨hF0, hH0⟩)
  let e := min (r / 2) (min ((g - 1) / 2) (1 / 2))
  have he : 0 < e := lt_min (half_pos hr) (lt_min (half_pos (sub_pos.mpr hg)) (by norm_num))
  have heR : e < r := (min_le_left _ _).trans_lt (half_lt_self hr)
  have heG : e < g - 1 :=
    ((min_le_right _ _).trans (min_le_left _ _)).trans_lt (half_lt_self (sub_pos.mpr hg))
  have heOne : e < 1 := ((min_le_right _ _).trans (min_le_right _ _)).trans_lt (by norm_num)
  have hGood : 0 < F e ∧ 0 < H e :=
    hBall (by simpa only [Metric.mem_ball, dist_zero_right, Real.norm_eq_abs, abs_of_pos he] using heR)
  let gLower := g - e
  let p := 1 + e
  let b := (g + e) ^ 2
  let θ := (gLower ^ 2 / b) * (1 - e)
  have hp1 : 1 < p := by dsimp [p]; linarith
  have hp : 0 < p := zero_lt_one.trans hp1
  have hg1 : 1 < gLower := by dsimp [gLower]; linarith
  have hgL : 0 < gLower := zero_lt_one.trans hg1
  have hgg : 0 < g + e := by linarith
  have hb : 0 < b := sq_pos_of_pos hgg
  have hFrac : 0 < gLower ^ 2 / b := div_pos (sq_pos_of_pos hgL) hb
  refine ⟨gLower, b, p, θ, p, hg1, by dsimp [gLower]; linarith,
    (sq_lt_sq₀ (by linarith) hgg.le).mpr (by linarith), hp1,
    (sq_lt_sq₀ hp.le hgg.le).mpr (by dsimp [p]; linarith),
    mul_pos hFrac (sub_pos.mpr heOne), ?_, hp1, ?_, ?_⟩
  · dsimp only [θ]
    simpa only [mul_one] using mul_lt_mul_of_pos_left (show 1 - e < 1 by linarith) hFrac
  · apply (mul_pos_iff_of_pos_left (mul_pos hp hb)).mp
    have hScale : (p * b) * (p * θ + gLower ^ 2 / p - 2 * p * gLower) = F e := by
      dsimp only [p, b, θ, gLower, F]
      field_simp [hgg.ne', show 1 + e ≠ 0 from hp.ne']
    rw [hScale]
    exact hGood.1
  · apply sub_pos.mpr
    apply (div_lt_div_iff₀ hgL hp).mpr
    simpa only [one_mul, p, gLower, ← pow_two] using sub_pos.mp hGood.2

end InverseScattering
