module

public import InverseScattering.LayerDefect
import Mathlib.Tactic.Linarith

/-! # Exclusion of an interior wall under a small equilibrium potential

The local potential and capacity estimates are analytic inputs. The scalar
lemmas isolate the absorption, the intermediate fraction contradiction and
the spectral count used for the first quadrupole ball.
-/

public section
set_option autoImplicit false
namespace InverseScattering.InteriorWall

/-- At a good point the energy of the equilibrium charge on the nearby
part of the obstacle is bounded by the mass in twice the ball. -/
theorem localMass (p c mass : ℝ) (hc : 0 ≤ c) (hp : p ≤ 1 / 4)
    (h : c ≤ mass + 2 * p * c) : c ≤ 2 * mass := by
  linarith only [h, mul_le_mul_of_nonneg_right hp hc]

/-- Absorb a derivative potential which is finite before issuing the bound. -/
theorem potential (H q : ℝ) (hH : 0 ≤ H) (hq : q ≤ 1 / 2)
    (h : H ≤ q * (1 + H)) : H ≤ 2 * q := by
  linarith only [h, mul_le_mul_of_nonneg_right hq hH]

/-- Each half of a nonzero linear blow-up has the same squared mass.
A partition constant on each half can never have one quarter of the mass. -/
theorem quarter (m a b : ℝ) (hm : 0 < m)
    (ha : a = 0 ∨ a = m) (hb : b = 0 ∨ b = m) :
    4 * (a + b) ≠ 2 * m := by
  rcases ha with ha | ha <;> rcases hb with hb | hb <;> linarith

/-- Three strictly lower modes and a repeated unit eigenvalue force a
fifth eigenvalue no larger than one, contradicting strict inclusion. -/
theorem fifth (l d : ℕ) (hl : 3 ≤ l) (hd : 2 ≤ d) (h : l + d < 5) :
    False := by
  omega

end InverseScattering.InteriorWall
