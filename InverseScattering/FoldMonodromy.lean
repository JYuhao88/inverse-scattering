module

public import Mathlib.Analysis.Calculus.MeanValue
public import Mathlib.Analysis.Complex.Basic
import Lean.Elab.Tactic.Omega

/-! # A first odd coefficient persists along a characteristic -/

public noncomputable section

set_option autoImplicit false

namespace InverseScattering

/-- For `W_{py}=2p Q(α+p²,y) W`, weight row `n` corresponds to the
coefficient of `p^(2n+1)` in `W`. The finite sum is the odd part of
the product on the right of the equation. -/
@[expose] def foldOddCoefficientRHS (q c : ℕ → ℝ → ℂ) (n : ℕ) (y : ℝ) : ℂ :=
  (2 / ((2 * n + 1 : ℕ) : ℂ)) *
    ∑ j ∈ Finset.range n, q j y * c (n - 1 - j) y

/-- Vanishing of the preceding odd coefficients makes the next coefficient
constant on the entire connected interval, by the real derivative rule. -/
theorem foldOddCoefficient_constant_of_lower_zero
    {q c : ℕ → ℝ → ℂ} {I : Set ℝ} {n : ℕ} (hOpen : IsOpen I) (hConn : IsPreconnected I)
    (hRec : ∀ y ∈ I, HasDerivAt (c n) (foldOddCoefficientRHS q c n y) y)
    (hZero : ∀ j < n, ∀ y ∈ I, c j y = 0)
    {y₀ y : ℝ} (hy₀ : y₀ ∈ I) (hy : y ∈ I) :
    c n y = c n y₀ := by
  refine hOpen.is_const_of_deriv_eq_zero hConn
    (fun z hz => (hRec z hz).differentiableAt.differentiableWithinAt) ?_ hy hy₀
  intro z hz
  change deriv (c n) z = 0
  rw [(hRec z hz).deriv]
  have hs : (∑ j ∈ Finset.range n, q j z * c (n - 1 - j) z) = 0 := by
    apply Finset.sum_eq_zero
    intro j hj
    rw [Finset.mem_range] at hj
    rw [hZero _ (by omega) z hz, mul_zero]
  rw [foldOddCoefficientRHS, hs, mul_zero]

/-- If the lower odd coefficients vanish at one height, they vanish
throughout the connected interval and the first remaining one is constant. -/
theorem foldOddCoefficient_initial_zeros_propagate
    {q c : ℕ → ℝ → ℂ} {I : Set ℝ} {n : ℕ} (hOpen : IsOpen I) (hConn : IsPreconnected I)
    (hRec : ∀ j ≤ n, ∀ y ∈ I, HasDerivAt (c j) (foldOddCoefficientRHS q c j y) y)
    {y₀ : ℝ} (hy₀ : y₀ ∈ I) (hZero : ∀ j < n, c j y₀ = 0) :
    ∀ j ≤ n, ∀ y ∈ I, c j y = c j y₀ := by
  intro j
  induction j using Nat.strong_induction_on with
  | h j ih =>
    intro hj y hy
    refine foldOddCoefficient_constant_of_lower_zero hOpen hConn (hRec j hj) ?_ hy₀ hy
    intro i hi z hz
    rw [ih i hi (hi.le.trans hj) z hz, hZero i (lt_of_lt_of_le hi hj)]

/-- In particular a first nonzero odd coefficient cannot disappear at
another height on the same connected continuation interval. -/
theorem foldOddCoefficient_first_nonzero_persists
    {q c : ℕ → ℝ → ℂ} {I : Set ℝ} {n : ℕ} (hOpen : IsOpen I) (hConn : IsPreconnected I)
    (hRec : ∀ j ≤ n, ∀ y ∈ I, HasDerivAt (c j) (foldOddCoefficientRHS q c j y) y)
    {y₀ : ℝ} (hy₀ : y₀ ∈ I) (hZero : ∀ j < n, c j y₀ = 0) (hn : c n y₀ ≠ 0) :
    ∀ y ∈ I, (∀ j < n, c j y = 0) ∧ c n y ≠ 0 := by
  have hc := foldOddCoefficient_initial_zeros_propagate hOpen hConn hRec hy₀ hZero
  intro y hy
  refine ⟨fun j hj => (hc j hj.le y hy).trans (hZero j hj), ?_⟩
  rw [hc n le_rfl y hy]
  exact hn

end InverseScattering
