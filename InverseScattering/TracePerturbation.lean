module

public import InverseScattering.TraceWitness
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Quantitative perturbation of a shell normal-trace space -/

public section

open scoped InnerProductSpace

set_option autoImplicit false

namespace InverseScattering

variable {𝕜 H Y : Type*} [RCLike 𝕜] [NormedAddCommGroup H] [InnerProductSpace 𝕜 H]
  [NormedAddCommGroup Y] [InnerProductSpace 𝕜 Y]

/-- The reference operator's graph norm on a fixed subspace of the bulk space. -/
@[expose] noncomputable def operatorGraphSize {D : Submodule 𝕜 H}
    (A₀ : D →ₗ[𝕜] H) (v : D) : ℝ :=
  ‖(v : H)‖ + ‖A₀ v‖

/-- Image of the exact `eigenvalue` eigenspace under the normal-trace map. -/
@[expose] def operatorTraceSpace {D : Submodule 𝕜 H}
    (A : D →ₗ[𝕜] H) (B : D →ₗ[𝕜] Y) (eigenvalue : 𝕜) : Submodule 𝕜 Y :=
  (LinearMap.ker (A - eigenvalue • D.subtype)).map B

theorem mem_operatorTraceSpace_iff {D : Submodule 𝕜 H} {A : D →ₗ[𝕜] H}
    {B : D →ₗ[𝕜] Y} {eigenvalue : 𝕜} {z : Y} :
    z ∈ operatorTraceSpace A B eigenvalue ↔ ∃ v : D, A v = eigenvalue • (v : H) ∧ B v = z := by
  simp only [operatorTraceSpace, Submodule.mem_map, LinearMap.mem_ker, LinearMap.sub_apply,
    LinearMap.smul_apply, Submodule.subtype_apply, sub_eq_zero]

/-- Quantitative input on a common graph domain. The reference projection and
spectral gap are hypotheses on the bulk operator. The trace error is a bound
on the actual trace maps on that domain. -/
structure MappedTracePerturbation (D : Submodule 𝕜 H) (A₀ A : D →ₗ[𝕜] H)
    (B₀ B : D →ₗ[𝕜] Y) (eigenvalue : 𝕜) where
  baseProjection : D → D
  gap : ℝ
  operatorError : ℝ
  traceError : ℝ
  baseTraceBound : ℝ
  baseTraceLower : ℝ
  gap_pos : 0 < gap
  operatorError_nonneg : 0 ≤ operatorError
  operatorError_lt_one : operatorError < 1
  traceError_nonneg : 0 ≤ traceError
  baseTraceBound_nonneg : 0 ≤ baseTraceBound
  baseTraceLower_nonneg : 0 ≤ baseTraceLower
  base_eigen : ∀ v, A₀ (baseProjection v) = eigenvalue • (baseProjection v : H)
  gap_estimate : ∀ v, gap * ‖((v - baseProjection v : D) : H)‖ ≤ ‖A₀ v - eigenvalue • (v : H)‖
  operator_estimate : ∀ v, ‖A₀ v - A v‖ ≤ operatorError * operatorGraphSize A₀ v
  trace_estimate : ∀ v, ‖B v - B₀ v‖ ≤ traceError * operatorGraphSize A₀ v
  base_trace_bound : ∀ v, ‖B₀ v‖ ≤ baseTraceBound * operatorGraphSize A₀ v
  base_trace_lower : ∀ v, A₀ v = eigenvalue • (v : H) → baseTraceLower * ‖(v : H)‖ ≤ ‖B₀ v‖

namespace MappedTracePerturbation

variable {D : Submodule 𝕜 H} {A₀ A : D →ₗ[𝕜] H} {B₀ B : D →ₗ[𝕜] Y} {eigenvalue : 𝕜}
  (P : MappedTracePerturbation D A₀ A B₀ B eigenvalue)

/-- Graph norm bound for perturbed exact eigenstates of unit bulk norm. -/
@[expose] noncomputable def graphBound : ℝ :=
  (1 + ‖eigenvalue‖) / (1 - P.operatorError)

/-- Bulk norm bound on the part outside the reference eigenspace. -/
@[expose] noncomputable def massError : ℝ :=
  P.operatorError * P.graphBound / P.gap

/-- Graph norm bound on the part outside the reference eigenspace. -/
@[expose] noncomputable def graphError : ℝ :=
  P.operatorError * P.graphBound + (1 + ‖eigenvalue‖) * P.massError

/-- Trace error relative to the projected reference eigenstate. -/
@[expose] noncomputable def traceLeakage : ℝ :=
  P.traceError * P.graphBound + P.baseTraceBound * P.graphError

/-- Lower bound for the perturbed normal trace per unit bulk norm. -/
@[expose] noncomputable def traceSeparation : ℝ :=
  P.baseTraceLower * (1 - P.massError) - P.traceLeakage

