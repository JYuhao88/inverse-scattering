module

public import InverseScattering.DirichletEnergySpace
public import InverseScattering.DirichletCollarEnergy

/-! # From integrated collar energy to convergence of the actual L² graphs -/

public noncomputable section

open Set MeasureTheory Filter Topology
open scoped ENNReal NNReal

set_option autoImplicit false

namespace InverseScattering

/-- The energy estimates apply with either orientation of the error. -/
theorem dirichletCollarEnergy_sub_comm {Ω : Set Space3} (u w : Space3 → ℂ) :
    dirichletCollarEnergy volume Ω (fun x => u x - w x) =
      dirichletCollarEnergy volume Ω (fun x => w x - u x) := by
  have h : (fun x => u x - w x) = -(fun x => w x - u x) := by
    funext x
    simp only [Pi.neg_apply, neg_sub]
  rw [h]
  unfold dirichletCollarEnergy
  simp only [Pi.neg_apply, norm_neg, fderiv_neg]

private theorem shellL2_enorm_le_integral_rpow {Ω : Set Space3}
    (V : ShellL2 Ω) {B : Space3 → ℝ≥0∞}
    (h : ∀ᵐ x ∂volume.restrict Ω, ENNReal.ofReal (‖V x‖ ^ 2) ≤ B x) :
    ‖V‖ₑ ≤ (∫⁻ x in Ω, B x) ^ (1 / 2 : ℝ) := by
  rw [Lp.enorm_def, eLpNorm_eq_lintegral_rpow_enorm_toReal (by norm_num) (by norm_num)
    (Lp.aestronglyMeasurable V)]
  have htwo : (2 : ℝ≥0∞).toReal = 2 := by norm_num
  rw [htwo]
  apply ENNReal.rpow_le_rpow _ (by positivity)
  apply lintegral_mono_ae
  filter_upwards [h] with x hx
  simpa only [ENNReal.ofReal_pow (norm_nonneg _), ofReal_norm, ENNReal.rpow_two] using hx

/-- Squared collar energy controls the value error in restricted L². -/
theorem shellEnergy_value_enorm_sub_le {Ω : Set Space3} {U W : ShellEnergyData Ω}
    {u w : Space3 → ℂ} (hU : RepresentsShellEnergy U u)
    (hW : RepresentsShellEnergy W w) :
    ‖W.1 - U.1‖ₑ ≤
      dirichletCollarEnergy volume Ω (fun x => w x - u x) ^ (1 / 2 : ℝ) := by
  apply shellL2_enorm_le_integral_rpow
  filter_upwards [Lp.coeFn_sub W.1 U.1, hW.value, hU.value] with x hsub hw hu
  rw [hsub, Pi.sub_apply, hw, hu]
  exact ENNReal.ofReal_le_ofReal (le_add_of_nonneg_right (sq_nonneg _))

