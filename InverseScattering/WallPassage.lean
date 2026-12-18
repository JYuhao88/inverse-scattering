module

public import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Scalar estimates for the cost of carrying boundary flux through a chamber

The torsion identity, traces on actual walls, and complex analytic
continuation are analytical inputs to the respective estimates.
-/

public section
set_option autoImplicit false
namespace InverseScattering.WallPassage

/-- The torsion bound absorbs the gradient of the exponential weight.
B is the integral with the reciprocal torsion, V is weighted mass,
E is the energy of the product, A the weighted gradient energy.
The last input is the squared triangle bound with factor two. -/
theorem absorption (B V E A n : ℝ) (hT : B ≤ E) (hM : V ≤ n + B / 2)
    (hE : E ≤ V + B / 4) (hG : A ≤ 2 * E + B / 2) :
    B ≤ 4 * n ∧ E ≤ 4 * n ∧ A + V ≤ 13 * n := by
  constructor
  · linarith
  constructor <;> linarith

/-- For the sharper bound use the triangle inequality before squaring. -/
theorem weightedEnergy (w g d n : ℝ) (hg : 0 ≤ g)
    (hw : w ≤ 3 * n ^ 2) (ht : g ≤ d + n) (hd : d ≤ 2 * n) :
    g ^ 2 + w ≤ 12 * n ^ 2 := by
  have h : g ≤ 3 * n := by linarith
  have hp := pow_le_pow_left₀ hg h 2
  nlinarith only [hw, hp]

/-- A remote modification of the dilation multiplier leaves pressure
at least the mass of one real column. -/
theorem pressure (mass cost error outside inside : ℝ)
    (hc : cost ≤ 12 * mass) (he : -cost / 12 ≤ error)
    (hi : inside ≤ 0) (hb : outside + inside = 2 * mass + error) :
    mass ≤ outside := by
  linarith

/-- The far circle recovers the constant coefficient of the input.
Only the incoming contribution has a constant term. -/
theorem circleCost (r b N gain loss : ℝ) (hg : 0 < gain)
    (hc : 0 ≤ N + loss - gain * r * b) (hl : loss ≤ N) :
    r * b ≤ 2 * N / gain := by
  apply (le_div_iff₀ hg).2
  nlinarith

end InverseScattering.WallPassage
