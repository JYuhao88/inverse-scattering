module

public import Mathlib.Analysis.InnerProductSpace.Orthonormal
import Mathlib.Tactic.Linarith

/-! # Two-vector chamber mass bound and small-capacity energy absorption -/

public section

open scoped InnerProductSpace
set_option autoImplicit false

namespace InverseScattering

/-- The incident vector has the same scaled overlap with two orthogonal
chamber probes. A strict transverse energy cost forces more than half of
its squared mass into the residual. -/
theorem half_incident_mass_lt_residual
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E]
    (U V P : E) {k : ℝ} (hk : 0 < k)
    (hV : 0 < ‖V‖) (hgap : ‖V‖ < k * ‖U‖)
    (hOrth : ⟪U, V⟫_ℂ = 0)
    (hPhase : ‖⟪V, P⟫_ℂ‖ = k * ‖⟪U, P⟫_ℂ‖) :
    ‖P‖ ^ 2 < 2 * ‖U - P‖ ^ 2 := by
  have hU : 0 < ‖U‖ := pos_of_mul_pos_right (hV.trans hgap) hk.le
  let u : E := (((‖U‖)⁻¹ : ℝ) : ℂ) • U
  let v : E := (((‖V‖)⁻¹ : ℝ) : ℂ) • V
  have hu : ‖u‖ = 1 := by
    simp [u, norm_smul, hU.ne']
  have hv : ‖v‖ = 1 := by
    simp [v, norm_smul, hV.ne']
  have huv : ⟪u, v⟫_ℂ = 0 := by
    dsimp only [u, v]
    rw [inner_smul_left, inner_smul_right, hOrth]
    simp
  have hON : Orthonormal ℂ ![u, v] := by simp [hu, hv, huv]
  have hB := hON.sum_inner_products_le P (s := Finset.univ)
  simp only [Fin.sum_univ_two, Matrix.cons_val_zero, Matrix.cons_val_one] at hB
  change ‖⟪u, P⟫_ℂ‖ ^ 2 + ‖⟪v, P⟫_ℂ‖ ^ 2 ≤ ‖P‖ ^ 2 at hB
  have hUov : ‖⟪u, P⟫_ℂ‖ = ‖⟪U, P⟫_ℂ‖ / ‖U‖ := by
    dsimp only [u]
    rw [inner_smul_left, norm_mul]
    simp [div_eq_mul_inv, mul_comm]
  have hVov : ‖⟪v, P⟫_ℂ‖ = k * ‖⟪U, P⟫_ℂ‖ / ‖V‖ := by
    dsimp only [v]
    rw [inner_smul_left, norm_mul]
    simp [div_eq_mul_inv, mul_comm, hPhase]
  rw [hUov, hVov] at hB
  have hRe : RCLike.re ⟪U, P⟫_ℂ ≤ ‖⟪U, P⟫_ℂ‖ := Complex.re_le_norm _
  rw [norm_sub_sq (𝕜 := ℂ)]
  by_cases hZ : ‖⟪U, P⟫_ℂ‖ = 0
  · rw [hZ] at hRe
    nlinarith [sq_pos_of_pos hU, sq_nonneg ‖P‖]
  have hA : 0 < ‖⟪U, P⟫_ℂ‖ := lt_of_le_of_ne (norm_nonneg _) (Ne.symm hZ)
  have hLt : ‖⟪U, P⟫_ℂ‖ / ‖U‖ < k * ‖⟪U, P⟫_ℂ‖ / ‖V‖ := by
    apply (div_lt_div_iff₀ hU hV).mpr
    nlinarith [mul_pos hA (sub_pos.mpr hgap)]
  have hSq := (sq_lt_sq₀ (div_nonneg (norm_nonneg _) hU.le) (le_of_lt
    ((div_pos hA hU).trans hLt))).2 hLt
  have hB' : 2 * (‖⟪U, P⟫_ℂ‖ / ‖U‖) ^ 2 < ‖P‖ ^ 2 := by linarith
  have hS : 2 * ‖⟪U, P⟫_ℂ‖ ^ 2 < ‖U‖ ^ 2 * ‖P‖ ^ 2 := by
    rw [div_pow, ← mul_div_assoc] at hB'
    simpa [mul_comm] using (div_lt_iff₀ (sq_pos_of_pos hU)).mp hB'
  have hP : 4 * ‖⟪U, P⟫_ℂ‖ < 2 * ‖U‖ ^ 2 + ‖P‖ ^ 2 := by
    have hs : (4 * ‖⟪U, P⟫_ℂ‖) ^ 2 < (2 * ‖U‖ ^ 2 + ‖P‖ ^ 2) ^ 2 := by
      nlinarith only [hS, sq_nonneg (2 * ‖U‖ ^ 2 - ‖P‖ ^ 2)]
    exact (sq_lt_sq₀ (by positivity) (by positivity)).mp hs
  linarith

/-- Absorb the compact free dual error into the outgoing energy estimate.
Here b controls the square root of capacity, H is the energy norm and L the
local L² norm. The last hypothesis expresses the dimensionless smallness. -/
theorem capacity_energy_absorption
    {H L t b A K : ℝ} (hH : 0 ≤ H) (ht : 0 ≤ t) (hb : 0 ≤ b)
    (hA : 0 ≤ A) (hK : 0 ≤ K)
    (hDual : L ≤ K * b * H)
    (hEnergy : H ^ 2 ≤ A * b * H + t ^ 2 * L ^ 2) (hL : 0 ≤ L)
    (hSmall : t * K * b ≤ 1 / 2) :
    H ≤ 2 * A * b ∧ L ≤ 2 * K * A * b ^ 2 := by
  have hSmall' : t * L ≤ H / 2 := by
    calc
      t * L ≤ t * (K * b * H) := mul_le_mul_of_nonneg_left hDual ht
      _ = t * K * b * H := by ring
      _ ≤ H / 2 := by simpa only [div_eq_mul_inv, one_mul, mul_comm (2⁻¹ : ℝ)] using
          mul_le_mul_of_nonneg_right hSmall hH
  have hSq := (sq_le_sq₀ (mul_nonneg ht hL) (by positivity : 0 ≤ H / 2)).2 hSmall'
  have hQuarter : (3 / 4 : ℝ) * H ^ 2 ≤ A * b * H := by nlinarith only [hEnergy, hSq]
  have hBound : H ≤ 2 * A * b := by
    by_contra! hn
    have hp : 0 < H := (mul_nonneg (mul_nonneg (by norm_num) hA) hb).trans_lt hn
    have hf := mul_pos hp (show 0 < (3 / 4 : ℝ) * H - A * b by
      linarith [mul_nonneg hA hb])
    nlinarith only [hf, hQuarter]
  refine ⟨hBound, hDual.trans ?_⟩
  calc
    K * b * H ≤ K * b * (2 * A * b) :=
      mul_le_mul_of_nonneg_left hBound (mul_nonneg hK hb)
    _ = 2 * K * A * b ^ 2 := by ring

private theorem capacity_scaled_checks
    {t c b A K : ℝ} (ht : 1 ≤ t) (hc : 0 ≤ c) (hK : 0 ≤ K)
    (hsmall : c * t ^ 2 ≤ b) (hEnergy : 2 * A ^ 2 * b ≤ 1 / 2)
    (hExterior : 27 * K * b < 1 / 2) (hMass : K * b < 1) :
    2 * A ^ 2 * c * t ^ 2 ≤ 1 / 2 ∧
      27 * K * t * c < 1 / 2 ∧
      (K * c) ^ 2 * (t - 1) ^ 3 < 1 ∧
      (t - 1) * c ≤ b := by
  have ht0 : 0 ≤ t := by linarith
  have hct0 : 0 ≤ c * t := mul_nonneg hc ht0
  have hct : c * t ≤ b := by
    calc
      c * t = c * t * 1 := by ring
      _ ≤ c * t * t := mul_le_mul_of_nonneg_left ht hct0
      _ = c * t ^ 2 := by ring
      _ ≤ b := hsmall
  have hpow : (t - 1) ^ 3 ≤ t ^ 4 := by
    calc
      (t - 1) ^ 3 ≤ t ^ 3 := pow_le_pow_left₀ (by linarith) (by linarith) 3
      _ = t ^ 3 * 1 := by ring
      _ ≤ t ^ 3 * t := mul_le_mul_of_nonneg_left ht (pow_nonneg ht0 _)
      _ = t ^ 4 := by ring
  have hscaled : K * (c * t ^ 2) < 1 :=
    (mul_le_mul_of_nonneg_left hsmall hK).trans_lt hMass
  have hsquare := (sq_lt_sq₀ (by positivity : 0 ≤ K * (c * t ^ 2))
    (by norm_num : (0 : ℝ) ≤ 1)).mpr hscaled
  refine ⟨?_, ?_, ?_, ?_⟩
  · calc
      2 * A ^ 2 * c * t ^ 2 = (2 * A ^ 2) * (c * t ^ 2) := by ring
      _ ≤ (2 * A ^ 2) * b := mul_le_mul_of_nonneg_left hsmall (by positivity)
      _ ≤ 1 / 2 := hEnergy
  · calc
      27 * K * t * c = (27 * K) * (c * t) := by ring
      _ ≤ (27 * K) * b := mul_le_mul_of_nonneg_left hct (by positivity)
      _ < 1 / 2 := hExterior
  · calc
      (K * c) ^ 2 * (t - 1) ^ 3 ≤ (K * c) ^ 2 * t ^ 4 :=
        mul_le_mul_of_nonneg_left hpow (sq_nonneg _)
      _ = (K * (c * t ^ 2)) ^ 2 := by ring
      _ < 1 := by simpa only [one_pow] using hsquare
  · calc
      (t - 1) * c ≤ t * c := mul_le_mul_of_nonneg_right (by linarith) hc
      _ ≤ b := by simpa only [mul_comm t c] using hct

/-- The dimensionless threshold 10⁻⁴ suffices with the refined constants. -/
theorem explicit_small_capacity_bounds
    {t c : ℝ} (ht : 1 ≤ t) (hc : 0 ≤ c)
    (hsmall : c * t ^ 2 ≤ 1 / 10000) :
    2 * 18 ^ 2 * c * t ^ 2 ≤ 1 / 2 ∧
      27 * 126 * t * c < 1 / 2 ∧
      (126 * c) ^ 2 * (t - 1) ^ 3 < 1 ∧
      (t - 1) * c ≤ 1 / 10000 :=
  capacity_scaled_checks ht hc (by norm_num) hsmall (by norm_num) (by norm_num) (by norm_num)

/-- The weaker threshold 10⁻⁶ also works with the original conservative constants. -/
theorem explicit_small_capacity_bounds_conservative
    {t c : ℝ} (ht : 1 ≤ t) (hc : 0 ≤ c)
    (hsmall : c * t ^ 2 ≤ 1 / 1000000) :
    2 * 120 ^ 2 * c * t ^ 2 ≤ 1 / 2 ∧
      27 * 14880 * t * c < 1 / 2 ∧
      (14880 * c) ^ 2 * (t - 1) ^ 3 < 1 ∧
      (t - 1) * c ≤ 1 / 1000000 :=
  capacity_scaled_checks ht hc (by norm_num) hsmall (by norm_num) (by norm_num) (by norm_num)

end InverseScattering
