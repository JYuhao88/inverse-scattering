module

public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring

/-! # The transverse cubic system for a single-wave phase

After subtracting two candidate third jets, the differentiated first-order
equation fixes all entries with one index in the transport direction.
In a tangent orthonormal frame, the remaining four entries must have zero
Euclidean trace and zero contraction with the restricted commutator symbol.
This file proves the resulting injectivity, including complex coefficients.
It does not assume that a projective phase extends across an obstacle. -/

public section
set_option autoImplicit false

namespace InverseScattering

/-- The real discriminant of a nonscalar symmetric two-by-two matrix is positive. -/
theorem phase_real_discriminant {a b c : ℝ}
    (h : a ≠ c ∨ b ≠ 0) : 0 < (a - c) ^ 2 + 4 * b ^ 2 := by
  rcases h with h | h
  · have h₁ := sq_pos_of_ne_zero (sub_ne_zero.mpr h)
    nlinarith [sq_nonneg b]
  · have h₁ := sq_pos_of_ne_zero h
    nlinarith [sq_nonneg (a - c)]

/-- Complex rescaling preserves the needed discriminant, including a purely
imaginary rescaling. The added trace does not affect it. -/
theorem phase_scaled_discriminant {a b c : ℝ} {r : ℂ} (s : ℂ)
    (h : a ≠ c ∨ b ≠ 0) (hr : r ≠ 0) :
    ((r * a + s) - (r * c + s)) ^ 2 + 4 * (r * b) ^ 2 ≠ 0 := by
  have hd : ((a : ℂ) - (c : ℂ)) ^ 2 + 4 * (b : ℂ) ^ 2 ≠ 0 := by
    exact_mod_cast (phase_real_discriminant h).ne'
  convert mul_ne_zero (pow_ne_zero 2 hr) hd using 1
  ring

/-- A harmonic binary symmetric third jet killed by the second contraction
vanishes. Here x,y,z,w are its 111,112,122,222 entries. -/
theorem phase_cubic_kernel {a b c x y z w : ℂ}
    (hd : (a - c) ^ 2 + 4 * b ^ 2 ≠ 0)
    (ht : x + z = 0) (hu : y + w = 0)
    (hv : a * x + 2 * b * y + c * z = 0)
    (hs : a * y + 2 * b * z + c * w = 0) :
    x = 0 ∧ y = 0 ∧ z = 0 ∧ w = 0 := by
  have hz : z = -x := eq_neg_of_add_eq_zero_left (add_comm x z ▸ ht)
  have hw : w = -y := eq_neg_of_add_eq_zero_left (add_comm y w ▸ hu)
  subst z w
  have hx : x = 0 := by
    apply (mul_eq_zero.mp (show ((a - c) ^ 2 + 4 * b ^ 2) * x = 0 from ?_)).resolve_left hd
    calc
      _ = (a - c) * (a * x + 2 * b * y + c * -x) -
          2 * b * (a * y + 2 * b * -x + c * -y) := by ring
      _ = 0 := by rw [hv, hs]; ring
  have hy : y = 0 := by
    apply (mul_eq_zero.mp (show ((a - c) ^ 2 + 4 * b ^ 2) * y = 0 from ?_)).resolve_left hd
    calc
      _ = 2 * b * (a * x + 2 * b * y + c * -x) +
          (a - c) * (a * y + 2 * b * -x + c * -y) := by ring
      _ = 0 := by rw [hv, hs]; ring
  simp [hx, hy]

/-- In the actual inhomogeneous system any two transverse cubic jets with
the same data coincide. -/
theorem phase_cubic_unique {a b c x y z w X Y Z W : ℂ}
    (hd : (a - c) ^ 2 + 4 * b ^ 2 ≠ 0)
    (ht : x + z = X + Z) (hu : y + w = Y + W)
    (hv : a * x + 2 * b * y + c * z = a * X + 2 * b * Y + c * Z)
    (hs : a * y + 2 * b * z + c * w = a * Y + 2 * b * Z + c * W) :
    x = X ∧ y = Y ∧ z = Z ∧ w = W := by
  have h := phase_cubic_kernel (x := x - X) (y := y - Y) (z := z - Z) (w := w - W)
    hd (by rw [sub_add_sub_comm, ht, sub_self])
      (by rw [sub_add_sub_comm, hu, sub_self])
      (by simp only [mul_sub, sub_add_sub_comm, hv, sub_self])
      (by simp only [mul_sub, sub_add_sub_comm, hs, sub_self])
  simpa only [sub_eq_zero] using h

end InverseScattering
