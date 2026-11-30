module

public import Mathlib.Analysis.Calculus.ContDiff.Deriv
public import Mathlib.Analysis.Calculus.Deriv.Add
public import Mathlib.Analysis.Calculus.Deriv.Comp
public import Mathlib.Analysis.Calculus.Deriv.Mul
public import Mathlib.Analysis.Calculus.Deriv.Pow
public import Mathlib.Analysis.Calculus.Deriv.Prod
public import Mathlib.Analysis.Real.Sqrt
import Mathlib.Tactic.Module
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-! # The curvature and trace derivatives at a simple meridian fold -/

public noncomputable section

set_option autoImplicit false

open Filter
open scoped Topology

namespace InverseScattering

private theorem foldRadius_factored {F p : ℝ → ℝ} {h a : ℝ}
    (hFold : (fun t ↦ F t - t) =ᶠ[𝓝 h] fun t ↦ a + (p t) ^ 2) :
    F =ᶠ[𝓝 h] fun t ↦ (t + a) + (p t) ^ 2 := by
  filter_upwards [hFold] with t ht
  calc
    F t = t + (F t - t) := by ring
    _ = (t + a) + (p t) ^ 2 := by rw [ht, add_assoc]

/-- A signed normalization of the local equation \(F(t)-t=a+p(t)^2\) determines the first
derivative of the physical radius and of its ordinate \(y(t)=F(t)+t\). -/
theorem foldHeight_firstDerivatives {F p : ℝ → ℝ} {h a slope : ℝ}
    (hpZero : p h = 0) (hp : HasDerivAt p slope h)
    (hFold : (fun t ↦ F t - t) =ᶠ[𝓝 h] fun t ↦ a + (p t) ^ 2) :
    HasDerivAt F 1 h ∧ HasDerivAt (fun t ↦ F t + t) 2 h := by
  have hRaw := HasDerivAt.fun_add ((hasDerivAt_id h).add_const a) (hp.fun_pow 2)
  have hFirst : HasDerivAt F 1 h := by
    simpa [hpZero] using hRaw.congr_of_eventuallyEq (foldRadius_factored hFold)
  refine ⟨hFirst, ?_⟩
  convert HasDerivAt.fun_add hFirst (hasDerivAt_id h) using 1 <;> norm_num

