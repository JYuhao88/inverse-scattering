module

public import Mathlib.Analysis.Real.Pi.Bounds
public import Mathlib.Analysis.Real.Sqrt
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-! # Numerical constants for the radius-free capacity test -/

public section

set_option autoImplicit false

namespace InverseScattering

/-- The electrostatic layer perturbation and both lifting constants at
dimensionless capacity at most one twentieth. -/
theorem radius_free_capacity_constants {x : ℝ} (hx : 0 ≤ x) (hsmall : x ≤ 1 / 20) :
    4 * x + (75 / 2) * x ^ 2 < 1 / 2 ∧
      2 * Real.sqrt (16 + 36 * x ^ 2) ≤ 9 ∧
      2 + Real.sqrt 3 + 3 * x ≤ 4 := by
  have hx2 : x ^ 2 ≤ (1 / 20 : ℝ) ^ 2 := by
    exact (sq_le_sq₀ hx (by norm_num)).2 hsmall
  have h3 : Real.sqrt 3 ≤ 7 / 4 :=
    (Real.sqrt_le_iff).2 ⟨by norm_num, by norm_num⟩
  have hS : Real.sqrt (16 + 36 * x ^ 2) ≤ 9 / 2 :=
    (Real.sqrt_le_iff).2 ⟨by norm_num, by linarith⟩
  exact ⟨by linarith, by linarith, by linarith⟩

/-- Rearrangement of the Newtonian-potential integral controls the equal-volume
radius of the half-height capacitary cutoff. -/
theorem half_potential_support_radius_le
    {c R : ℝ} (hc : 0 ≤ c) (hR : 0 ≤ R)
    (hRearrangement : (2 * Real.pi / 3) * R ^ 3 ≤ 2 * Real.pi * c * R ^ 2) :
    R ≤ 3 * c := by
  by_cases hz : R = 0
  · rw [hz]
    positivity
  have hpos : 0 < R := lt_of_le_of_ne hR (Ne.symm hz)
  have hfac' : 0 < (2 * Real.pi * R ^ 2 / 3) := by positivity
  by_contra! h
  have hh := mul_pos hfac' (sub_pos.mpr h)
  nlinarith only [hRearrangement, hh]

/-- If the geometric chamber already has the Faber–Krahn lower radius,
the radius-free upper mass bound contradicts the half-volume obstruction. -/
theorem radius_free_capacity_mass_lt_half
    {k c R V mass : ℝ}
    (hk : 0 < k) (hc : 0 ≤ c) (hR : 0 < R) (hV : 0 < V) (hMass : 0 ≤ mass)
    (hSmall : k * c ≤ 1 / 20) (hFK : Real.pi ≤ k * R)
    (hUpper : mass ≤ (18 * Real.sqrt 3 * c / R) * Real.sqrt V) :
    mass ^ 2 < V / 2 := by
  have h3 : Real.sqrt 3 ≤ 2 := (Real.sqrt_le_iff).2 ⟨by norm_num, by norm_num⟩
  have hap : (18 * Real.sqrt 3 * c) ≤ 36 * c := by
    nlinarith only [mul_le_mul_of_nonneg_right h3 hc]
  have hscale : 36 * c ≤ (3 / 5) * R := by
    apply (mul_le_mul_iff_right₀ hk).mp
    nlinarith only [hSmall, hFK, Real.pi_gt_three]
  have hratio : 18 * Real.sqrt 3 * c / R ≤ 3 / 5 :=
    (div_le_iff₀ hR).mpr (hap.trans hscale)
  have hm := hUpper.trans (mul_le_mul_of_nonneg_right hratio (Real.sqrt_nonneg _))
  have hs := (sq_le_sq₀ hMass (by positivity : 0 ≤ (3 / 5 : ℝ) * Real.sqrt V)).2 hm
  rw [mul_pow, Real.sq_sqrt hV.le] at hs
  linarith

