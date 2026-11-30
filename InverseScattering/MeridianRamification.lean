module

public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Calculus.Deriv.Basic
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Algebra.BigOperators.Group.Finset.Basic

/-! # Persistence of the first ramified coefficient -/

public section

open Set Finset

set_option autoImplicit false

namespace InverseScattering

/-- The coefficient equations of the lifted meridian equation, with
`c n y` the coefficient at signed order `n` and height `y`. -/
structure MeridianRamificationRecurrence
    (U : Set ℝ) (m : ℕ) (σ : ℂ) (c Q : ℕ → ℝ → ℂ) : Prop where
  differentiable : ∀ n, DifferentiableOn ℝ (c n) U
  coefficient : ∀ n : ℕ, ∀ y ∈ U,
    (n : ℂ) * deriv (c n) y =
      σ * (m : ℂ) * ∑ j ∈ range (n / m), Q j y * c (n - m * (j + 1)) y

variable {U : Set ℝ} {m r : ℕ} {σ : ℂ} {c Q : ℕ → ℝ → ℂ}

/-- Reindexing the coefficient equation to a nonzero residue class gives
a finite triangular convolution within that class. -/
theorem MeridianRamificationRecurrence.residue_coefficient
    (hRec : MeridianRamificationRecurrence U m σ c Q)
    (hr : 0 < r) (hrm : r < m) (l : ℕ) {y : ℝ} (hy : y ∈ U) :
    ((r + m * l : ℕ) : ℂ) * deriv (c (r + m * l)) y =
      σ * (m : ℂ) * ∑ j ∈ range l, Q j y * c (r + m * (l - (j + 1))) y := by
  have hm : 0 < m := hr.trans hrm
  rw [hRec.coefficient _ y hy, Nat.add_mul_div_left _ _ hm, Nat.div_eq_of_lt hrm, zero_add]
  congr 1
  apply sum_congr rfl
  intro j hj
  have hjl : j + 1 ≤ l := Nat.succ_le_of_lt (mem_range.mp hj)
  rw [Nat.add_sub_assoc (Nat.mul_le_mul_left m hjl), ← Nat.mul_sub_left_distrib]

/-- If all earlier coefficients of the residue class vanish at one height,
the given coefficient is constant on the entire open connected height set.
In particular the first nonzero coefficient stays equal to its initial value. -/
theorem MeridianRamificationRecurrence.eqOn_residue_of_lower_zero
    (hRec : MeridianRamificationRecurrence U m σ c Q)
    (hU : IsOpen U) (hConn : IsPreconnected U)
    (hr : 0 < r) (hrm : r < m) {y₀ : ℝ} (hy₀ : y₀ ∈ U) (l : ℕ)
    (hZero : ∀ j < l, c (r + m * j) y₀ = 0) :
    EqOn (c (r + m * l)) (fun _ => c (r + m * l) y₀) U := by
  induction l using Nat.strong_induction_on with
  | h l ih =>
    have hd : EqOn (deriv (c (r + m * l))) 0 U := by
      intro y hy
      have h := hRec.residue_coefficient hr hrm l hy
      have npos : 0 < r + m * l := lt_of_lt_of_le hr (Nat.le_add_right r _)
      have hn : ((r + m * l : ℕ) : ℂ) ≠ 0 := Nat.cast_ne_zero.mpr npos.ne'
      apply (mul_eq_zero.mp ?_).resolve_left hn
      rw [h]
      have hs : (∑ j ∈ range l, Q j y * c (r + m * (l - (j + 1))) y) = 0 := by
        apply sum_eq_zero
        intro j hj
        have hjl : l - (j + 1) < l := Nat.sub_lt
          (lt_of_le_of_lt (Nat.zero_le j) (mem_range.mp hj)) (Nat.succ_pos j)
        have hh := ih _ hjl (fun q hq => hZero q (hq.trans hjl)) hy
        rw [hh, hZero _ hjl, mul_zero]
      rw [hs, mul_zero]
    exact fun _ hy => hU.is_const_of_deriv_eq_zero hConn (hRec.differentiable _) hd hy hy₀

/-- Being the first occupied coefficient in a nonzero residue class is
independent of the height, even if later coefficients have zeros. -/
theorem MeridianRamificationRecurrence.first_occupied_residue_iff
    (hRec : MeridianRamificationRecurrence U m σ c Q)
    (hU : IsOpen U) (hConn : IsPreconnected U)
    (hr : 0 < r) (hrm : r < m) {y₀ y₁ : ℝ} (hy₀ : y₀ ∈ U) (hy₁ : y₁ ∈ U)
    (l : ℕ) :
    ((∀ j < l, c (r + m * j) y₀ = 0) ∧ c (r + m * l) y₀ ≠ 0) ↔
      ((∀ j < l, c (r + m * j) y₁ = 0) ∧ c (r + m * l) y₁ ≠ 0) := by
  have transfer (a b : ℝ) (ha : a ∈ U) (hb : b ∈ U)
      (hz : ∀ j < l, c (r + m * j) a = 0) (hn : c (r + m * l) a ≠ 0) :
      (∀ j < l, c (r + m * j) b = 0) ∧ c (r + m * l) b ≠ 0 := by
    refine ⟨fun j hj => ?_, ?_⟩
    · exact (hRec.eqOn_residue_of_lower_zero hU hConn hr hrm ha j
          (fun q hq => hz q (hq.trans hj)) hb).trans (hz j hj)
    · exact fun hb₀ => hn
        ((hRec.eqOn_residue_of_lower_zero hU hConn hr hrm ha l hz hb).symm.trans hb₀)
  exact ⟨fun h => transfer _ _ hy₀ hy₁ h.1 h.2, fun h => transfer _ _ hy₁ hy₀ h.1 h.2⟩

/-- A nonzero residue class is present at one height iff it is present at
every other height of the same open connected set. -/
theorem MeridianRamificationRecurrence.occupied_residue_iff
    (hRec : MeridianRamificationRecurrence U m σ c Q)
    (hU : IsOpen U) (hConn : IsPreconnected U)
    (hr : 0 < r) (hrm : r < m) {y₀ y₁ : ℝ} (hy₀ : y₀ ∈ U) (hy₁ : y₁ ∈ U) :
    (∃ l, c (r + m * l) y₀ ≠ 0) ↔ ∃ l, c (r + m * l) y₁ ≠ 0 := by
  classical
  have transfer (a b : ℝ) (ha : a ∈ U) (hb : b ∈ U) (h : ∃ l, c (r + m * l) a ≠ 0) :
      ∃ l, c (r + m * l) b ≠ 0 := by
    refine ⟨Nat.find h, ((hRec.first_occupied_residue_iff hU hConn hr hrm ha hb _).mp
      ⟨fun j hj => not_ne_iff.mp (Nat.find_min h hj), Nat.find_spec h⟩).2⟩
  exact ⟨transfer _ _ hy₀ hy₁, transfer _ _ hy₁ hy₀⟩

end InverseScattering
