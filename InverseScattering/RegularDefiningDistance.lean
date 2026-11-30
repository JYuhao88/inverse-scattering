module

public import Mathlib.Analysis.Calculus.ContDiff.Defs
public import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.Calculus.Deriv.Comp
public import Mathlib.Topology.MetricSpace.HausdorffDistance

/-! # Interior distance and a regular defining function -/

@[expose] public noncomputable section

open Set Filter Topology

set_option autoImplicit false

namespace InverseScattering

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- A uniformly decreasing direction on a boundary neighborhood gives an
interior distance estimate by following it inside the distance ball. -/
theorem infDist_compl_le_mul_of_deriv_le {ρ : E → ℝ} {Ω : Set E} {p v x : E}
    {δ c : ℝ} (hρ : Differentiable ℝ ρ) (hΩ : Ω = {x | 0 < ρ x})
    (hOpen : IsOpen Ω) (hp : p ∈ Ωᶜ) (hx : x ∈ Ω) (hxNear : dist x p < δ / 2)
    (hc : 0 < c) (hNeg : ∀ z ∈ Metric.ball p δ, fderiv ℝ ρ z v ≤ -c) :
    Metric.infDist x Ωᶜ ≤ (2 * (‖v‖ + 1) / c) * ρ x := by
  let r := Metric.infDist x Ωᶜ
  let den := 2 * (‖v‖ + 1)
  let t := r / den
  have hr : 0 < r :=
    (hOpen.isClosed_compl.notMem_iff_infDist_pos ⟨p, hp⟩).mp (by simpa)
  have hrBound : r ≤ dist x p := Metric.infDist_le_dist_of_mem hp
  have hDen : 0 < den := by dsimp [den]; positivity
  have ht : 0 < t := div_pos hr hDen
  have hMul : t * den = r := div_mul_cancel₀ _ hDen.ne'
  have hStep (τ : ℝ) (hτ : τ ∈ Icc 0 t) : dist (x + τ • v) x ≤ r / 2 := by
    rw [dist_eq_norm, add_sub_cancel_left, norm_smul, Real.norm_eq_abs, abs_of_nonneg hτ.1]
    apply (mul_le_mul_of_nonneg_right hτ.2 (norm_nonneg v)).trans
    dsimp [den] at hMul
    nlinarith
  have hStepNear (τ : ℝ) (hτ : τ ∈ Icc 0 t) : x + τ • v ∈ Metric.ball p δ := by
    rw [Metric.mem_ball]
    calc
      _ ≤ dist (x + τ • v) x + dist x p := dist_triangle _ _ _
      _ ≤ r / 2 + dist x p := add_le_add (hStep τ hτ) le_rfl
      _ < δ := by linarith
  have hxLast : x + t • v ∈ Ω := by
    apply Metric.ball_infDist_compl_subset (x := x)
    exact (hStep t ⟨ht.le, le_rfl⟩).trans_lt (by linarith)
  have hLast : 0 < ρ (x + t • v) := by simpa [hΩ] using hxLast
  let f : ℝ → ℝ := fun τ => ρ (x + τ • v)
  have hCont : Continuous f := hρ.continuous.comp (by fun_prop)
  have hDeriv (τ : ℝ) : HasDerivAt f (fderiv ℝ ρ (x + τ • v) v) τ := by
    have hLine : HasDerivAt (fun s : ℝ => x + s • v) v τ := by
      simpa using ((hasDerivAt_id' τ).smul_const v).const_add x
    exact (hρ (x + τ • v)).hasFDerivAt.comp_hasDerivAt τ hLine
  obtain ⟨τ, hτ, hSlope⟩ := exists_hasDerivAt_eq_slope f
    (fun s => fderiv ℝ ρ (x + s • v) v) ht hCont.continuousOn (fun s _ => hDeriv s)
  have hBound := hNeg _ (hStepNear τ ⟨hτ.1.le, hτ.2.le⟩)
  rw [hSlope, sub_zero] at hBound
  have hSub := (div_le_iff₀ ht).mp hBound
  have hLower : c * t ≤ ρ x := by
    dsimp [f] at hSub
    simp only [zero_smul, add_zero] at hSub
    linarith
  calc
    r = t * den := hMul.symm
    _ = (den / c) * (c * t) := by field_simp
    _ ≤ (den / c) * ρ x := mul_le_mul_of_nonneg_left hLower (div_nonneg hDen.le hc.le)

/-- A regular global C¹ defining function of a domain with compact closure
dominates interior distance up to a constant. -/
theorem exists_infDist_compl_le_mul_of_regular_defining {ρ : E → ℝ} {Ω : Set E}
    (hρ : ContDiff ℝ 1 ρ) (hΩ : Ω = {x | 0 < ρ x})
    (hCompact : IsCompact (closure Ω))
    (hRegular : ∀ p ∈ frontier Ω, fderiv ℝ ρ p ≠ 0) :
    ∃ C : ℝ, 0 < C ∧ ∀ x ∈ Ω, Metric.infDist x Ωᶜ ≤ C * ρ x := by
  classical
  have hOpen : IsOpen Ω := by rw [hΩ]; exact isOpen_lt continuous_const hρ.continuous
  have hDiff := hρ.differentiable (by norm_num)
  have hPos {x : E} (hx : x ∈ Ω) : 0 < ρ x := by simpa [hΩ] using hx
  have hLocal (p : E) (hp : p ∈ closure Ω) :
      ∃ C : ℝ, 0 < C ∧ ∀ᶠ x in 𝓝 p, x ∈ Ω → Metric.infDist x Ωᶜ ≤ C * ρ x := by
    by_cases hpIn : p ∈ Ω
    · let a := ρ p / 2
      let b := Metric.infDist p Ωᶜ + 1
      have ha : 0 < a := by dsimp [a]; linarith [hPos hpIn]
      have hb : 0 < b := by dsimp [b]; linarith [Metric.infDist_nonneg (x := p) (s := Ωᶜ)]
      refine ⟨b / a, div_pos hb ha, ?_⟩
      filter_upwards [(isOpen_lt continuous_const hρ.continuous).mem_nhds
        (show a < ρ p by dsimp [a]; linarith [hPos hpIn]),
        (isOpen_lt (Metric.continuous_infDist_pt Ωᶜ) continuous_const).mem_nhds
        (show Metric.infDist p Ωᶜ < b by dsimp [b]; linarith)] with x hxρ hxd _
      have hba : (b / a) * a = b := div_mul_cancel₀ _ ha.ne'
      calc
        _ ≤ b := hxd.le
        _ = (b / a) * a := hba.symm
        _ ≤ _ := mul_le_mul_of_nonneg_left hxρ.le (div_nonneg hb.le ha.le)
    · have hpFront : p ∈ frontier Ω := by
        rw [hOpen.frontier_eq]
        exact ⟨hp, hpIn⟩
      have hVec : ∃ v : E, fderiv ℝ ρ p v ≠ 0 := by
        by_contra! h
        apply hRegular p hpFront
        ext v
        exact h v
      obtain ⟨v, hv⟩ := hVec
      obtain ⟨w, hw⟩ : ∃ w : E, fderiv ℝ ρ p w < 0 := by
        by_cases hvlt : fderiv ℝ ρ p v < 0
        · exact ⟨v, hvlt⟩
        · exact ⟨-v, by rw [map_neg]; exact neg_neg_iff_pos.mpr (lt_of_le_of_ne (le_of_not_gt hvlt) hv.symm)⟩
      let c := -(fderiv ℝ ρ p w) / 2
      have hc : 0 < c := by dsimp [c]; linarith
      have hCont : Continuous (fun x => fderiv ℝ ρ x w) :=
        (hρ.continuous_fderiv (by norm_num)).clm_apply continuous_const
      have hN : {x | fderiv ℝ ρ x w < -c} ∈ 𝓝 p :=
        (isOpen_lt hCont continuous_const).mem_nhds (show fderiv ℝ ρ p w < -c by
          dsimp [c]
          linarith)
      obtain ⟨δ, hδ, hBall⟩ := Metric.mem_nhds_iff.mp hN
      refine ⟨2 * (‖w‖ + 1) / c, by positivity, ?_⟩
      filter_upwards [Metric.ball_mem_nhds p (show 0 < δ / 2 by positivity)] with x hx hxΩ
      exact infDist_compl_le_mul_of_deriv_le hDiff hΩ hOpen hpIn hxΩ hx hc
        (fun z hz => (hBall hz).le)
  let U (n : ℕ) := interior {x | x ∈ Ω → Metric.infDist x Ωᶜ ≤ ((n : ℝ) + 1) * ρ x}
  have hMono : Monotone U := by
    intro a b hab
    apply interior_mono
    intro x hx hxΩ
    exact (hx hxΩ).trans (mul_le_mul_of_nonneg_right (by gcongr) (hPos hxΩ).le)
  have hCover : closure Ω ⊆ ⋃ n, U n := by
    intro p hp
    obtain ⟨C, _, hN⟩ := hLocal p hp
    obtain ⟨n, hn⟩ := exists_nat_ge C
    apply mem_iUnion.mpr
    refine ⟨n, mem_interior_iff_mem_nhds.mpr ?_⟩
    filter_upwards [hN] with x hx hxΩ
    exact (hx hxΩ).trans
      (mul_le_mul_of_nonneg_right (by linarith) (hPos hxΩ).le)
  obtain ⟨n, hn⟩ := hCompact.elim_directed_cover U (fun _ => isOpen_interior) hCover hMono.directed_le
  refine ⟨(n : ℝ) + 1, by positivity, fun x hx => ?_⟩
  exact interior_subset (hn (subset_closure hx)) hx

end InverseScattering
