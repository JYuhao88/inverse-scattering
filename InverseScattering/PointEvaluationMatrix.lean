module

public import Mathlib.LinearAlgebra.Matrix.ToLinearEquiv
import Mathlib.LinearAlgebra.Dimension.StrongRankCondition
import Mathlib.LinearAlgebra.Dual.Lemmas
import Mathlib.LinearAlgebra.StdBasis

/-! # Detecting independent functions through distinct point samples -/

public section

open scoped BigOperators Matrix

set_option autoImplicit false

namespace InverseScattering

/-- A family of \(n\) scalar functions is linearly independent exactly when
one can sample \(n\) distinct points and obtain a nonsingular square
evaluation matrix. The domain need not carry a topology. -/
theorem linearIndependent_iff_exists_det_pointEvaluation_ne_zero
    {K X : Type*} [Field K] {n : ℕ} (f : Fin n → X → K) :
    LinearIndependent K f ↔ ∃ x : Fin n ↪ X,
      (Matrix.of (fun i j => f j (x i)) : Matrix (Fin n) (Fin n) K).det ≠ 0 := by
  classical
  constructor
  · intro hf
    let row (x : X) : Fin n → K := fun j => f j x
    let S := Submodule.span K (Set.range row)
    have hSpan : S = ⊤ := by
      by_contra h
      obtain ⟨φ, hφ, hMap⟩ := Submodule.exists_dual_map_eq_bot_of_lt_top
        (lt_top_iff_ne_top.mpr h) inferInstance
      let b := Pi.basisFun K (Fin n)
      let c : Fin n → K := fun j => φ (b j)
      have hEval (y : Fin n → K) : φ y = ∑ j, c j * y j := by
        calc
          _ = φ (∑ j, b.repr y j • b j) := congrArg φ (b.sum_repr y).symm
          _ = _ := by
            simp only [map_sum, map_smul, c, b, Pi.basisFun_repr, smul_eq_mul, mul_comm]
      have hRows (x : X) : φ (row x) = 0 := by
        have hm : φ (row x) ∈ S.map φ := Submodule.mem_map.mpr
          ⟨row x, Submodule.subset_span ⟨x, rfl⟩, rfl⟩
        rwa [hMap, Submodule.mem_bot] at hm
      have hRel : (∑ j, c j • f j) = 0 := by
        funext x
        simpa only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul, Pi.zero_apply, row] using
          (hEval (row x)).symm.trans (hRows x)
      have hCoeffs := Fintype.linearIndependent_iff.mp hf c hRel
      apply hφ
      ext y
      simp [hEval, hCoeffs]
    have hDim : Module.finrank K S = n := by
      rw [hSpan, finrank_top]
      simp
    obtain ⟨rows, hRows, -, hInd⟩ :=
      Submodule.exists_fun_fin_finrank_span_eq K (Set.range row)
    choose x hx using hRows
    let e : Fin n ≃ Fin (Module.finrank K S) := finCongr hDim.symm
    let sample : Fin n ↪ X :=
      ⟨x ∘ e, fun i j hij => e.injective (hInd.injective (by
        rw [← hx (e i), ← hx (e j)]
        exact congrArg row hij))⟩
    refine ⟨sample, ?_⟩
    let M : Matrix (Fin n) (Fin n) K := Matrix.of (fun i j => f j (sample i))
    have hM : LinearIndependent K (fun i => M i) := by
      convert hInd.comp e e.injective using 1
      ext i j
      exact congrFun (hx (e i)) j
    intro hd
    obtain ⟨c, hne, hEq⟩ := Matrix.exists_vecMul_eq_zero_iff.mpr hd
    have hRel : (∑ i, c i • M i) = 0 := by
      funext j
      simpa only [Matrix.vecMul, dotProduct, Finset.sum_apply, Pi.smul_apply, smul_eq_mul]
        using congrFun hEq j
    exact hne (funext (Fintype.linearIndependent_iff.mp hM c hRel))
  · rintro ⟨x, hx⟩
    let M : Matrix (Fin n) (Fin n) K := Matrix.of (fun i j => f j (x i))
    apply Fintype.linearIndependent_iff.mpr
    intro c hRel i
    have hEq : M *ᵥ c = 0 := by
      funext j
      simpa [M, Matrix.mulVec, dotProduct, Finset.sum_apply, smul_eq_mul, mul_comm] using
        congrFun hRel (x j)
    have hc := Matrix.eq_zero_of_mulVec_eq_zero hx hEq
    exact congrFun hc i

end InverseScattering
