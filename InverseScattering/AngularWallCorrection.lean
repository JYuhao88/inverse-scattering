module

public import Mathlib.Analysis.Calculus.Deriv.Add
public import Mathlib.Analysis.Calculus.Deriv.Mul
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.LinearCombination

/-!
# Two obstructions to a complex angular eigenrelation

The PDE input is external. First recover the trace of a Jacobian from its
tangential values and one transverse derivative, without equating two
Jacobians just because the fields agree on a wall. Then test the resulting
far-field identity along a curve through the incident direction.
-/

public section
set_option autoImplicit false

namespace InverseScattering

/-- `J` is the Jacobian of the reconstructed field and `H` the actual one.
The rotation equation determines `H B = -C`. The scalar `p` is the zero
order term of the logarithmic Helmholtz equation. All pairings are bilinear. -/
theorem angular_wall_trace_correction {ι : Type*} [Fintype ι]
    (J H : ι → ι → ℂ) (W B C : ι → ℂ) (D p : ℂ)
    (hD : D = ∑ i, W i * B i) (hne : D ≠ 0)
    (htan : ∀ (v : ι → ℂ), (∑ j, W j * v j) = 0 →
      ∀ i, (∑ j, (J i j - H i j) * v j) = 0)
    (hrot : ∀ i, (∑ j, H i j * B j) + C i = 0)
    (hp : (∑ i, H i i) + p = 0) :
    (∑ i, J i i) + p - (∑ i, W i * ((∑ j, J i j * B j) + C i)) / D = 0 := by
  classical
  have aux (i : ι) : W i * ((∑ j, J i j * B j) + C i) =
      (J i i - H i i) * D := by
    let v : ι → ℂ := fun j => W i * B j - if j = i then D else 0
    have ev (f : ι → ℂ) :
        (∑ j, f j * v j) = W i * (∑ j, f j * B j) - f i * D := by
      simp only [v, mul_sub, Finset.sum_sub_distrib, mul_ite, mul_zero]
      rw [Finset.mul_sum]
      simp [mul_left_comm]
    have hv : (∑ j, W j * v j) = 0 := by
      rw [ev, ← hD, sub_self]
    have ht := htan v hv i
    rw [ev] at ht
    simp only [sub_mul, Finset.sum_sub_distrib] at ht
    linear_combination ht + W i * hrot i
  simp_rw [aux]
  rw [← Finset.sum_mul, Finset.sum_sub_distrib, mul_div_cancel_right₀ _ hne]
  linear_combination hp

/-- The first derivative at the forward direction. Here `u = d · ω`,
`a` is the amplitude, `b` is the scalar product of the angular generator
with `d`, and `q` is the differentiated amplitude with its weight removed. -/
theorem angular_forward_obstruction (a b u q : ℝ → ℂ) (da db dq : ℂ)
    (ha : HasDerivAt a da 0) (hb : HasDerivAt b db 0)
    (hu : HasDerivAt u 0 0) (hq : HasDerivAt q dq 0)
    (ha0 : a 0 ≠ 0) (hb0 : b 0 = 0) (hu0 : u 0 = 1) (hdb : db ≠ 0)
    (he : ∀ t, (1 - u t) * q t = 2 * a t * b t) : False := by
  have h₁ := ((hasDerivAt_const (0 : ℝ) (1 : ℂ)).sub hu).mul hq
  have h₂ := ((hasDerivAt_const (0 : ℝ) (2 : ℂ)).mul ha).mul hb
  have heq : (fun t => (1 - u t) * q t) = fun t => 2 * a t * b t := funext he
  have h := (h₁.congr_of_eventuallyEq (Filter.Eventually.of_forall
    (fun t => (congrFun heq t).symm))).unique h₂
  simp [hb0, hu0, ha0, hdb] at h

end InverseScattering
