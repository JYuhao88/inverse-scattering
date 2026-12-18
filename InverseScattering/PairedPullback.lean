module

public import InverseScattering.FinitePullback
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Two simultaneous finite pullbacks
The analytic hypotheses are supplied by the two Green formulas, change
of variables and the shell identity. All energy differences are signed.
-/

public section

set_option autoImplicit false
namespace InverseScattering.PairedPullback

variable {V : Type*} [AddCommGroup V] [Module ℝ V]

/-- The common residual r can have arbitrary size and sign. The signs of
the two wall integrals correspond to normals pointing into the fluid. -/
theorem paired (Q : V →ₗ[ℝ] V →ₗ[ℝ] ℝ) (u v x y : V)
    (r loss inner outer : ℝ) (su : Q x u = Q u x) (sv : Q y v = Q v y)
    (shell : Q u u = Q v v) (change : Q x x - Q y y = -loss)
    (hi : Q u x = r - inner) (ho : Q v y = r - outer) :
    loss + Q (x-u) (x-u) = Q (y-v) (y-v) - 2*outer + 2*inner := by
  simp only [map_sub, LinearMap.sub_apply]
  linarith

/-- Normalization by the hidden mass. The signed outer term has a
nonnegative upper bound J. Leakage is relative to the squared mass. -/
theorem necessary (M m loss g j J leak e k H B b a : ℝ)
    (hm : 0 < m) (floor : m ≤ M)
    (base : loss + g = j + leak + k^2 * H^2)
    (hg : 0 ≤ g) (hj : j ≤ J) (hJ : 0 ≤ J) (he : leak ≤ e*M^2)
    (ha : a*M^2 ≤ loss) (hH : 0 ≤ H) (hB : 0 ≤ B)
    (diff : H ≤ B + b*M) :
    a ≤ J / m^2 + e + k^2 * (b + B/m)^2 := by
  have pos := hm.trans_le floor
  have h₁ : j ≤ J / m^2 * M^2 := by
    have h₂ : m^2 ≤ M^2 := by nlinarith
    calc
      j ≤ J := hj
      _ = J / m^2 * m^2 := (div_mul_cancel₀ _ (pow_ne_zero 2 hm.ne')).symm
      _ ≤ _ := mul_le_mul_of_nonneg_left h₂ (div_nonneg hJ (sq_nonneg m))
  have h₃ : H ≤ (b + B/m)*M := by
    rw [add_mul, add_comm (b*M)]
    apply diff.trans
    apply add_le_add_left
    exact (div_mul_cancel₀ B hm.ne').symm.le.trans
      (mul_le_mul_of_nonneg_left floor (div_nonneg hB hm.le))
  have h₄ := mul_le_mul_of_nonneg_left (pow_le_pow_left₀ hH h₃ 2) (sq_nonneg k)
  rw [mul_pow] at h₄
  apply le_of_mul_le_mul_right _ (pow_pos pos 2)
  linarith only [base, hg, h₁, he, ha, h₄]

end InverseScattering.PairedPullback