/-- Refined electrostatic perturbation and normalized outgoing layer bounds
for dimensionless capacity at most one sixth. -/
theorem radius_free_capacity_refined_constants
    {β θ : ℝ} (hβ : 0 ≤ β) (hSmall : β ≤ 1 / 6)
    (hTheta : θ ≤ 2 * β + (4 + 4 / Real.sqrt 3) * β ^ 2) :
    θ ≤ 55 / 108 ∧
      Real.sqrt 6 * Real.sqrt (1 + 4 * β ^ 2 / 3) *
        (2 * Real.sqrt 2 + Real.sqrt (8 / 3) * β) / (1 - θ) < 16 := by
  have hβ2 : β ^ 2 ≤ (1 / 6 : ℝ) ^ 2 := (sq_le_sq₀ hβ (by norm_num)).2 hSmall
  have h3p : 0 < Real.sqrt 3 := by positivity
  have h3 : 12 / 7 ≤ Real.sqrt 3 :=
    (Real.le_sqrt (by norm_num) (by norm_num)).2 (by norm_num)
  have hDiv : 4 / Real.sqrt 3 ≤ 7 / 3 :=
    (div_le_iff₀ h3p).2 (by linarith)
  have hProd : (4 + 4 / Real.sqrt 3) * β ^ 2 ≤ (19 / 3) * (1 / 6 : ℝ) ^ 2 :=
    mul_le_mul (by linarith) hβ2 (sq_nonneg _) (by norm_num)
  have hθ : θ ≤ 55 / 108 := by linarith
  have h6 : Real.sqrt 6 ≤ 49 / 20 :=
    (Real.sqrt_le_iff).2 ⟨by norm_num, by norm_num⟩
  have hMid : Real.sqrt (1 + 4 * β ^ 2 / 3) ≤ 51 / 50 :=
    (Real.sqrt_le_iff).2 ⟨by norm_num, by linarith⟩
  have h2 : Real.sqrt 2 ≤ 17 / 12 :=
    (Real.sqrt_le_iff).2 ⟨by norm_num, by norm_num⟩
  have h83 : Real.sqrt (8 / 3) ≤ 33 / 20 :=
    (Real.sqrt_le_iff).2 ⟨by norm_num, by norm_num⟩
  have hTail : 2 * Real.sqrt 2 + Real.sqrt (8 / 3) * β ≤ 17 / 6 + 11 / 40 := by
    have hterm : Real.sqrt (8 / 3) * β ≤ (33 / 20) * (1 / 6 : ℝ) :=
      mul_le_mul h83 hSmall hβ (by norm_num)
    linarith
  have hN : Real.sqrt 6 * Real.sqrt (1 + 4 * β ^ 2 / 3) *
        (2 * Real.sqrt 2 + Real.sqrt (8 / 3) * β) ≤
      (49 / 20 : ℝ) * (51 / 50) * (17 / 6 + 11 / 40) := by
    gcongr
  refine ⟨hθ, (div_lt_iff₀ (by linarith : 0 < 1 - θ)).2 ?_⟩
  have hFinal : (49 / 20 : ℝ) * (51 / 50) * (17 / 6 + 11 / 40) <
      16 * (1 - 55 / 108) := by norm_num
  exact hN.trans_lt (hFinal.trans_le (by linarith))

/-- An equal-volume radius for a chamber containing two Faber–Krahn balls
is large enough to use the improved capacity ratio. -/
theorem two_sign_chamber_radius_gt {v : ℝ} (hv : 0 ≤ v)
    (hCube : 2 * Real.pi ^ 3 ≤ v ^ 3) : 31 / 8 < v := by
  have hPi : (31 / 10 : ℝ) < Real.pi := by linarith [Real.pi_gt_d2]
  have hPi3 := pow_lt_pow_left₀ hPi (by norm_num : (0 : ℝ) ≤ 31 / 10)
    (by decide : 3 ≠ 0)
  by_contra! h
  have hV3 := pow_le_pow_left₀ hv h 3
  linarith

