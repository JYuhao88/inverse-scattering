module

public import Mathlib.Analysis.Real.Sqrt

/-!
# Scalar geometry of a pair with a common-exterior pocket

The polynomial inequalities below give the radial normal margin of the
two quartic walls and separate a central ball from their union.
-/

@[expose] public section

namespace InverseScattering

/-- The radial normal margin after substituting the positive quartic wall equation. -/
theorem pocketQuartic_star_margin {w ε : ℝ}
    (hwmin : -1 ≤ w) (hwmax : w ≤ 2) (hε : 0 ≤ ε) (hεmax : ε < 1 / 4) :
    5 / 12 < 3 * w ^ 2 + 4 * w - 2 * w ^ 3 + 2 + ε * (1 + 2 * w) := by
  rcases le_or_gt 0 w with hw | hw
  · have h1 : 0 ≤ 2 * w ^ 2 * (2 - w) :=
      mul_nonneg (by positivity) (sub_nonneg.mpr hwmax)
    have h2 : 0 ≤ w * (4 - w) := mul_nonneg hw (by linarith)
    have h3 : 0 ≤ ε * (1 + 2 * w) := by positivity
    nlinarith only [h1, h2, h3]
  · have hs : 0 ≤ (w + 2 / 3) ^ 2 := sq_nonneg _
    have hc : 0 ≤ (-w) ^ 3 := pow_nonneg (by linarith) _
    have he : 0 ≤ ε * (2 + 2 * w) := mul_nonneg hε (by linarith)
    nlinarith only [hs, hc, he, hεmax]

/-- If r is the centered radius and z the signed height toward a lobe,
the radius-one-quarter ball is outside the corresponding quartic solid. -/
theorem pocketQuartic_central_ball {r z : ℝ}
    (hr : 0 ≤ r) (hrmax : r ≤ 1 / 4) (hz : z ≤ r) :
    (1 / 4 : ℝ) < (r ^ 2 - 1) ^ 2 - 2 * z := by
  have hr2 : r ^ 2 ≤ (1 / 4 : ℝ) ^ 2 :=
    (sq_le_sq₀ hr (by norm_num)).2 hrmax
  have h : (15 / 16 : ℝ) ^ 2 ≤ (1 - r ^ 2) ^ 2 :=
    (sq_le_sq₀ (by norm_num) (by linarith)).2 (by linarith)
  nlinarith only [h, hrmax, hz]

end InverseScattering
