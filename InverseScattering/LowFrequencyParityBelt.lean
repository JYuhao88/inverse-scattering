module

public import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Positive angular belts for cosine and sine standing waves -/

public noncomputable section

open Set MeasureTheory

set_option autoImplicit false

namespace InverseScattering

@[expose] def evenIncidenceBelt (k M : ℝ) : ℝ := min 1 (Real.pi / (4 * k * M))

@[expose] def oddIncidenceBelt (k M : ℝ) : ℝ := min 1 (Real.pi / (2 * k * M))

private theorem incidenceBelt_angle_le {a k M r μ : ℝ}
    (ha : 0 < a) (hk : 0 < k) (hM : 0 < M) (hr : 0 ≤ r) (hrM : r ≤ M)
    (hμ : |μ| ≤ min 1 (Real.pi / (a * k * M))) : |k * r * μ| ≤ Real.pi / a := by
  have hμ' := hμ.trans (min_le_right _ _)
  calc
    |k * r * μ| = (k * r) * |μ| := by
      rw [abs_mul, abs_of_nonneg (mul_nonneg hk.le hr)]
    _ ≤ (k * M) * |μ| := mul_le_mul_of_nonneg_right
      (mul_le_mul_of_nonneg_left hrM hk.le) (abs_nonneg _)
    _ ≤ (k * M) * (Real.pi / (a * k * M)) := mul_le_mul_of_nonneg_left hμ' (by positivity)
    _ = Real.pi / a := by
      field_simp

/-- The even incident wave has squared amplitude at least one half on its belt. -/
theorem half_le_cos_sq_of_evenIncidenceBelt {k M r μ : ℝ}
    (hk : 0 < k) (hM : 0 < M) (hr : 0 ≤ r) (hrM : r ≤ M)
    (hμ : |μ| ≤ evenIncidenceBelt k M) : 1 / 2 ≤ Real.cos (k * r * μ) ^ 2 := by
  have hAng := incidenceBelt_angle_le (by norm_num : (0 : ℝ) < 4) hk hM hr hrM hμ
  have h := Real.cos_le_cos_of_nonneg_of_le_pi (abs_nonneg (k * r * μ))
    (by linarith [Real.pi_pos] : Real.pi / 4 ≤ Real.pi) hAng
  rw [Real.cos_abs, Real.cos_pi_div_four] at h
  have hs := pow_le_pow_left₀ (by positivity : 0 ≤ Real.sqrt 2 / 2) h 2
  rw [div_pow, Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 2)] at hs
  linarith

/-- Jordan's inequality gives a quadratic lower envelope for the odd wave. -/
theorem oddIncidenceBelt_sin_sq_lower {k m M r μ : ℝ}
    (hk : 0 < k) (hm : 0 < m) (hM : 0 < M) (hmr : m ≤ r) (hrM : r ≤ M)
    (hμ : |μ| ≤ oddIncidenceBelt k M) :
    (4 * k ^ 2 * m ^ 2 / Real.pi ^ 2) * μ ^ 2 ≤ Real.sin (k * r * μ) ^ 2 := by
  have hr := hm.le.trans hmr
  have hAng := incidenceBelt_angle_le (by norm_num : (0 : ℝ) < 2) hk hM hr hrM hμ
  have hs := Real.mul_abs_le_abs_sin hAng
  rw [abs_mul, abs_of_nonneg (mul_nonneg hk.le hr)] at hs
  have h := (mul_le_mul_of_nonneg_left
    (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hmr hk.le) (abs_nonneg μ))
    (by positivity : 0 ≤ 2 / Real.pi)).trans hs
  have hsq := pow_le_pow_left₀ (by positivity : 0 ≤ (2 / Real.pi) * ((k * m) * |μ|)) h 2
  rw [sq_abs] at hsq
  calc
    _ = ((2 / Real.pi) * ((k * m) * |μ|)) ^ 2 := by
      rw [mul_pow, mul_pow, sq_abs, div_pow]
      ring
    _ ≤ _ := hsq

private theorem integral_belt_le_full {s : ℝ} {f : ℝ → ℝ} (hs₀ : 0 ≤ s) (hs₁ : s ≤ 1)
    (hi : IntervalIntegrable f volume (-1) 1) (hn : ∀ μ ∈ Icc (-1 : ℝ) 1, 0 ≤ f μ) :
    (∫ μ in -s..s, f μ) ≤ ∫ μ in (-1 : ℝ)..1, f μ := by
  apply intervalIntegral.integral_mono_interval (neg_le_neg hs₁) (by linarith) hs₁ _ hi
  filter_upwards [ae_restrict_mem measurableSet_Ioc] with μ hμ
  exact hn μ (Ioc_subset_Icc_self hμ)

private theorem intervalIntegrable_on_belt {s : ℝ} {f : ℝ → ℝ} (hs₀ : 0 ≤ s) (hs₁ : s ≤ 1)
    (hi : IntervalIntegrable f volume (-1) 1) : IntervalIntegrable f volume (-s) s :=
  hi.mono_set (by
    rw [uIcc_of_le (by linarith : -s ≤ s), uIcc_of_le (by norm_num : (-1 : ℝ) ≤ 1)]
    exact Icc_subset_Icc (neg_le_neg hs₁) hs₁)

