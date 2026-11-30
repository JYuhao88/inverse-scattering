module

public import InverseScattering.DefiningCutoff
public import InverseScattering.RegularDefiningDistance
public import InverseScattering.ShellEnergyConvergence
public import InverseScattering.SmoothTestDensity

/-! # The variational mode and the physical normal trace for a far-field match -/

public noncomputable section

open Set Filter Topology MeasureTheory
open scoped ContDiff NNReal

set_option autoImplicit false

namespace InverseScattering

/-- A smooth positive defining function comparable from below to the interior
distance supplies the actual compact test approximations of a classical mode. -/
theorem ClassicalDirichletMode.variational_of_definingFunction {k : ℝ}
    {Ω : Set Space3} {u : Space3 → ℂ} {ρ : Space3 → ℝ} {G : ℝ≥0}
    (hu : ClassicalDirichletMode k Ω u) (hb : Bornology.IsBounded Ω)
    (hρ : ContDiff ℝ ∞ ρ) (hpos : Ω = {x | 0 < ρ x})
    (hdist : ∀ x ∈ Ω, Metric.infDist x Ωᶜ ≤ ρ x)
    (hgrad : ∀ x ∈ Ω, ‖fderiv ℝ u x‖ ≤ (G : ℝ)) :
    ∃ U : ShellEnergyData Ω, RepresentsShellEnergy U u ∧ VariationalShellMode k Ω U := by
  have hopen : IsOpen Ω := by rw [hpos]; exact isOpen_lt continuous_const hρ.continuous
  have hcompact := hb.isCompact_closure
  have hcomp : Ωᶜ.Nonempty := by
    rw [nonempty_compl]
    intro he
    exact noncompact_univ Space3 (by simpa [he] using hcompact)
  obtain ⟨A, hA⟩ := hcompact.exists_bound_of_continuousOn
    (hρ.continuous_fderiv (by simp)).continuousOn
  have hf : volume Ω ≠ ⊤ := hb.measure_lt_top.ne
  let : IsFiniteMeasure (volume.restrict Ω) := isFiniteMeasure_restrict.mpr hf
  obtain ⟨U, hU⟩ := hu.exists_energyData_of_gradient_bound hopen hcompact hgrad
  let χ (n : ℕ) := definingCutoff ρ (dirichletCollarWidth n)
  let w (n : ℕ) (x : Space3) := χ n x • u x
  have ht (n : ℕ) : ContDiff ℝ 1 (w n) ∧ HasCompactSupport (w n) ∧ tsupport (w n) ⊆ Ω :=
    hu.definingCutoff_smul_isC1Test hρ hpos hcompact (by unfold dirichletCollarWidth; positivity)
  have hex (n : ℕ) : ∃ W : ShellEnergyData Ω, RepresentsShellEnergy W (w n) :=
    exists_shellEnergyData_of_compact_C1 (ht n).1 (ht n).2.1
  choose W hW using hex
  have hmem (n : ℕ) : W n ∈ dirichletEnergyGraphs Ω :=
    mem_dirichletEnergyGraphs_of_C1 hopen (ht n).1 (ht n).2.1 (ht n).2.2 (hW n)
  have herr := hu.tendsto_definingCutoffEnergy hopen hcomp hf hρ hdist (le_max_left 0 A)
    (fun x hx => (hA x (subset_closure hx)).trans (le_max_right 0 A)) hgrad
  have heq (n : ℕ) : dirichletCollarEnergy volume Ω (fun x => w n x - u x) =
      dirichletCollarEnergy volume Ω (fun x => (1 - χ n x) • u x) := by
    rw [dirichletCollarEnergy_sub_comm (w n) u]
    congr 1
    funext x
    simp [w, sub_smul]
  have he : Tendsto (fun n => dirichletCollarEnergy volume Ω (fun x => w n x - u x))
      atTop (𝓝 0) := by simpa only [heq, χ] using herr
  have hlim := tendsto_shellEnergyData_of_collarEnergy_zero hopen.measurableSet hU hW
    (fun x hx => (hu.equation x hx).1.differentiableAt (by decide))
    (fun n x _ => (ht n).1.differentiable one_ne_zero x) he
  exact ⟨U, hU, hu.variational_of_mem_energyGraphs hopen hU
    (mem_dirichletEnergyGraphs_of_tendsto hmem hlim)⟩

