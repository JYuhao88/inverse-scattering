module

public import InverseScattering.DirichletEnergySpace
import Mathlib.Analysis.Calculus.BumpFunction.Convolution
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Topology.MetricSpace.Thickening

/-! # Compactly supported smoothing of classical Dirichlet tests -/

public noncomputable section

open Filter Function MeasureTheory Metric Set
open scoped ContDiff Convolution ENNReal Pointwise Topology

set_option autoImplicit false

namespace InverseScattering

/-- A compactly supported \(C^1\) test inside an open set can be approximated
uniformly with all of its coordinate derivatives by a compact smooth test
inside the same set. -/
theorem exists_smoothTest_uniform_C1 {Ω : Set Space3} {φ : Space3 → ℂ}
    (hΩ : IsOpen Ω) (hφ : ContDiff ℝ 1 φ) (hc : HasCompactSupport φ)
    (hΩφ : tsupport φ ⊆ Ω) {ε : ℝ} (hε : 0 < ε) :
    ∃ ψ : Space3 → ℂ, ContDiff ℝ ∞ ψ ∧ HasCompactSupport ψ ∧ tsupport ψ ⊆ Ω ∧
      (∀ x, dist (ψ x) (φ x) ≤ ε) ∧
      ∀ (i : Fin 3) x, dist (fderiv ℝ ψ x (EuclideanSpace.basisFun (Fin 3) ℝ i))
        (fderiv ℝ φ x (EuclideanSpace.basisFun (Fin 3) ℝ i)) ≤ ε := by
  let b := EuclideanSpace.basisFun (Fin 3) ℝ
  let D (i : Fin 3) (f : Space3 → ℂ) (x : Space3) := fderiv ℝ f x (b i)
  obtain ⟨r₀, hr₀, hrΩ⟩ := hc.isCompact.exists_cthickening_subset_open hΩ hΩφ
  obtain ⟨r₁, hr₁, hmod⟩ := Metric.uniformContinuous_iff.mp
    (hc.uniformContinuous_of_continuous hφ.continuous) ε hε
  obtain ⟨r₂, hr₂, hmodD⟩ := Metric.uniformContinuous_iff.mp
    ((hc.fderiv ℝ).uniformContinuous_of_continuous (hφ.continuous_fderiv one_ne_zero)) ε hε
  let r := min r₀ (min r₁ r₂)
  have hr : 0 < r := lt_min hr₀ (lt_min hr₁ hr₂)
  have hr0 : r ≤ r₀ := min_le_left _ _
  have hr1 : r ≤ r₁ := (min_le_right _ _).trans (min_le_left _ _)
  have hr2 : r ≤ r₂ := (min_le_right _ _).trans (min_le_right _ _)
  let bump : ContDiffBump (0 : Space3) := ⟨r / 2, r, half_pos hr, half_lt_self hr⟩
  let g := bump.normed (volume : Measure Space3)
  let L := ContinuousLinearMap.lsmul ℝ ℝ (E := ℂ)
  let ψ := g ⋆[L, volume] φ
  have hgc : HasCompactSupport g := bump.hasCompactSupport_normed
  have hgd : ContDiff ℝ ∞ g := bump.contDiff_normed
  have hg : LocallyIntegrable g (volume : Measure Space3) := hgd.continuous.locallyIntegrable
  have hψ : ContDiff ℝ ∞ ψ :=
    hgc.contDiff_convolution_left L hgd hφ.continuous.locallyIntegrable
  have hψc : HasCompactSupport ψ := hgc.convolution L hc
  have hψΩ : tsupport ψ ⊆ Ω := by
    refine (closure_minimal ?_ isClosed_cthickening).trans hrΩ
    refine (support_convolution_subset_swap L).trans ?_
    intro x hx
    rcases Set.mem_add.mp hx with ⟨y, hy, z, hz, rfl⟩
    have hball : z ∈ ball (0 : Space3) r := by
      simpa only [g, bump.support_normed_eq] using hz
    apply mem_cthickening_of_dist_le (y + z) y r₀ _ (subset_closure hy)
    exact (by simpa [dist_eq_norm] using (mem_ball.mp hball).le :
      dist (y + z) y ≤ r).trans hr0
  have hconv (i : Fin 3) (x : Space3) : D i ψ x = (g ⋆[L, volume] D i φ) x := by
    change fderiv ℝ (g ⋆[L, volume] φ) x (b i) = _
    rw [(hc.hasFDerivAt_convolution_right L hg hφ x).fderiv]
    exact convolution_precompR_apply L hg (hc.fderiv ℝ)
      (hφ.continuous_fderiv one_ne_zero) x (b i)
  refine ⟨ψ, hψ, hψc, hψΩ, ?_, ?_⟩
  · intro x
    exact bump.dist_normed_convolution_le hφ.continuous.aestronglyMeasurable
      (fun _ hy => (hmod (mem_ball.mp hy |>.trans_le hr1)).le)
  · intro i x
    change dist (D i ψ x) (D i φ x) ≤ ε
    rw [hconv]
    apply bump.dist_normed_convolution_le
      ((hφ.continuous_fderiv one_ne_zero).clm_apply continuous_const).aestronglyMeasurable
    intro y hy
    have hd := hmodD (mem_ball.mp hy |>.trans_le hr2)
    rw [dist_eq_norm] at hd ⊢
    change ‖(fderiv ℝ φ y - fderiv ℝ φ x) (b i)‖ ≤ ε
    have hle : ‖(fderiv ℝ φ y - fderiv ℝ φ x) (b i)‖ ≤
        ‖fderiv ℝ φ y - fderiv ℝ φ x‖ := by
      simpa [b.norm_eq_one i] using (fderiv ℝ φ y - fderiv ℝ φ x).le_opNorm (b i)
    exact hle.trans hd.le

