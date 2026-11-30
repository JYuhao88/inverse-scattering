module

public import Mathlib.LinearAlgebra.Complex.FiniteDimensional
public import Mathlib.LinearAlgebra.Dimension.DivisionRing
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.LinearAlgebra.LinearIndependent.Lemmas
import Mathlib.Tactic.LinearCombination

/-! # Finite-dimensional rank tests for shape-derivative evaluations -/

public section

set_option autoImplicit false

namespace InverseScattering

/-- Complex spanning gives a lower bound for the real rank of the shape response,
even when the input velocities and the derivative map are only real-linear. -/
theorem shapeJet_finrank_le_realRange {V : Type*} [AddCommGroup V] [Module ℝ V]
    {n : ℕ} (T : V →ₗ[ℝ] (Fin n → ℂ))
    (hspan : Submodule.span ℂ (Set.range T) = ⊤) :
    n ≤ Module.finrank ℝ T.range := by
  have h := Submodule.finrank_span_le_finrank (R := ℝ) (K := ℂ) T.range
    (Module.Finite.iff_fg.mp inferInstance)
  rwa [LinearMap.coe_range, hspan, finrank_top, Module.finrank_pi, Fintype.card_fin] at h

private theorem two_le_finrank_of_independent_pair {W : Type*} [AddCommGroup W] [Module ℝ W]
    [Module.Finite ℝ W] {S : Submodule ℝ W} {z w : W} (hz : z ∈ S) (hw : w ∈ S)
    (hind : LinearIndependent ℝ ![z, w]) : 2 ≤ Module.finrank ℝ S := by
  have h : LinearIndependent ℝ ![(⟨z, hz⟩ : S), (⟨w, hw⟩ : S)] := by
    rw [LinearIndependent.pair_iff] at hind ⊢
    intro a b hab
    exact hind a b (congrArg Subtype.val hab)
  simpa using h.fintype_card_le_finrank

/-- Two complex boundary kernel values give real rank two when their phases
are distinct modulo π. Apply this to the real response range when the kernel
representation puts both values in that range. -/
theorem shapeKernel_rank_two_of_distinct_phase {S : Submodule ℝ ℂ} {z w : ℂ}
    (hz : z ∈ S) (hw : w ∈ S) (hphase : (star z * w).im ≠ 0) :
    2 ≤ Module.finrank ℝ S := by
  apply two_le_finrank_of_independent_pair hz hw
  rw [LinearIndependent.pair_iff]
  intro a b hab
  have hR : a * z.re + b * w.re = 0 := by
    simpa [Complex.add_re, Complex.smul_re] using congrArg Complex.re hab
  have hI : a * z.im + b * w.im = 0 := by
    simpa [Complex.add_im, Complex.smul_im] using congrArg Complex.im hab
  have hdet : z.re * w.im - z.im * w.re ≠ 0 := by
    simpa [Complex.mul_im, sub_eq_add_neg, neg_mul] using hphase
  have ha : a * (z.re * w.im - z.im * w.re) = 0 := by
    linear_combination w.im * hR - w.re * hI
  have hb : b * (z.re * w.im - z.im * w.re) = 0 := by
    linear_combination z.re * hI - z.im * hR
  exact ⟨(mul_eq_zero.mp ha).resolve_right hdet, (mul_eq_zero.mp hb).resolve_right hdet⟩

