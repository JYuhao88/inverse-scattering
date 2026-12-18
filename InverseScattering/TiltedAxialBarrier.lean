module

public import InverseScattering.AxialSourceBarrier
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # A uniform tilt in the complex axial source barrier

The two modulus estimates and the common continuous branch are analytic
inputs. The angle is the cosine between the auxiliary axis and incidence. -/

public section
set_option autoImplicit false
namespace InverseScattering.TiltedAxialBarrier

/-- The opposite incident exponents cancel even off axis. Here low and
high bound the imaginary parts of all source distances on a single sheet. -/
theorem paired {m M k D low high t : ℝ} (hm : 0 ≤ m) (hM : 0 ≤ M)
    (hk : 0 ≤ k) (hosc : high - low ≤ 14 * D)
    (hp : m * Real.exp (-t) ≤ M * Real.exp (-k * low))
    (hn : m * Real.exp t ≤ M * Real.exp (k * high)) :
    m ≤ M * Real.exp (7 * k * D) := by
  have h := mul_le_mul hp hn (by positivity) (by positivity)
  rw [mul_mul_mul_comm, ← Real.exp_add, neg_add_cancel, Real.exp_zero,
    mul_one, mul_mul_mul_comm M, ← Real.exp_add] at h
  have he : Real.exp (-k * low + k * high) ≤ Real.exp (7 * k * D + 7 * k * D) :=
    Real.exp_le_exp.mpr (by nlinarith only [mul_le_mul_of_nonneg_left hosc hk])
  apply le_of_sq_le_sq _ (by positivity)
  rw [mul_pow, sq (Real.exp _), ← Real.exp_add, sq, sq]
  exact h.trans (mul_le_mul_of_nonneg_left he (by positivity))

/-- Work with nonnegative T = |Im z|, B = |Im r|, J = T² + (Re r)².
The square-root identity is the one in axialSource_identity. -/
theorem tiltLoss {δ D T B J ρ c : ℝ} (hd : 0 < δ) (hD : 0 ≤ D)
    (ht : 0 < T) (hb : B ≤ T) (hj : J ≤ 4 * (D + δ) ^ 2)
    (hprod : (T - B) * ((T + B) * J) = T ^ 2 * ρ ^ 2)
    (hb0 : 0 ≤ B) (hr : δ ≤ ρ) (hs : δ ≤ Real.sqrt 2 * T)
    (hc : 16 * (1 - c) * (D + δ) ^ 2 ≤ δ ^ 2) :
    δ ^ 3 / (16 * Real.sqrt 2 * (D + δ) ^ 2) ≤ c * T - B := by
  have h1 : δ ^ 2 * T ≤ (T - B) * (8 * (D + δ) ^ 2) := by
    apply le_of_mul_le_mul_right _ ht
    calc
      _ = T ^ 2 * δ ^ 2 := by ring
      _ ≤ T ^ 2 * ρ ^ 2 := mul_le_mul_of_nonneg_left
        (pow_le_pow_left₀ hd.le hr 2) (sq_nonneg T)
      _ = _ := hprod.symm
      _ ≤ (T - B) * ((T + B) * (4 * (D + δ) ^ 2)) :=
        mul_le_mul_of_nonneg_left
          (mul_le_mul_of_nonneg_left hj (by positivity)) (sub_nonneg.mpr hb)
      _ ≤ (T - B) * ((2 * T) * (4 * (D + δ) ^ 2)) :=
        mul_le_mul_of_nonneg_left
          (mul_le_mul_of_nonneg_right (by linarith) (by positivity)) (sub_nonneg.mpr hb)
      _ = _ := by ring
  have h2 : δ ^ 2 * T ≤ (c * T - B) * (16 * (D + δ) ^ 2) := by
    nlinarith only [h1, mul_le_mul_of_nonneg_right hc ht.le]
  apply (div_le_iff₀ (by positivity : 0 < 16 * Real.sqrt 2 * (D + δ) ^ 2)).2
  nlinarith only [mul_le_mul_of_nonneg_left hs (sq_nonneg δ),
    mul_le_mul_of_nonneg_left h2 (Real.sqrt_nonneg 2)]

/-- Numerical aperture for a = 32 N, D ≤ 2 N, δ ≥ a. -/
theorem aperture {N D δ c : ℝ} (hn : 0 < N) (hd : 0 ≤ D)
    (hD : D ≤ 2 * N) (hδ : 32 * N ≤ δ) (hc : 24 / 25 ≤ c) :
    16 * (1 - c) * (D + δ) ^ 2 ≤ δ ^ 2 := by
  have h : 4 * (D + δ) ≤ 5 * δ := by linarith
  nlinarith only [pow_le_pow_left₀ (show 0 ≤ 4 * (D + δ) by linarith) h 2,
    mul_le_mul_of_nonneg_right hc (sq_nonneg (D + δ))]

/-- A tilted projection with at least 7/25 of the target radius controls
the entire distance. -/
theorem ball {x p N : ℝ} (hn : 0 < N)
    (hsmall : p ≤ 33 * N) (hlarge : 7 * x ≤ 25 * p) : x < 118 * N := by
  linarith

end InverseScattering.TiltedAxialBarrier