private theorem tendsto_shellL2_of_uniform_error {Ω : Set Space3}
    [IsFiniteMeasure (volume.restrict Ω)] {A : ℕ → ShellL2 Ω} {V : ShellL2 Ω}
    {ε : ℕ → ℝ} (hε : Tendsto ε atTop (𝓝 0))
    (h : ∀ n, ∀ᵐ x ∂volume.restrict Ω, ‖(A n : Space3 → ℂ) x - V x‖ ≤ ε n) :
    Tendsto A atTop (𝓝 V) := by
  let μ : Measure Space3 := volume.restrict Ω
  let C : ℝ≥0∞ := μ univ ^ (2 : ℝ≥0∞).toReal⁻¹
  have hC : C ≠ ⊤ :=
    ENNReal.rpow_ne_top_of_nonneg (inv_nonneg.mpr ENNReal.toReal_nonneg) (measure_ne_top μ _)
  have hbound (n : ℕ) : ‖A n - V‖ₑ ≤ C * ENNReal.ofReal (ε n) := by
    rw [Lp.enorm_def]
    refine eLpNorm_le_of_ae_bound (Lp.aestronglyMeasurable (A n - V)) ?_
    filter_upwards [Lp.coeFn_sub (A n) V, h n] with x hx hxe
    rw [hx, Pi.sub_apply]
    exact hxe
  have hmax : Tendsto (fun n => C * ENNReal.ofReal (ε n)) atTop (𝓝 0) := by
    simpa using ENNReal.Tendsto.const_mul (ENNReal.tendsto_ofReal hε) (Or.inr hC)
  have hlim : Tendsto (fun n => ‖A n - V‖ₑ) atTop (𝓝 0) :=
    tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds hmax
      (fun _ => bot_le) hbound
  apply tendsto_iff_norm_sub_tendsto_zero.mpr
  simpa only [Function.comp_def, toReal_enorm, ENNReal.toReal_zero]
    using (ENNReal.tendsto_toReal ENNReal.zero_ne_top).comp hlim

/-- The graph of an interior compact \(C^1\) test lies in the closure of the
graphs of compact smooth tests for the domain's value and gradient \(L^2\) spaces. -/
theorem mem_dirichletEnergyGraphs_of_C1 {Ω : Set Space3} [IsFiniteMeasure (volume.restrict Ω)]
    {φ : Space3 → ℂ} {V : ShellEnergyData Ω}
    (hΩ : IsOpen Ω) (hφ : ContDiff ℝ 1 φ) (hc : HasCompactSupport φ)
    (hΩφ : tsupport φ ⊆ Ω) (hV : RepresentsShellEnergy V φ) :
    V ∈ dirichletEnergyGraphs Ω := by
  let ε (n : ℕ) : ℝ := ((↑(n + 1) : ℝ))⁻¹
  have hε (n : ℕ) : 0 < ε n := by dsimp [ε]; positivity
  have hlim : Tendsto ε atTop (𝓝 0) :=
    tendsto_inv_atTop_nhds_zero_nat.comp (tendsto_add_atTop_nat 1)
  choose ψ hψ hψc hψΩ hval hpartial using
    fun n => exists_smoothTest_uniform_C1 hΩ hφ hc hΩφ (hε n)
  choose A hAmem hA using fun n => exists_dirichletTestGraph (hψ n) (hψc n) (hψΩ n)
  have hv : Tendsto (fun n => (A n).1) atTop (𝓝 V.1) := by
    apply tendsto_shellL2_of_uniform_error hlim
    intro n
    filter_upwards [(hA n).value, hV.value] with x hAx hVx
    simpa only [hAx, hVx, ← dist_eq_norm] using hval n x
  have hd : Tendsto (fun n => (A n).2) atTop (𝓝 V.2) := tendsto_pi_nhds.mpr fun i => by
    apply tendsto_shellL2_of_uniform_error hlim
    intro n
    filter_upwards [(hA n).partial i, hV.partial i] with x hAx hVx
    simpa only [hAx, hVx, ← dist_eq_norm] using hpartial n i x
  rw [dirichletEnergyGraphs]
  exact mem_closure_of_tendsto (hv.prodMk_nhds hd) (Eventually.of_forall hAmem)

end InverseScattering