/-- The full weighted squared cosine trace controls the even belt length times
the lower area density \(m^2\). -/
theorem evenIncidenceBelt_weighted_integral_le {k m M : ℝ} {r w : ℝ → ℝ}
    (hk : 0 < k) (hm : 0 < m) (hM : 0 < M)
    (hr : ∀ μ ∈ Icc (-1 : ℝ) 1, m ≤ r μ ∧ r μ ≤ M)
    (hw : ∀ μ ∈ Icc (-1 : ℝ) 1, m ^ 2 ≤ w μ)
    (hi : IntervalIntegrable (fun μ => w μ * Real.cos (k * r μ * μ) ^ 2) volume (-1) 1) :
    m ^ 2 * evenIncidenceBelt k M ≤
      ∫ μ in (-1 : ℝ)..1, w μ * Real.cos (k * r μ * μ) ^ 2 := by
  let s := evenIncidenceBelt k M
  have hs₀ : 0 ≤ s := le_min (by norm_num) (by positivity)
  have hs₁ : s ≤ 1 := min_le_left _ _
  refine le_trans ?_ (integral_belt_le_full hs₀ hs₁ hi fun μ hμ =>
    mul_nonneg ((sq_nonneg m).trans (hw μ hμ)) (sq_nonneg _))
  have hInt := intervalIntegral.integral_mono_on (μ := volume) (by linarith : -s ≤ s)
    (intervalIntegrable_const (c := m ^ 2 / 2))
    (intervalIntegrable_on_belt hs₀ hs₁ hi) (fun μ hμ => ?_)
  · calc
      _ = ∫ _μ in -s..s, m ^ 2 / 2 := by
        rw [intervalIntegral.integral_const, smul_eq_mul]
        change m ^ 2 * s = _
        ring
      _ ≤ _ := hInt
  · have hμ' : μ ∈ Icc (-1 : ℝ) 1 :=
      Icc_subset_Icc (neg_le_neg hs₁) hs₁ hμ
    have hc := half_le_cos_sq_of_evenIncidenceBelt hk hM (hm.le.trans (hr μ hμ').1)
      (hr μ hμ').2 (abs_le.mpr hμ)
    simpa only [div_eq_mul_inv, one_mul] using
      mul_le_mul (hw μ hμ') hc (by norm_num : (0 : ℝ) ≤ 1 / 2)
        ((sq_nonneg m).trans (hw μ hμ'))

/-- The full weighted squared sine trace controls the cubic odd belt
moment, with \(m^2\) each from the incidence and from the area density. -/
theorem oddIncidenceBelt_weighted_integral_le {k m M : ℝ} {r w : ℝ → ℝ}
    (hk : 0 < k) (hm : 0 < m) (hM : 0 < M)
    (hr : ∀ μ ∈ Icc (-1 : ℝ) 1, m ≤ r μ ∧ r μ ≤ M)
    (hw : ∀ μ ∈ Icc (-1 : ℝ) 1, m ^ 2 ≤ w μ)
    (hi : IntervalIntegrable (fun μ => w μ * Real.sin (k * r μ * μ) ^ 2) volume (-1) 1) :
    m ^ 2 * ((8 / (3 * Real.pi ^ 2)) * k ^ 2 * m ^ 2 * oddIncidenceBelt k M ^ 3) ≤
      ∫ μ in (-1 : ℝ)..1, w μ * Real.sin (k * r μ * μ) ^ 2 := by
  let s := oddIncidenceBelt k M
  let c := m ^ 2 * (4 * k ^ 2 * m ^ 2 / Real.pi ^ 2)
  have hs₀ : 0 ≤ s := le_min (by norm_num) (by positivity)
  have hs₁ : s ≤ 1 := min_le_left _ _
  refine le_trans ?_ (integral_belt_le_full hs₀ hs₁ hi fun μ hμ =>
    mul_nonneg ((sq_nonneg m).trans (hw μ hμ)) (sq_nonneg _))
  have hPoly : IntervalIntegrable (fun μ : ℝ => c * μ ^ 2) volume (-s) s :=
    (by fun_prop : Continuous (fun μ : ℝ => c * μ ^ 2)).intervalIntegrable (-s) s
  have hInt := intervalIntegral.integral_mono_on (μ := volume) (by linarith : -s ≤ s) hPoly
    (intervalIntegrable_on_belt hs₀ hs₁ hi) (fun μ hμ => ?_)
  · calc
      _ = ∫ μ in -s..s, c * μ ^ 2 := by
        rw [intervalIntegral.integral_const_mul, integral_pow]
        norm_num only [Nat.reduceAdd, Nat.cast_ofNat]
        change m ^ 2 * ((8 / (3 * Real.pi ^ 2)) * k ^ 2 * m ^ 2 * s ^ 3) = _
        dsimp only [c]
        ring
      _ ≤ _ := hInt
  · have hμ' : μ ∈ Icc (-1 : ℝ) 1 :=
      Icc_subset_Icc (neg_le_neg hs₁) hs₁ hμ
    have hs := oddIncidenceBelt_sin_sq_lower hk hm hM (hr μ hμ').1 (hr μ hμ').2 (abs_le.mpr hμ)
    exact (mul_assoc _ _ _).le.trans
      (mul_le_mul (hw μ hμ') hs (by positivity) ((sq_nonneg m).trans (hw μ hμ')))

end InverseScattering
