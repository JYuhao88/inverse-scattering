module

public import InverseScattering.PlaneWaveExterior
public import Mathlib.SetTheory.Cardinal.Finite
import InverseScattering.HelmholtzSymmetry
import Mathlib.Topology.Baire.Lemmas
import Mathlib.Tactic.Ring

/-! # Linear independence and a finite count of matching measurements -/

public section

open Filter Set Topology
open scoped InnerProductSpace

set_option autoImplicit false

namespace InverseScattering

private noncomputable def exponentialPhase (a r : ℝ) : ℂ :=
  Complex.exp ((a * r : ℝ) * Complex.I)

private theorem exponentialPhase_add (a r b : ℝ) :
    exponentialPhase a (r + b) = exponentialPhase a r * exponentialPhase a b := by
  simp only [exponentialPhase, mul_add, Complex.ofReal_add, add_mul, Complex.exp_add]

private theorem exponentialPhase_separate {a b : ℝ} (h : a ≠ b) :
    exponentialPhase a (Real.pi / (a - b)) ≠ exponentialPhase b (Real.pi / (a - b)) := by
  let t := Real.pi / (a - b)
  have ht : (a - b) * t = Real.pi := mul_div_cancel₀ _ (sub_ne_zero.mpr h)
  have harg : a * t = b * t + Real.pi := by linarith [sub_mul a b t]
  have he : exponentialPhase a t = - exponentialPhase b t := by
    simp [exponentialPhase, harg, add_mul, Complex.exp_add, Complex.exp_pi_mul_I]
  intro hSame
  change exponentialPhase a t = exponentialPhase b t at hSame
  have hzero : exponentialPhase b t = 0 := by
    have heq := he.symm.trans hSame
    linear_combination -(1 / 2 : ℂ) * heq
  exact Complex.exp_ne_zero _ hzero

/-- A finite sum of distinct real-frequency phases can tend to zero only when
all coefficients vanish. A translated difference eliminates one frequency. -/
theorem exponential_coefficients_eq_zero_of_tendsto_zero
    {ι : Type*} (s : Finset ι) {a : ι → ℝ} (ha : Set.InjOn a s)
    {c : ι → ℂ}
    (h : Tendsto (fun r : ℝ => ∑ i ∈ s, c i * Complex.exp ((a i * r : ℝ) * Complex.I))
      atTop (𝓝 0)) :
    ∀ i ∈ s, c i = 0 := by
  classical
  change Tendsto (fun r : ℝ => ∑ i ∈ s, c i * exponentialPhase (a i) r) atTop (𝓝 0) at h
  induction s using Finset.induction_on generalizing c with
  | empty => simp
  | @insert j s hj ih =>
    have hOld : ∀ i ∈ s, c i = 0 := by
      intro i hi
      have hij : i ≠ j := fun hEq => hj (hEq ▸ hi)
      have hFreq : a i ≠ a j := fun hEq =>
        hij (ha (Finset.mem_insert_of_mem hi) (Finset.mem_insert_self j s) hEq)
      let t := Real.pi / (a i - a j)
      let b (l : ι) := c l * (exponentialPhase (a l) t - exponentialPhase (a j) t)
      have hShift : Tendsto (fun r : ℝ => r + t) atTop atTop :=
        tendsto_atTop_add_const_right _ t tendsto_id
      have hDiff := (h.comp hShift).sub (h.const_mul (exponentialPhase (a j) t))
      have hB : Tendsto (fun r : ℝ => ∑ l ∈ s, b l * exponentialPhase (a l) r)
          atTop (𝓝 0) := by
        simpa only [mul_zero, sub_zero] using hDiff.congr (fun r => by
          simp only [Function.comp_def, Finset.sum_insert hj, exponentialPhase_add,
            mul_add, Finset.mul_sum]
          rw [add_sub_add_comm, ← Finset.sum_sub_distrib]
          have hCancel : c j * (exponentialPhase (a j) r * exponentialPhase (a j) t) -
              exponentialPhase (a j) t * (c j * exponentialPhase (a j) r) = 0 := by ring
          rw [hCancel, zero_add]
          apply Finset.sum_congr rfl
          intro l _
          dsimp [b]
          ring)
      have hZero := ih (ha.mono fun _ hl => Finset.mem_insert_of_mem hl) hB i hi
      exact (mul_eq_zero.mp hZero).resolve_right
        (sub_ne_zero.mpr (exponentialPhase_separate hFreq))
    have hSingle : Tendsto (fun r => c j * exponentialPhase (a j) r) atTop (𝓝 0) := by
      refine h.congr fun r => ?_
      rw [Finset.sum_insert hj, Finset.sum_eq_zero (fun i hi => by rw [hOld i hi, zero_mul]),
        add_zero]
    have hNorm := hSingle.norm
    have hConstant : Tendsto (fun _ : ℝ => ‖c j‖) atTop (𝓝 0) := by
      simpa only [norm_zero] using hNorm.congr (fun r => by
        rw [norm_mul, show ‖exponentialPhase (a j) r‖ = 1 from
          Complex.norm_exp_ofReal_mul_I _, mul_one])
    have hjZero : c j = 0 := norm_eq_zero.mp
      (tendsto_nhds_unique (tendsto_const_nhds (x := ‖c j‖)) hConstant)
    intro i hi
    rcases Finset.mem_insert.mp hi with rfl | hi
    · exact hjZero
    · exact hOld i hi

