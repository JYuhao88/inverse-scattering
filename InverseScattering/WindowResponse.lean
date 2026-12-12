module

public import Mathlib.Analysis.InnerProductSpace.Basic
public import Mathlib.Analysis.Complex.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # A rank-one limit at a shrinking window

The convergence to the kernel equation, reality from the exterior Green
identity, and existence of resonant thicknesses are analytic inputs.
-/

public section

open scoped InnerProductSpace
set_option autoImplicit false

namespace InverseScattering

/-- The normalized real-trace pattern fixes the complex coefficient.
Lean's inner product is linear in its second slot. -/
theorem windowResponse_pin {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E]
    {p H : E} {z : ℂ} (hp : p ≠ 0) (hs : ⟪p,H⟫_ℂ = ⟪H,p⟫_ℂ)
    (he : p = (z * ⟪p,H⟫_ℂ) • H) :
    z * (‖H‖ : ℂ) ^ 2 = 1 := by
  have hn : ⟪p,H⟫_ℂ ≠ 0 := by
    intro h
    rw [h, mul_zero, zero_smul] at he
    exact hp he
  have he' := congrArg (fun v => ⟪H,v⟫_ℂ) he
  change ⟪H,p⟫_ℂ = ⟪H, (z * ⟪p,H⟫_ℂ) • H⟫_ℂ at he'
  rw [inner_smul_right, inner_self_eq_norm_sq_to_K, ← hs] at he'
  apply mul_right_cancel₀ hn
  rw [one_mul]
  calc
    _ = z * ⟪p,H⟫_ℂ * (‖H‖ : ℂ) ^ 2 := by ring
    _ = _ := he'.symm

/-- The nonzero optical circle equals the curve of real load parameters.
The positive scale is the wave number times the squared norm of the column. -/
theorem windowResponse_circle {a : ℝ} (ha : 0 < a) {z : ℂ} :
    (z ≠ 0 ∧ a * ‖z‖ ^ 2 = z.im) ↔
    ∃ t : ℝ, ((t : ℂ) - Complex.I) * (a : ℂ) * z = 1 := by
  constructor
  · rintro ⟨hn,h⟩
    have hi : 0 < z.im := h ▸ (mul_pos ha (pow_pos (norm_pos_iff.mpr hn) 2))
    rw [Complex.sq_norm, Complex.normSq_apply] at h
    refine ⟨z.re / z.im, ?_⟩
    apply Complex.ext <;> simp [Complex.mul_re, Complex.mul_im]
    · apply mul_right_cancel₀ hi.ne'
      have he := div_mul_cancel₀ z.re hi.ne'
      linear_combination h + a * z.re * he
    · apply mul_right_cancel₀ hi.ne'
      have he := div_mul_cancel₀ z.re hi.ne'
      linear_combination a * z.im * he
  · rintro ⟨t, ht⟩
    refine ⟨fun hz => by simp [hz] at ht, ?_⟩
    have hr := congrArg Complex.re ht
    have hi := congrArg Complex.im ht
    simp [Complex.mul_re, Complex.mul_im] at hr hi
    rw [Complex.sq_norm, Complex.normSq_apply]
    linear_combination z.im * hr - z.re * hi

end InverseScattering
