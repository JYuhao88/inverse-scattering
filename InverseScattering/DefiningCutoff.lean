module

public import InverseScattering.DirichletCollarEnergy
public import Mathlib.Analysis.SpecialFunctions.SmoothTransition
public import Mathlib.Analysis.Calculus.FDeriv.Mul
public import Mathlib.Topology.MetricSpace.HausdorffDistance
public import Mathlib.Topology.Algebra.Support

/-! # Smooth compact cutoffs from a smooth defining function -/

@[expose] public noncomputable section

open Filter Set MeasureTheory Topology
open scoped ContDiff NNReal

set_option autoImplicit false

namespace InverseScattering

variable {E F : Type*}

/-- The fixed smooth scalar transition rescaled to the band from ε/2 to ε. -/
def definingCutoff (ρ : E → ℝ) (ε : ℝ) (x : E) : ℝ :=
  Real.smoothTransition ((2 / ε) * ρ x - 1)

theorem definingCutoff_range (ρ : E → ℝ) (ε : ℝ) (x : E) :
    definingCutoff ρ ε x ∈ Icc 0 1 :=
  ⟨Real.smoothTransition.nonneg _, Real.smoothTransition.le_one _⟩

theorem definingCutoff_zero {ρ : E → ℝ} {ε : ℝ} (hε : 0 < ε) {x : E}
    (hx : ρ x ≤ ε / 2) : definingCutoff ρ ε x = 0 := by
  apply Real.smoothTransition.zero_of_nonpos
  have h := mul_le_mul_of_nonneg_left hx (show 0 ≤ 2 / ε by positivity)
  have heq : (2 / ε) * (ε / 2) = 1 := by field_simp
  linarith

theorem definingCutoff_one {ρ : E → ℝ} {ε : ℝ} (hε : 0 < ε) {x : E}
    (hx : ε ≤ ρ x) : definingCutoff ρ ε x = 1 := by
  apply Real.smoothTransition.one_of_one_le
  have h := mul_le_mul_of_nonneg_left hx (show 0 ≤ 2 / ε by positivity)
  have heq : (2 / ε) * ε = 2 := by field_simp
  linarith

/-- If the defining function dominates interior distance, the cutoff equals
one away from the actual distance collar. -/
theorem definingCutoff_one_of_infDist [MetricSpace E] {ρ : E → ℝ} {Ω : Set E} {ε : ℝ}
    (hε : 0 < ε) {x : E} (hρ : Metric.infDist x Ωᶜ ≤ ρ x)
    (hx : ε ≤ Metric.infDist x Ωᶜ) : definingCutoff ρ ε x = 1 :=
  definingCutoff_one hε (hx.trans hρ)

variable [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F]

theorem contDiff_definingCutoff {ρ : E → ℝ} (hρ : ContDiff ℝ ∞ ρ) (ε : ℝ) :
    ContDiff ℝ ∞ (definingCutoff ρ ε) := by
  unfold definingCutoff
  exact Real.smoothTransition.contDiff.comp
    ((contDiff_const.mul hρ).sub contDiff_const)

private theorem exists_smoothTransition_fderiv_bound :
    ∃ B : ℝ, 0 ≤ B ∧ ∀ t, ‖fderiv ℝ Real.smoothTransition t‖ ≤ B := by
  have hCont : Continuous (fun t => ‖fderiv ℝ Real.smoothTransition t‖) :=
    ((Real.smoothTransition.contDiff (n := 1)).continuous_fderiv (by norm_num)).norm
  obtain ⟨B, hB⟩ := isCompact_Icc.bddAbove_image
    (K := Icc (0 : ℝ) 1) hCont.continuousOn
  refine ⟨max B 0, le_max_right _ _, fun t => ?_⟩
  by_cases ht : t ∈ Icc (0 : ℝ) 1
  · exact (hB (mem_image_of_mem _ ht)).trans (le_max_left _ _)
  · by_cases h0 : t < 0
    · have eq : Real.smoothTransition =ᶠ[𝓝 t] (fun _ : ℝ => 0) := by
        filter_upwards [gt_mem_nhds h0] with s hs
        exact Real.smoothTransition.zero_of_nonpos hs.le
      rw [eq.fderiv_eq (𝕜 := ℝ), fderiv_fun_const, Pi.zero_apply, norm_zero]
      exact le_max_right _ _
    · have h1 : 1 < t := lt_of_not_ge (fun h => ht ⟨le_of_not_gt h0, h⟩)
      have eq : Real.smoothTransition =ᶠ[𝓝 t] (fun _ : ℝ => 1) := by
        filter_upwards [lt_mem_nhds h1] with s hs
        exact Real.smoothTransition.one_of_one_le hs.le
      rw [eq.fderiv_eq (𝕜 := ℝ), fderiv_fun_const, Pi.zero_apply, norm_zero]
      exact le_max_right _ _

