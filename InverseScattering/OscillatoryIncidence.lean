module

public import Mathlib.Analysis.Normed.Module.FiniteDimension
public import Mathlib.Topology.ContinuousMap.Compact
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Tactic.Linarith

/-! # High-frequency angular profiles and finite-dimensional compactness -/

public section

open Filter Set Topology

set_option autoImplicit false

namespace InverseScattering

/-- The axial angular coordinate interval. -/
abbrev AngularCoordinate := Set.Icc (-1 : ℝ) 1

/-- Continuous complex angular profiles with the uniform norm. -/
abbrev AngularProfile := C(AngularCoordinate, ℂ)

/-- The incident plane wave when restricted to the axial angular coordinate. -/
@[expose] noncomputable def angularPlaneWave (t : ℝ) : AngularProfile where
  toFun η := Complex.exp ((t * (η : ℝ) : ℝ) * Complex.I)
  continuous_toFun := by
    have h : Continuous (fun η : AngularCoordinate => t * (η : ℝ)) :=
      continuous_const.mul continuous_subtype_val
    exact Complex.continuous_exp.comp ((Complex.continuous_ofReal.comp h).mul continuous_const)

@[simp]
theorem norm_angularPlaneWave_apply (t : ℝ) (η : AngularCoordinate) :
    ‖angularPlaneWave t η‖ = 1 :=
  Complex.norm_exp_ofReal_mul_I _

@[simp]
theorem norm_angularPlaneWave (t : ℝ) : ‖angularPlaneWave t‖ = 1 := by
  apply le_antisymm
  · exact (ContinuousMap.norm_le _ zero_le_one).mpr fun η => (norm_angularPlaneWave_apply t η).le
  · let η : AngularCoordinate := ⟨0, by norm_num⟩
    simpa only [norm_angularPlaneWave_apply] using (angularPlaneWave t).norm_coe_le_norm η

/-- Frequencies separated by at least one half-turn are at distance two in
the uniform norm. The point `π / (t - s)` witnesses the separation. -/
theorem dist_angularPlaneWave_eq_two {t s : ℝ} (h : Real.pi ≤ |t - s|) :
    dist (angularPlaneWave t) (angularPlaneWave s) = 2 := by
  have hdiff : t - s ≠ 0 := by
    intro hz
    rw [hz, abs_zero] at h
    exact (not_lt_of_ge h) Real.pi_pos
  have hη : |Real.pi / (t - s)| ≤ 1 := by
    rw [abs_div, abs_of_nonneg Real.pi_pos.le, div_le_iff₀ (abs_pos.mpr hdiff), one_mul]
    exact h
  let η : AngularCoordinate := ⟨Real.pi / (t - s), abs_le.mp hη⟩
  have hPhase : t * (η : ℝ) = s * (η : ℝ) + Real.pi := by
    have hπ : (t - s) * (η : ℝ) = Real.pi := by
      change (t - s) * (Real.pi / (t - s)) = Real.pi
      rw [mul_comm (t - s), div_mul_cancel₀ _ hdiff]
    rw [sub_mul] at hπ
    simpa only [add_comm] using sub_eq_iff_eq_add.mp hπ
  have hval : angularPlaneWave t η = -angularPlaneWave s η := by
    simp only [angularPlaneWave, ContinuousMap.coe_mk, hPhase, Complex.ofReal_add, add_mul,
      Complex.exp_add_pi_mul_I]
  rw [dist_eq_norm]
  apply le_antisymm
  · simpa only [norm_angularPlaneWave, one_add_one_eq_two] using
      norm_sub_le (angularPlaneWave t) (angularPlaneWave s)
  · have hh := (angularPlaneWave t - angularPlaneWave s).norm_coe_le_norm η
    have hSum : -angularPlaneWave s η - angularPlaneWave s η = -(2 * angularPlaneWave s η) := by
      simp only [sub_eq_add_neg, two_mul, neg_add_rev]
    rw [ContinuousMap.sub_apply, hval, hSum, norm_neg, norm_mul,
      norm_angularPlaneWave_apply, mul_one] at hh
    simpa using hh

