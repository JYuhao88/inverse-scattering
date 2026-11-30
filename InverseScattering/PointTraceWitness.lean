module

public import Mathlib.LinearAlgebra.FiniteDimensional.Defs
public import Mathlib.LinearAlgebra.Finsupp.LinearCombination
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.LinearAlgebra.Dimension.StrongRankCondition
import Mathlib.LinearAlgebra.Dual.Lemmas
import Mathlib.LinearAlgebra.Pi

/-! # Finite point evaluations that separate a prescribed trace -/

public section

open scoped BigOperators

set_option autoImplicit false

namespace InverseScattering

/-- Nonmembership in a finite-dimensional space of functions is certified by
a linear combination of at most one more point evaluation than the dimension
of the space. Its value on the prescribed function is normalized to one. -/
theorem not_mem_trace_iff_exists_bounded_point_witness
    {K X : Type*} [Field K] (T : Submodule K (X → K)) [FiniteDimensional K T] (g : X → K) :
    g ∉ T ↔ ∃ c : X →₀ K, c.support.card ≤ Module.finrank K T + 1 ∧
      (∀ t ∈ T, (∑ x ∈ c.support, c x * t x) = 0) ∧
      (∑ x ∈ c.support, c x * g x) = 1 := by
  classical
  refine ⟨?_, ?_⟩
  · intro hg
    let K0 : T × K →ₗ[K] K := LinearMap.snd K T K
    let L (x : X) : T × K →ₗ[K] K :=
      (LinearMap.proj (R := K) x).comp (T.subtype.comp (LinearMap.fst K T K)) + g x • K0
    have hL (x : X) (q : T × K) : L x q = q.1.val x + q.2 * g x := by
      simp [L, K0, mul_comm]
    have hKer : (⨅ x, LinearMap.ker (L x)) ≤ LinearMap.ker K0 := by
      intro q hq
      change q.2 = 0
      by_contra hn
      have hsum : (q.1.val : X → K) + q.2 • g = 0 := by
        funext x
        have hx := LinearMap.mem_ker.mp ((Submodule.mem_iInf _).mp hq x)
        simpa only [hL, Pi.add_apply, Pi.smul_apply, Pi.zero_apply, smul_eq_mul] using hx
      have hEq : q.2 • g = -q.1.val := eq_neg_of_add_eq_zero_right hsum
      have hmem : q.2 • g ∈ T := hEq ▸ T.neg_mem q.1.property
      have hmem' := T.smul_mem (q.2)⁻¹ hmem
      rw [smul_smul, inv_mul_cancel₀ hn, one_smul] at hmem'
      exact hg hmem'
    have hSpan := FiniteDimensional.mem_span_of_iInf_ker_le_ker hKer
    obtain ⟨f, hf, hSpanEq, hIndep⟩ :=
      Submodule.exists_fun_fin_finrank_span_eq K (Set.range L)
    choose x hx using hf
    let ι := Fin (Module.finrank K (Submodule.span K (Set.range L)))
    let pick : ι ↪ X := ⟨x, fun i j hij => hIndep.injective (by rw [← hx i, ← hx j, hij])⟩
    have hRank : Module.finrank K (Submodule.span K (Set.range L)) ≤ Module.finrank K T + 1 := by
      calc
        _ ≤ Module.finrank K (T × K →ₗ[K] K) := Submodule.finrank_le _
        _ = Module.finrank K T + 1 := by
          change Module.finrank K (Module.Dual K (T × K)) = _
          rw [Subspace.dual_finrank_eq, Module.finrank_prod, Module.finrank_self]
    rw [← hSpanEq] at hSpan
    obtain ⟨b, hb⟩ := Finsupp.mem_span_range_iff_exists_finsupp.mp hSpan
    let c := b.embDomain pick
    have hComp : L ∘ pick = f := funext hx
    have hc : (c.sum fun i a => a • L i) = K0 := by
      change ((b.embDomain pick).sum fun i a => a • L i) = K0
      rw [← Finsupp.linearCombination_apply, Finsupp.linearCombination_embDomain,
        hComp, Finsupp.linearCombination_apply]
      exact hb
    have hcApply (q : T × K) :
        (∑ i ∈ c.support, c i * (q.1.val i + q.2 * g i)) = q.2 := by
      simpa only [Finsupp.sum, LinearMap.sum_apply, LinearMap.smul_apply,
        smul_eq_mul, hL, K0, LinearMap.snd_apply] using DFunLike.congr_fun hc q
    refine ⟨c, ?_, ?_, ?_⟩
    · change (b.embDomain pick).support.card ≤ _
      rw [Finsupp.support_embDomain, Finset.card_map]
      exact (b.support.card_le_univ.trans_eq (Fintype.card_fin _)).trans hRank
    · intro t ht
      simpa only [zero_mul, add_zero] using hcApply (⟨t, ht⟩, 0)
    · simpa only [Submodule.coe_zero, Pi.zero_apply, one_mul, zero_add] using hcApply (0, 1)
  · rintro ⟨c, -, hzero, hvalue⟩ hmem
    exact zero_ne_one ((hzero g hmem).symm.trans hvalue)

/-- A finitely supported linear combination of point evaluations annihilates
the trace space and detects the prescribed trace exactly when it lies outside. -/
theorem not_mem_trace_iff_exists_point_witness
    {K X : Type*} [Field K] (T : Submodule K (X → K)) [FiniteDimensional K T] (g : X → K) :
    g ∉ T ↔ ∃ c : X →₀ K,
      (∀ t ∈ T, (∑ x ∈ c.support, c x * t x) = 0) ∧
      (∑ x ∈ c.support, c x * g x) = 1 := by
  constructor
  · intro hg
    obtain ⟨c, -, hzero, hvalue⟩ := (not_mem_trace_iff_exists_bounded_point_witness T g).mp hg
    exact ⟨c, hzero, hvalue⟩
  · rintro ⟨c, hzero, hvalue⟩ hmem
    exact zero_ne_one ((hzero g hmem).symm.trans hvalue)

end InverseScattering
