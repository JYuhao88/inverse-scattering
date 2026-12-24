module

public import Mathlib.Basic.Real.Basic
public import Mathlib.Data.Fintype.Card
import Mathlib.Tactic.Linarith

/-! Round 1509. Ordering of the positions maximizing weighted amplitudes and
the spectral count in a decreasing family of transverse open sets.
The existence of transverse eigenvalues near the targets is an analytic input. -/

public section
set_option autoImplicit false

namespace InverseScattering.PeakSweep

/-- The logarithm of an amplitude at two competing peaks can be arbitrary.
Only the two optimality comparisons are needed. -/
theorem order {s t z w a b : ℝ} (hst : s < t)
    (hs : b - s*w ≤ a - s*z) (ht : a - t*z ≤ b - t*w) : w ≤ z := by
  by_contra! h
  have hpos := mul_pos (sub_pos.mpr hst) (sub_pos.mpr h)
  nlinarith

/-- One index cannot approximate both targets even with nonzero errors. -/
theorem separate {s t z w a b e f : ℝ} (hst : s < t)
    (hs : b - s*w ≤ a - s*z) (ht : a - t*z ≤ b - t*w)
    (hgap : s^2 + e < t^2 - f) (l : ℝ → ℝ) (hl : Monotone l)
    (h₁ : l z ≤ 1 + s^2 + e) (h₂ : 1 + t^2 - f ≤ l w) : False := by
  have h := hl (order hst hs ht)
  linarith

/-- Finite sweep. A common displacement of the observation height
can be incorporated into each monotone eigenvalue function. -/
theorem count {m n : ℕ} (s z a e : Fin m → ℝ)
    (l : Fin n → ℝ → ℝ) (idx : Fin m → Fin n)
    (hs : StrictMono s) (hl : ∀ k, Monotone (l k))
    (hmax : ∀ i j, a j - s i * z j ≤ a i - s i * z i)
    (hgap : ∀ i j, i < j → s i ^ 2 + e i < s j ^ 2 - e j)
    (hu : ∀ i, l (idx i) (z i) ≤ 1 + s i ^ 2 + e i)
    (hd : ∀ i, 1 + s i ^ 2 - e i ≤ l (idx i) (z i)) : m ≤ n := by
  have hne : ∀ i j, i < j → idx i ≠ idx j := by
    intro i j hij he
    have hj := hd j
    rw [← he] at hj
    exact separate (hs hij) (hmax i j) (hmax j i) (hgap i j hij)
      (l (idx i)) (hl _) (hu i) hj
  have hi : Function.Injective idx := by
    intro i j h
    rcases lt_trichotomy i j with hij | hij | hij
    · exact (hne i j hij h).elim
    · exact hij
    · exact (hne j i hij h.symm).elim
  simpa only [Fintype.card_fin] using Fintype.card_le_of_injective idx hi

end InverseScattering.PeakSweep
