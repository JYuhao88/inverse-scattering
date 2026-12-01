module

public import InverseScattering.BallDirichletGap
public import InverseScattering.NodalChamberTruncation
import Mathlib.Analysis.Real.Pi.Bounds
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-! # A containing radius and a pointwise probe for a resonant shell -/

public section

open Set
open scoped ComplexConjugate

set_option autoImplicit false

namespace InverseScattering

/-- Any nonzero classical Dirichlet mode at frequency k in a region inside a
closed ball forces the ball radius to be at least π/k. -/
theorem ClassicalDirichletMode.pi_le_mul_of_subset_closedBall
    {k r : ℝ} {Ω : Set Space3} {u : Space3 → ℂ}
    (hu : ClassicalDirichletMode k Ω u) (hk : 0 < k) (hΩ : IsOpen Ω)
    (hSub : Ω ⊆ Metric.closedBall 0 r) : Real.pi ≤ k * r := by
  have hCompact : IsCompact (closure Ω) :=
    (isCompact_closedBall (0 : Space3) r).of_isClosed_subset isClosed_closure
      (closure_minimal hSub Metric.isClosed_closedBall)
  obtain ⟨x, hx, _⟩ := hu.nontrivial
  have hr : 0 ≤ r := (dist_nonneg (x := x) (y := (0 : Space3))).trans (hSub hx)
  by_contra h
  have hlt : r < Real.pi / k := (lt_div_iff₀ hk).mpr (by linarith [lt_of_not_ge h])
  let b := (r + Real.pi / k) / 2
  have hrb : r < b := by dsimp [b]; linarith
  have hbp : b < Real.pi / k := by dsimp [b]; linarith
  have hb : 0 < b := hr.trans_lt hrb
  have hkb : k < Real.pi / b := (lt_div_iff₀ hb).mpr (by
    simpa only [mul_comm] using (lt_div_iff₀ hk).mp hbp)
  have hGap : k ^ 2 < (Real.pi / b) ^ 2 := pow_lt_pow_left₀ hkb hk.le (by decide)
  exact hu.not_of_nodalChamber_energy_gap hΩ hCompact Metric.isOpen_ball.measurableSet
    (hSub.trans (Metric.closedBall_subset_ball hrb)) hGap
    (fun φ hφ _ hs => ballDirichletGap_real hb φ hφ hs)

/-- A scattered amplitude bound at the resonant radius gives a quantitative
lower bound on the physical total field at that observation point. -/
theorem norm_total_lower_of_resonantWallProbe
    {k R r : ℝ} {d x : Space3} {s u : ℂ}
    (hk : 0 < k) (hR : 0 ≤ R) (hr : Real.pi ≤ k * r)
    (hs : ‖s‖ ≤ (189 / 32 : ℝ) * R / r)
    (hu : u = planeWave k d x + s) :
    1 - (189 / (32 * Real.pi)) * (k * R) ≤ ‖u‖ := by
  have hr₀ : 0 < r := by
    by_contra! hn
    exact (not_lt_of_ge (le_trans hr (mul_nonpos_of_nonneg_of_nonpos hk.le hn))) Real.pi_pos
  have hSc : ‖s‖ ≤ (189 / (32 * Real.pi)) * (k * R) := hs.trans <| by
    apply (div_le_iff₀ hr₀).mpr
    calc
      (189 / 32 : ℝ) * R = ((189 / (32 * Real.pi)) * R) * Real.pi := by
        field_simp
      _ ≤ ((189 / (32 * Real.pi)) * R) * (k * r) :=
        mul_le_mul_of_nonneg_left hr (by positivity)
      _ = (189 / (32 * Real.pi)) * (k * R) * r := by ring
  have hTriangle : 1 ≤ ‖u‖ + ‖s‖ := by
    have h := norm_sub_le u s
    rw [show u - s = planeWave k d x by rw [hu, add_sub_cancel_right], norm_planeWave] at h
    exact h
  linarith only [hSc, hTriangle]

