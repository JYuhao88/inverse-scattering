module

public import InverseScattering.WeakShellEquation
public import Mathlib.MeasureTheory.Function.L2Space
public import Mathlib.Analysis.Calculus.ContDiff.Defs

/-! # Dirichlet test graphs and the variational Helmholtz equation

The graph records the field and its three first derivatives in the volume L² spaces
of the domain. Its closure gives the zero-boundary energy space in graph form.
The finite product topology amounts to convergence of all four L² components. -/

public noncomputable section

open Set MeasureTheory Filter Topology
open scoped ContDiff

set_option autoImplicit false

namespace InverseScattering

abbrev ShellL2 (Ω : Set Space3) := Lp ℂ 2 (volume.restrict Ω)

abbrev ShellEnergyData (Ω : Set Space3) := ShellL2 Ω × (Fin 3 → ShellL2 Ω)

/-- Identification of a graph in the restricted L² spaces with classical functions. -/
structure RepresentsShellEnergy {Ω : Set Space3} (V : ShellEnergyData Ω) (φ : Space3 → ℂ) : Prop where
  value : (V.1 : Space3 → ℂ) =ᵐ[volume.restrict Ω] φ
  «partial» : ∀ i, (V.2 i : Space3 → ℂ) =ᵐ[volume.restrict Ω]
    fun x => fderiv ℝ φ x (EuclideanSpace.basisFun (Fin 3) ℝ i)

/-- Package classical field and derivatives whenever their domain L² bounds are known. -/
def shellEnergyDataOf {Ω : Set Space3} (u : Space3 → ℂ)
    (h : MemLp u 2 (volume.restrict Ω))
    (hd : ∀ i, MemLp (fun x => fderiv ℝ u x (EuclideanSpace.basisFun (Fin 3) ℝ i))
      2 (volume.restrict Ω)) : ShellEnergyData Ω :=
  (h.toLp u, fun i => (hd i).toLp _)

theorem represents_shellEnergyDataOf {Ω : Set Space3} (u : Space3 → ℂ)
    (h : MemLp u 2 (volume.restrict Ω))
    (hd : ∀ i, MemLp (fun x => fderiv ℝ u x (EuclideanSpace.basisFun (Fin 3) ℝ i))
      2 (volume.restrict Ω)) : RepresentsShellEnergy (shellEnergyDataOf u h hd) u :=
  ⟨h.coeFn_toLp, fun i => (hd i).coeFn_toLp⟩

/-- On a bounded open shell, a bounded interior first derivative suffices to
construct the value and first derivatives as actual L² classes. -/
theorem ClassicalDirichletMode.exists_energyData_of_gradient_bound {k G : ℝ}
    {Ω : Set Space3} {u : Space3 → ℂ} (hu : ClassicalDirichletMode k Ω u)
    (hΩ : IsOpen Ω) (hc : IsCompact (closure Ω))
    (hb : ∀ x ∈ Ω, ‖fderiv ℝ u x‖ ≤ G) :
    ∃ U : ShellEnergyData Ω, RepresentsShellEnergy U u := by
  let : IsFiniteMeasure (volume.restrict Ω) :=
    isFiniteMeasure_restrict.mpr (ne_top_of_le_ne_top hc.measure_ne_top (measure_mono subset_closure))
  obtain ⟨C, hC⟩ := hc.exists_bound_of_continuousOn hu.continuousUpTo
  have hmem : ∀ᵐ x ∂volume.restrict Ω, x ∈ Ω := self_mem_ae_restrict hΩ.measurableSet
  have h : MemLp u 2 (volume.restrict Ω) :=
    MemLp.of_bound (hu.equation.continuousOn.aestronglyMeasurable hΩ.measurableSet) C
      (hmem.mono fun x hx => hC x (subset_closure hx))
  have hd (i : Fin 3) : MemLp
      (fun x => fderiv ℝ u x (EuclideanSpace.basisFun (Fin 3) ℝ i)) 2 (volume.restrict Ω) := by
    have hcont : ContinuousOn
        (fun x => fderiv ℝ u x (EuclideanSpace.basisFun (Fin 3) ℝ i)) Ω :=
      fun x hx => (((hu.equation x hx).1.continuousAt_fderiv (by decide)).clm_apply
        continuousAt_const).continuousWithinAt
    apply MemLp.of_bound (hcont.aestronglyMeasurable hΩ.measurableSet) G
    filter_upwards [hmem] with x hx
    apply le_trans _ (hb x hx)
    simpa using (fderiv ℝ u x).le_opNorm (EuclideanSpace.basisFun (Fin 3) ℝ i)
  exact ⟨_, represents_shellEnergyDataOf u h hd⟩

/-- Classical compactly supported test functions, embedded with their actual
coordinate derivatives. Equalities of representatives are in the domain measure. -/
def dirichletTestGraphs (Ω : Set Space3) : Set (ShellEnergyData Ω) :=
  {V | ∃ φ : Space3 → ℂ, ContDiff ℝ ∞ φ ∧ HasCompactSupport φ ∧ tsupport φ ⊆ Ω ∧
    RepresentsShellEnergy V φ}

