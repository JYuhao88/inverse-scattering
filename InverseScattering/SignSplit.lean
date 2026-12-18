module

public import Mathlib.Analysis.Real.Sqrt
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Sign splitting and the third energy column

The weak equation supplies two columns of boundary pairings. The chain rule
supplies the last diagonal entry. Their spectral consequences use only real
bilinear forms. The domain, trace, compactness and spectral estimates are
inputs to these algebraic arguments.
-/

public section
set_option autoImplicit false

namespace InverseScattering.SignSplit

variable {V : Type*} [AddCommGroup V] [Module ℝ V]

private theorem orthogonalPair (Q : V →ₗ[ℝ] V →ₗ[ℝ] ℝ) (u v : V)
    (huv : Q u v = 0) (hvu : Q v u = 0) (a b : ℝ) :
    Q (a • u + b • v) (a • u + b • v) = a ^ 2 * Q u u + b ^ 2 * Q v v := by
  simp only [map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, smul_eq_mul,
    huv, hvu]
  ring

/-- A second spectral gap is a lower bound off one linear observation.
If the two signs are orthogonal in both mass and energy, one mass is bounded.
Neither sign is assumed to be nonzero. -/
theorem oneSideBound (M Q : V →ₗ[ℝ] V →ₗ[ℝ] ℝ) (L : V →ₗ[ℝ] ℝ)
    {ε C : ℝ} (hε : 0 < ε) (gap : ∀ w : V, L w = 0 → ε * M w w ≤ Q w w)
    (u v : V) (hm : M u v = 0) (hm' : M v u = 0)
    (hq : Q u v = 0) (hq' : Q v u = 0) (hu : Q u u ≤ C) (hv : Q v v ≤ C) :
    M u u ≤ C / ε ∨ M v v ≤ C / ε := by
  by_cases hz : L u = 0
  · left
    rw [le_div_iff₀ hε, mul_comm]
    exact (gap u hz).trans hu
  by_cases h : M u u ≤ C / ε
  · exact Or.inl h
  right
  by_contra h'
  have h₁ := hu.trans_lt ((div_lt_iff₀ hε).mp (lt_of_not_ge h))
  have h₂ := hv.trans_lt ((div_lt_iff₀ hε).mp (lt_of_not_ge h'))
  have hg := gap (L v • u + (-L u) • v) (by
    rw [map_add, map_smul, map_smul, smul_eq_mul, smul_eq_mul]
    ring)
  rw [orthogonalPair M u v hm hm', orthogonalPair Q u v hq hq'] at hg
  linarith only [hg, mul_le_mul_of_nonneg_left h₁.le (sq_nonneg (L v)),
    mul_lt_mul_of_pos_left h₂ (sq_pos_of_ne_zero (neg_ne_zero.mpr hz))]

/-- Complete the third column from symmetry and the identity for the energy
of the absolute value. Only entries in the first two columns of D are used. -/
@[expose] def completed (D : Fin 3 → Fin 3 → ℝ) (i j : Fin 3) : ℝ :=
  if j = 2 then (if i = 2 then D 0 0 else D j i) else D i j

/-- The full bilinear energy of two combinations of u, v and |u| follows
from the two boundary columns. No equation for |u| is used. -/
theorem energyFromBoundary (Q : V →ₗ[ℝ] V →ₗ[ℝ] ℝ)
    (W : Fin 3 → V) (D : Fin 3 → Fin 3 → ℝ)
    (hsym : ∀ u v, Q u v = Q v u)
    (hdata : ∀ i j, j ≠ 2 → Q (W i) (W j) = D i j)
    (habs : Q (W 2) (W 2) = Q (W 0) (W 0)) (a b : Fin 3 → ℝ) :
    Q (∑ i, a i • W i) (∑ j, b j • W j) =
      ∑ i, ∑ j, a i * (b j * completed D i j) := by
  have hentry (i j : Fin 3) : Q (W i) (W j) = completed D i j := by
    unfold completed
    by_cases hj : j = 2
    · rw [ite_eq_left hj]
      by_cases hi : i = 2
      · rw [ite_eq_left hi, hi, hj, habs, hdata 0 0 (by decide)]
      · rw [ite_eq_right hi, hsym, hdata j i hi]
    · rw [ite_eq_right hj, hdata i j hj]
  rw [map_sum Q, LinearMap.sum_apply]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [map_smul Q, LinearMap.smul_apply, smul_eq_mul, map_sum, Finset.mul_sum]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [map_smul, smul_eq_mul, hentry]

variable {F : Type*} [AddCommGroup F] [Module ℝ F]

/-- The group average has nonnegative energy off the strictly low modes.
The fluctuation has positive energy unless it vanishes. Only the averaged
part can reach the spectral endpoint. -/
theorem averageRigidity (Q : V →ₗ[ℝ] V →ₗ[ℝ] ℝ) (P : V →ₗ[ℝ] V)
    (B : V →ₗ[ℝ] F) (hsym : ∀ u v, Q u v = Q v u)
    (horth : ∀ w, Q (P w) (w - P w) = 0)
    (hlow : ∀ w, B w = 0 → 0 ≤ Q (P w) (P w))
    (hrest : ∀ w, w - P w ≠ 0 → 0 < Q (w - P w) (w - P w))
    (w : V) (hw : B w = 0) (he : Q w w ≤ 0) :
    P w = w ∧ Q w w = 0 := by
  have hsum : Q w w = Q (P w) (P w) + Q (w - P w) (w - P w) := by
    have h := orthogonalPair Q (P w) (w - P w) (horth w)
      ((hsym _ _).trans (horth w)) 1 1
    simpa only [one_smul, one_pow, one_mul, add_comm (P w) (w - P w),
      sub_add_cancel] using h
  have hfix : P w = w := by
    by_contra h
    have hpos := hrest w (fun hz => h (sub_eq_zero.mp hz).symm)
    exact (not_lt_of_ge he) (hsum.symm ▸ add_pos_of_nonneg_of_pos (hlow w hw) hpos)
  have hn := hlow w hw
  rw [hfix] at hn
  exact ⟨hfix, le_antisymm he hn⟩

variable [Module.Finite ℝ F]

/-- Three columns admit a Euclidean unit combination invisible to two
linear measurements. This does not require independence of the columns. -/
theorem unitCombination (B : V →ₗ[ℝ] F) (W : Fin 3 → V)
    (hdim : Module.finrank ℝ F ≤ 2) :
    ∃ a : Fin 3 → ℝ, (∑ i, (a i) ^ 2) = 1 ∧ B (∑ i, a i • W i) = 0 := by
  have hdep : ¬ LinearIndependent ℝ (fun i => B (W i)) := by
    intro h
    have hcard : 3 ≤ Module.finrank ℝ F := by simpa using h.fintype_card_le_finrank
    exact (by decide : ¬ (3 : ℕ) ≤ 2) (hcard.trans hdim)
  obtain ⟨c, hc, i, hi⟩ := Fintype.not_linearIndependent_iff.mp hdep
  have hp : 0 < ∑ j, (c j) ^ 2 :=
    Finset.sum_pos' (fun j _ => sq_nonneg _) ⟨i, Finset.mem_univ _, sq_pos_of_ne_zero hi⟩
  let r := Real.sqrt (∑ j, (c j) ^ 2)
  refine ⟨fun j => r⁻¹ * c j, ?_, ?_⟩
  · simp only [mul_pow, ← Finset.mul_sum, inv_pow, r, Real.sq_sqrt hp.le,
      inv_mul_cancel₀ hp.ne']
  · simp only [map_sum, map_smul, mul_smul, ← Finset.smul_sum, hc, smul_zero]

/-- With boundary pairings bounded by δ, the invisible combination has
energy of absolute value at most 3δ. This applies before passing to limits. -/
theorem smallEnergyCombination (Q : V →ₗ[ℝ] V →ₗ[ℝ] ℝ)
    (B : V →ₗ[ℝ] F) (W : Fin 3 → V) (hdim : Module.finrank ℝ F ≤ 2)
    (hsym : ∀ u v, Q u v = Q v u)
    (habs : Q (W 2) (W 2) = Q (W 0) (W 0)) {δ : ℝ} (hδ : 0 ≤ δ)
    (hbound : ∀ i j, j ≠ 2 → |Q (W i) (W j)| ≤ δ) :
    ∃ a : Fin 3 → ℝ, (∑ i, (a i) ^ 2) = 1 ∧ B (∑ i, a i • W i) = 0 ∧
      |Q (∑ i, a i • W i) (∑ i, a i • W i)| ≤ 3 * δ := by
  obtain ⟨a, ha, hk⟩ := unitCombination B W hdim
  refine ⟨a, ha, hk, ?_⟩
  let D := fun i j => Q (W i) (W j)
  have hD (i j : Fin 3) : |completed D i j| ≤ δ := by
    unfold completed D
    split
    · split
      · exact hbound 0 0 (by decide)
      · exact hbound _ _ (by assumption)
    · exact hbound _ _ (by assumption)
  rw [energyFromBoundary Q W D hsym (fun _ _ _ => rfl) habs]
  calc
    _ ≤ ∑ i, ∑ j, |a i * (a j * completed D i j)| := by
      exact (Finset.abs_sum_le_sum_abs _ _).trans
        (Finset.sum_le_sum fun _ _ => Finset.abs_sum_le_sum_abs _ _)
    _ ≤ ∑ i, ∑ j, δ / 2 * ((a i) ^ 2 + (a j) ^ 2) := by
      refine Finset.sum_le_sum fun i _ => Finset.sum_le_sum fun j _ => ?_
      rw [abs_mul, abs_mul, ← mul_assoc]
      apply (mul_le_mul_of_nonneg_left (hD i j)
        (mul_nonneg (abs_nonneg (a i)) (abs_nonneg (a j)))).trans
      have h := sq_nonneg (|a i| - |a j|)
      rw [sub_sq, sq_abs, sq_abs] at h
      linarith only [mul_nonneg hδ h]
    _ = 3 * δ := by
      simp only [← Finset.mul_sum, Finset.sum_add_distrib, Finset.sum_const,
        Finset.card_univ, Fintype.card_fin, nsmul_eq_mul, ha]
      ring

/-- The rank obstruction with an explicit test for the spectral endpoint.
The admissible space V already incorporates the visible restriction. -/
theorem rankObstruction (Q : V →ₗ[ℝ] V →ₗ[ℝ] ℝ) (P : V →ₗ[ℝ] V)
    (B : V →ₗ[ℝ] F) (W : Fin 3 → V) (hdim : Module.finrank ℝ F ≤ 2)
    (hind : LinearIndependent ℝ W) (hsym : ∀ u v, Q u v = Q v u)
    (horth : ∀ w, Q (P w) (w - P w) = 0)
    (hlow : ∀ w, B w = 0 → 0 ≤ Q (P w) (P w))
    (hrest : ∀ w, w - P w ≠ 0 → 0 < Q (w - P w) (w - P w))
    (hend : ∀ w, B w = 0 → P w = w → Q w w = 0 → w = 0)
    (habs : Q (W 2) (W 2) = Q (W 0) (W 0))
    (hzero : ∀ i j, j ≠ 2 → Q (W i) (W j) = 0) : False := by
  obtain ⟨a, ha, hk, he⟩ := smallEnergyCombination Q B W hdim hsym habs
    (le_refl (0 : ℝ)) (by intro i j hj; rw [hzero i j hj, abs_zero])
  have hle := (le_abs_self _).trans (by simpa only [mul_zero] using he :
    |Q (∑ i, a i • W i) (∑ i, a i • W i)| ≤ 0)
  obtain ⟨hfix, hnull⟩ := averageRigidity Q P B hsym horth hlow hrest _ hk hle
  have hz := hend _ hk hfix hnull
  have hall := Fintype.linearIndependent_iff.mp hind a hz
  simp [hall] at ha

end InverseScattering.SignSplit
