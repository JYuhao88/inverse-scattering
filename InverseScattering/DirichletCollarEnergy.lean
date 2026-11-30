module

public import InverseScattering.ShellMatching
public import Mathlib.MeasureTheory.Measure.Continuity
public import Mathlib.MeasureTheory.Integral.Lebesgue.Basic
public import Mathlib.Analysis.Calculus.MeanValue

/-! # Energy convergence for boundary cutoffs -/

@[expose] public noncomputable section

open Filter Set MeasureTheory Topology
open scoped ENNReal NNReal

set_option autoImplicit false

namespace InverseScattering

/-- A positive sequence of collar widths tending to zero. -/
def dirichletCollarWidth (n : ℕ) : ℝ := 1 / ((n : ℝ) + 1)

/-- The interior collar, measured by distance to the closed complement. -/
def dirichletCollar {X : Type*} [MetricSpace X] (Ω : Set X) (n : ℕ) : Set X :=
  Ω ∩ {x | Metric.infDist x Ωᶜ ≤ dirichletCollarWidth n}

private theorem dirichletCollarWidth_pos (n : ℕ) : 0 < dirichletCollarWidth n := by
  unfold dirichletCollarWidth
  positivity

/-- No boundary-measure or collar-coordinate result is needed to make the interior collar small. -/
theorem tendsto_measure_dirichletCollar {X : Type*} [MetricSpace X] [MeasurableSpace X]
    [BorelSpace X] {μ : Measure X} {Ω : Set X} (hOpen : IsOpen Ω)
    (hComp : Ωᶜ.Nonempty) (hFinite : μ Ω ≠ ⊤) :
    Tendsto (fun n => μ (dirichletCollar Ω n)) atTop (𝓝 0) := by
  have hMeas (n : ℕ) : MeasurableSet (dirichletCollar Ω n) :=
    hOpen.measurableSet.inter
      (isClosed_le (Metric.continuous_infDist_pt _) continuous_const).measurableSet
  have hAnti : Antitone (dirichletCollar Ω) := by
    intro m n hmn x hx
    refine ⟨hx.1, ?_⟩
    change Metric.infDist x Ωᶜ ≤ dirichletCollarWidth m
    exact le_trans (show Metric.infDist x Ωᶜ ≤ dirichletCollarWidth n from hx.2)
      (show dirichletCollarWidth n ≤ dirichletCollarWidth m from by
        unfold dirichletCollarWidth
        exact one_div_le_one_div_of_le (by positivity) (by gcongr))
  have hEmpty : (⋂ n, dirichletCollar Ω n) = ∅ := by
    apply eq_empty_iff_forall_notMem.mpr
    intro x hx
    have hAll := mem_iInter.mp hx
    have hp : 0 < Metric.infDist x Ωᶜ :=
      (hOpen.isClosed_compl.notMem_iff_infDist_pos hComp).mp (by simpa using (hAll 0).1)
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt hp
    exact (not_lt_of_ge (hAll n).2) hn
  simpa [Function.comp_def, hEmpty] using
    (tendsto_measure_iInter_atTop (μ := μ) (fun n => (hMeas n).nullMeasurableSet) hAnti
      ⟨0, ne_top_of_le_ne_top hFinite (measure_mono inter_subset_left)⟩)

