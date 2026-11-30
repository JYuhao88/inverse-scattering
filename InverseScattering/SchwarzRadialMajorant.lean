module

public import Mathlib.Analysis.SpecialFunctions.Sqrt
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # An exact radial majorant for Schwarz continuation -/

public noncomputable section

set_option autoImplicit false

namespace InverseScattering

/-- The radial Helmholtz factor on positive imaginary squared distance. -/
@[expose] def schwarzSinhKernel (k t : ℝ) : ℝ :=
  Real.sinh (k * Real.sqrt t) / Real.sqrt t

@[expose] def schwarzSinhKernelNumerator (k t : ℝ) : ℝ :=
  k * Real.sqrt t * Real.cosh (k * Real.sqrt t) - Real.sinh (k * Real.sqrt t)

/-- The first derivative of the radial factor when `t > 0`. -/
@[expose] def schwarzSinhKernelDeriv (k t : ℝ) : ℝ :=
  schwarzSinhKernelNumerator k t / (2 * (Real.sqrt t) ^ 3)

/-- The second derivative of the radial factor when `t > 0`. -/
@[expose] def schwarzSinhKernelSecond (k t : ℝ) : ℝ :=
  k ^ 2 * Real.sinh (k * Real.sqrt t) / (4 * (Real.sqrt t) ^ 3) -
    3 * schwarzSinhKernelNumerator k t / (4 * (Real.sqrt t) ^ 5)

theorem hasDerivAt_schwarzSinhKernel {k t : ℝ} (ht : 0 < t) :
    HasDerivAt (schwarzSinhKernel k) (schwarzSinhKernelDeriv k t) t := by
  have hs := (Real.sqrt_pos.2 ht).ne'
  have hR := Real.hasDerivAt_sqrt ht.ne'
  have hArg := hR.const_mul k
  have hSinh := (Real.hasDerivAt_sinh (k * Real.sqrt t)).comp t hArg
  have h := hSinh.fun_div hR hs
  unfold schwarzSinhKernel
  apply h.congr_deriv
  unfold schwarzSinhKernelDeriv schwarzSinhKernelNumerator
  simp only [Function.comp_apply]
  field_simp [hs]