/-- With the refined layer coefficient and two-sign volume, the normalized
scattered amplitude is below the half-volume obstruction at capacity one sixth. -/
theorem radius_free_capacity_mass_lt_half_one_sixth
    {k c R V mass K : ℝ}
    (hk : 0 < k) (hc : 0 ≤ c) (hR : 0 < R) (hV : 0 < V) (hMass : 0 ≤ mass)
    (hSmall : k * c ≤ 1 / 6) (hVolume : 2 * Real.pi ^ 3 ≤ (k * R) ^ 3)
    (hK : K ≤ 16)
    (hUpper : mass ≤ (K * c / R) * Real.sqrt V) :
    mass ^ 2 < V / 2 := by
  have hRadius := two_sign_chamber_radius_gt (mul_nonneg hk.le hR.le) hVolume
  have hScale : 16 * c < (64 / 93) * R := by
    apply (mul_lt_mul_iff_right₀ hk).mp
    nlinarith only [hSmall, hRadius]
  have hRatio : K * c / R < 64 / 93 :=
    (div_lt_iff₀ hR).2 ((mul_le_mul_of_nonneg_right hK hc).trans_lt hScale)
  have hm := hUpper.trans_lt (mul_lt_mul_of_pos_right hRatio (Real.sqrt_pos.2 hV))
  have hs := (sq_lt_sq₀ hMass (by positivity : 0 ≤ (64 / 93 : ℝ) * Real.sqrt V)).2 hm
  rw [mul_pow, Real.sq_sqrt hV.le] at hs
  linarith

private theorem log_four_lt : Real.log 4 < 139 / 100 := by
  apply (Real.log_lt_iff_lt_exp (by norm_num)).2
  refine lt_of_lt_of_le ?_ (Real.sum_le_exp_of_nonneg (by norm_num : (0 : ℝ) ≤ 139 / 100) 6)
  norm_num [Finset.sum_range_succ, Nat.factorial]

/-- At one quarter the weighted electrostatic constants satisfy the strict
two-sign volume comparison, with the explicit rational upper bound. -/
theorem radius_free_capacity_one_quarter_constants
    {β θ a e : ℝ} (hβ : 0 ≤ β) (hSmall : β ≤ 1 / 4)
    (hTheta : θ ≤ (4 / 3) * β + (7 / 3) * β ^ 2)
    (ha : 0 ≤ a) (haUpper : a ≤ Real.sqrt ((4 / 3) * Real.log 4) +
      2 * (1 + β) / Real.sqrt 3)
    (he : 0 ≤ e) (heUpper : e ≤ (4 / 3) * (1 + β ^ 2)) :
    θ ≤ 23 / 48 ∧
      6 * a ^ 2 * β ^ 2 * e / (1 - θ) ^ 2 ≤ 12081033 / 781250 := by
  have hβ2 : β ^ 2 ≤ (1 / 4 : ℝ) ^ 2 := (sq_le_sq₀ hβ (by norm_num)).2 hSmall
  have hθ : θ ≤ 23 / 48 := by linarith
  have he' : e ≤ 17 / 12 := by linarith
  have h3 : 19 / 11 ≤ Real.sqrt 3 :=
    (Real.le_sqrt (by norm_num) (by norm_num)).2 (by norm_num)
  have h3pos : 0 < Real.sqrt 3 := by positivity
  have hLog : Real.sqrt ((4 / 3) * Real.log 4) ≤ 681 / 500 :=
    (Real.sqrt_le_iff).2 ⟨by norm_num, by linarith [log_four_lt]⟩
  have hFrac : 2 * (1 + β) / Real.sqrt 3 ≤ 55 / 38 := by
    apply (div_le_iff₀ h3pos).2
    linarith
  have ha' : a ≤ 281 / 100 := by linarith
  have ha2 : a ^ 2 ≤ (281 / 100 : ℝ) ^ 2 :=
    (sq_le_sq₀ ha (by norm_num)).2 ha'
  have hNumer : 6 * a ^ 2 * β ^ 2 * e ≤
      6 * (281 / 100 : ℝ) ^ 2 * (1 / 4) ^ 2 * (17 / 12) := by
    gcongr
  have hDenomPos : 0 < 1 - θ := by linarith
  have hDenom : (25 / 48 : ℝ) ^ 2 ≤ (1 - θ) ^ 2 :=
    (sq_le_sq₀ (by norm_num) hDenomPos.le).2 (by linarith)
  refine ⟨hθ, (div_le_iff₀ (sq_pos_of_pos hDenomPos)).2 ?_⟩
  calc
    6 * a ^ 2 * β ^ 2 * e ≤ 6 * (281 / 100 : ℝ) ^ 2 * (1 / 4) ^ 2 * (17 / 12) :=
      hNumer
    _ = (12081033 / 781250 : ℝ) * (25 / 48) ^ 2 := by norm_num
    _ ≤ (12081033 / 781250 : ℝ) * (1 - θ) ^ 2 :=
      mul_le_mul_of_nonneg_left hDenom (by norm_num)

