module

public import Mathlib.Analysis.Normed.Operator.Basic
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.LinearAlgebra.Quotient.Basic

/-! Finite frames of iterated scattering directions modulo known matching data. -/

public section

namespace InverseScattering

/-- A frame independent modulo a known matching subspace cannot fit in a matching
space whose remaining dimension is smaller than the size of the frame. -/
theorem exists_not_mem_of_quotient_frame
    {K E : Type*} [Field K] [AddCommGroup E] [Module K E]
    {B M : Submodule K E} [Module.Finite K M] (hBM : B ≤ M)
    {N : ℕ} (v : Fin N → E)
    (hInd : LinearIndependent K (fun i => B.mkQ (v i)))
    (hDim : Module.finrank K M < Module.finrank K B + N) :
    ∃ i, v i ∉ M := by
  classical
  by_contra! hAll
  let B₀ := B.comap M.subtype
  let v₀ (i : Fin N) : M := ⟨v i, hAll i⟩
  let L : M ⧸ B₀ →ₗ[K] E ⧸ B :=
    B₀.liftQ (B.mkQ.comp M.subtype) (by
      intro x hx
      exact (Submodule.Quotient.mk_eq_zero B).2 hx)
  have hComp : LinearIndependent K (L ∘ fun i => B₀.mkQ (v₀ i)) := hInd
  have hLI := hComp.of_comp L
  have hCard : N ≤ Module.finrank K (M ⧸ B₀) := by
    simpa using hLI.fintype_card_le_finrank
  have hSplit := B₀.finrank_quotient_add_finrank
  have hBase : Module.finrank K B₀ = Module.finrank K B :=
    (Submodule.comapSubtypeEquivOfLe hBM).finrank_eq
  omega

/-- If the original input matches, and its positive cyclic iterates outnumber the
remaining matching dimensions, a commutator is nonzero on a finite cyclic probe. -/
theorem exists_nonzero_commutator_of_quotient_frame
    {K E : Type*} [Field K] [AddCommGroup E] [Module K E]
    (F D : Module.End K E) (f : E) (B : Submodule K E)
    [Module.Finite K (LinearMap.ker D)] (hBase : B ≤ LinearMap.ker D)
    (hf : D f = 0) {N : ℕ}
    (hInd : LinearIndependent K (fun j : Fin N => B.mkQ ((F ^ (j.val + 1)) f)))
    (hDim : Module.finrank K (LinearMap.ker D) < Module.finrank K B + N) :
    ∃ j : Fin N, (D * F - F * D) ((F ^ j.val) f) ≠ 0 := by
  classical
  by_contra! hComm
  have hMatch : ∀ n ≤ N, D ((F ^ n) f) = 0 := by
    intro n
    induction n with
    | zero => simpa using hf
    | succ n ih =>
      intro hn
      have hPrev := ih (Nat.le_of_succ_le hn)
      have hStep : (D * F - F * D) ((F ^ n) f) = 0 :=
        hComm ⟨n, Nat.lt_of_succ_le hn⟩
      have hEq : D (F ((F ^ n) f)) = F (D ((F ^ n) f)) :=
        sub_eq_zero.mp hStep
      rw [pow_succ', Module.End.mul_apply, hEq, hPrev, map_zero]
  obtain ⟨j, hj⟩ := exists_not_mem_of_quotient_frame hBase _ hInd hDim
  exact hj (LinearMap.mem_ker.mpr (hMatch (j.val + 1) (Nat.succ_le_of_lt j.isLt)))

/-- A homogeneous lower bound on vectors annihilating the constraint rows bounds the
operator norm when the constraint codomain is smaller than the coefficient space. -/
theorem le_opNorm_of_finrank_constraint
    {K E W Y : Type*} [NontriviallyNormedField K]
    [NormedAddCommGroup E] [NormedSpace K E] [Module.Finite K E]
    [AddCommGroup W] [Module K W] [Module.Finite K W]
    [NormedAddCommGroup Y] [NormedSpace K Y]
    (C : E →ₗ[K] W) (T : E →L[K] Y)
    (hdim : Module.finrank K W < Module.finrank K E)
    {a : ℝ} (hLower : ∀ x, C x = 0 → a * ‖x‖ ≤ ‖T x‖) :
    a ≤ ‖T‖ := by
  obtain ⟨x, hx, hx0⟩ := (LinearMap.ker C).ne_bot_iff.mp (LinearMap.ker_ne_bot_of_finrank_lt hdim :
    LinearMap.ker C ≠ ⊥)
  exact le_of_mul_le_mul_right
    ((hLower x (LinearMap.mem_ker.mp hx)).trans (T.le_opNorm x)) (norm_pos_iff.mpr hx0)

end InverseScattering
