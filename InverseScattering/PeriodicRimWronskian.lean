module

public import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Scalar recurrence and spectral offset tools for a periodic rim -/

public noncomputable section

open Filter
open scoped Topology

set_option autoImplicit false

namespace InverseScattering

/-- The determinant formed by two real solutions at consecutive integer indices. -/
@[expose] def rimDiscreteWronskian (u v : ℤ → ℝ) (j : ℤ) : ℝ :=
  u j * v (j + 1) - u (j + 1) * v j

/-- A shared three-term equation with constant nonzero off-diagonal coefficient
preserves the determinant from one adjacent pair to the next. -/
theorem rimDiscreteWronskian_step {u v potential : ℤ → ℝ} {a : ℝ}
    (ha : a ≠ 0)
    (hu : ∀ j, a * (u (j + 1) + u (j - 1)) = potential j * u j)
    (hv : ∀ j, a * (v (j + 1) + v (j - 1)) = potential j * v j)
    (j : ℤ) : rimDiscreteWronskian u v (j + 1) = rimDiscreteWronskian u v j := by
  apply mul_left_cancel₀ ha
  have hu' := hu (j + 1)
  have hv' := hv (j + 1)
  rw [add_sub_cancel_right] at hu' hv'
  unfold rimDiscreteWronskian
  calc
    a * (u (j + 1) * v (j + 1 + 1) - u (j + 1 + 1) * v (j + 1)) =
        u (j + 1) * (a * (v (j + 1 + 1) + v j)) -
          (a * (u (j + 1 + 1) + u j)) * v (j + 1) +
          a * (u j * v (j + 1) - u (j + 1) * v j) := by ring
    _ = a * (u j * v (j + 1) - u (j + 1) * v j) := by
      rw [hu', hv']
      ring

/-- The determinant has one value on the entire bilateral sequence. -/
theorem rimDiscreteWronskian_constant {u v potential : ℤ → ℝ} {a : ℝ}
    (ha : a ≠ 0)
    (hu : ∀ j, a * (u (j + 1) + u (j - 1)) = potential j * u j)
    (hv : ∀ j, a * (v (j + 1) + v (j - 1)) = potential j * v j)
    (j : ℤ) : rimDiscreteWronskian u v j = rimDiscreteWronskian u v 0 := by
  have hstep := rimDiscreteWronskian_step ha hu hv
  have hpos (n : ℕ) : rimDiscreteWronskian u v (n : ℤ) = rimDiscreteWronskian u v 0 := by
    induction n with
    | zero => rfl
    | succ n ih =>
      have hindex : ((n + 1 : ℕ) : ℤ) = (n : ℤ) + 1 := by omega
      rw [hindex, hstep, ih]
  have hneg (n : ℕ) :
      rimDiscreteWronskian u v (Int.negSucc n) = rimDiscreteWronskian u v 0 := by
    induction n with
    | zero =>
      have hindex : Int.negSucc 0 + 1 = 0 := by omega
      simpa only [hindex] using (hstep (Int.negSucc 0)).symm
    | succ n ih =>
      have hindex : Int.negSucc (n + 1) + 1 = Int.negSucc n := by omega
      exact (hstep _).symm.trans (hindex ▸ ih)
  cases j with
  | ofNat n => exact hpos n
  | negSucc n => exact hneg n

/-- For solutions decaying on the positive tail, the constant Wronskian is zero. -/
theorem rimDiscreteWronskian_zero_of_tendsto {u v potential : ℤ → ℝ} {a : ℝ}
    (ha : a ≠ 0)
    (hu : ∀ j, a * (u (j + 1) + u (j - 1)) = potential j * u j)
    (hv : ∀ j, a * (v (j + 1) + v (j - 1)) = potential j * v j)
    (hu0 : Tendsto (fun n : ℕ ↦ u (n : ℤ)) atTop (𝓝 0))
    (hv0 : Tendsto (fun n : ℕ ↦ v (n : ℤ)) atTop (𝓝 0))
    (j : ℤ) : rimDiscreteWronskian u v j = 0 := by
  have hu1 : Tendsto (fun n : ℕ ↦ u ((n : ℤ) + 1)) atTop (𝓝 0) := by
    simpa only [Function.comp_def, Nat.cast_add, Nat.cast_one] using
      hu0.comp (tendsto_add_atTop_nat 1)
  have hv1 : Tendsto (fun n : ℕ ↦ v ((n : ℤ) + 1)) atTop (𝓝 0) := by
    simpa only [Function.comp_def, Nat.cast_add, Nat.cast_one] using
      hv0.comp (tendsto_add_atTop_nat 1)
  have hlim : Tendsto (fun n : ℕ ↦ rimDiscreteWronskian u v (n : ℤ)) atTop (𝓝 0) := by
    simpa only [rimDiscreteWronskian, zero_mul, sub_zero] using (hu0.mul hv1).sub (hu1.mul hv0)
  have hconst : (fun n : ℕ ↦ rimDiscreteWronskian u v (n : ℤ)) =
      (fun _ : ℕ ↦ rimDiscreteWronskian u v 0) :=
    funext (fun n ↦ rimDiscreteWronskian_constant ha hu hv (n : ℤ))
  rw [hconst] at hlim
  exact (rimDiscreteWronskian_constant ha hu hv j).trans
    (tendsto_nhds_unique tendsto_const_nhds hlim)

/-- Two eigenvalue branches with distinct affine responses to a constant offset
can coincide for at most one offset. -/
theorem rim_eigenvalue_offset_unique {slope₁ slope₂ base₁ base₂ b₁ b₂ : ℝ}
    (hslope : slope₁ ≠ slope₂)
    (h₁ : base₁ + slope₁ * b₁ = base₂ + slope₂ * b₁)
    (h₂ : base₁ + slope₁ * b₂ = base₂ + slope₂ * b₂) : b₁ = b₂ := by
  have hprod : (slope₁ - slope₂) * (b₁ - b₂) = 0 := by
    linarith only [h₁, h₂]
  exact sub_eq_zero.mp ((mul_eq_zero.mp hprod).resolve_left (sub_ne_zero.mpr hslope))

end InverseScattering
