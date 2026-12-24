module

public import Mathlib.Algebra.Order.Archimedean.Real.Basic
import Mathlib.Tactic.Linarith

/-! The optical cross term and the final two incompatibilities for a pair
of incomparable obstacles. The geometric capacity comparison, Kato kernels,
outgoing and screened energy estimates are mathematical inputs. -/

public section
set_option autoImplicit false

namespace InverseScattering.PocketCoercivity

/-- Retain the real part b of the normalized forward coefficient.
Here y is the imaginary covariance after subtracting both means. -/
theorem opticalProjection {b x u y : ℝ}
    (hu : 0 ≤ u * (1 - u)) (hv : 0 ≤ 1 - b^2 - x^2)
    (hc : y^2 ≤ (u * (1 - u)) * (1 - b^2 - x^2)) :
    (1 - 2*u)*x + 2*y ≤ (13 - 5*b) / 12 := by
  let P := u * (1 - u)
  let Q := 1 - b^2 - x^2
  have ht : 2*y ≤ 13/24*Q + 24/13*P := by
    by_contra! h
    have hpos : 0 ≤ 13/24*Q + 24/13*P := by
      change 0 ≤ P at hu
      change 0 ≤ Q at hv
      linarith only [hu, hv]
    have hm := mul_pos (sub_pos.mpr h) (show 0 < 2*y + (13/24*Q + 24/13*P) by
      linarith only [h, hpos])
    change y^2 ≤ P * Q at hc
    linarith only [hc, hm, sq_nonneg (13/24*Q - 24/13*P)]
  dsimp [P, Q] at ht
  linarith only [ht, sq_nonneg (13*x - 12*(1-2*u)), sq_nonneg (13*b - 5)]

/-- Inputs scaled by the square of the total variation S. -/
theorem pocketBudget {S B C T δ : ℝ} (hS : 0 ≤ S) (hd : δ ≤ 0.08)
    (ht : T ≤ 1.687 + 0.648*(13*S - 5*B)/12)
    (hk : 1.5*S^2+C ≤ 1.040*S^2 + δ*(S+0.91*S^2)
                      + 5*(1.687-δ)*S^2/32 + 1.6*T) :
    C + 0.432*B ≤ 5.4 := by
  have hs := mul_nonneg (sub_nonneg.mpr hd) hS
  have hr := mul_nonneg (sub_nonneg.mpr hd) (sq_nonneg S)
  have hd2 : C + 0.432*B ≤ -0.136*S^2 + 1.204*S + 2.7 := by
    linarith only [ht, hk, hs, hr, sq_nonneg S, hS]
  linarith only [hd2, hS, sq_nonneg (S-4.43)]

theorem incompatible {E B X C : ℝ}
    (hfill : (4.97:ℝ)^2 ≤ 1.987*E)
    (hplane : B^2 + X^2 ≤ 1.32*E)
    (hcost : 0.72*E ≤ B + 0.44625*X + C)
    (hk : C + 0.432*B ≤ 5.4) : False := by
  linarith only [hfill, hplane, hcost, hk, sq_nonneg (B-5*0.568),
    sq_nonneg (X-5*0.44625)]

theorem incompatibleNoMixedCost {E B X : ℝ}
    (hfill : (4.97:ℝ)^2 ≤ 3.024*E)
    (hplane : B^2 + X^2 ≤ 2.134*E)
    (hcost : 0.561*E ≤ B + 0.44625*X) : False := by
  linarith only [hfill, hplane, hcost, sq_nonneg (B-3.82),
    sq_nonneg (X-3.82*0.44625)]

end InverseScattering.PocketCoercivity