/-- Squared value and first-derivative error integrated against a restricted measure. -/
def dirichletCollarEnergy {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [MeasurableSpace E] [NormedAddCommGroup F] [NormedSpace ℝ F]
    (μ : Measure E) (Ω : Set E) (v : E → F) : ℝ≥0∞ :=
  ∫⁻ x in Ω, ENNReal.ofReal (‖v x‖ ^ 2 + ‖fderiv ℝ v x‖ ^ 2) ∂μ

/-- The product-rule term from the derivative of a cutoff is uniformly bounded by the
linear vanishing of the field, even as the cutoff derivative grows. -/
theorem dirichletCollarEnergy_le {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [MeasurableSpace E] [BorelSpace E] [NormedAddCommGroup F] [NormedSpace ℝ F]
    {μ : Measure E} {Ω : Set E} {u : E → F} {χ : E → ℝ} {C G M : ℝ}
    (n : ℕ) (hOpen : IsOpen Ω) (hC : 0 ≤ C) (hM : 0 ≤ M)
    (hu : ∀ x ∈ Ω, DifferentiableAt ℝ u x)
    (hχ : ∀ x ∈ Ω, DifferentiableAt ℝ χ x)
    (hRange : ∀ x ∈ Ω, χ x ∈ Icc 0 1)
    (hOne : ∀ x ∈ Ω, dirichletCollarWidth n < Metric.infDist x Ωᶜ → χ x = 1)
    (hValue : ∀ x ∈ dirichletCollar Ω n, ‖u x‖ ≤ C * Metric.infDist x Ωᶜ)
    (hGrad : ∀ x ∈ dirichletCollar Ω n, ‖fderiv ℝ u x‖ ≤ G)
    (hCut : ∀ x ∈ dirichletCollar Ω n, ‖fderiv ℝ χ x‖ ≤ M / dirichletCollarWidth n) :
    dirichletCollarEnergy μ Ω (fun x => (1 - χ x) • u x) ≤
      ENNReal.ofReal (C ^ 2 + (G + M * C) ^ 2) * μ (dirichletCollar Ω n) := by
  let v : E → F := fun x => (1 - χ x) • u x
  let B : ℝ≥0∞ := ENNReal.ofReal (C ^ 2 + (G + M * C) ^ 2)
  have hMeas : MeasurableSet (dirichletCollar Ω n) :=
    hOpen.measurableSet.inter
      (isClosed_le (Metric.continuous_infDist_pt _) continuous_const).measurableSet
  change (∫⁻ x in Ω, ENNReal.ofReal (‖v x‖ ^ 2 + ‖fderiv ℝ v x‖ ^ 2) ∂μ) ≤ _
  calc
    _ ≤ ∫⁻ x in Ω, (dirichletCollar Ω n).indicator (fun _ => B) x ∂μ := by
      refine setLIntegral_mono' hOpen.measurableSet ?_
      intro x hx
      by_cases hc : x ∈ dirichletCollar Ω n
      · rw [indicator_of_mem hc]
        have hw := dirichletCollarWidth_pos n
        have hwOne : dirichletCollarWidth n ≤ 1 := by
          unfold dirichletCollarWidth
          exact (div_le_iff₀ (by positivity)).2 (by simp)
        have hSub : ‖1 - χ x‖ ≤ 1 := by
          rw [Real.norm_eq_abs, abs_of_nonneg (sub_nonneg.mpr (hRange x hx).2)]
          linarith [(hRange x hx).1]
        have hV : ‖v x‖ ≤ C := calc
          _ = ‖1 - χ x‖ * ‖u x‖ := norm_smul _ _
          _ ≤ 1 * (C * dirichletCollarWidth n) := by
            exact mul_le_mul hSub ((hValue x hc).trans
              (mul_le_mul_of_nonneg_left hc.2 hC)) (norm_nonneg _) zero_le_one
          _ ≤ C := by simpa using (mul_le_mul_of_nonneg_left hwOne hC)
        have hDeriv : HasFDerivAt v
            ((1 - χ x) • fderiv ℝ u x + (-fderiv ℝ χ x).smulRight (u x)) x := by
          have hFactor : HasFDerivAt (fun y => 1 - χ y) (-fderiv ℝ χ x) x := by
            exact (hχ x hx).hasFDerivAt.const_sub (1 : ℝ)
          exact hFactor.smul (hu x hx).hasFDerivAt
        have hProduct : ‖fderiv ℝ χ x‖ * ‖u x‖ ≤ M * C := calc
          _ ≤ (M / dirichletCollarWidth n) * (C * dirichletCollarWidth n) :=
            mul_le_mul (hCut x hc) ((hValue x hc).trans
              (mul_le_mul_of_nonneg_left hc.2 hC)) (norm_nonneg _) (by positivity)
          _ = M * C := by field_simp
        have hDV : ‖fderiv ℝ v x‖ ≤ G + M * C := calc
          _ ≤ ‖(1 - χ x) • fderiv ℝ u x‖ +
              ‖(-fderiv ℝ χ x).smulRight (u x)‖ := by rw [hDeriv.fderiv]; exact norm_add_le _ _
          _ ≤ _ := by
            rw [norm_smul, ContinuousLinearMap.norm_smulRight_apply, norm_neg]
            have hFirst := mul_le_mul hSub (hGrad x hc) (norm_nonneg _) zero_le_one
            rw [one_mul] at hFirst
            exact add_le_add hFirst hProduct
        exact ENNReal.ofReal_le_ofReal
          (add_le_add (pow_le_pow_left₀ (norm_nonneg _) hV 2)
            (pow_le_pow_left₀ (norm_nonneg _) hDV 2))
      · have hOut : dirichletCollarWidth n < Metric.infDist x Ωᶜ := by
          exact lt_of_not_ge (fun h => hc ⟨hx, h⟩)
        have hLoc : v =ᶠ[𝓝 x] (0 : E → F) := by
          filter_upwards [hOpen.mem_nhds hx,
            (isOpen_lt continuous_const (Metric.continuous_infDist_pt Ωᶜ)).mem_nhds hOut]
            with y hy hyDist
          simp [v, hOne y hy hyDist]
        have hzero : v x = 0 := hLoc.eq_of_nhds
        have hDzero : fderiv ℝ v x = 0 := by simpa using hLoc.fderiv_eq (𝕜 := ℝ)
        simp [indicator_of_notMem hc, hzero, hDzero]
    _ = _ := by
      rw [lintegral_indicator hMeas, setLIntegral_const,
        Measure.restrict_apply hMeas,
        inter_eq_left.mpr (show dirichletCollar Ω n ⊆ Ω from fun _ hx => hx.1)]

/-- A finite-measure open domain has vanishing integrated cutoff energy under the
classical linear wall bound and inverse-width cutoff derivative bound. -/
theorem tendsto_dirichletCollarEnergy {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [MeasurableSpace E] [BorelSpace E] [NormedAddCommGroup F] [NormedSpace ℝ F]
    {μ : Measure E} {Ω : Set E} {u : E → F} {χ : ℕ → E → ℝ} {C G M : ℝ}
    (hOpen : IsOpen Ω) (hComp : Ωᶜ.Nonempty) (hFinite : μ Ω ≠ ⊤)
    (hC : 0 ≤ C) (hM : 0 ≤ M)
    (hu : ∀ x ∈ Ω, DifferentiableAt ℝ u x)
    (hχ : ∀ n x, x ∈ Ω → DifferentiableAt ℝ (χ n) x)
    (hRange : ∀ n x, x ∈ Ω → χ n x ∈ Icc 0 1)
    (hOne : ∀ n x, x ∈ Ω → dirichletCollarWidth n < Metric.infDist x Ωᶜ → χ n x = 1)
    (hValue : ∀ n x, x ∈ dirichletCollar Ω n → ‖u x‖ ≤ C * Metric.infDist x Ωᶜ)
    (hGrad : ∀ n x, x ∈ dirichletCollar Ω n → ‖fderiv ℝ u x‖ ≤ G)
    (hCut : ∀ n x, x ∈ dirichletCollar Ω n →
      ‖fderiv ℝ (χ n) x‖ ≤ M / dirichletCollarWidth n) :
    Tendsto (fun n => dirichletCollarEnergy μ Ω (fun x => (1 - χ n x) • u x)) atTop (𝓝 0) := by
  have hUpper := ENNReal.Tendsto.const_mul (tendsto_measure_dirichletCollar hOpen hComp hFinite)
    (a := ENNReal.ofReal (C ^ 2 + (G + M * C) ^ 2)) (by simp)
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds
    (by simpa using hUpper) (fun _ => bot_le) ?_
  intro n
  exact dirichletCollarEnergy_le n hOpen hC hM hu (hχ n) (hRange n) (hOne n)
    (hValue n) (hGrad n) (hCut n)

/-- A nearest complementary point is a zero of a classical mode. Thus a
gradient bound on the open domain implies linear vanishing at the wall. -/
theorem ClassicalDirichletMode.norm_le_mul_dist_compl {k : ℝ} {Ω : Set Space3}
    {u : Space3 → ℂ} {C : ℝ≥0} (hu : ClassicalDirichletMode k Ω u)
    (hOpen : IsOpen Ω) (hComp : Ωᶜ.Nonempty)
    (hGrad : ∀ x ∈ Ω, ‖fderiv ℝ u x‖ ≤ (C : ℝ))
    {x : Space3} (hx : x ∈ Ω) : ‖u x‖ ≤ C * Metric.infDist x Ωᶜ := by
  have hp : 0 < Metric.infDist x Ωᶜ :=
    (hOpen.isClosed_compl.notMem_iff_infDist_pos hComp).mp (by simpa)
  obtain ⟨y, hy, hdist⟩ := hOpen.isClosed_compl.exists_infDist_eq_dist hComp x
  let ball := Metric.ball x (Metric.infDist x Ωᶜ)
  have hBall : ball ⊆ Ω := Metric.ball_infDist_compl_subset
  have hyBall : y ∈ closure ball := by
    change y ∈ closure (Metric.ball x (Metric.infDist x Ωᶜ))
    rw [closure_ball x hp.ne', Metric.mem_closedBall, dist_comm, ← hdist]
  have hyClosure : y ∈ closure Ω := closure_mono hBall hyBall
  have hyFrontier : y ∈ frontier Ω := by
    rw [hOpen.frontier_eq]
    exact ⟨hyClosure, hy⟩
  have hzero : u y = 0 := hu.zeroBoundary hyFrontier
  have hLip : LipschitzOnWith C u ball :=
    (convex_ball x _).lipschitzOnWith_of_nnnorm_fderiv_le
      (fun z hz => (hu.equation z (hBall hz)).1.differentiableAt (by norm_num))
      (fun z hz => hGrad z (hBall hz))
  have hxBall : x ∈ ball := Metric.mem_ball_self hp
  rw [hdist]
  simpa [hzero, dist_eq_norm] using
    (LipschitzOnWith.closure (hu.continuousUpTo.mono (closure_mono hBall)) hLip).dist_le_mul
      x (subset_closure hxBall) y hyBall

/-- The classical shell mode supplies interior differentiability and zero
Dirichlet values. Wall regularity and the cutoff bounds are separate inputs. -/
theorem ClassicalDirichletMode.tendsto_collarEnergy {k : ℝ} {Ω : Set Space3}
    {u : Space3 → ℂ} {χ : ℕ → Space3 → ℝ} {G : ℝ≥0} {M : ℝ}
    (hu : ClassicalDirichletMode k Ω u) (hOpen : IsOpen Ω) (hComp : Ωᶜ.Nonempty)
    (hFinite : volume Ω ≠ ⊤) (hM : 0 ≤ M)
    (hχ : ∀ n x, x ∈ Ω → DifferentiableAt ℝ (χ n) x)
    (hRange : ∀ n x, x ∈ Ω → χ n x ∈ Icc 0 1)
    (hOne : ∀ n x, x ∈ Ω → dirichletCollarWidth n < Metric.infDist x Ωᶜ → χ n x = 1)
    (hGrad : ∀ x ∈ Ω, ‖fderiv ℝ u x‖ ≤ G)
    (hCut : ∀ n x, x ∈ dirichletCollar Ω n →
      ‖fderiv ℝ (χ n) x‖ ≤ M / dirichletCollarWidth n) :
    Tendsto (fun n => dirichletCollarEnergy volume Ω (fun x => (1 - χ n x) • u x))
      atTop (𝓝 0) :=
  tendsto_dirichletCollarEnergy hOpen hComp hFinite (by positivity) hM
    (fun x hx => (hu.equation x hx).1.differentiableAt (by norm_num)) hχ hRange hOne
    (fun _ _ hx => hu.norm_le_mul_dist_compl hOpen hComp hGrad hx.1)
    (fun _ x hx => hGrad x hx.1) hCut

end InverseScattering