/-- Membership in the compact test graph records its smooth, compactly
supported classical representative and the three derivative representatives. -/
theorem mem_dirichletTestGraphs_iff {Ω : Set Space3} {V : ShellEnergyData Ω} :
    V ∈ dirichletTestGraphs Ω ↔ ∃ φ : Space3 → ℂ,
      ContDiff ℝ ∞ φ ∧ HasCompactSupport φ ∧ tsupport φ ⊆ Ω ∧
        RepresentsShellEnergy V φ := Iff.rfl

theorem exists_shellEnergyData_of_compact_C1 {Ω : Set Space3} {φ : Space3 → ℂ}
    (hφ : ContDiff ℝ 1 φ) (hc : HasCompactSupport φ) :
    ∃ V : ShellEnergyData Ω, RepresentsShellEnergy V φ := by
  have h : MemLp φ 2 (volume.restrict Ω) :=
    hφ.continuous.memLp_of_hasCompactSupport hc
  have hd (i : Fin 3) : MemLp
      (fun x => fderiv ℝ φ x (EuclideanSpace.basisFun (Fin 3) ℝ i)) 2 (volume.restrict Ω) :=
    ((hφ.continuous_fderiv one_ne_zero).clm_apply continuous_const).memLp_of_hasCompactSupport
      (hc.fderiv_apply ℝ _)
  exact ⟨_, represents_shellEnergyDataOf φ h hd⟩

/-- Every compact smooth test supported in the domain supplies an actual graph. -/
theorem exists_dirichletTestGraph {Ω : Set Space3} {φ : Space3 → ℂ}
    (hφ : ContDiff ℝ ∞ φ) (hc : HasCompactSupport φ) (hs : tsupport φ ⊆ Ω) :
    ∃ V ∈ dirichletTestGraphs Ω, RepresentsShellEnergy V φ := by
  obtain ⟨V, hV⟩ := exists_shellEnergyData_of_compact_C1 (Ω := Ω) (hφ.of_le (by simp)) hc
  exact ⟨V, ⟨φ, hφ, hc, hs, hV⟩, hV⟩

/-- The closure definition of the Dirichlet energy space on an open set.
The value and derivative representatives stay bundled throughout. -/
@[expose] def dirichletEnergyGraphs (Ω : Set Space3) : Set (ShellEnergyData Ω) :=
  closure (dirichletTestGraphs Ω)

theorem mem_dirichletEnergyGraphs_of_tendsto {Ω : Set Space3} {U : ShellEnergyData Ω}
    {W : ℕ → ShellEnergyData Ω} (hW : ∀ n, W n ∈ dirichletEnergyGraphs Ω)
    (hlim : Tendsto W atTop (𝓝 U)) : U ∈ dirichletEnergyGraphs Ω :=
  isClosed_closure.mem_of_tendsto hlim (Eventually.of_forall hW)

/-- The first entry of the complex inner product is the test. -/
def shellGradientPairing {Ω : Set Space3} (U V : ShellEnergyData Ω) : ℂ :=
  ∑ i, inner ℂ (V.2 i) (U.2 i)

def shellMassPairing {Ω : Set Space3} (U V : ShellEnergyData Ω) : ℂ :=
  inner ℂ V.1 U.1

theorem shellMassPairing_eq_integral {Ω : Set Space3} {U V : ShellEnergyData Ω}
    {u φ : Space3 → ℂ} (hu : RepresentsShellEnergy U u) (hφ : RepresentsShellEnergy V φ) :
    shellMassPairing U V = ∫ x in Ω, u x * star (φ x) := by
  rw [shellMassPairing, L2.inner_def]
  apply integral_congr_ae
  filter_upwards [hu.value, hφ.value] with x hx hy
  simp only [RCLike.inner_apply, hx, hy]
  rfl

theorem shellGradientPairing_eq_integral {Ω : Set Space3} {U V : ShellEnergyData Ω}
    {u φ : Space3 → ℂ} (hu : RepresentsShellEnergy U u) (hφ : RepresentsShellEnergy V φ) :
    shellGradientPairing U V = ∫ x in Ω, ∑ i : Fin 3,
      fderiv ℝ u x (EuclideanSpace.basisFun (Fin 3) ℝ i) *
      star (fderiv ℝ φ x (EuclideanSpace.basisFun (Fin 3) ℝ i)) := by
  unfold shellGradientPairing
  simp_rw [L2.inner_def]
  rw [← integral_finsetSum _ (fun i _ => L2.integrable_inner (𝕜 := ℂ) (V.2 i) (U.2 i))]
  apply integral_congr_ae
  filter_upwards [ae_all_iff.mpr hu.partial, ae_all_iff.mpr hφ.partial] with x hx hy
  apply Finset.sum_congr rfl
  intro i _
  rw [RCLike.inner_apply, hx i, hy i]
  rfl