/-- Each derivative error is also controlled by the collar energy, using the
classical derivative of the difference and the unit coordinate vector. -/
theorem shellEnergy_partial_enorm_sub_le {Ω : Set Space3} {U W : ShellEnergyData Ω}
    {u w : Space3 → ℂ} (hΩ : MeasurableSet Ω)
    (hU : RepresentsShellEnergy U u) (hW : RepresentsShellEnergy W w)
    (hu : ∀ x ∈ Ω, DifferentiableAt ℝ u x)
    (hw : ∀ x ∈ Ω, DifferentiableAt ℝ w x) (i : Fin 3) :
    ‖W.2 i - U.2 i‖ₑ ≤
      dirichletCollarEnergy volume Ω (fun x => w x - u x) ^ (1 / 2 : ℝ) := by
  apply shellL2_enorm_le_integral_rpow
  let v : Space3 → ℂ := fun x => w x - u x
  let e := EuclideanSpace.basisFun (Fin 3) ℝ i
  have he : ‖e‖ = 1 := (EuclideanSpace.basisFun (Fin 3) ℝ).norm_eq_one i
  filter_upwards [Lp.coeFn_sub (W.2 i) (U.2 i), hW.partial i, hU.partial i,
    ae_restrict_mem hΩ (μ := (volume : Measure Space3))] with x hsub hwx hux hx
  have hderiv : fderiv ℝ v x = fderiv ℝ w x - fderiv ℝ u x :=
    fderiv_sub (hw x hx) (hu x hx)
  have hnorm : ‖fderiv ℝ v x e‖ ≤ ‖fderiv ℝ v x‖ := by
    simpa only [he, mul_one] using (fderiv ℝ v x).le_opNorm e
  have hsquare : ‖fderiv ℝ v x e‖ ^ 2 ≤ ‖fderiv ℝ v x‖ ^ 2 :=
    pow_le_pow_left₀ (norm_nonneg _) hnorm 2
  rw [hsub, Pi.sub_apply, hwx, hux]
  change ENNReal.ofReal (‖fderiv ℝ w x e - fderiv ℝ u x e‖ ^ 2) ≤ _
  rw [← sub_apply, ← hderiv]
  exact ENNReal.ofReal_le_ofReal (hsquare.trans (le_add_of_nonneg_left (sq_nonneg _)))

private theorem tendsto_shellL2_of_enorm_sub_le {Ω : Set Space3} {U : ShellL2 Ω}
    {W : ℕ → ShellL2 Ω} {E : ℕ → ℝ≥0∞}
    (hE : Tendsto E atTop (𝓝 0)) (hbound : ∀ n, ‖W n - U‖ₑ ≤ E n ^ (1 / 2 : ℝ)) :
    Tendsto W atTop (𝓝 U) := by
  have hpow : Tendsto (fun n => E n ^ (1 / 2 : ℝ)) atTop (𝓝 0) := by
    simpa only [Function.comp_def, ENNReal.zero_rpow_of_pos (by norm_num : 0 < (1 / 2 : ℝ))]
      using (ENNReal.continuous_rpow_const (y := (1 / 2 : ℝ)).tendsto (0 : ℝ≥0∞)).comp hE
  have h : Tendsto (fun n => ‖W n - U‖ₑ) atTop (𝓝 0) :=
    tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds hpow
      (fun _ => bot_le) hbound
  apply tendsto_iff_norm_sub_tendsto_zero.mpr
  simpa only [Function.comp_def, toReal_enorm, ENNReal.toReal_zero]
    using (ENNReal.tendsto_toReal ENNReal.zero_ne_top).comp h

/-- Vanishing integrated collar energy for classical differences implies actual
convergence of the value and all three first derivative L² components. -/
theorem tendsto_shellEnergyData_of_collarEnergy_zero {Ω : Set Space3}
    {U : ShellEnergyData Ω} {W : ℕ → ShellEnergyData Ω}
    {u : Space3 → ℂ} {w : ℕ → Space3 → ℂ}
    (hΩ : MeasurableSet Ω)
    (hU : RepresentsShellEnergy U u) (hW : ∀ n, RepresentsShellEnergy (W n) (w n))
    (hu : ∀ x ∈ Ω, DifferentiableAt ℝ u x)
    (hw : ∀ n x, x ∈ Ω → DifferentiableAt ℝ (w n) x)
    (hE : Tendsto (fun n => dirichletCollarEnergy volume Ω (fun x => w n x - u x))
      atTop (𝓝 0)) : Tendsto W atTop (𝓝 U) := by
  have hv : Tendsto (fun n => (W n).1) atTop (𝓝 U.1) :=
    tendsto_shellL2_of_enorm_sub_le hE (fun n => shellEnergy_value_enorm_sub_le hU (hW n))
  have hp : Tendsto (fun n => (W n).2) atTop (𝓝 U.2) := tendsto_pi_nhds.mpr fun i =>
    tendsto_shellL2_of_enorm_sub_le hE
      (fun n => shellEnergy_partial_enorm_sub_le hΩ hU (hW n) hu (hw n) i)
  exact hv.prodMk_nhds hp