/-- For every fixed finite-dimensional angular space there are arbitrarily
large frequencies at which every element has uniform error at least one
half. The proof uses a compact ball in the space and exact separation of the
frequencies sampled at integer multiples of `π`. -/
theorem frequently_angularPlaneWave_far_of_finiteDimensional
    (W : Submodule ℂ AngularProfile) [FiniteDimensional ℂ W] :
    ∃ᶠ t : ℝ in atTop, ∀ v : W, (1 : ℝ) / 2 ≤ ‖angularPlaneWave t - (v : AngularProfile)‖ := by
  change ¬ (∀ᶠ t : ℝ in atTop, ¬ ∀ v : W,
    (1 : ℝ) / 2 ≤ ‖angularPlaneWave t - (v : AngularProfile)‖)
  intro h
  have hNear : ∀ᶠ t : ℝ in atTop, ∃ v : W,
      ‖angularPlaneWave t - (v : AngularProfile)‖ < (1 : ℝ) / 2 := by
    simpa only [not_forall, not_le] using h
  have hSamples : Tendsto (fun n : ℕ => (n : ℝ) * Real.pi) atTop atTop :=
    tendsto_natCast_atTop_atTop.atTop_mul_const Real.pi_pos
  obtain ⟨N, hN⟩ := eventually_atTop.mp (hSamples.eventually hNear)
  let freq (n : ℕ) : ℝ := ((N + n : ℕ) : ℝ) * Real.pi
  have hChoice (n : ℕ) : ∃ v : W,
      ‖angularPlaneWave (freq n) - (v : AngularProfile)‖ < (1 : ℝ) / 2 :=
    hN (N + n) (Nat.le_add_right N n)
  choose w hw using hChoice
  have hwBall (n : ℕ) : w n ∈ Metric.closedBall (0 : W) 2 := by
    rw [Metric.mem_closedBall]
    change dist (w n : AngularProfile) 0 ≤ 2
    rw [dist_zero_right]
    have hBound : ‖(w n : AngularProfile)‖ ≤
        ‖angularPlaneWave (freq n)‖ + ‖angularPlaneWave (freq n) - (w n : AngularProfile)‖ :=
      calc
        ‖(w n : AngularProfile)‖ =
            ‖angularPlaneWave (freq n) - (angularPlaneWave (freq n) - (w n : AngularProfile))‖ := by
          rw [sub_sub_cancel]
        _ ≤ _ := norm_sub_le _ _
    rw [norm_angularPlaneWave] at hBound
    linarith [hw n]
  let _ : ProperSpace W := FiniteDimensional.proper ℂ W
  obtain ⟨y, -, φ, hφ, hφlim⟩ := (isCompact_closedBall (0 : W) 2).tendsto_subseq hwBall
  have hClose := (Metric.tendsto_nhds.mp hφlim) ((1 : ℝ) / 2) (by norm_num)
  obtain ⟨j, hj⟩ := eventually_atTop.mp hClose
  have hDist (i : ℕ) (hi : j ≤ i) :
      dist (angularPlaneWave (freq (φ i))) (y : AngularProfile) < 1 := by
    have hApp : dist (angularPlaneWave (freq (φ i))) (w (φ i) : AngularProfile) < (1 : ℝ) / 2 := by
      simpa only [dist_eq_norm] using hw (φ i)
    have hY : dist (w (φ i) : AngularProfile) (y : AngularProfile) < (1 : ℝ) / 2 :=
      hj i hi
    exact (dist_triangle _ (w (φ i) : AngularProfile) _).trans_lt (by linarith)
  have hIndices : N + φ j < N + φ (j + 1) :=
    Nat.add_lt_add_left (hφ (Nat.lt_succ_self j)) N
  have hCasts : ((N + φ j : ℕ) : ℝ) + 1 ≤ ((N + φ (j + 1) : ℕ) : ℝ) := by
    have hNat : (N + φ j) + 1 ≤ N + φ (j + 1) := hIndices
    exact_mod_cast hNat
  have hSep : Real.pi ≤ freq (φ (j + 1)) - freq (φ j) := by
    dsimp only [freq]
    rw [← sub_mul]
    have hone : 1 ≤ ((N + φ (j + 1) : ℕ) : ℝ) - ((N + φ j : ℕ) : ℝ) := by linarith
    simpa only [one_mul] using mul_le_mul_of_nonneg_right hone Real.pi_pos.le
  have hLarge : dist (angularPlaneWave (freq (φ (j + 1)))) (angularPlaneWave (freq (φ j))) = 2 :=
    dist_angularPlaneWave_eq_two (hSep.trans (le_abs_self _))
  have hTriangle := dist_triangle (angularPlaneWave (freq (φ (j + 1)))) (y : AngularProfile)
    (angularPlaneWave (freq (φ j)))
  rw [hLarge, dist_comm (y : AngularProfile)] at hTriangle
  linarith [hDist j le_rfl, hDist (j + 1) (Nat.le_succ j)]

/-- No family in one fixed finite-dimensional space uniformly approximates
the incident profiles as the frequency tends to infinity. -/
theorem not_tendsto_angularPlaneWave_approximation
    (W : Submodule ℂ AngularProfile) [FiniteDimensional ℂ W] (v : ℝ → W) :
    ¬ Tendsto (fun t => ‖angularPlaneWave t - (v t : AngularProfile)‖) atTop (𝓝 0) := by
  intro h
  have hNear := h.eventually_lt_const (show (0 : ℝ) < 1 / 2 by norm_num)
  exact (frequently_angularPlaneWave_far_of_finiteDimensional W)
    (hNear.mono fun t ht hall => (not_lt_of_ge (hall (v t))) ht)

end InverseScattering