theorem ClassicalDirichletMode.nonzero_energy_mass {k : ℝ} {Ω : Set Space3}
    {u : Space3 → ℂ} {U : ShellEnergyData Ω} (hu : ClassicalDirichletMode k Ω u)
    (hΩ : IsOpen Ω) (hU : RepresentsShellEnergy U u) : U.1 ≠ 0 := by
  intro hz
  have hzero : u =ᵐ[volume.restrict Ω] (0 : Space3 → ℂ) := by
    have h := hU.value.symm
    rw [hz] at h
    exact h.trans (Lp.coeFn_zero ℂ 2 _)
  obtain ⟨x, hx, hne⟩ := hu.nontrivial
  exact hne (Measure.eqOn_open_of_ae_eq hzero hΩ hu.equation.continuousOn continuousOn_const hx)

/-- A compact-test Helmholtz identity extends to every zero-boundary energy test. -/
theorem shellForm_eq_on_energyGraphs {Ω : Set Space3} {k : ℝ} {U : ShellEnergyData Ω}
    (h : ∀ V ∈ dirichletTestGraphs Ω,
      shellGradientPairing U V = (k : ℂ) ^ 2 * shellMassPairing U V) :
    ∀ V ∈ dirichletEnergyGraphs Ω,
      shellGradientPairing U V = (k : ℂ) ^ 2 * shellMassPairing U V := by
  have hg : Continuous (shellGradientPairing U) := by
    unfold shellGradientPairing
    exact continuous_finsetSum _ fun i _ =>
      ((continuous_apply i).comp continuous_snd).inner continuous_const
  have hm : Continuous (fun V => (k : ℂ) ^ 2 * shellMassPairing U V) := by
    exact continuous_const.mul (continuous_fst.inner continuous_const)
  exact fun V hV => Set.EqOn.closure (s := dirichletTestGraphs Ω)
    (f := shellGradientPairing U) (g := fun V => (k : ℂ) ^ 2 * shellMassPairing U V)
    (fun V hV => h V hV) hg hm hV

/-- Variational eigenfunction data in the Dirichlet graph space. -/
structure VariationalShellMode (k : ℝ) (Ω : Set Space3) (U : ShellEnergyData Ω) : Prop where
  zeroTrace : U ∈ dirichletEnergyGraphs Ω
  nonzeroMass : U.1 ≠ 0
  weakEquation : ∀ V ∈ dirichletEnergyGraphs Ω,
    shellGradientPairing U V = (k : ℂ) ^ 2 * shellMassPairing U V

/-- Convergence of compact test graphs in energy and the compact-test equation
suffice for the full variational eigenfunction condition. -/
theorem variationalShellMode_of_testApproximation {Ω : Set Space3} {k : ℝ}
    {U : ShellEnergyData Ω} {W : ℕ → ShellEnergyData Ω}
    (hW : ∀ n, W n ∈ dirichletTestGraphs Ω) (hlim : Tendsto W atTop (𝓝 U))
    (hne : U.1 ≠ 0)
    (h : ∀ V ∈ dirichletTestGraphs Ω,
      shellGradientPairing U V = (k : ℂ) ^ 2 * shellMassPairing U V) :
    VariationalShellMode k Ω U :=
  ⟨mem_closure_of_tendsto hlim (Eventually.of_forall hW), hne, shellForm_eq_on_energyGraphs h⟩

/-- Once its classical field graph has zero trace in the closure sense, a classical
mode satisfies the full variational eigenfunction equation with the same eigenvalue. -/
theorem ClassicalDirichletMode.variational_of_mem_energyGraphs {k : ℝ} {Ω : Set Space3}
    {u : Space3 → ℂ} {U : ShellEnergyData Ω} (hu : ClassicalDirichletMode k Ω u)
    (hΩ : IsOpen Ω) (hU : RepresentsShellEnergy U u) (hmem : U ∈ dirichletEnergyGraphs Ω) :
    VariationalShellMode k Ω U := by
  refine ⟨hmem, hu.nonzero_energy_mass hΩ hU, shellForm_eq_on_energyGraphs ?_⟩
  rintro V ⟨φ, hφ, hφc, hφΩ, hV⟩
  rw [shellGradientPairing_eq_integral hU hV, shellMassPairing_eq_integral hU hV]
  rw [hu.weak_energy_conj hΩ (hφ.of_le (by simp)) hφc hφΩ, ← integral_const_mul]
  apply integral_congr_ae
  exact Eventually.of_forall fun x => mul_assoc _ _ _

/-- Testing with the mode itself gives its Rayleigh energy identity. -/
theorem VariationalShellMode.energy_eq {k : ℝ} {Ω : Set Space3} {U : ShellEnergyData Ω}
    (hu : VariationalShellMode k Ω U) :
    ∑ i, ‖U.2 i‖ ^ 2 = k ^ 2 * ‖U.1‖ ^ 2 := by
  have h := hu.weakEquation U hu.zeroTrace
  simp only [shellGradientPairing, shellMassPairing, inner_self_eq_norm_sq_to_K] at h
  apply Complex.ofReal_injective
  push_cast
  exact h

end InverseScattering