private theorem dense_inner_ne {v : Space3} (hv : v ≠ 0) :
    Dense {w : Space3 | ⟪v, w⟫_ℝ ≠ 0} := by
  let Q : Submodule ℝ Space3 := (innerSL ℝ v).ker
  have hQ : Q ≠ ⊤ := by
    intro he
    have hMem : v ∈ Q := he ▸ Submodule.mem_top
    exact hv (inner_self_eq_zero.mp hMem)
  have hInterior : interior (Q : Set Space3) = ∅ :=
    Set.not_nonempty_iff_eq_empty.mp (fun hi => hQ (Q.eq_top_of_nonempty_interior' hi))
  rw [← interior_compl_eq_empty_iff_dense]
  convert hInterior using 2
  ext w
  simp [Q, LinearMap.mem_ker]

/-- There is a unit ray on which the projections of finitely many distinct
incident directions are distinct. The excluded sets are finitely many
hyperplanes. -/
theorem exists_unitRay_separating_directions
    {ι : Type*} [Finite ι] {d : ι → Space3} (hd : Function.Injective d) :
    ∃ ω : UnitSphere3, Function.Injective (fun i => ⟪d i, (ω : Space3)⟫_ℝ) := by
  let J := {p : ι × ι // p.1 ≠ p.2}
  let A (p : J) := {w : Space3 | ⟪d p.val.1 - d p.val.2, w⟫_ℝ ≠ 0}
  have hDense : Dense (⋂ p, A p) :=
    dense_iInter_of_isOpen
      (fun p => isOpen_ne_fun (innerSL ℝ (d p.val.1 - d p.val.2)).continuous continuous_const)
      (fun p => dense_inner_ne (sub_ne_zero.mpr (hd.ne p.property)))
  obtain ⟨w, hwZero, hw⟩ := hDense.inter_open_nonempty {w : Space3 | w ≠ 0}
    isOpen_ne (exists_ne (0 : Space3))
  have hNorm : ‖‖w‖⁻¹ • w‖ = 1 := by
    rw [norm_smul, Real.norm_of_nonneg (inv_nonneg.mpr (norm_nonneg w)),
      inv_mul_cancel₀ (norm_ne_zero_iff.mpr hwZero)]
  let ω : UnitSphere3 := ⟨‖w‖⁻¹ • w, by
    simpa only [Metric.mem_sphere, dist_zero_right] using hNorm⟩
  refine ⟨ω, fun i j hij => ?_⟩
  by_contra hne
  have hProj : ⟪d i - d j, w⟫_ℝ ≠ 0 := mem_iInter.mp hw (⟨(i, j), hne⟩ : J)
  change ⟪d i, ‖w‖⁻¹ • w⟫_ℝ = ⟪d j, ‖w‖⁻¹ • w⟫_ℝ at hij
  simp only [real_inner_smul_right] at hij
  have he := mul_left_cancel₀ (inv_ne_zero (norm_ne_zero_iff.mpr hwZero)) hij
  exact hProj (by rw [inner_sub_left, he, sub_self])

private theorem linearIndependent_finite_planeWave_total_restrict
    {ι : Type*} [Fintype ι] {k R : ℝ} {U V : Set Space3}
    {d : ι → Space3} {u s : ι → Space3 → ℂ} {far : ι → UnitSphere3 → ℂ}
    (hk : 0 < k) (hR : 0 ≤ R) (hd : Function.Injective d)
    (hU : IsOpen U) (hConn : IsPreconnected U)
    (hTail : {x : Space3 | R < ‖x‖} ⊆ U)
    (hV : IsOpen V) (hVne : V.Nonempty) (hVU : V ⊆ U)
    (hSolves : ∀ i, SolvesHelmholtzOn k (u i) U)
    (hDecomp : ∀ i, EqOn (u i) (fun x => planeWave k (d i) x + s i x) U)
    (hFar : ∀ i, HasPhysicalFarField k (s i) (far i)) :
    LinearIndependent ℂ (fun i (x : V) => u i x) := by
  classical
  rw [Fintype.linearIndependent_iff]
  intro c hc
  let w : Space3 → ℂ := ∑ i, c i • u i
  have hSumSolve : SolvesHelmholtzOn k w U := by
    dsimp [w]
    induction (Finset.univ : Finset ι) using Finset.induction_on with
    | empty =>
      rw [Finset.sum_empty]
      exact fun _ _ => ⟨contDiffAt_const, by simp [Pi.zero_def]⟩
    | @insert i t hi ih =>
      rw [Finset.sum_insert hi]
      exact ((hSolves i).smul (c i)).add ih
  obtain ⟨x₀, hx₀⟩ := hVne
  have hNear : ∀ᶠ x in 𝓝 x₀, w x = 0 :=
    (hV.eventually_mem hx₀).mono fun x hx => by
      simpa [w, Finset.sum_apply, Pi.smul_apply] using congrFun hc ⟨x, hx⟩
  have hEverywhere := eqOn_zero_of_helmholtz_of_eventuallyEq_zero hk hU hConn
    hSumSolve (hVU hx₀) hNear
  obtain ⟨ω, hω⟩ := exists_unitRay_separating_directions hd
  have hScatter : Tendsto (fun r : ℝ => ∑ i, c i * s i (r • (ω : Space3)))
      atTop (𝓝 0) := by
    simpa only [mul_zero, Finset.sum_const_zero] using
      (tendsto_finsetSum (Finset.univ : Finset ι)
        (fun i _ => (tendsto_scatter_along_ray (hFar i) ω).const_mul (c i)))
  have hPlane : Tendsto (fun r : ℝ => ∑ i, c i * planeWave k (d i) (r • (ω : Space3)))
      atTop (𝓝 0) := by
    have hNeg := hScatter.neg
    rw [neg_zero] at hNeg
    refine hNeg.congr' ?_
    filter_upwards [eventually_gt_atTop R] with r hr
    have hPoint : r • (ω : Space3) ∈ U := hTail (by
      change R < ‖r • (ω : Space3)‖
      rwa [norm_radialPoint r (hR.trans hr.le)])
    have hEq := hEverywhere hPoint
    change w _ = 0 at hEq
    simp only [w, Finset.sum_apply, Pi.smul_apply, smul_eq_mul] at hEq
    have hDec (i : ι) := hDecomp i hPoint
    simp_rw [hDec, mul_add, Finset.sum_add_distrib] at hEq
    exact (eq_neg_iff_add_eq_zero.mpr hEq).symm
  let a (i : ι) := k * ⟪d i, (ω : Space3)⟫_ℝ
  have ha : Function.Injective a := fun i j h =>
    hω (mul_left_cancel₀ hk.ne' h)
  have hRay (i : ι) (r : ℝ) :
      planeWave k (d i) (r • (ω : Space3)) = Complex.exp ((a i * r : ℝ) * Complex.I) := by
    rw [planeWave, real_inner_smul_right]
    rw [show k * (r * ⟪d i, (ω : Space3)⟫_ℝ) = a i * r from by
      dsimp [a]
      ring]
  simp_rw [hRay] at hPlane
  exact fun i => exponential_coefficients_eq_zero_of_tendsto_zero Finset.univ ha.injOn
    hPlane i (Finset.mem_univ i)

/-- Physical total fields from distinct directions are linearly independent
on every nonempty open part of the connected inner exterior. This includes
an arbitrary, possibly infinite, set of reported matching directions. -/
theorem linearIndependent_planeWave_total_restrict
    {ι : Type*} {k R : ℝ} {U V : Set Space3}
    {d : ι → Space3} {u s : ι → Space3 → ℂ} {far : ι → UnitSphere3 → ℂ}
    (hk : 0 < k) (hR : 0 ≤ R) (hd : Function.Injective d)
    (hU : IsOpen U) (hConn : IsPreconnected U)
    (hTail : {x : Space3 | R < ‖x‖} ⊆ U)
    (hV : IsOpen V) (hVne : V.Nonempty) (hVU : V ⊆ U)
    (hSolves : ∀ i, SolvesHelmholtzOn k (u i) U)
    (hDecomp : ∀ i, EqOn (u i) (fun x => planeWave k (d i) x + s i x) U)
    (hFar : ∀ i, HasPhysicalFarField k (s i) (far i)) :
    LinearIndependent ℂ (fun i (x : V) => u i x) := by
  rw [linearIndependent_iff_finset_linearIndependent]
  intro b
  exact linearIndependent_finite_planeWave_total_restrict hk hR
    (hd.comp (Subtype.val_injective (p := fun x => x ∈ b))) hU hConn hTail hV hVne hVU
    (fun i => hSolves i) (fun i => hDecomp i) (fun i => hFar i)

/-- The rank bound in each spectral fiber gives a finite total number of
frequency-direction pairs and the sum of the fiber dimension bounds. -/
theorem finite_exceptional_measurements_and_card_le
    {I : Type*} [Fintype I] {Direction Space : I → Type*}
    [∀ k, AddCommGroup (Space k)] [∀ k, Module ℂ (Space k)]
    [∀ k, Module.Finite ℂ (Space k)]
    (mode : ∀ k, Direction k → Space k)
    (hMode : ∀ k, LinearIndependent ℂ (mode k)) :
    Finite (Sigma Direction) ∧
      Nat.card (Sigma Direction) ≤ ∑ k, Module.finrank ℂ (Space k) := by
  let (k : I) : Finite (Direction k) := (hMode k).finite
  refine ⟨inferInstance, ?_⟩
  rw [Nat.card_sigma]
  apply Finset.sum_le_sum
  intro k _
  let := Fintype.ofFinite (Direction k)
  rw [Nat.card_eq_fintype_card]
  exact (hMode k).fintype_card_le_finrank

/-- It suffices to realize the independent shell restrictions as readings
of the corresponding eigenspace modes. The reading maps need not be injective. -/
theorem finite_exceptional_measurements_and_card_le_of_readings
    {I : Type*} [Fintype I] {Direction Space Reading : I → Type*}
    [∀ k, AddCommGroup (Space k)] [∀ k, Module ℂ (Space k)]
    [∀ k, Module.Finite ℂ (Space k)]
    [∀ k, AddCommGroup (Reading k)] [∀ k, Module ℂ (Reading k)]
    (mode : ∀ k, Direction k → Space k)
    (read : ∀ k, Space k →ₗ[ℂ] Reading k)
    (hRead : ∀ k, LinearIndependent ℂ (read k ∘ mode k)) :
    Finite (Sigma Direction) ∧
      Nat.card (Sigma Direction) ≤ ∑ k, Module.finrank ℂ (Space k) :=
  finite_exceptional_measurements_and_card_le mode
    (fun k => LinearIndependent.of_comp (read k) (hRead k))

end InverseScattering