/-- Regularity on the compact boundary normalizes any smooth defining function
to the distance bound required by the cutoff construction. -/
theorem ClassicalDirichletMode.variational_of_regularDefiningFunction {k : ℝ}
    {Ω : Set Space3} {u : Space3 → ℂ} {ρ : Space3 → ℝ} {G : ℝ≥0}
    (hu : ClassicalDirichletMode k Ω u) (hb : Bornology.IsBounded Ω)
    (hρ : ContDiff ℝ ∞ ρ) (hpos : Ω = {x | 0 < ρ x})
    (hreg : ∀ x ∈ frontier Ω, fderiv ℝ ρ x ≠ 0)
    (hgrad : ∀ x ∈ Ω, ‖fderiv ℝ u x‖ ≤ (G : ℝ)) :
    ∃ U : ShellEnergyData Ω, RepresentsShellEnergy U u ∧ VariationalShellMode k Ω U := by
  obtain ⟨C, hC, hdist⟩ := exists_infDist_compl_le_mul_of_regular_defining
    (hρ.of_le (by simp)) hpos hb.isCompact_closure hreg
  apply hu.variational_of_definingFunction (ρ := fun x => C * ρ x) hb (contDiff_const.mul hρ)
  · rw [hpos]
    ext x
    exact (mul_pos_iff_of_pos_left hC).symm
  · exact hdist
  · exact hgrad

/-- The same inner total field that realizes the outer physical trace represents
a nonzero Dirichlet energy eigenfunction of the shell at the observed frequency. -/
theorem variationalShellMatch_of_same_farField
    {k R : ℝ} {d : UnitSphere3} {inner outer : Set Space3}
    {u v su sv g : Space3 → ℂ} {ν : Space3 → Space3} {a : UnitSphere3 → ℂ}
    {ρ : Space3 → ℝ} {G : ℝ≥0}
    (hk : 0 < k) (hR : 0 ≤ R) (hInner : IsOpen inner) (hOuter : IsOpen outer)
    (hNested : closure inner ⊆ outer) (hShell : (obstacleShell inner outer).Nonempty)
    (hConnIn : IsPreconnected (closure inner)ᶜ) (hConnOut : IsPreconnected (closure outer)ᶜ)
    (hTail : {x | R < ‖x‖} ⊆ (closure outer)ᶜ)
    (hu : SoundSoftPlaneWaveField k d inner u su a)
    (hv : SoundSoftPlaneWaveField k d outer v sv a)
    (hOutside : ∀ x ∈ frontier outer, IsExteriorNormalRay (closure outer)ᶜ x (ν x))
    (hInside : ∀ x ∈ frontier outer, ∀ᶠ t in 𝓝[<] (0 : ℝ), normalRay x (ν x) t ∈ outer)
    (hTrace : ∀ x ∈ frontier outer, HasOuterNormalTrace v x (ν x) (g x))
    (hb : Bornology.IsBounded (obstacleShell inner outer))
    (hρ : ContDiff ℝ ∞ ρ) (hpos : obstacleShell inner outer = {x | 0 < ρ x})
    (hreg : ∀ x ∈ frontier (obstacleShell inner outer), fderiv ℝ ρ x ≠ 0)
    (hgrad : ∀ x ∈ obstacleShell inner outer, ‖fderiv ℝ u x‖ ≤ (G : ℝ)) :
    ShellNormalMatch k (obstacleShell inner outer) (frontier outer) ν g u ∧
    ∃ U : ShellEnergyData (obstacleShell inner outer),
      RepresentsShellEnergy U u ∧ VariationalShellMode k (obstacleShell inner outer) U := by
  have hm := shellNormalMatch_of_same_farField hk hR hInner hOuter hNested hShell hConnIn hConnOut
    hTail hu hv hOutside hInside hTrace
  exact ⟨hm, hm.mode.variational_of_regularDefiningFunction hb hρ hpos hreg hgrad⟩

end InverseScattering
