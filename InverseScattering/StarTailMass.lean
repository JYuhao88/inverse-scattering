module

public import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Lean.Elab.Tactic.Omega

/-! # Decay of a possible normalized concentration along a cylinder

The entries are squared masses in unit axial slabs. The compactness,
local Sobolev inequality and multiplier integration are analytic inputs.
The bound after n steps uses no summability assumption on the full line.
-/

public section
set_option autoImplicit false

namespace InverseScattering

/-- Absorb the central slab and the gradient energy of its cutoff.
Here the factor K bounds the loss from the derivative of the cutoff. -/
theorem star_tail_absorb {a b c e g K ε : ℝ}
    (ha : a ≤ e) (he : e ≤ ε * (e + g))
    (hg : g ≤ e + K * (b + c)) (hp : 0 ≤ ε)
    (hε : 2 * ε ≤ 1 / 2) (hk : 8 * ε * K ≤ 1)
    (hn : 0 ≤ e) (hbc : 0 ≤ b + c) :
    4 * a ≤ b + c := by
  linarith only [ha, he, mul_le_mul_of_nonneg_left hg hp,
    mul_le_mul_of_nonneg_right hε hn, mul_le_mul_of_nonneg_right hk hbc]

/-- One step in the two-sided discrete estimate. -/
theorem star_tail_step {x y z M t : ℝ} (ht : 0 ≤ t)
    (h : 4 * x ≤ y + z) (hl : t * y ≤ M) (hr : t * z ≤ M) :
    (t * 2) * x ≤ M := by
  linarith only [hl, hr, mul_le_mul_of_nonneg_left h ht]

/-- A polynomial bound throughout a finite window suffices.
The smaller windows appearing in the induction overlap. -/
theorem star_tail_window (a : ℤ → ℝ) (j : ℤ) (n : ℕ) (M : ℝ)
    (small : ∀ i : ℤ, j - n < i → i < j + n →
      4 * a i ≤ a (i - 1) + a (i + 1))
    (cap : ∀ i : ℤ, j - n ≤ i → i ≤ j + n → a i ≤ M) :
    (2 : ℝ) ^ n * a j ≤ M := by
  induction n generalizing j with
  | zero =>
    rw [pow_zero, one_mul]
    exact cap j (by omega) (by omega)
  | succ n ih =>
    rw [pow_succ]
    exact star_tail_step (pow_nonneg (by linarith : (0 : ℝ) ≤ 2) n)
      (small j (by omega) (by omega))
      (ih (j - 1) (fun i x y => small i (by omega) (by omega))
        (fun i x y => cap i (by omega) (by omega)))
      (ih (j + 1) (fun i x y => small i (by omega) (by omega))
        (fun i x y => cap i (by omega) (by omega)))

/-- Cross flux is the imaginary part of the bilinear Green pairing.
The two real coordinates record the complex boundary integrals. -/
theorem star_screen_flux {wv pw wp pv : ℝ}
    (total : wv = 0) (incident : pv = 0)
    (green : pw - (-wp) = 0) :
    wv - pw - wp + pv = 0 := by
  linarith

end InverseScattering
