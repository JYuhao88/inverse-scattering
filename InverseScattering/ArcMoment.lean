module

public import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-! Two spherical harmonic projections at a nonisolated rank-one zero.
The two coordinates of the incident direction are t and b. The unit phase
has components a and h. The rank-one vector in the orthogonal plane has
coordinates r and l. The quadratic moment has components x and y. -/

public section
set_option autoImplicit false
namespace InverseScattering.ArcMoment

theorem split {t b a h r l x y : ℝ} (hd : t ^ 2 + b ^ 2 = 1)
    (hp : a ^ 2 + h ^ 2 = 1) (hq : a * x + h * y = a * (1 / 3 - t ^ 2)) :
    1 + 3 * (t ^ 2 + (a * r - b) ^ 2 + (h * r) ^ 2 + l ^ 2) +
      45 / 4 * (x ^ 2 + y ^ 2) =
    9 / 5 + 11 / 5 * h ^ 2 + 45 / 4 * (a * (t ^ 2 - 1 / 5)) ^ 2 +
      3 * (r - a * b) ^ 2 + 3 * l ^ 2 + 45 / 4 * (a * y - h * x) ^ 2 := by
  have hlin : t ^ 2 + (a * r - b) ^ 2 + (h * r) ^ 2 =
      h ^ 2 + a ^ 2 * t ^ 2 + (r - a * b) ^ 2 := by
    linear_combination (1 - a ^ 2) * hd + (r ^ 2 - 1) * hp
  have hquad : x ^ 2 + y ^ 2 =
      (a * (1 / 3 - t ^ 2)) ^ 2 + (a * y - h * x) ^ 2 := by
    rw [← hq]
    linear_combination -(x ^ 2 + y ^ 2) * hp
  rw [hlin, hquad]
  linear_combination (4 / 5) * hp

theorem strictBound {M t b a h r l x y : ℝ} (hd : t ^ 2 + b ^ 2 = 1)
    (hp : a ^ 2 + h ^ 2 = 1) (hq : a * x + h * y = a * (1 / 3 - t ^ 2))
    (htail : 1 + 3 * (t ^ 2 + (a * r - b) ^ 2 + (h * r) ^ 2 + l ^ 2) +
        45 / 4 * (x ^ 2 + y ^ 2) < M) : 9 / 5 < M := by
  rw [split hd hp hq] at htail
  linarith only [htail, sq_nonneg h, sq_nonneg (a * (t ^ 2 - 1 / 5)),
    sq_nonneg (r - a * b), sq_nonneg l, sq_nonneg (a * y - h * x)]

end InverseScattering.ArcMoment
