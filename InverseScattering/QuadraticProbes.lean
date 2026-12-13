module

public import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Exterior observation tests under perturbations

Abstract inf-sup and two approximation inputs for the fixed ball problem.
No uniform boundary regularity of the intermediate obstacle is assumed.
The finite jets and the estimates supplying these inputs are separate.
-/

public section

set_option autoImplicit false
namespace InverseScattering

variable {E F : Type*} [NormedAddCommGroup E] [NormedAddCommGroup F]

/-- Subtract a primal cutoff before applying stability on the smaller space.
The pointwise version of inf-sup is only needed at the cutoff difference. -/
theorem probe_primal_estimate (a : E → E → F) (T : Set E) (u v w : E)
    (C M δ : ℝ) (hC : 0 ≤ C) (hM : 0 ≤ M)
    (hsub : ∀ x y z, a (x - y) z = a x z - a y z)
    (hbound : ∀ x y, ‖a x y‖ ≤ M * ‖x‖ * ‖y‖)
    (heq : ∀ z ∈ T, a v z = a u z)
    (hstable : ∀ B : ℝ, 0 ≤ B → (∀ z ∈ T, ‖a (v - w) z‖ ≤ B * ‖z‖) →
      ‖v - w‖ ≤ C * B)
    (hw : ‖u - w‖ ≤ δ) :
    ‖u - v‖ ≤ (1 + C * M) * δ := by
  have h := hstable (M * ‖u - w‖) (mul_nonneg hM (norm_nonneg _)) (by
    intro z hz
    rw [hsub, heq z hz, ← hsub]
    exact hbound _ _)
  calc
    ‖u - v‖ ≤ ‖u - w‖ + ‖w - v‖ := by
      simpa only [dist_eq_norm] using dist_triangle u w v
    _ ≤ ‖u - w‖ + C * (M * ‖u - w‖) := by
      rw [norm_sub_rev w v]
      exact add_le_add le_rfl h
    _ = (1 + C * M) * ‖u - w‖ := by ring
    _ ≤ _ := mul_le_mul_of_nonneg_left hw (add_nonneg zero_le_one (mul_nonneg hC hM))

/-- Orthogonality removes the cutoff for the transpose problem. -/
theorem probe_transpose_estimate (a : E → E → F) (e z w : E) (M A B δ : ℝ)
    (hM : 0 ≤ M) (hsub : ∀ x y, a e (x - y) = a e x - a e y)
    (hbound : ∀ x, ‖a e x‖ ≤ M * ‖e‖ * ‖x‖)
    (hortho : a e w = 0) (he : ‖e‖ ≤ A * δ) (hw : ‖z - w‖ ≤ B * δ) :
    ‖a e z‖ ≤ M * A * B * δ^2 := by
  have hA : 0 ≤ A * δ := (norm_nonneg _).trans he
  calc
    ‖a e z‖ = ‖a e (z - w)‖ := by rw [hsub, hortho, sub_zero]
    _ ≤ M * ‖e‖ * ‖z - w‖ := hbound _
    _ ≤ M * (A * δ) * (B * δ) :=
      mul_le_mul (mul_le_mul_of_nonneg_left he hM) hw (norm_nonneg _) (mul_nonneg hM hA)
    _ = _ := by ring

/-- Scaling the constant, linear, quadratic rows loses at most the second
power of the radius in Euclidean norm. Here a,b,c are squared block norms. -/
theorem probe_jet_conditioning (a b c r : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b)
    (hr : r^2 ≤ 1) :
    (r^2)^2 * (a + b + c) ≤ a + r^2 * b + (r^2)^2 * c := by
  have ht : (r^2)^2 ≤ r^2 := by
    simpa [pow_two] using mul_le_mul_of_nonneg_left hr (sq_nonneg r)
  linarith [mul_le_mul_of_nonneg_right (ht.trans hr) ha, mul_le_mul_of_nonneg_right ht hb]

/-- A normalized combination cannot acquire a nonzero limiting evaluation
from a residual smaller than the squared radius. -/
theorem probe_scaled_residual (r C ε x y : ℝ)
    (hr : 0 < r) (hx : |x| * r^2 ≤ C) (hy : |y| ≤ ε * r^2) :
    |x * y| ≤ C * ε := by
  have hr2 : 0 < r^2 := pow_pos hr _
  have he : 0 ≤ ε := nonneg_of_mul_nonneg_left ((abs_nonneg _).trans hy) hr2
  rw [abs_mul]
  calc
    _ ≤ |x| * (ε * r^2) := mul_le_mul_of_nonneg_left hy (abs_nonneg _)
    _ = |x| * r^2 * ε := by ring
    _ ≤ _ := mul_le_mul_of_nonneg_right hx he

/-- Passing two observation bounds through the common inner parallel
preserves a positive fraction of the center margin. -/
theorem probe_survives_layer (x y z : E) (b : ℝ) (hb : 0 < b)
    (hx : b ≤ ‖x‖) (hy : ‖x - z‖ ≤ b / 4) (hz : ‖z - y‖ ≤ b / 4) :
    b / 2 ≤ ‖y‖ ∧ y ≠ 0 := by
  have h : b / 2 ≤ ‖y‖ := by
    have ht := dist_triangle x z y
    simp only [dist_eq_norm] at ht
    linarith [norm_le_norm_sub_add x y]
  refine ⟨h, fun he => ?_⟩
  rw [he, norm_zero] at h
  linarith

end InverseScattering