theorem traceLeakage_nonneg : 0 ≤ P.traceLeakage := by
  have h₁ := P.operatorError_nonneg
  have h₂ := P.traceError_nonneg
  have h₃ := P.baseTraceBound_nonneg
  have h₄ := P.gap_pos
  have h₅ := sub_pos.mpr P.operatorError_lt_one
  unfold traceLeakage graphError massError graphBound
  positivity

private theorem graphSize_le {v : D} (hv : A v = eigenvalue • (v : H)) :
    operatorGraphSize A₀ v ≤ P.graphBound * ‖(v : H)‖ := by
  have hDefect : ‖A₀ v - eigenvalue • (v : H)‖ ≤ P.operatorError * operatorGraphSize A₀ v := by
    rw [← hv]
    exact P.operator_estimate v
  have hA : ‖A₀ v‖ ≤ P.operatorError * operatorGraphSize A₀ v + ‖eigenvalue‖ * ‖(v : H)‖ := calc
    ‖A₀ v‖ = ‖(A₀ v - eigenvalue • (v : H)) + eigenvalue • (v : H)‖ := by rw [sub_add_cancel]
    _ ≤ _ := by
      exact (norm_add_le _ _).trans (add_le_add hDefect (norm_smul eigenvalue (v : H)).le)
  have h : operatorGraphSize A₀ v * (1 - P.operatorError) ≤ (1 + ‖eigenvalue‖) * ‖(v : H)‖ := by
    unfold operatorGraphSize at hA ⊢
    linarith only [hA]
  simpa only [graphBound, div_mul_eq_mul_div] using
    (le_div_iff₀ (sub_pos.mpr P.operatorError_lt_one)).mpr h

/-- An exact perturbed eigenstate has a trace close to the corresponding
reference trace, with an explicit lower bound on its own trace norm. -/
theorem eigenstate_trace_bounds {v : D} (hv : A v = eigenvalue • (v : H)) :
    ‖B v - B₀ (P.baseProjection v)‖ ≤ P.traceLeakage * ‖(v : H)‖ ∧
      P.traceSeparation * ‖(v : H)‖ ≤ ‖B v‖ := by
  let p := P.baseProjection v
  let r : D := v - p
  have hp : A₀ p = eigenvalue • (p : H) := P.base_eigen v
  have hGraph := P.graphSize_le hv
  have hDefect : ‖A₀ v - eigenvalue • (v : H)‖ ≤
      (P.operatorError * P.graphBound) * ‖(v : H)‖ := by
    rw [← hv, mul_assoc]
    exact (P.operator_estimate v).trans
      (mul_le_mul_of_nonneg_left hGraph P.operatorError_nonneg)
  have hMass : ‖(r : H)‖ ≤ P.massError * ‖(v : H)‖ := by
    have hb : ‖(r : H)‖ * P.gap ≤ (P.operatorError * P.graphBound) * ‖(v : H)‖ := by
      rw [mul_comm ‖(r : H)‖]
      exact (P.gap_estimate v).trans hDefect
    simpa only [massError, div_mul_eq_mul_div] using (le_div_iff₀ P.gap_pos).mpr hb
  have hRes : A₀ r - eigenvalue • (r : H) = A₀ v - eigenvalue • (v : H) := by
    simp only [r, map_sub, Submodule.coe_sub, smul_sub, hp]
    abel
  have hResDefect : ‖A₀ r - eigenvalue • (r : H)‖ ≤
      (P.operatorError * P.graphBound) * ‖(v : H)‖ := by
    rw [hRes]
    exact hDefect
  have hAr : ‖A₀ r‖ ≤ (P.operatorError * P.graphBound) * ‖(v : H)‖ + ‖eigenvalue‖ * ‖(r : H)‖ := calc
    ‖A₀ r‖ = ‖(A₀ r - eigenvalue • (r : H)) + eigenvalue • (r : H)‖ := by rw [sub_add_cancel]
    _ ≤ _ := (norm_add_le _ _).trans (add_le_add hResDefect (norm_smul eigenvalue (r : H)).le)
  have hRGraph : operatorGraphSize A₀ r ≤ P.graphError * ‖(v : H)‖ := by
    have hm := mul_le_mul_of_nonneg_left hMass (norm_nonneg eigenvalue)
    unfold operatorGraphSize graphError
    linarith only [hAr, hMass, hm]
  have hClose : ‖B v - B₀ p‖ ≤ P.traceLeakage * ‖(v : H)‖ := calc
    ‖B v - B₀ p‖ = ‖(B v - B₀ v) + B₀ r‖ := by
      congr 1
      simp only [r, map_sub]
      abel
    _ ≤ ‖B v - B₀ v‖ + ‖B₀ r‖ := norm_add_le _ _
    _ ≤ P.traceError * (P.graphBound * ‖(v : H)‖) +
        P.baseTraceBound * (P.graphError * ‖(v : H)‖) :=
      add_le_add ((P.trace_estimate v).trans (mul_le_mul_of_nonneg_left hGraph P.traceError_nonneg))
        ((P.base_trace_bound r).trans (mul_le_mul_of_nonneg_left hRGraph P.baseTraceBound_nonneg))
    _ = _ := by unfold traceLeakage; ring
  have hNP : ‖(v : H)‖ ≤ ‖(p : H)‖ + ‖(r : H)‖ := calc
    ‖(v : H)‖ = ‖(p : H) + (r : H)‖ := by
      dsimp only [r]
      rw [Submodule.coe_sub, add_comm (p : H), sub_add_cancel]
    _ ≤ _ := norm_add_le _ _
  have hlP : (1 - P.massError) * ‖(v : H)‖ ≤ ‖(p : H)‖ := by
    linarith only [hMass, hNP]
  have hl := (mul_le_mul_of_nonneg_left hlP P.baseTraceLower_nonneg).trans (P.base_trace_lower p hp)
  have hut : ‖B₀ p‖ ≤ ‖B v‖ + ‖B v - B₀ p‖ := calc
    ‖B₀ p‖ = ‖B v - (B v - B₀ p)‖ := by rw [sub_sub_cancel]
    _ ≤ _ := norm_sub_le _ _
  refine ⟨hClose, ?_⟩
  unfold traceSeparation
  linarith only [hClose, hl, hut]