/-- The classical shell mode gives a variational mode using smooth compactly
supported products with collar cutoffs. The graph representatives, convergence,
and weak Helmholtz identity are obtained from the preceding lemmas. -/
theorem ClassicalDirichletMode.exists_variational_of_cutoffs {k : ℝ} {Ω : Set Space3}
    {u : Space3 → ℂ} {χ : ℕ → Space3 → ℝ} {G : ℝ≥0} {M : ℝ}
    (hu : ClassicalDirichletMode k Ω u) (hΩ : IsOpen Ω)
    (hBounded : Bornology.IsBounded Ω) (hComp : Ωᶜ.Nonempty) (hM : 0 ≤ M)
    (hGrad : ∀ x ∈ Ω, ‖fderiv ℝ u x‖ ≤ (G : ℝ))
    (hχ : ∀ n x, x ∈ Ω → DifferentiableAt ℝ (χ n) x)
    (hRange : ∀ n x, x ∈ Ω → χ n x ∈ Icc 0 1)
    (hOne : ∀ n x, x ∈ Ω → dirichletCollarWidth n < Metric.infDist x Ωᶜ → χ n x = 1)
    (hCut : ∀ n x, x ∈ dirichletCollar Ω n →
      ‖fderiv ℝ (χ n) x‖ ≤ M / dirichletCollarWidth n)
    (hSmooth : ∀ n, ContDiff ℝ (↑(⊤ : ℕ∞) : WithTop ℕ∞) (fun x => χ n x • u x))
    (hCompact : ∀ n, HasCompactSupport (fun x => χ n x • u x))
    (hSupport : ∀ n, tsupport (fun x => χ n x • u x) ⊆ Ω) :
    ∃ U : ShellEnergyData Ω, RepresentsShellEnergy U u ∧ VariationalShellMode k Ω U := by
  obtain ⟨U, hU⟩ :=
    hu.exists_energyData_of_gradient_bound hΩ hBounded.isCompact_closure hGrad
  let w (n : ℕ) (x : Space3) := χ n x • u x
  have htest : ∀ n, ∃ V ∈ dirichletTestGraphs Ω, RepresentsShellEnergy V (w n) :=
    fun n => exists_dirichletTestGraph (hSmooth n) (hCompact n) (hSupport n)
  choose W hWmem hW using htest
  have hFinite : volume Ω ≠ ⊤ := hBounded.measure_lt_top.ne
  have hCutLimit := hu.tendsto_collarEnergy hΩ hComp hFinite hM hχ hRange hOne hGrad hCut
  have hEq (n : ℕ) : dirichletCollarEnergy volume Ω (fun x => w n x - u x) =
      dirichletCollarEnergy volume Ω (fun x => (1 - χ n x) • u x) := by
    rw [dirichletCollarEnergy_sub_comm (w n) u]
    congr 1
    funext x
    simp only [w, sub_smul, one_smul]
  have hE : Tendsto (fun n => dirichletCollarEnergy volume Ω (fun x => w n x - u x))
      atTop (𝓝 0) := by simpa only [hEq] using hCutLimit
  have hlim := tendsto_shellEnergyData_of_collarEnergy_zero hΩ.measurableSet hU hW
    (fun x hx => (hu.equation x hx).1.differentiableAt (by norm_num))
    (fun n _ _ => (hSmooth n).contDiffAt.differentiableAt (by simp)) hE
  have hmem : U ∈ dirichletEnergyGraphs Ω :=
    mem_dirichletEnergyGraphs_of_tendsto (fun n => subset_closure (hWmem n)) hlim
  exact ⟨U, hU, hu.variational_of_mem_energyGraphs hΩ hU hmem⟩

end InverseScattering
