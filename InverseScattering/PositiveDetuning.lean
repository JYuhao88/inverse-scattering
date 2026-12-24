module

public import Mathlib.Basic.Real.Basic
public import Mathlib.Data.Fintype.Card
import Mathlib.Tactic.Linarith

/-! Finite positive detuning in the resonant subspace of a fixed-frequency
problem. The reduction, spectral decomposition and PDE limits are separate. -/
public section
set_option autoImplicit false
namespace InverseScattering.PositiveDetuning

/-- Among p+1 equally spaced controls one stays away from all p roots.
The step h will be t*m/p. The roots may repeat. -/
theorem selectGap (p : ℕ) (a h : ℝ) (hh : 0 < h) (lam : Fin p → ℝ) :
    ∃ s : ℝ, a ≤ s ∧ s ≤ a + p * h ∧ ∀ i, h ≤ 2 * |s - lam i| := by
  classical
  let grid : Fin (p+1) → ℝ := fun i => a + (i.val : ℝ) * h
  by_contra bad
  have near : ∀ i, ∃ j, 2 * |grid i - lam j| < h := by
    intro i
    by_contra none
    have hib : (i.val : ℝ) ≤ (p : ℝ) := Nat.cast_le.mpr (Nat.le_of_lt_succ i.isLt)
    apply bad
    refine ⟨grid i, le_add_of_nonneg_right
      (mul_nonneg (Nat.cast_nonneg _) hh.le),
      add_le_add_right (mul_le_mul_of_nonneg_right hib hh.le) a, ?_⟩
    exact fun j => le_of_not_gt (fun e => none ⟨j,e⟩)
  let f : Fin (p+1) → Fin p := fun i => Classical.choose (near i)
  have hf : ∀ i, 2 * |grid i - lam (f i)| < h :=
    fun i => Classical.choose_spec (near i)
  have sep (i j : Fin (p+1)) (ij : i < j) : f i ≠ f j := by
    intro eq
    have e : (i.val : ℝ) + 1 ≤ j.val := by
      simpa only [Nat.cast_add, Nat.cast_one] using
        (Nat.cast_le (α := ℝ)).mpr (show i.val + 1 ≤ j.val from ij)
    have eg : grid i + h ≤ grid j := by
      dsimp [grid]
      linarith only [mul_le_mul_of_nonneg_right e hh.le]
    have hi := hf i
    rw [eq] at hi
    linarith only [hi, hf j, eg, neg_le_abs (grid i - lam (f j)),
      le_abs_self (grid j - lam (f j))]
  have inj : Function.Injective f := by
    intro i j eq
    rcases lt_trichotomy i j with hij | hij | hij
    · exact (sep i j hij eq).elim
    · exact hij
    · exact (sep j i hij eq.symm).elim
  have card := Fintype.card_le_of_injective f inj
  rw [Fintype.card_fin, Fintype.card_fin] at card
  exact Nat.not_succ_le_self p card

/-- A uniform weighted resolvent estimate, with no spectral ratio bound. -/
theorem weightedGap (p t m s l : ℝ) (ht : 0 ≤ t) (ht' : t ≤ 1)
    (hs : s ≤ 3*m) (gap : t*m ≤ 2*p*|s-l|) :
    t*(l + m) ≤ (1 + 8*p)*|s-l| := by
  have e : l + m ≤ |s-l| + 4*m := by linarith only [hs, neg_le_abs (s-l)]
  linarith only [mul_le_mul_of_nonneg_left e ht, gap,
    mul_le_mul_of_nonneg_right ht' (abs_nonneg (s-l))]

end InverseScattering.PositiveDetuning