private theorem hasDerivAt_schwarzSinhKernelNumerator {k t : ℝ} (ht : 0 < t) :
    HasDerivAt (schwarzSinhKernelNumerator k) (k ^ 2 / 2 * Real.sinh (k * Real.sqrt t)) t := by
  have hs := (Real.sqrt_pos.2 ht).ne'
  have hArg := (Real.hasDerivAt_sqrt ht.ne').const_mul k
  have hCosh := (Real.hasDerivAt_cosh (k * Real.sqrt t)).comp t hArg
  have hSinh := (Real.hasDerivAt_sinh (k * Real.sqrt t)).comp t hArg
  have h := (hArg.mul hCosh).sub hSinh
  unfold schwarzSinhKernelNumerator
  apply h.congr_deriv
  simp only [Function.comp_apply]
  field_simp [hs]
  ring

theorem hasDerivAt_schwarzSinhKernelDeriv {k t : ℝ} (ht : 0 < t) :
    HasDerivAt (schwarzSinhKernelDeriv k) (schwarzSinhKernelSecond k t) t := by
  have hs := (Real.sqrt_pos.2 ht).ne'
  have hR := Real.hasDerivAt_sqrt ht.ne'
  have hDen : HasDerivAt (fun u => 2 * (Real.sqrt u) ^ 3) (3 * Real.sqrt t) t := by
    have hpow : ((fun u : ℝ => Real.sqrt u) ^ 3) = fun u => (Real.sqrt u) ^ 3 := by
      funext u
      simp
    have hd := (hR.pow 3).const_mul 2
    rw [hpow] at hd
    apply hd.congr_deriv
    norm_num
    field_simp [hs]
  have h := (hasDerivAt_schwarzSinhKernelNumerator (k := k) ht).fun_div hDen
    (by positivity : 2 * (Real.sqrt t) ^ 3 ≠ 0)
  unfold schwarzSinhKernelDeriv
  apply h.congr_deriv
  unfold schwarzSinhKernelSecond
  field_simp [hs]
  ring

/-- The radial sinh factor solves the corresponding one-variable equation. -/
theorem schwarzSinhKernel_ode {k t : ℝ} (ht : 0 < t) :
    t * schwarzSinhKernelSecond k t + (3 / 2 : ℝ) * schwarzSinhKernelDeriv k t =
      (k / 2) ^ 2 * schwarzSinhKernel k t := by
  have hs := (Real.sqrt_pos.2 ht).ne'
  have hsq := Real.sq_sqrt ht.le
  unfold schwarzSinhKernelSecond schwarzSinhKernelDeriv schwarzSinhKernel
  nth_rw 1 [← hsq]
  field_simp [hs]
  ring

/-- After product and chain rules, the mixed derivative of
`sqrt ρ * f(a*b)` has this jet. The relation `b-a=2ρ` fixes the coefficient
of the first radial derivative to `3/2`. -/
theorem schwarzRadialMajorant_mixed_jet
    {a b ρ G f f' f'' k : ℝ} (hρ : ρ ≠ 0) (hGap : b - a = 2 * ρ)
    (hODE : a * b * f'' + (3 / 2 : ℝ) * f' = (k / 2) ^ 2 * f) :
    G / (16 * ρ ^ 2) * f - (G / (4 * ρ)) * a * f' +
        (G / (4 * ρ)) * b * f' + G * (a * b * f'' + f') =
      ((k / 2) ^ 2 + 1 / (16 * ρ ^ 2)) * (G * f) := by
  have hRatio : (b - a) / (4 * ρ) = 1 / 2 := by
    rw [hGap]
    field_simp [hρ]
    ring
  calc
    _ = G * (f / (16 * ρ ^ 2) +
        (a * b * f'' + (1 + (b - a) / (4 * ρ)) * f')) := by ring
    _ = _ := by rw [hRatio, show (1 : ℝ) + 1 / 2 = 3 / 2 by norm_num, hODE]; ring

theorem schwarzSinhKernel_pos {k t : ℝ} (hk : 0 < k) (ht : 0 < t) :
    0 < schwarzSinhKernel k t := by
  unfold schwarzSinhKernel
  exact div_pos (Real.sinh_pos_iff.mpr (mul_pos hk (Real.sqrt_pos.2 ht))) (Real.sqrt_pos.2 ht)

private theorem sinh_lt_mul_cosh_of_pos {u : ℝ} (hu : 0 < u) :
    Real.sinh u < u * Real.cosh u := by
  let F := fun x : ℝ => x * Real.cosh x - Real.sinh x
  have hDeriv (z : ℝ) : HasDerivAt F (z * Real.sinh z) z := by
    have h := ((hasDerivAt_id' z).mul (Real.hasDerivAt_cosh z)).sub (Real.hasDerivAt_sinh z)
    unfold F
    apply h.congr_deriv
    simp
  have hMono : StrictMonoOn F (Set.Icc 0 u) := by
    apply strictMonoOn_of_deriv_pos (convex_Icc 0 u)
    · exact (continuous_id.mul Real.continuous_cosh |>.sub Real.continuous_sinh).continuousOn
    · intro z hz
      rw [interior_Icc] at hz
      rw [(hDeriv z).deriv]
      exact mul_pos hz.1 (Real.sinh_pos_iff.mpr hz.1)
  have h := hMono ⟨le_rfl, hu.le⟩ ⟨hu.le, le_rfl⟩ hu
  exact sub_pos.mp (by simpa [F] using h)

theorem schwarzSinhKernelDeriv_pos {k t : ℝ} (hk : 0 < k) (ht : 0 < t) :
    0 < schwarzSinhKernelDeriv k t := by
  unfold schwarzSinhKernelDeriv schwarzSinhKernelNumerator
  exact div_pos (sub_pos.mpr (sinh_lt_mul_cosh_of_pos (mul_pos hk (Real.sqrt_pos.2 ht))))
    (by positivity)

/-- The exact positive radial majorant in the incoming Schwarz triangle. -/
@[expose] def schwarzRadialMajorant (k x₀ d s y : ℝ) : ℝ :=
  Real.sqrt ((x₀ + y - s) / 2) *
    schwarzSinhKernel k ((s + d) * (y + x₀ + d))

theorem schwarzRadialMajorant_pos {k x₀ d s y : ℝ}
    (hk : 0 < k) (hr : 0 < (x₀ + y - s) / 2)
    (ht : 0 < (s + d) * (y + x₀ + d)) :
    0 < schwarzRadialMajorant k x₀ d s y :=
  mul_pos (Real.sqrt_pos.2 hr) (schwarzSinhKernel_pos hk ht)

/-- On the positive part of the slice, the actual vertical derivative of
the majorant is the sum of two strictly positive terms. -/
theorem schwarzRadialMajorant_deriv_y_pos {k x₀ d s y : ℝ}
    (hk : 0 < k) (hr : 0 < (x₀ + y - s) / 2) (ha : 0 < s + d)
    (hb : 0 < y + x₀ + d) :
    0 < deriv (schwarzRadialMajorant k x₀ d s) y := by
  let r := (x₀ + y - s) / 2
  let t := (s + d) * (y + x₀ + d)
  have ht : 0 < t := mul_pos ha hb
  have hrad := (((hasDerivAt_id' y).const_add x₀).sub_const s).div_const 2
  have hroot := (Real.hasDerivAt_sqrt hr.ne').comp y hrad
  have harg := (((hasDerivAt_id' y).add_const x₀).add_const d).const_mul (s + d)
  have hkern := (hasDerivAt_schwarzSinhKernel (k := k) ht).comp y harg
  have hd :
      HasDerivAt (schwarzRadialMajorant k x₀ d s)
        ((1 / (2 * Real.sqrt r) * (1 / 2)) * schwarzSinhKernel k t +
          Real.sqrt r * (schwarzSinhKernelDeriv k t * (s + d))) y := by
    have h := hroot.mul hkern
    have he :
        ((Real.sqrt ∘ fun u : ℝ => (x₀ + u - s) / 2) *
          (schwarzSinhKernel k ∘ fun u : ℝ => (s + d) * (u + x₀ + d))) =
            schwarzRadialMajorant k x₀ d s := by
      funext u
      rfl
    rw [he] at h
    simpa only [Function.comp_apply, mul_one, r, t] using h
  rw [hd.deriv]
  have hrootPos : 0 < Real.sqrt r := Real.sqrt_pos.2 hr
  exact add_pos (mul_pos (by positivity) (schwarzSinhKernel_pos hk ht))
    (mul_pos hrootPos (mul_pos (schwarzSinhKernelDeriv_pos hk ht) ha))

end InverseScattering