/-- One constant controls the first derivative as the transition is rescaled. -/
theorem exists_definingCutoff_fderiv_bound {ρ : E → ℝ} {A : ℝ} {Ω : Set E}
    (hρ : ContDiff ℝ ∞ ρ) (hA : 0 ≤ A) (hd : ∀ x ∈ Ω, ‖fderiv ℝ ρ x‖ ≤ A) :
    ∃ M : ℝ, 0 ≤ M ∧
      ∀ ε > 0, ∀ x ∈ Ω, ‖fderiv ℝ (definingCutoff ρ ε) x‖ ≤ M / ε := by
  obtain ⟨B, hB, hBound⟩ := exists_smoothTransition_fderiv_bound
  refine ⟨2 * B * A, by positivity, fun ε hε x hx => ?_⟩
  let a : ℝ := 2 / ε
  have ha : 0 ≤ a := by dsimp [a]; positivity
  have hi : HasFDerivAt (fun y => a * ρ y - 1) (a • fderiv ℝ ρ x) x := by
    simpa only [Pi.smul_apply, smul_eq_mul] using
      (((hρ.differentiable (by simp)) x).hasFDerivAt.const_smul a).sub_const (1 : ℝ)
  have ho := ((Real.smoothTransition.contDiff (n := 1)).differentiable (by norm_num)
    (a * ρ x - 1)).hasFDerivAt
  have hFormula : HasFDerivAt (definingCutoff ρ ε)
      ((fderiv ℝ Real.smoothTransition (a * ρ x - 1)).comp (a • fderiv ℝ ρ x)) x :=
    ho.comp x hi
  calc
    _ ≤ ‖fderiv ℝ Real.smoothTransition (a * ρ x - 1)‖ * ‖a • fderiv ℝ ρ x‖ := by
      rw [hFormula.fderiv]
      exact ContinuousLinearMap.opNorm_comp_le _ _
    _ ≤ B * (a * A) := by
      rw [norm_smul, Real.norm_eq_abs, abs_of_nonneg ha]
      exact mul_le_mul (hBound _) (mul_le_mul_of_nonneg_left (hd x hx) ha)
        (mul_nonneg ha (norm_nonneg _)) hB
    _ = _ := by dsimp [a]; ring

/-- Multiplication by the cutoff produces a globally smooth compact test from
a field smooth only on the domain. No extension of the derivative of the field
across the wall is assumed. -/
theorem definingCutoff_smul_isTest_of_le {ρ : E → ℝ} {Ω : Set E} {u : E → F} {ε : ℝ}
    {j : WithTop ENat} (hj : j ≤ ∞)
    (hρ : ContDiff ℝ ∞ ρ) (hΩ : Ω = {x | 0 < ρ x}) (hCompact : IsCompact (closure Ω))
    (hu : ContDiffOn ℝ j u Ω) (hε : 0 < ε) :
    ContDiff ℝ j (fun x => definingCutoff ρ ε x • u x) ∧
      HasCompactSupport (fun x => definingCutoff ρ ε x • u x) ∧
      tsupport (fun x => definingCutoff ρ ε x • u x) ⊆ Ω := by
  let v : E → F := fun x => definingCutoff ρ ε x • u x
  have hOpen : IsOpen Ω := by rw [hΩ]; exact isOpen_lt continuous_const hρ.continuous
  have hSupport : tsupport v ⊆ {x | ε / 2 ≤ ρ x} := by
    apply closure_minimal _ (isClosed_le continuous_const hρ.continuous)
    intro x hx
    by_contra hn
    have hz := definingCutoff_zero hε (not_le.mp hn).le
    exact hx (by simp [v, hz])
  have hInside : tsupport v ⊆ Ω := by
    intro x hx
    rw [hΩ]
    exact lt_of_lt_of_le (by positivity : 0 < ε / 2) (hSupport hx)
  have hSmooth : ContDiff ℝ j v := by
    rw [contDiff_iff_contDiffAt]
    intro x
    by_cases hx : x ∈ Ω
    · exact ((contDiff_definingCutoff hρ ε).of_le hj).contDiffAt.smul
        (hu.contDiffAt (hOpen.mem_nhds hx))
    · have hlt : ρ x < ε / 2 := by
        have hn : ¬ 0 < ρ x := by simpa [hΩ] using hx
        exact lt_of_le_of_lt (le_of_not_gt hn) (by positivity)
      have eq : v =ᶠ[𝓝 x] (fun _ : E => (0 : F)) := by
        filter_upwards [(isOpen_lt hρ.continuous continuous_const).mem_nhds hlt] with y hy
        simp [v, definingCutoff_zero hε (le_of_lt hy)]
      exact contDiffAt_const.congr_of_eventuallyEq eq
  exact ⟨hSmooth, hCompact.of_isClosed_subset isClosed_closure (hInside.trans subset_closure),
    hInside⟩

