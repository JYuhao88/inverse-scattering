module

public import Mathlib.Topology.Algebra.Polynomial
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Normed.Module.FiniteDimension
import Mathlib.LinearAlgebra.Dual.Lemmas
import Mathlib.Algebra.Polynomial.Degree.Lemmas

/-!
# Angular separation from a projected jet kernel

The coordinate retained from a two-dimensional angular chart gives the vector
`(1, x, ..., x^N)`. A subspace of dimension at most `N` cannot approximate this
vector to order little-o of `‖x‖^N` along any nonzero sequence tending to zero.
The scattering-theoretic bound on the kernel dimension is a separate input.
-/

public section

set_option autoImplicit false

open Polynomial Filter Topology Asymptotics

namespace InverseScattering

variable {N : ℕ} {x : ℕ → ℂ}

/-- Successively remove the factors of `X` forced by a vanishing normalized evaluation. -/
theorem angularJet_polynomial_eq_zero {p : ℂ[X]} (hdeg : p.natDegree ≤ N)
    (hx : Tendsto x atTop (𝓝 0)) (hne : ∀ i, x i ≠ 0)
    (h : Tendsto (fun i => p.eval (x i) / x i ^ N) atTop (𝓝 0)) : p = 0 := by
  induction N generalizing p with
  | zero =>
    simp only [pow_zero, div_one] at h
    have hp : p.eval 0 = 0 := tendsto_nhds_unique ((p.continuous.tendsto 0).comp hx) h
    exact (eq_C_of_natDegree_eq_zero (Nat.eq_zero_of_le_zero hdeg)).trans
      (by rw [coeff_zero_eq_eval_zero, hp, map_zero])
  | succ n ih =>
    have ht := h.mul (hx.pow (n + 1))
    simp only [zero_mul] at ht
    have hev : Tendsto (fun i => p.eval (x i)) atTop (𝓝 0) :=
      ht.congr' (Eventually.of_forall fun i => div_mul_cancel₀ _ (pow_ne_zero _ (hne i)))
    have hp : p.eval 0 = 0 := tendsto_nhds_unique ((p.continuous.tendsto 0).comp hx) hev
    rw [← coeff_zero_eq_eval_zero] at hp
    obtain ⟨q, rfl⟩ := X_dvd_iff.mpr hp
    by_cases hq : q = 0
    · rw [hq, mul_zero]
    rw [natDegree_X_mul hq] at hdeg
    have hq' : q = 0 := ih (Nat.le_of_succ_le_succ hdeg) (h.congr'
      (Eventually.of_forall fun i => by
        rw [eval_mul, eval_X, pow_succ', mul_div_mul_left _ _ (hne i)]))
    rw [hq', mul_zero]

/-- The scalar order obstruction, stated in norm little-o notation. -/
theorem angularJet_polynomial_not_littleO {p : ℂ[X]} (hp : p ≠ 0) (hdeg : p.natDegree ≤ N)
    (hx : Tendsto x atTop (𝓝 0)) (hne : ∀ i, x i ≠ 0) :
    ¬ (fun i => p.eval (x i)) =o[atTop] (fun i => ‖x i‖ ^ N) := by
  intro h
  have h' : (fun i => p.eval (x i)) =o[atTop] (fun i => x i ^ N) :=
    isLittleO_norm_right.mp (by simpa only [norm_pow] using h)
  exact hp (angularJet_polynomial_eq_zero hdeg hx hne h'.tendsto_div_nhds_zero)

/-- A nonzero functional on the monomial vector gives a nonzero polynomial. -/
theorem angularJet_linear_polynomial
    (L : (Fin (N + 1) → ℂ) →ₗ[ℂ] ℂ) (hL : L ≠ 0) :
    ∃ p : ℂ[X], p ≠ 0 ∧ p.natDegree ≤ N ∧
      ∀ t : ℂ, p.eval t = L (fun i => t ^ (i : ℕ)) := by
  let e := Pi.basisFun ℂ (Fin (N + 1))
  let p : ℂ[X] := ∑ i : Fin (N + 1), C (L (e i)) * X ^ (i : ℕ)
  refine ⟨p, ?_, ?_, ?_⟩
  · intro hp
    apply hL
    apply e.ext
    intro i
    have h := congrArg (fun q : ℂ[X] => q.coeff (i : ℕ)) hp
    simpa [p, finsetSum_coeff, coeff_C_mul_X_pow, Fin.val_inj] using h
  · exact natDegree_sum_le_of_forall_le _ _ fun i _ =>
      (natDegree_C_mul_X_pow_le _ _).trans (Nat.le_of_lt_succ i.isLt)
  · intro t
    have h := congrArg L (e.sum_repr (fun i => t ^ (i : ℕ)))
    simp only [e, map_sum, map_smul, Pi.basisFun_repr, smul_eq_mul] at h
    rw [← h]
    simp only [p, e, eval_finsetSum, eval_mul, eval_C, eval_pow, eval_X, mul_comm]

/-- The dimension obstruction at the end of the angular jet argument.
The candidate sequence `v` can be any sequence in the projected kernel. -/
theorem angularJet_no_approximation (K : Submodule ℂ (Fin (N + 1) → ℂ))
    (hdim : Module.finrank ℂ K ≤ N) (hx : Tendsto x atTop (𝓝 0)) (hne : ∀ i, x i ≠ 0)
    (v : ℕ → Fin (N + 1) → ℂ) (hv : ∀ i, v i ∈ K) :
    ¬ (fun i => (fun j : Fin (N + 1) => x i ^ (j : ℕ)) - v i) =o[atTop]
      (fun i => ‖x i‖ ^ N) := by
  have hlt : K < ⊤ := by
    refine lt_top_iff_ne_top.mpr fun heq => ?_
    rw [heq, finrank_top, Module.finrank_pi, Fintype.card_fin] at hdim
    exact Nat.not_succ_le_self N hdim
  obtain ⟨L, hL, hker⟩ := K.exists_le_ker_of_lt_top hlt
  obtain ⟨p, hp, hdeg, heval⟩ := angularJet_linear_polynomial L hL
  intro h
  let w := fun i => (fun j : Fin (N + 1) => x i ^ (j : ℕ)) - v i
  have ht : Tendsto (fun i => (x i ^ N)⁻¹ • w i) atTop (𝓝 0) := by
    rw [tendsto_zero_iff_norm_tendsto_zero]
    simpa only [w, norm_smul, norm_inv, norm_pow, div_eq_inv_mul] using
      h.norm_left.tendsto_div_nhds_zero
  have hzero (i : ℕ) : L (v i) = 0 := hker (hv i)
  apply hp
  apply angularJet_polynomial_eq_zero hdeg hx hne
  simpa only [Function.comp_def, w, map_smul, map_sub, hzero, sub_zero, map_zero,
    smul_eq_mul, div_eq_inv_mul, heval] using (L.continuous_of_finiteDimensional.tendsto 0).comp ht

/-- Projecting the synthesis kernel onto any chosen coordinate powers does not
increase dimension. No rank hypothesis on the projection itself is needed. -/
theorem angularJet_no_projected_kernel_approximation
    {E F : Type*} [AddCommGroup E] [Module ℂ E] [AddCommGroup F] [Module ℂ F]
    (A : E →ₗ[ℂ] F) [FiniteDimensional ℂ (LinearMap.ker A)]
    (P : E →ₗ[ℂ] (Fin (N + 1) → ℂ)) (hdim : Module.finrank ℂ (LinearMap.ker A) ≤ N)
    (hx : Tendsto x atTop (𝓝 0)) (hne : ∀ i, x i ≠ 0) (u : ℕ → E) (hu : ∀ i, A (u i) = 0) :
    ¬ (fun i => (fun j : Fin (N + 1) => x i ^ (j : ℕ)) - P (u i)) =o[atTop]
      (fun i => ‖x i‖ ^ N) :=
  angularJet_no_approximation ((LinearMap.ker A).map P)
    ((Submodule.finrank_map_le P _).trans hdim) hx hne (fun i => P (u i))
    (fun i => ⟨u i, LinearMap.mem_ker.mpr (hu i), rfl⟩)

end InverseScattering
