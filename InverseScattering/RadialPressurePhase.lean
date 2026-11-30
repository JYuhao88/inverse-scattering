module

public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Phase separation of two rays on distant translated spheres -/

public section

open Filter Topology

set_option autoImplicit false

namespace InverseScattering

/-- Every radial tail contains an odd-half-period point of the incident wave. -/
theorem exists_radialPressure_opposite_phase {k : ℝ} (hk : 0 < k) (R : ℝ) :
    ∃ r > R, Complex.exp ((↑(k * r) : ℂ) * Complex.I) = -1 := by
  obtain ⟨n, hn⟩ := exists_nat_gt (k * R / Real.pi)
  let r := (((2 : ℝ) * (n : ℝ) + 1) * Real.pi) / k
  have hbound := (div_lt_iff₀ Real.pi_pos).mp hn
  have hπ : 0 ≤ (n : ℝ) * Real.pi := mul_nonneg (Nat.cast_nonneg _) Real.pi_pos.le
  refine ⟨r, (lt_div_iff₀ hk).mpr ?_, ?_⟩
  · linarith only [hbound, hπ, Real.pi_pos]
  · have hr : k * r = (2 * (n : ℝ) + 1) * Real.pi := by
      unfold r
      field_simp [hk.ne']
    rw [hr]
    have hphase : ((↑((2 * (n : ℝ) + 1) * Real.pi) : ℂ) * Complex.I) =
        ((2 * n + 1 : ℕ) : ℂ) * (Real.pi * Complex.I) := by
      push_cast
      ring
    rw [hphase, Complex.exp_nat_mul, Complex.exp_pi_mul_I, pow_add, pow_mul]
    norm_num

/-- A perpendicular ray sees the fixed incident phase (A); the ray parallel
to incidence sees (A e^{ikr}). Decaying scattered errors cannot make the
total fields agree on all sufficiently large translated spheres. -/
theorem radialPressure_frequently_ne_of_plane_phase
    {k : ℝ} (hk : 0 < k) {A : ℂ} (hA : ‖A‖ = 1)
    {f g : ℝ → ℂ}
    (hf : Tendsto (fun r => f r - A) atTop (𝓝 0))
    (hg : Tendsto (fun r => g r - A * Complex.exp ((↑(k * r) : ℂ) * Complex.I))
      atTop (𝓝 0)) :
    ∀ R : ℝ, ∃ r > R, 1 < ‖f r - g r‖ := by
  intro R
  have hfSmall : ∀ᶠ r in atTop, ‖f r - A‖ < 1 / 2 := by
    have hfNorm := hf.norm
    rw [norm_zero] at hfNorm
    exact hfNorm.eventually_lt_const (by norm_num)
  have hgSmall : ∀ᶠ r in atTop, ‖g r - A * Complex.exp ((↑(k * r) : ℂ) * Complex.I)‖ < 1 / 2 := by
    have hgNorm := hg.norm
    rw [norm_zero] at hgNorm
    exact hgNorm.eventually_lt_const (by norm_num)
  obtain ⟨T, hT⟩ := eventually_atTop.mp (hfSmall.and hgSmall)
  obtain ⟨r, hr, hOpp⟩ := exists_radialPressure_opposite_phase hk (max R T)
  obtain ⟨hfr, hgr⟩ := hT r ((le_max_right R T).trans hr.le)
  rw [hOpp, mul_neg, mul_one] at hgr
  refine ⟨r, (le_max_left R T).trans_lt hr, ?_⟩
  have hnorm : ‖A - -A‖ = 2 := by
    rw [show A - -A = 2 * A by ring, norm_mul, hA, mul_one]
    norm_num
  have htri : 2 ≤ ‖f r - A‖ + ‖f r - g r‖ + ‖g r - -A‖ := calc
    2 = ‖A - -A‖ := hnorm.symm
    _ = ‖(A - f r) + (f r - g r) + (g r - -A)‖ := by congr 1; ring
    _ ≤ ‖(A - f r) + (f r - g r)‖ + ‖g r - -A‖ := norm_add_le _ _
    _ ≤ ‖f r - A‖ + ‖f r - g r‖ + ‖g r - -A‖ := by
      rw [norm_sub_rev (f r) A]
      exact add_le_add_left (norm_add_le (A - f r) (f r - g r)) ‖g r - -A‖
  linarith only [hfr, hgr, htri]

end InverseScattering