/-- The smooth cutoff preserves infinite differentiability inside the domain. -/
theorem definingCutoff_smul_isTest {ρ : E → ℝ} {Ω : Set E} {u : E → F} {ε : ℝ}
    (hρ : ContDiff ℝ ∞ ρ) (hΩ : Ω = {x | 0 < ρ x}) (hCompact : IsCompact (closure Ω))
    (hu : ContDiffOn ℝ ∞ u Ω) (hε : 0 < ε) :
    ContDiff ℝ ∞ (fun x => definingCutoff ρ ε x • u x) ∧
      HasCompactSupport (fun x => definingCutoff ρ ε x • u x) ∧
      tsupport (fun x => definingCutoff ρ ε x • u x) ⊆ Ω :=
  definingCutoff_smul_isTest_of_le le_rfl hρ hΩ hCompact hu hε

/-- No interior smoothness hypothesis is needed to get compactly supported
C¹ tests from the classical Dirichlet mode. -/
theorem ClassicalDirichletMode.definingCutoff_smul_isC1Test {k : ℝ} {Ω : Set Space3}
    {u : Space3 → ℂ} {ρ : Space3 → ℝ} {ε : ℝ}
    (hu : ClassicalDirichletMode k Ω u) (hρ : ContDiff ℝ ∞ ρ)
    (hΩ : Ω = {x | 0 < ρ x}) (hCompact : IsCompact (closure Ω)) (hε : 0 < ε) :
    ContDiff ℝ 1 (fun x => definingCutoff ρ ε x • u x) ∧
      HasCompactSupport (fun x => definingCutoff ρ ε x • u x) ∧
      tsupport (fun x => definingCutoff ρ ε x • u x) ⊆ Ω := by
  refine definingCutoff_smul_isTest_of_le (by simp) hρ hΩ hCompact ?_ hε
  intro x hx
  exact ((hu.equation x hx).1.of_le (by norm_num)).contDiffWithinAt

/-- The smooth defining-function cutoffs give the vanishing energy error for a classical mode. -/
theorem ClassicalDirichletMode.tendsto_definingCutoffEnergy {k : ℝ} {Ω : Set Space3}
    {u : Space3 → ℂ} {ρ : Space3 → ℝ} {G : ℝ≥0} {A : ℝ}
    (hu : ClassicalDirichletMode k Ω u) (hOpen : IsOpen Ω) (hComp : Ωᶜ.Nonempty)
    (hFinite : volume Ω ≠ ⊤) (hρ : ContDiff ℝ ∞ ρ)
    (hDist : ∀ x ∈ Ω, Metric.infDist x Ωᶜ ≤ ρ x)
    (hA : 0 ≤ A) (hDρ : ∀ x ∈ Ω, ‖fderiv ℝ ρ x‖ ≤ A)
    (hDu : ∀ x ∈ Ω, ‖fderiv ℝ u x‖ ≤ G) :
    Tendsto (fun n => dirichletCollarEnergy volume Ω
      (fun x => (1 - definingCutoff ρ (dirichletCollarWidth n) x) • u x)) atTop (𝓝 0) := by
  obtain ⟨M, hM, hBound⟩ := exists_definingCutoff_fderiv_bound hρ hA hDρ
  have hWidth (n : ℕ) : 0 < dirichletCollarWidth n := by
    unfold dirichletCollarWidth
    positivity
  refine hu.tendsto_collarEnergy hOpen hComp hFinite hM ?_ ?_ ?_ hDu ?_
  · intro n x _
    exact (contDiff_definingCutoff hρ (dirichletCollarWidth n)).differentiable (by simp) x
  · intro n x _
    exact definingCutoff_range ρ (dirichletCollarWidth n) x
  · intro n x hx hlt
    exact definingCutoff_one_of_infDist (hWidth n) (hDist x hx) hlt.le
  · intro n x hx
    exact hBound _ (hWidth n) x hx.1

end InverseScattering