/-- Reference-orthogonal tests pair with any perturbed trace by at most the
explicit perturbation ratio times the two norms. -/
theorem norm_inner_le_of_mem_trace {φ z : Y}
    (hφ : φ ∈ (operatorTraceSpace A₀ B₀ eigenvalue)ᗮ)
    (hz : z ∈ operatorTraceSpace A B eigenvalue) (hSep : 0 < P.traceSeparation) :
    ‖⟪z, φ⟫_𝕜‖ ≤ (P.traceLeakage / P.traceSeparation) * ‖z‖ * ‖φ‖ := by
  obtain ⟨v, hv, rfl⟩ := mem_operatorTraceSpace_iff.mp hz
  have hBase : B₀ (P.baseProjection v) ∈ operatorTraceSpace A₀ B₀ eigenvalue :=
    mem_operatorTraceSpace_iff.mpr ⟨_, P.base_eigen v, rfl⟩
  obtain ⟨hLeak, hLower⟩ := P.eigenstate_trace_bounds hv
  have hSize : ‖(v : H)‖ ≤ ‖B v‖ / P.traceSeparation :=
    (le_div_iff₀ hSep).mpr (by simpa only [mul_comm ‖(v : H)‖] using hLower)
  calc
    ‖⟪B v, φ⟫_𝕜‖ ≤ ‖B v - B₀ (P.baseProjection v)‖ * ‖φ‖ :=
      norm_inner_le_trace_residual hφ hBase
    _ ≤ P.traceLeakage * ‖(v : H)‖ * ‖φ‖ :=
      mul_le_mul_of_nonneg_right hLeak (norm_nonneg _)
    _ ≤ P.traceLeakage * (‖B v‖ / P.traceSeparation) * ‖φ‖ :=
      mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hSize P.traceLeakage_nonneg) (norm_nonneg _)
    _ = _ := by ring

/-- Operator and trace perturbation bounds control the projection of a
reference-orthogonal test onto the actual perturbed trace space. -/
theorem norm_starProjection_le
    [(operatorTraceSpace A B eigenvalue).HasOrthogonalProjection] {φ : Y}
    (hφ : φ ∈ (operatorTraceSpace A₀ B₀ eigenvalue)ᗮ) (hSep : 0 < P.traceSeparation) :
    ‖(operatorTraceSpace A B eigenvalue).starProjection φ‖ ≤
      (P.traceLeakage / P.traceSeparation) * ‖φ‖ := by
  let T := operatorTraceSpace A B eigenvalue
  let q := T.starProjection φ
  have hq : q ∈ T := T.starProjection_apply_mem φ
  have hor := Submodule.sub_starProjection_mem_orthogonal (K := T) φ
  have hZero : ⟪q, φ - q⟫_𝕜 = 0 := (T.mem_orthogonal _).mp hor q hq
  rw [inner_sub_right, sub_eq_zero] at hZero
  have hInner := P.norm_inner_le_of_mem_trace hφ hq hSep
  rw [hZero, ← inner_self_re_eq_norm, inner_self_eq_norm_mul_norm] at hInner
  change ‖q‖ ≤ _
  rcases eq_or_lt_of_le (norm_nonneg q) with hz | hqpos
  · rw [← hz]
    exact mul_nonneg (div_nonneg P.traceLeakage_nonneg hSep.le) (norm_nonneg φ)
  · refine le_of_mul_le_mul_right ?_ hqpos
    simpa only [mul_right_comm (P.traceLeakage / P.traceSeparation)] using hInner

