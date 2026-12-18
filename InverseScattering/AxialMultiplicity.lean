module

public import Mathlib.Analysis.Real.Sqrt
public import Mathlib.Algebra.BigOperators.Group.List.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-! # Axial root counts in the presence of simultaneous collisions

Each disk comes with separately conserved multiplicities of a wall factor
and a residual factor. Analytic preparation, conjugate pairing and the
identification of all real roots between successive slices are inputs.
-/

public section
set_option autoImplicit false

namespace InverseScattering.AxialMultiplicity

/-- Nonreal roots within each group occur in pairs on each regular side. -/
structure Disk where
  p : ℕ
  q : ℕ
  leftWall : ℕ
  rightWall : ℕ
  leftOther : ℕ
  rightOther : ℕ
  wallPairsL : ℕ
  wallPairsR : ℕ
  otherPairsL : ℕ
  otherPairsR : ℕ
  hpL : leftWall + 2 * wallPairsL = p
  hpR : rightWall + 2 * wallPairsR = p
  hqL : leftOther + 2 * otherPairsL = q
  hqR : rightOther + 2 * otherPairsR = q

def gain (D : Disk) : ℤ :=
  (D.rightWall : ℤ) - D.leftWall + D.leftOther - D.rightOther

def weight (D : Disk) : ℕ := (D.p + D.q) / 2

theorem disk_bound (D : Disk) : gain D ≤ 2 * (weight D : ℤ) := by
  unfold gain weight
  have h₁ := D.hpL
  have h₂ := D.hpR
  have h₃ := D.hqL
  have h₄ := D.hqR
  omega

/-- Traverse from a free end toward the selected line. The net changes
are +w wall roots and -(w+2c) residual real roots. -/
theorem half_bound (events : List Disk) (w c : ℕ)
    (h : (events.map gain).sum = 2 * (w : ℤ) + 2 * c) :
    w + c ≤ (events.map weight).sum := by
  have aux : ∀ ds : List Disk, (ds.map gain).sum ≤ 2 * ((ds.map weight).sum : ℤ) := by
    intro ds
    induction ds with
    | nil => simp
    | cons D ds ih =>
      have hD := disk_bound D
      simp only [List.map_cons, List.sum_cons, Nat.cast_add]
      omega
  have hsum := aux events
  omega

theorem both_sides (left right : List Disk) (m w c : ℕ)
    (hw : 2 * m ≤ w)
    (hl : (left.map gain).sum = 2 * (w : ℤ) + 2 * c)
    (hr : (right.map gain).sum = 2 * (w : ℤ) + 2 * c) :
    4 * m + 2 * c ≤ (left.map weight).sum + (right.map weight).sum := by
  have h₁ := half_bound left w c hl
  have h₂ := half_bound right w c hr
  omega

/-- The real part of the squared distance after setting B = τu, b = Au. -/
theorem kernel_identity (A τ u ρ : ℝ)
    (h : A^2 - (τ*u)^2 = ρ^2 + (A*u)^2 - τ^2) :
    (1-u^2) * (A^2 + (τ*u)^2) = ρ^2 - τ^2 * (1-u^2)^2 := by
  linear_combination h

end InverseScattering.AxialMultiplicity
