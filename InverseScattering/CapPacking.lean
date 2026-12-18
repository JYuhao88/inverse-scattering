module

public import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Scalar consequences of packing separated spherical caps

The convolution, radial decay and volume estimates are analytical inputs.
Fixed factors from them are allowed in the choice of scales.
-/

public section
set_option autoImplicit false

namespace InverseScattering.CapPacking

/-- Compare the smaller sign at the boundary with both signs on a free sphere. -/
theorem traceReturn (g mean tail loss : ℝ)
    (hm : mean ≤ g + loss) (ht : 2 * tail ≤ mean)
    (hr : g ≤ tail + loss) : g ≤ 3 * loss := by
  linarith only [hm, ht, hr]

/-- Separate the contribution near zeros from the packed caps.
Here A bounds the weighted area of the selected caps. -/
theorem goodCaps (σ bad good A L d : ℝ) (hs : 0 < σ) (hl : 0 < L)
    (ht : σ ≤ bad + good) (hb : bad ^ 2 * L ≤ σ * d ^ 3)
    (ha : good ^ 2 * L ≤ σ * A) (hd : 4 * d ^ 3 ≤ σ * L) :
    σ * L ≤ 4 * A := by
  have hb' : 2 * bad ≤ σ := by
    by_contra! h
    have hi : σ ^ 2 < (2 * bad) ^ 2 := by nlinarith
    nlinarith only [mul_lt_mul_of_pos_right hi hl, hb,
      mul_le_mul_of_nonneg_left hd hs.le]
  have hg : σ ^ 2 ≤ (2 * good) ^ 2 := by nlinarith
  apply le_of_mul_le_mul_left _ hs
  nlinarith only [mul_le_mul_of_nonneg_right hg hl.le, ha]

/-- Combining area and disjoint interior volumes forces a scale bound. -/
theorem packedWidth (σ A L d J : ℝ) (hs : 0 < σ) (hd : 0 ≤ d)
    (hc : σ * L ≤ 4 * A) (hv : A * d ≤ σ * J ^ 2) :
    L * d ≤ 4 * J ^ 2 := by
  apply le_of_mul_le_mul_left _ hs
  nlinarith only [mul_le_mul_of_nonneg_right hc hd, hv]

/-- The final inequality after choosing d proportional to J²/L. -/
theorem amplification (L D J σ : ℝ) (hl : 0 ≤ L)
    (hc : 1 ≤ D ^ 2 * σ) (hp : σ * L ^ 4 ≤ J ^ 6) :
    L ^ 4 ≤ D ^ 2 * J ^ 6 := by
  nlinarith only [mul_le_mul_of_nonneg_right hc (pow_nonneg hl 4),
    mul_le_mul_of_nonneg_left hp (sq_nonneg D)]

end InverseScattering.CapPacking