/-- At a normalized fold, the second derivative of the physical radius is twice the
square of the derivative of the signed root in the physical height parameter. -/
theorem foldHeight_secondDerivative {F p : ℝ → ℝ} {h a slope slope' : ℝ}
    (hpZero : p h = 0) (hp : HasDerivAt p slope h)
    (hpLocal : ∀ᶠ t in 𝓝 h, DifferentiableAt ℝ p t)
    (hpSecond : HasDerivAt (deriv p) slope' h)
    (hFold : (fun t ↦ F t - t) =ᶠ[𝓝 h] fun t ↦ a + (p t) ^ 2) :
    HasDerivAt (deriv F) (2 * slope ^ 2) h := by
  have hFirst : deriv F =ᶠ[𝓝 h] fun t ↦ 1 + 2 * p t * deriv p t := by
    filter_upwards [(foldRadius_factored hFold).deriv, hpLocal] with t hEq hDiff
    rw [hEq]
    have hD := HasDerivAt.fun_add ((hasDerivAt_id t).add_const a) (hDiff.hasDerivAt.fun_pow 2)
    norm_num at hD
    exact hD.deriv
  have hDouble := HasDerivAt.const_mul 2 hp
  have hD := (HasDerivAt.fun_mul hDouble hpSecond).const_add 1
  refine (hD.congr_of_eventuallyEq hFirst).congr_deriv ?_
  rw [hpZero, hp.deriv]
  ring

section Trace

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- Differentiate an actual zero wall of a differentiable lifted field. An ordinate
speed of two and a signed-root speed of \(-2\gamma\) give the vertical derivative
\(K'(b)=\gamma C\), where \(C\) is the horizontal derivative. -/
theorem foldHeight_traceDerivative {H : ℝ × ℝ → E} {L : ℝ × ℝ →L[ℝ] E}
    {p y : ℝ → ℝ} {h b γ : ℝ} (hpZero : p h = 0) (hyVal : y h = b)
    (hp : HasDerivAt p (-2 * γ) h) (hy : HasDerivAt y 2 h)
    (hField : HasFDerivAt H L (0, b)) (hWall : (fun t ↦ H (p t, y t)) =ᶠ[𝓝 h] 0) :
    HasDerivAt (fun s ↦ H (0, s)) (γ • L (1, 0)) b := by
  have hAlong : HasDerivAt (fun t ↦ H (p t, y t)) (L (-2 * γ, 2)) h :=
    hField.comp_hasDerivAt_of_eq h (hp.prodMk hy) (by simp [hpZero, hyVal])
  have hZero : HasDerivAt (fun t ↦ H (p t, y t)) 0 h :=
    (hasDerivAt_const h (0 : E)).congr_of_eventuallyEq hWall
  have hVelocity : L (-2 * γ, 2) = 0 := hAlong.unique hZero
  have hVertical : HasDerivAt (fun t ↦ H (0, t)) (L (0, 1)) b :=
    hField.comp_hasDerivAt_of_eq b ((hasDerivAt_const b (0 : ℝ)).prodMk (hasDerivAt_id b)) rfl
  refine hVertical.congr_deriv ?_
  have hSplit : ((-2 * γ, 2) : ℝ × ℝ) =
      (-2 * γ) • ((1, 0) : ℝ × ℝ) + (2 : ℝ) • ((0, 1) : ℝ × ℝ) := by
    ext <;> simp
  rw [hSplit, map_add, map_smul, map_smul] at hVelocity
  have hCancel : (2 : ℝ) • (L (0, 1) - γ • L (1, 0)) = 0 := by
    rw [← hVelocity]
    module
  exact sub_eq_zero.mp ((smul_eq_zero.mp hCancel).resolve_left (by norm_num))

/-- The physical radius relation, its actual twice differentiated signed root, and an
actual differentiable zero wall give both the curvature and vertical trace derivative. -/
theorem foldHeight_curvature_and_trace {F p : ℝ → ℝ} {H : ℝ × ℝ → E}
    {L : ℝ × ℝ →L[ℝ] E} {h a b γ slope' : ℝ}
    (hpZero : p h = 0) (hyVal : F h + h = b)
    (hp : HasDerivAt p (-2 * γ) h) (hpLocal : ∀ᶠ t in 𝓝 h, DifferentiableAt ℝ p t)
    (hpSecond : HasDerivAt (deriv p) slope' h)
    (hFold : (fun t ↦ F t - t) =ᶠ[𝓝 h] fun t ↦ a + (p t) ^ 2)
    (hField : HasFDerivAt H L (0, b))
    (hWall : (fun t ↦ H (p t, F t + t)) =ᶠ[𝓝 h] 0) :
    deriv (deriv F) h = 8 * γ ^ 2 ∧
      HasDerivAt (fun s ↦ H (0, s)) (γ • L (1, 0)) b := by
  refine ⟨?_, foldHeight_traceDerivative (y := fun t ↦ F t + t) hpZero hyVal hp
    (foldHeight_firstDerivatives hpZero hp hFold).2 hField hWall⟩
  rw [(foldHeight_secondDerivative hpZero hp hpLocal hpSecond hFold).deriv]
  ring

/-- A \(C^2\) signed root on the incoming orientation gives the physical formula for
the vertical derivative with its nonnegative curvature square root. -/
theorem foldHeight_trace_of_smooth_normalization {F p : ℝ → ℝ} {H : ℝ × ℝ → E}
    {L : ℝ × ℝ →L[ℝ] E} {h a b : ℝ}
    (hpZero : p h = 0) (hyVal : F h + h = b)
    (hp : ContDiffAt ℝ 2 p h) (hIncoming : deriv p h ≤ 0)
    (hFold : (fun t ↦ F t - t) =ᶠ[𝓝 h] fun t ↦ a + (p t) ^ 2)
    (hField : HasFDerivAt H L (0, b))
    (hWall : (fun t ↦ H (p t, F t + t)) =ᶠ[𝓝 h] 0) :
    HasDerivAt (fun s ↦ H (0, s))
      (Real.sqrt (deriv (deriv F) h / 8) • L (1, 0)) b := by
  let γ := -deriv p h / 2
  have hγ : 0 ≤ γ := div_nonneg (neg_nonneg.mpr hIncoming) (by norm_num)
  have hpDeriv : HasDerivAt p (-2 * γ) h := by
    apply (hp.differentiableAt (by norm_num)).hasDerivAt.congr_deriv
    dsimp only [γ]
    ring
  have hpLocal : ∀ᶠ t in 𝓝 h, DifferentiableAt ℝ p t := by
    filter_upwards [hp.eventually (by simp)] with t ht
    exact ht.differentiableAt (by norm_num)
  have hSecond : DifferentiableAt ℝ (deriv p) h :=
    (hp.derivWithin (m := 1) (by norm_num)).differentiableAt (by norm_num)
  obtain ⟨hCurvature, hTrace⟩ := foldHeight_curvature_and_trace hpZero hyVal
    hpDeriv hpLocal hSecond.hasDerivAt hFold hField hWall
  have hSqrt : Real.sqrt (deriv (deriv F) h / 8) = γ := by
    rw [hCurvature, show 8 * γ ^ 2 / 8 = γ ^ 2 by ring,
      Real.sqrt_sq_eq_abs, abs_of_nonneg hγ]
  rwa [hSqrt]

end Trace

end InverseScattering
