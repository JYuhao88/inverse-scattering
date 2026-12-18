module

public import Mathlib.Basic.Real.Basic
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Ground component and the defect of absolute values

The spectral bounds and stability of the form under absolute values
are hypotheses. The arguments apply to each moving domain separately.
-/

public section
set_option autoImplicit false
namespace InverseScattering.ChamberGround

variable {V : Type*} [AddCommGroup V] [Module ℝ V]

/-- The physical part x includes the coefficients of the two real columns.
The total mass of x + c • p is one. -/
theorem weight (Q : V →ₗ[ℝ] V →ₗ[ℝ] ℝ) (x p : V) (c δ r : ℝ)
    (xx : Q x x = 0) (xp : Q x p = 0) (px : Q p x = 0) (pp : Q p p = -δ)
    (gap : -r ≤ Q (x + c • p) (x + c • p)) :
    Q (x + c • p) (x + c • p) = -δ * c^2 ∧ δ * c^2 ≤ r := by
  have he : Q (x + c • p) (x + c • p) = -δ * c^2 := by
    simp only [map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply,
      smul_eq_mul, xx, xp, px, pp]
    ring
  exact ⟨he, by linarith⟩

/-- Cauchy inequality for the ground-shifted form, including its kernel.
Only the diagonal estimate for the first absolute value is required. -/
theorem absoluteProbe (B : V →ₗ[ℝ] V →ₗ[ℝ] ℝ) (u v : V) (c δ : ℝ)
    (pos : ∀ w, 0 ≤ B w w) (sym : B v u = B u v)
    (hu : B u u = δ * (1-c^2)) :
    (B u v)^2 ≤ δ * (1-c^2) * B v v := by
  have quad (t : ℝ) : 0 ≤ B u u + 2*t*B u v + t^2*B v v := by
    have h := pos (u + t • v)
    simp only [map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply,
      smul_eq_mul, sym] at h
    linarith
  rw [← hu]
  rcases (pos v).eq_or_lt with h | h
  · by_contra! hn
    have hp : 0 < (B u v)^2 := by rw [← h] at hn; linarith
    have hh := quad (-((B u u + 1) / (2 * B u v)))
    have hz : B u v ≠ 0 := by intro hz; rw [hz] at hp; linarith
    rw [← h] at hh
    have he : 2 * (-((B u u + 1) / (2 * B u v))) * B u v = -(B u u + 1) := by
      rw [show ∀ a b : ℝ, 2 * (-a) * b = -(a * (2*b)) by intros; ring]
      rw [div_mul_cancel₀ _ (by exact mul_ne_zero (by norm_num) hz)]
    rw [he] at hh
    linarith
  · have hh := pos ((B v v) • u - (B u v) • v)
    simp only [map_sub, map_smul, LinearMap.sub_apply, LinearMap.smul_apply,
      smul_eq_mul, sym] at hh
    apply le_of_mul_le_mul_left _ h
    linarith

end InverseScattering.ChamberGround