/-- The two-sign volume lower bound is larger than the rational upper cutoff
used by the quarter-capacity estimate. -/
theorem two_sign_chamber_radius_sq_gt {v : ℝ} (hv : 0 ≤ v)
    (hCube : 2 * Real.pi ^ 3 ≤ v ^ 3) : 31 / 2 < v ^ 2 := by
  have hPi3 := pow_lt_pow_left₀ Real.pi_gt_d2 (by norm_num : (0 : ℝ) ≤ 3.14)
    (by decide : 3 ≠ 0)
  have hv' : 79 / 20 < v := by
    by_contra! h
    have hV3 := pow_le_pow_left₀ hv h 3
    linarith
  have hv2 := (sq_lt_sq₀ (by norm_num : (0 : ℝ) ≤ 79 / 20) hv).2 hv'
  linarith

/-- The weighted electrostatic squared layer bound forces less than half
the chamber volume at dimensionless capacity at most one quarter. -/
theorem radius_free_capacity_mass_lt_half_one_quarter
    {k c R V mass θ a e : ℝ}
    (hk : 0 < k) (hc : 0 ≤ c) (hR : 0 < R) (hV : 0 < V)
    (hSmall : k * c ≤ 1 / 4) (hVolume : 2 * Real.pi ^ 3 ≤ (k * R) ^ 3)
    (hVolumeDef : V = 4 * Real.pi * R ^ 3 / 3)
    (hTheta : θ ≤ (4 / 3) * (k * c) + (7 / 3) * (k * c) ^ 2)
    (ha : 0 ≤ a) (haUpper : a ≤ Real.sqrt ((4 / 3) * Real.log 4) +
      2 * (1 + k * c) / Real.sqrt 3)
    (he : 0 ≤ e) (heUpper : e ≤ (4 / 3) * (1 + (k * c) ^ 2))
    (hUpper : mass ^ 2 ≤ (4 * Real.pi * c ^ 2 * R) * (a ^ 2 * e / (1 - θ) ^ 2)) :
    mass ^ 2 < V / 2 := by
  obtain ⟨_, hConst⟩ := radius_free_capacity_one_quarter_constants
    (mul_nonneg hk.le hc) hSmall hTheta ha haUpper he heUpper
  have hRatio : 6 * a ^ 2 * (k * c) ^ 2 * e / (1 - θ) ^ 2 < (k * R) ^ 2 :=
    hConst.trans_lt ((by norm_num : (12081033 / 781250 : ℝ) < 31 / 2).trans
      (two_sign_chamber_radius_sq_gt (mul_nonneg hk.le hR.le) hVolume))
  have hScaled : 2 * mass ^ 2 * (k * R) ^ 2 < V * (k * R) ^ 2 := by
    calc
      2 * mass ^ 2 * (k * R) ^ 2 ≤
          2 * ((4 * Real.pi * c ^ 2 * R) * (a ^ 2 * e / (1 - θ) ^ 2)) * (k * R) ^ 2 := by
        gcongr
      _ = V * (6 * a ^ 2 * (k * c) ^ 2 * e / (1 - θ) ^ 2) := by rw [hVolumeDef]; ring
      _ < V * (k * R) ^ 2 := mul_lt_mul_of_pos_left hRatio hV
  have hMass := (mul_lt_mul_iff_left₀ (sq_pos_of_pos (mul_pos hk hR))).mp hScaled
  linarith

end InverseScattering
