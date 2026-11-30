module

public import Mathlib.Topology.Covering.FundamentalGroupCircle
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
public import Mathlib.Algebra.Module.LinearMap.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Odd winding exchanges outgoing and incoming layer kernels -/

public section

set_option autoImplicit false

namespace InverseScattering

open unitInterval

local instance : Fact (0 < 2 * Real.pi) := ⟨Real.two_pi_pos⟩

/-- Halving a lifted polar angle on a loop of odd winding changes the endpoint
sign of its complex exponential. -/
theorem halfAngle_endpoint_of_odd_winding
    {x : AddCircle (2 * Real.pi)} (γ : Path x x) (φ : C(I, ℝ))
    (hφ : ((↑) : ℝ → AddCircle (2 * Real.pi)) ∘ φ = γ)
    (hodd : Odd (AddCircle.windingNumber (.of (.mk γ)))) :
    Complex.exp (((φ 1 / 2 : ℝ) : ℂ) * Complex.I) =
      -Complex.exp (((φ 0 / 2 : ℝ) : ℂ) * Complex.I) := by
  obtain ⟨n, hn⟩ := hodd
  have hw := AddCircle.windingNumber_eq_div γ φ hφ
  rw [hn] at hw
  have hr : φ 1 = φ 0 + (2 * (n : ℝ) + 1) * (2 * Real.pi) := by
    have h₂ : (2 * Real.pi) ≠ 0 := (Fact.out : 0 < 2 * Real.pi).ne'
    have hw' := (eq_div_iff h₂).mp hw
    push_cast at hw'
    linarith
  rw [hr]
  have hc :
      ((((φ 0 + (2 * (n : ℝ) + 1) * (2 * Real.pi)) / 2 : ℝ) : ℂ) * Complex.I) =
        (((φ 0 / 2 : ℝ) : ℂ) * Complex.I) +
          ((n : ℂ) * (2 * Real.pi * Complex.I) + Real.pi * Complex.I) := by
    push_cast
    ring
  rw [hc, Complex.exp_add, Complex.exp_add, Complex.exp_int_mul_two_pi_mul_I,
    Complex.exp_pi_mul_I, one_mul, mul_neg, mul_one]

/-- The square-root continuation sign affects the denominator as well as
the exponential. A flipped outgoing kernel is the negative incoming kernel. -/
theorem outgoing_kernel_neg_root (k : ℝ) (r : ℂ) :
    Complex.exp ((k : ℂ) * (-r) * Complex.I) / (-r) =
      -(Complex.exp (-(k : ℂ) * r * Complex.I) / r) := by
  simp only [mul_neg, neg_mul, div_neg]

/-- Combining the odd phase loop with the unchanged square-root modulus
gives the actual kernel value on return. -/
theorem wallLoop_outgoing_kernel_return
    {x : AddCircle (2 * Real.pi)} (γ : Path x x) (φ : C(I, ℝ))
    (hφ : ((↑) : ℝ → AddCircle (2 * Real.pi)) ∘ φ = γ)
    (hodd : Odd (AddCircle.windingNumber (.of (.mk γ))))
    (a k : ℝ) :
    let w₀ := (a : ℂ) * Complex.exp (((φ 0 / 2 : ℝ) : ℂ) * Complex.I)
    let w₁ := (a : ℂ) * Complex.exp (((φ 1 / 2 : ℝ) : ℂ) * Complex.I)
    Complex.exp ((k : ℂ) * w₁ * Complex.I) / w₁ =
      -(Complex.exp (-(k : ℂ) * w₀ * Complex.I) / w₀) := by
  dsimp only
  rw [halfAngle_endpoint_of_odd_winding γ φ hφ hodd, mul_neg, outgoing_kernel_neg_root]

/-- The optical identity and the inverse scattering relation turn anti-conjugacy
of the measured amplitude into an exact minus-one scattering eigenphase. -/
theorem scattering_apply_eq_neg_of_anti_phase
    {V : Type*} [AddCommGroup V] [Module ℂ V]
    (F Fstar S : V →ₗ[ℂ] V) (f : V) (c : ℂ)
    (hanti : Fstar f = -F f)
    (hoptical : F f - Fstar f = c • Fstar (F f))
    (hinverse : ∀ v, S (v - c • Fstar v) = v) :
    S (F f) = -F f := by
  have h := hinverse (F f)
  rw [← hoptical, hanti, sub_neg_eq_add, sub_add_eq_sub_sub, sub_self, zero_sub, map_neg] at h
  simpa only [neg_neg] using congrArg (fun v : V => -v) h

end InverseScattering
