module

public import Mathlib.Analysis.InnerProductSpace.Projection.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Spectral estimates for the relative scattering pencil

The input quadratic bounds come from the physical shell factorization.
These lemmas concern the compression, its inverse and angular projections.
They do not assert the PDE factorization or existence of matching domains.
-/

public section
open scoped InnerProductSpace
set_option autoImplicit false
namespace InverseScattering

section
variable {𝕜 E X : Type*} [RCLike 𝕜]
  [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
  [NormedAddCommGroup X] [InnerProductSpace 𝕜 X]

/-- On the strictly negative spectral space a nonnegative form on
the complement of the trace space makes the projected map one-to-one. -/
theorem relative_trace_injective (Q : E →ₗ[𝕜] X) (T : Submodule 𝕜 X)
    [T.HasOrthogonalProjection] (L : X → ℝ)
    (hneg : ∀ g : E, g ≠ 0 → L (Q g) < 0)
    (hpos : ∀ x : X, T.starProjection x = 0 → 0 ≤ L x) :
    Function.Injective (fun g => T.starProjection (Q g)) := by
  intro g h eq
  by_contra hne
  have hz : T.starProjection (Q (g - h)) = 0 := by
    rw [map_sub, map_sub, sub_eq_zero]
    exact eq
  exact (hneg _ (sub_ne_zero.mpr hne)).not_ge (hpos _ hz)

/-- Trace saturation bounds total missed mass of the negative basis.
No separation between negative eigenvalues is needed. -/
theorem relative_projector_defect {ι : Type*} [Fintype ι]
    (W : Submodule 𝕜 E) [W.HasOrthogonalProjection] (g : ι → E)
    (μ : ι → ℝ) (b traceTrial : ℝ) (hg : ∀ i, ‖g i‖ = 1)
    (hb : ∀ i, b ≤ μ i)
    (htr : traceTrial ≤ ∑ i, μ i * ‖W.starProjection (g i)‖ ^ 2) :
    b * (∑ i, ‖g i - W.starProjection (g i)‖ ^ 2) ≤ (∑ i, μ i) - traceTrial := by
  rw [Finset.mul_sum, le_sub_iff_add_le]
  refine (add_le_add le_rfl htr).trans ?_
  rw [← Finset.sum_add_distrib]
  apply Finset.sum_le_sum
  intro i _
  have horth : ⟪W.starProjection (g i), g i - W.starProjection (g i)⟫_𝕜 = 0 :=
    Submodule.inner_right_of_mem_orthogonal
      (W.orthogonalProjectionOnto (g i)).property
      (Submodule.sub_starProjection_mem_orthogonal (K := W) (g i))
  have hp := norm_add_sq_eq_norm_sq_add_norm_sq_of_inner_eq_zero _ _ horth
  rw [add_sub_cancel, hg] at hp
  simp only [← pow_two, one_pow] at hp
  linarith only [congrArg (fun x : ℝ => μ i * x) hp,
    mul_le_mul_of_nonneg_right (hb i) (sq_nonneg ‖g i - W.starProjection (g i)‖)]

/-- Variable inverse problems: recovering low degrees from the difference
of two approximations only costs the low-frequency inverse bound. -/
theorem relative_two_recoveries (Q : E →ₗ[𝕜] X) (P : E →ₗ[𝕜] E) {A : ℝ}
    (hA : 0 ≤ A) (hbound : ∀ u, ‖P u‖ ≤ A * ‖Q u‖)
    (u v : E) (p : X) :
    ‖P u - P v‖ ≤ A * (‖Q u - p‖ + ‖Q v - p‖) := by
  rw [← map_sub]
  refine (hbound _).trans (mul_le_mul_of_nonneg_left ?_ hA)
  rw [map_sub]
  simpa only [sub_sub_sub_cancel_right] using norm_sub_le (Q u - p) (Q v - p)

end

/-- Absorb the off-diagonal error of the tilted form. Here a bounds
the shell trace norm, r the error and b the coefficient of the mixed term. -/
theorem relative_residual_absorption {a r b t L : ℝ} (ht : 0 ≤ t) (hs : t ≤ 1)
    (hneg : L ≤ 0) (hl : r^2 - t * a^2 - b*t*a*r ≤ L) :
    r^2 ≤ (2 + b^2) * t * a^2 := by
  linarith only [hl, hneg, sq_nonneg (r-b*t*a),
    mul_nonneg (mul_nonneg ht (sub_nonneg.mpr hs)) (sq_nonneg (b*a))]

/-- The spectral floor gives an upper bound on the cost for unit shell mass. -/
theorem relative_floor_cost {μ t C B u : ℝ} (ht : 0 < t)
    (hfloor : t ≤ μ * B^2) (hupper : μ * u^2 ≤ t*C) :
    u^2 ≤ C * B^2 := by
  apply le_of_mul_le_mul_left _ ht
  linarith only [mul_le_mul_of_nonneg_right hfloor (sq_nonneg u),
    mul_le_mul_of_nonneg_right hupper (sq_nonneg B)]

/-- Telescoping the reproducing kernel from the Legendre recurrence.
The initial polynomials have values 1 and x. -/
theorem relative_angular_kernel (p : ℕ → ℝ) (x : ℝ)
    (h0 : p 0 = 1) (h1 : p 1 = x)
    (hrec : ∀ n : ℕ, (n+2 : ℝ) * p (n+2) =
      (2*n+3 : ℝ)*x*p (n+1) - (n+1 : ℝ)*p n) (L : ℕ) :
    (1-x) * (∑ l ∈ Finset.range (L+1), (2*l+1 : ℝ)*p l) =
      (L+1 : ℝ) * (p L - p (L+1)) := by
  induction L with
  | zero => simp [h0,h1]
  | succ n ih =>
    rw [Finset.sum_range_succ, mul_add, ih]
    push_cast
    linarith only [hrec n]

end InverseScattering
