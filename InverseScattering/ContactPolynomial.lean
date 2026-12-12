module

public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Normed.Module.Normalize
public import Mathlib.Algebra.Polynomial.Degree.Domain
public import Mathlib.Algebra.Order.BigOperators.GroupWithZero.Finset
public import Mathlib.Data.Fintype.Pigeonhole
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Choose

/-! # Excluding a complete phase turn after polynomial elimination

The input bound uses the product of distances to the frozen roots, with
multiplicities. No lower bound on their moduli or separation is required.
The existence of an analytic crossing and the error estimate obtained by
elimination are paper inputs. -/

public section

set_option autoImplicit false
namespace InverseScattering
open NormedSpace Polynomial

/-- A polynomial curve contained in XY = 1 is constant. This is the obstruction
in the rescaling argument for the uniform Laurent coefficient bound. -/
theorem contactHyperbola_constant {p q : ℂ[X]} (h : p * q = 1) :
    p = C (p.coeff 0) ∧ q = C (q.coeff 0) := by
  have hp : p ≠ 0 := by intro hz; simp [hz] at h
  have hq : q ≠ 0 := by intro hz; simp [hz] at h
  have he := natDegree_mul hp hq
  rw [h, natDegree_one] at he
  exact ⟨eq_C_of_natDegree_eq_zero (by omega), eq_C_of_natDegree_eq_zero (by omega)⟩

private theorem contactChord_one {x y : ℂ} (hy : y ≠ 0) :
    ‖x‖ * ‖NormedSpace.normalize x - NormedSpace.normalize y‖ ≤ 2 * ‖x - y‖ := by
  calc
    _ = ‖‖x‖ • (NormedSpace.normalize x - NormedSpace.normalize y)‖ := by
      rw [norm_smul, Real.norm_of_nonneg (norm_nonneg _)]
    _ = ‖(x - y) + (‖y‖ - ‖x‖) • NormedSpace.normalize y‖ := by
      rw [smul_sub, sub_smul, norm_smul_normalize, norm_smul_normalize]
      congr 1
      abel
    _ ≤ ‖x - y‖ + ‖(‖y‖ - ‖x‖) • NormedSpace.normalize y‖ := norm_add_le _ _
    _ ≤ _ := by
      rw [norm_smul, norm_normalize hy, Real.norm_eq_abs, abs_sub_comm]
      linarith [abs_norm_sub_norm_le x y]

/-- Relative distance controls phase even if the moduli tend to zero. -/
theorem contactChord_relative {x y : ℂ} {ε : ℝ} (hx : x ≠ 0) (hε : ε ≤ 1)
    (h : ‖x-y‖ < ε * (‖x‖ + ‖y‖)) :
    y ≠ 0 ∧ ‖NormedSpace.normalize x - NormedSpace.normalize y‖ < 4 * ε := by
  have hy : y ≠ 0 := by
    intro hz
    rw [hz, sub_zero, norm_zero, add_zero] at h
    exact (not_lt_of_ge (mul_le_of_le_one_left (norm_nonneg x) hε)) h
  refine ⟨hy, (mul_lt_mul_iff_right₀ (add_pos (norm_pos_iff.mpr hx)
    (norm_pos_iff.mpr hy))).mp ?_⟩
  have h₁ := contactChord_one (x := x) hy
  have h₂ := contactChord_one (x := y) hx
  rw [norm_sub_rev (NormedSpace.normalize y), norm_sub_rev y] at h₂
  linarith

/-- A small normalized product forces one root to lie in a short phase arc. -/
theorem contactProduct_phase {n : ℕ} {x : ℂ} (hx : x ≠ 0) (r : Fin n → ℂ)
    {ε : ℝ} (h₀ : 0 ≤ ε) (h₁ : ε ≤ 1)
    (h : (∏ i, ‖x-r i‖) < ε^n * ∏ i, (‖x‖ + ‖r i‖)) :
    ∃ i, r i ≠ 0 ∧ ‖NormedSpace.normalize x - NormedSpace.normalize (r i)‖ < 4 * ε := by
  by_contra hnone
  have hl (i : Fin n) : ε * (‖x‖ + ‖r i‖) ≤ ‖x-r i‖ := by
    exact le_of_not_gt fun ht => hnone ⟨i, contactChord_relative hx h₁ ht⟩
  have hc : (∏ i, ε * (‖x‖ + ‖r i‖)) ≤ ∏ i, ‖x-r i‖ :=
    Finset.prod_le_prod₀
      (fun i _ => mul_nonneg h₀ (add_nonneg (norm_nonneg _) (norm_nonneg _)))
      (fun i _ => hl i)
  rw [Finset.prod_mul_distrib, Finset.prod_const, Finset.card_univ, Fintype.card_fin] at hc
  exact (not_lt_of_ge hc) h

/-- n frozen roots cannot support n+1 sufficiently separated directions of
the complex plane-wave factor, regardless of the radii at which they occur. -/
theorem contactProduct_noTurn {n : ℕ} (r : Fin n → ℂ) (x : Fin (n+1) → ℂ)
    {ε : ℝ} (h₀ : 0 ≤ ε) (h₁ : ε ≤ 1) (hx : ∀ j, x j ≠ 0)
    (hsep : ∀ j k, j ≠ k → 8 * ε ≤ ‖NormedSpace.normalize (x j) - NormedSpace.normalize (x k)‖) :
    ∃ j, ε^n * (∏ i, (‖x j‖ + ‖r i‖)) ≤ ∏ i, ‖x j-r i‖ := by
  by_contra! h
  choose f _hroot hf using fun j => contactProduct_phase (hx j) r h₀ h₁ (h j)
  obtain ⟨j, k, hjk, he⟩ := Fintype.exists_ne_map_eq_of_card_lt f (by simp)
  have a := hf j
  rw [he] at a
  linarith [hsep j k hjk, hf k, norm_sub_le_norm_sub_add_norm_sub
    (NormedSpace.normalize (x j)) (NormedSpace.normalize (r (f k))) (NormedSpace.normalize (x k)),
    norm_sub_rev (NormedSpace.normalize (r (f k))) (NormedSpace.normalize (x k))]

end InverseScattering