/-- A reference-orthogonal test still excludes matching if the measured
pairing exceeds the explicit leakage bound. -/
theorem not_mem_of_trace_witness
    [(operatorTraceSpace A B eigenvalue).HasOrthogonalProjection] {g φ : Y}
    (hφ : φ ∈ (operatorTraceSpace A₀ B₀ eigenvalue)ᗮ) (hSep : 0 < P.traceSeparation)
    (detects : ‖g‖ * ((P.traceLeakage / P.traceSeparation) * ‖φ‖) < ‖⟪g, φ⟫_𝕜‖) :
    g ∉ operatorTraceSpace A B eigenvalue :=
  not_mem_of_approximate_trace_witness
    ((mul_le_mul_of_nonneg_left (P.norm_starProjection_le hφ hSep) (norm_nonneg g)).trans_lt detects)

/-- A reference pairing and a bound on the change of the prescribed trace
suffice to check the certificate without projecting onto the perturbed space. -/
theorem not_mem_of_reference_trace_witness
    {g₀ g φ : Y} {e : ℝ}
    (hφ : φ ∈ (operatorTraceSpace A₀ B₀ eigenvalue)ᗮ) (hSep : 0 < P.traceSeparation)
    (he : ‖g - g₀‖ ≤ e)
    (detects : (e + (‖g₀‖ + e) * (P.traceLeakage / P.traceSeparation)) * ‖φ‖ < ‖⟪g₀, φ⟫_𝕜‖) :
    g ∉ operatorTraceSpace A B eigenvalue := by
  intro hg
  have hPair := P.norm_inner_le_of_mem_trace hφ hg hSep
  have hG : ‖g‖ ≤ ‖g₀‖ + e := calc
    ‖g‖ = ‖(g - g₀) + g₀‖ := by rw [sub_add_cancel]
    _ ≤ ‖g - g₀‖ + ‖g₀‖ := norm_add_le _ _
    _ ≤ _ := by linarith
  have hRatio : 0 ≤ P.traceLeakage / P.traceSeparation := div_nonneg P.traceLeakage_nonneg hSep.le
  have hPerturbed : ‖⟪g, φ⟫_𝕜‖ ≤ (P.traceLeakage / P.traceSeparation) * (‖g₀‖ + e) * ‖φ‖ :=
    hPair.trans (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hG hRatio) (norm_nonneg φ))
  have hError : ‖⟪g₀ - g, φ⟫_𝕜‖ ≤ e * ‖φ‖ := by
    have h := norm_inner_le_norm (𝕜 := 𝕜) (g₀ - g) φ
    rw [norm_sub_rev] at h
    exact h.trans (mul_le_mul_of_nonneg_right he (norm_nonneg φ))
  have hBound : ‖⟪g₀, φ⟫_𝕜‖ ≤ (e + (‖g₀‖ + e) * (P.traceLeakage / P.traceSeparation)) * ‖φ‖ :=
    calc
      ‖⟪g₀, φ⟫_𝕜‖ = ‖⟪g₀ - g, φ⟫_𝕜 + ⟪g, φ⟫_𝕜‖ := by
        rw [← inner_add_left, sub_add_cancel]
      _ ≤ ‖⟪g₀ - g, φ⟫_𝕜‖ + ‖⟪g, φ⟫_𝕜‖ := norm_add_le _ _
      _ ≤ _ := by linarith only [hError, hPerturbed]
  exact (not_lt_of_ge hBound) detects

end MappedTracePerturbation

/-- A symmetric operator on a common domain cannot have a generalized
eigenvector whose image under `A - eigenvalue` is a nonzero eigenvector at the
same real eigenvalue. -/
theorem eq_zero_of_symmetric_generalized_eigenstate
    {D : Submodule 𝕜 H} (A : D →ₗ[𝕜] H)
    (hSym : ∀ v w : D, ⟪(v : H), A w⟫_𝕜 = ⟪A v, (w : H)⟫_𝕜)
    {eigenvalue : ℝ} {v w : D} (hEigen : A v = (eigenvalue : 𝕜) • (v : H))
    (hGeneralized : A w - (eigenvalue : 𝕜) • (w : H) = (v : H)) :
    v = 0 := by
  have hZero : ⟪(v : H), A w - (eigenvalue : 𝕜) • (w : H)⟫_𝕜 = 0 := by
    rw [inner_sub_right, hSym v w, hEigen, inner_smul_left, inner_smul_right]
    simp
  rw [hGeneralized] at hZero
  apply Subtype.ext
  exact inner_self_eq_zero.mp hZero

end InverseScattering