/-- In the one-small-obstacle band the resonant wall probe has a uniform
strict pointwise margin above 1/64. -/
theorem norm_total_gt_one_div_sixtyFour_of_resonantWallProbe
    {k R r : ℝ} {d x : Space3} {s u : ℂ}
    (hk : 0 < k) (hR : 0 ≤ R) (hSmall : k * R ≤ 1 / 2)
    (hr : Real.pi ≤ k * r) (hs : ‖s‖ ≤ (189 / 32 : ℝ) * R / r)
    (hu : u = planeWave k d x + s) :
    (1 / 64 : ℝ) < ‖u‖ := by
  have h₁ := norm_total_lower_of_resonantWallProbe hk hR hr hs hu
  have h₂ : (189 / (32 * Real.pi)) * (k * R) ≤ (189 / (32 * Real.pi)) * (1 / 2) :=
    mul_le_mul_of_nonneg_left hSmall (by positivity)
  have h₃ : (189 / (32 * Real.pi)) * (1 / 2) < (63 / 64 : ℝ) := by
    rw [show (189 / (32 * Real.pi)) * (1 / 2) = 189 / (64 * Real.pi) by ring]
    apply (div_lt_iff₀ (show 0 < 64 * Real.pi by positivity)).mpr
    nlinarith only [Real.pi_gt_three]
  linarith only [h₁, h₂, h₃]

/-- A shell radius at small kR reaches beyond the specified radial cap. -/
theorem resonantWallProbe_cap_nonempty {k R r : ℝ} (hk : 0 < k)
    (hSmall : k * R ≤ 1 / 2) (hr : Real.pi ≤ k * r) :
    (25 / 4 : ℝ) * R < r := by
  by_contra! hn
  have hkr := mul_le_mul_of_nonneg_left hn hk.le
  have hMargin : (25 / 8 : ℝ) < Real.pi := by linarith only [Real.pi_gt_d2]
  have h := mul_le_mul_of_nonneg_left hSmall (show (0 : ℝ) ≤ 25 / 4 by norm_num)
  nlinarith only [h, hMargin, hr, hkr]

/-- The outgoing amplitude is uniformly below 189/200 on the far cap
specified by its distance from the containing-ball center. -/
theorem norm_scattered_lt_of_resonantWallProbe_cap
    {R r : ℝ} {s : ℂ} (hR : 0 ≤ R) (hr : (25 / 4 : ℝ) * R < r)
    (hs : ‖s‖ ≤ (189 / 32 : ℝ) * R / r) :
    ‖s‖ < (189 / 200 : ℝ) := by
  have hR' : 0 ≤ (25 / 4 : ℝ) * R := by positivity
  refine hs.trans_lt ((div_lt_iff₀ (hR'.trans_lt hr)).mpr ?_)
  linarith only [hr]

/-- A unit incident phase makes the lower bound on the cap one-sided in
the real part after multiplying the total field by the conjugate phase. -/
theorem re_demodulated_total_gt_of_resonantWallProbe_cap
    {R r : ℝ} {p s u : ℂ} (hR : 0 ≤ R) (hr : (25 / 4 : ℝ) * R < r)
    (hp : ‖p‖ = 1) (hs : ‖s‖ ≤ (189 / 32 : ℝ) * R / r) (hu : u = p + s) :
    (11 / 200 : ℝ) < (conj p * u).re := by
  have hSc := norm_scattered_lt_of_resonantWallProbe_cap hR hr hs
  have hPhase : conj p * p = 1 := by
    rw [mul_comm, Complex.mul_conj, Complex.normSq_eq_norm_sq, hp]
    norm_num
  have hNorm : ‖conj p * s‖ = ‖s‖ := by rw [norm_mul, Complex.norm_conj, hp, one_mul]
  have hReal := (abs_le.mp (Complex.abs_re_le_norm (conj p * s))).1
  rw [hu, mul_add, hPhase, Complex.add_re, Complex.one_re]
  rw [hNorm] at hReal
  linarith only [hReal, hSc]

end InverseScattering