/-- For a pair of parity observations, one response supported
in the even coordinate and one with a nonzero odd coordinate give real rank
at least two. The responses may be boundary kernel samples. -/
theorem shapeKernel_rank_two_of_separated_responses
    {S : Submodule ℝ (ℂ × ℂ)} {z w : ℂ × ℂ} (hz : z ∈ S) (hw : w ∈ S)
    (hze : z.1 ≠ 0) (hzo : z.2 = 0) (hwo : w.2 ≠ 0) :
    2 ≤ Module.finrank ℝ S := by
  apply two_le_finrank_of_independent_pair hz hw
  rw [LinearIndependent.pair_iff]
  intro a b hab
  have hb : b • w.2 = 0 := by
    simpa [hzo] using congrArg Prod.snd hab
  have hb' : b = 0 := (smul_eq_zero.mp hb).resolve_right hwo
  have ha : a • z.1 = 0 := by
    simpa [hb'] using congrArg Prod.fst hab
  exact ⟨(smul_eq_zero.mp ha).resolve_right hze, hb'⟩

/-- Several marked boundary probes can give independent responses having no
odd component. These add to the observed odd rank even if no individual
shape velocity has been chosen to isolate a single odd observation. Here
`S` is the finite-dimensional space of joint evaluations of real velocities. -/
theorem joint_shape_rank_of_even_probes {S : Type*} [AddCommGroup S] [Module ℝ S]
    [Module.Finite ℝ S] {m n : ℕ} (oddProjection : S →ₗ[ℝ] (Fin n → ℂ))
    (evenProbes : Fin m → S) (hEven : LinearIndependent ℝ evenProbes)
    (hPure : ∀ i, oddProjection (evenProbes i) = 0)
    (hOdd : Submodule.span ℂ (Set.range oddProjection) = ⊤) :
    m + n ≤ Module.finrank ℝ S := by
  let v : Fin m → oddProjection.ker := fun i => ⟨evenProbes i, hPure i⟩
  have hind : LinearIndependent ℝ v :=
    LinearIndependent.of_comp oddProjection.ker.subtype hEven
  have hker : m ≤ Module.finrank ℝ oddProjection.ker := by
    simpa using hind.fintype_card_le_finrank
  have hrange := shapeJet_finrank_le_realRange oddProjection hOdd
  rw [← oddProjection.finrank_range_add_finrank_ker, add_comm m n]
  exact Nat.add_le_add hrange hker

/-- At a common Dirichlet wall the same real normal velocity multiplies
both prescribed normal derivatives. A rank-two inner response has a
direction that cannot be compensated by any such velocity. -/
theorem exists_shape_response_outside_normal_line {V W : Type*}
    [AddCommGroup V] [Module ℝ V] [AddCommGroup W] [Module ℝ W] [Module.Finite ℝ W]
    (T : V →ₗ[ℝ] W) (g : W) (hRank : 2 ≤ Module.finrank ℝ T.range) :
    ∃ h : V, ∀ v : ℝ, T h ≠ v • g := by
  classical
  by_contra! h
  have hsub : T.range ≤ Submodule.span ℝ {g} := by
    rintro y ⟨x, rfl⟩
    obtain ⟨v, hv⟩ := h x
    rw [hv]
    exact Submodule.smul_mem _ v (Submodule.subset_span (Set.mem_singleton g))
  have hle : Module.finrank ℝ (Submodule.span ℝ {g}) ≤ 1 :=
    (finrank_span_le_card ({g} : Set W)).trans (by simp)
  exact (by decide : ¬ 2 ≤ 1) (hRank.trans ((Submodule.finrank_mono hsub).trans hle))

/-- Full real spans of nowhere-zero kernel and weight samples do not survive
pointwise weighting. Here both product samples equal one. -/
theorem shapeKernel_pointwise_weighting_can_collapse_real_span :
    let K : Fin 2 → ℂ := ![1, Complex.I]
    let W : Fin 2 → ℂ := ![1, -Complex.I]
    (∀ i, K i ≠ 0 ∧ W i ≠ 0) ∧
      Submodule.span ℝ (Set.range K) = ⊤ ∧
      Submodule.span ℝ (Set.range W) = ⊤ ∧
      (∀ i, K i * W i = 1) ∧
      Module.finrank ℝ (Submodule.span ℝ (Set.range fun i => K i * W i)) = 1 := by
  dsimp only
  let K : Fin 2 → ℂ := ![1, Complex.I]
  let W : Fin 2 → ℂ := ![1, -Complex.I]
  have fullSpan (U : Fin 2 → ℂ) (h : (star (U 0) * U 1).im ≠ 0) :
      Submodule.span ℝ (Set.range U) = ⊤ := by
    have hRank := shapeKernel_rank_two_of_distinct_phase
      (S := Submodule.span ℝ (Set.range U))
      (Submodule.subset_span (Set.mem_range_self 0))
      (Submodule.subset_span (Set.mem_range_self 1)) h
    exact Submodule.eq_top_of_finrank_eq (le_antisymm (Submodule.finrank_le _)
      (by simpa only [Complex.finrank_real_complex] using hRank))
  have hProduct : ∀ i, K i * W i = 1 := by
    intro i
    fin_cases i <;> simp [K, W, Complex.I_mul_I]
  refine ⟨?_, fullSpan K (by simp [K]), fullSpan W (by simp [W]), hProduct, ?_⟩
  · intro i
    fin_cases i <;> simp [Complex.I_ne_zero]
  · change Module.finrank ℝ (Submodule.span ℝ (Set.range fun i => K i * W i)) = 1
    rw [show (fun i => K i * W i) = fun _ => (1 : ℂ) from funext hProduct, Set.range_const]
    exact finrank_span_singleton (one_ne_zero : (1 : ℂ) ≠ 0)

/-- A nonzero imaginary mixed-site minor is compatible with every
same-site response lying in a real line. -/
theorem shapeKernel_mixed_site_minor_nonzero_with_same_site_phase_lines :
    let q₁ : Fin 2 → ℂ := ![1, 0]
    let q₂ : Fin 2 → ℂ := ![0, Complex.I]
    let response (q : Fin 2 → ℂ) (a b : ℝ) := a • q 0 + b • q 1
    (q₁ 0 * star (q₂ 1) - q₁ 1 * star (q₂ 0)).im = -1 ∧
      ∀ a b c d : ℝ,
        (response q₁ a b * star (response q₁ c d)).im = 0 ∧
        (response q₂ a b * star (response q₂ c d)).im = 0 := by
  dsimp only
  constructor
  · simp
  · intro a b c d
    simp [Complex.mul_im]

end InverseScattering
