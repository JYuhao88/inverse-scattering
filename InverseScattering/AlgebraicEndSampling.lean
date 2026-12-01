module

public import Mathlib.RingTheory.RootsOfUnity.Complex
public import Mathlib.Basic.Complex.BigOperators
import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
import Mathlib.Algebra.Order.BigOperators.Group.Finset

/-! # Discrete sampling of the principal part at a meromorphic end -/

public section

open scoped BigOperators

set_option autoImplicit false

namespace InverseScattering

/-- The polar principal part with coefficients indexed by their positive
pole orders `1, …, p`. -/
@[expose] noncomputable def algebraicEndPrincipalPart (p : ℕ) (a : ℕ → ℂ) (t : ℂ) : ℂ :=
  ∑ h ∈ Finset.range p, a (h + 1) * (t⁻¹) ^ (h + 1)

/-- Every term of strictly smaller pole order than the number of samples
cancels exactly on the equally spaced complex samples. -/
theorem sum_algebraicEndPrincipalPart_rootSamples
    {p N : ℕ} (hp : p < N) {ζ : ℂ} (hζ : IsPrimitiveRoot ζ N) (a : ℕ → ℂ) (r : ℂ) :
    (∑ j ∈ Finset.range N, algebraicEndPrincipalPart p a (r * ζ ^ j)) = 0 := by
  unfold algebraicEndPrincipalPart
  rw [Finset.sum_comm]
  apply Finset.sum_eq_zero
  intro h hh
  have hhN : h + 1 < N := (Nat.succ_le_of_lt (Finset.mem_range.mp hh)).trans_lt hp
  let q := (ζ⁻¹) ^ (h + 1)
  have hqne : q ≠ 1 := hζ.inv.pow_ne_one_of_pos_of_lt (Nat.succ_ne_zero h) hhN
  have hqpow : q ^ N = 1 := by
    dsimp only [q]
    rw [← pow_mul, Nat.mul_comm (h + 1) N, pow_mul, hζ.inv.pow_eq_one, one_pow]
  have hgeom : (∑ j ∈ Finset.range N, q ^ j) = 0 := by
    have hm := geom_sum_mul q N
    rw [hqpow, sub_self] at hm
    exact (mul_eq_zero.mp hm).resolve_right (sub_ne_zero.mpr hqne)
  calc
    _ = ∑ j ∈ Finset.range N, (a (h + 1) * (r⁻¹) ^ (h + 1)) * q ^ j := by
      apply Finset.sum_congr rfl
      intro j _
      dsimp only [q]
      rw [mul_inv_rev, ← inv_pow, mul_pow, ← pow_mul, Nat.mul_comm j (h + 1), pow_mul]
      ac_rfl
    _ = 0 := by rw [← Finset.mul_sum, hgeom, mul_zero]

/-- A uniform upper bound on the imaginary part of the remainder is also
an upper bound on the imaginary part of at least one full sampled value. -/
theorem exists_rootSample_im_le_of_remainder_im_le
    {p N : ℕ} (hp : p < N) {ζ : ℂ} (hζ : IsPrimitiveRoot ζ N) (a : ℕ → ℂ) (r : ℂ)
    (rem : ℕ → ℂ) {B : ℝ} (hrem : ∀ j < N, (rem j).im ≤ B) :
    ∃ j < N, (algebraicEndPrincipalPart p a (r * ζ ^ j) + rem j).im ≤ B := by
  by_contra! hbad
  have hpos (j : ℕ) (hj : j ∈ Finset.range N) :
      0 < (algebraicEndPrincipalPart p a (r * ζ ^ j)).im := by
    have hlt := (hrem j (Finset.mem_range.mp hj)).trans_lt (hbad j (Finset.mem_range.mp hj))
    rw [Complex.add_im] at hlt
    exact (lt_add_iff_pos_left _).mp hlt
  have hsum := Finset.sum_pos hpos ⟨0, Finset.mem_range.mpr ((Nat.zero_le p).trans_lt hp)⟩
  rw [← Complex.im_sum, sum_algebraicEndPrincipalPart_rootSamples hp hζ a r, Complex.zero_im] at hsum
  exact (lt_irrefl 0) hsum

/-- Concrete sampling on the `2p` angular directions of a meromorphic end. -/
theorem exists_exp_rootSample_im_le_of_remainder_im_le
    {p : ℕ} (hp : 0 < p) (a : ℕ → ℂ) {r : ℂ} (hr : r ≠ 0) (rem : ℕ → ℂ)
    {B : ℝ} (hrem : ∀ j < 2 * p, (rem j).im ≤ B) :
    ∃ j < 2 * p,
      r * (Complex.exp (2 * Real.pi * Complex.I / (2 * p : ℕ))) ^ j ≠ 0 ∧
      (algebraicEndPrincipalPart p a
        (r * (Complex.exp (2 * Real.pi * Complex.I / (2 * p : ℕ))) ^ j) + rem j).im ≤ B := by
  have hp' : p < 2 * p := by omega
  obtain ⟨j, hj, hval⟩ := exists_rootSample_im_le_of_remainder_im_le hp'
    (Complex.isPrimitiveRoot_exp _ (Nat.ne_zero_of_lt ((Nat.zero_le p).trans_lt hp'))) a r rem hrem
  exact ⟨j, hj, mul_ne_zero hr (pow_ne_zero _ (Complex.exp_ne_zero _)), hval⟩

end InverseScattering
