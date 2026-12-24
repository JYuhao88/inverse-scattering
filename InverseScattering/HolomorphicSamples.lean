module

public import Mathlib.Analysis.Complex.Liouville
public import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! Alternating data at equally spaced samples of a bounded holomorphic function.
The radius is spent in increments of r + ‖h‖. The error bound is independent
of the number of samples. -/

public section
set_option autoImplicit false
open Metric
namespace InverseScattering.HolomorphicSamples

theorem halfStep {r R M : ℝ} (hr : 0 < r) {f : ℂ → ℂ} (h : ℂ)
    (hd : ∀ z, ‖z‖ ≤ R + (r + ‖h‖) → DifferentiableAt ℂ f z)
    (hb : ∀ z, ‖z‖ ≤ R + (r + ‖h‖) → ‖f z‖ ≤ M)
    (z : ℂ) (hz : ‖z‖ ≤ R) :
    DifferentiableAt ℂ (fun w => (f w - f (w + h)) / 2) z ∧
    ‖(f z - f (z + h)) / 2‖ ≤ M * (‖h‖ / (2*r)) := by
  have mid (x : ℂ) (hx : x ∈ closedBall (0 : ℂ) (R + ‖h‖)) : ‖x‖ ≤ R + ‖h‖ := by
    simpa only [mem_closedBall, dist_zero_right] using hx
  have sub (x : ℂ) (hx : x ∈ closedBall (0 : ℂ) (R + ‖h‖))
      (w : ℂ) (hw : w ∈ closedBall x r) : ‖w‖ ≤ R + (r + ‖h‖) := by
    have hw' := mem_closedBall_iff_norm.mp hw
    linarith only [mid x hx, hw', norm_le_norm_sub_add w x]
  have diff (x : ℂ) (hx : x ∈ closedBall (0 : ℂ) (R + ‖h‖)) :
      DifferentiableAt ℂ f x :=
    hd x (sub x hx x (mem_closedBall_self hr.le))
  have derivBound (x : ℂ) (hx : x ∈ closedBall (0 : ℂ) (R + ‖h‖)) :
      ‖deriv f x‖ ≤ M / r := by
    have hc : DifferentiableOn ℂ f (closedBall x r) :=
      fun w hw => (hd w (sub x hx w hw)).differentiableWithinAt
    exact Complex.norm_deriv_le_of_forall_mem_sphere_norm_le hr
      (hc.diffContOnCl_ball Set.Subset.rfl) (fun w hw => hb w (sub x hx w (sphere_subset_closedBall hw)))
  have h₁ : z ∈ closedBall (0 : ℂ) (R + ‖h‖) := by
    rw [mem_closedBall, dist_zero_right]
    exact hz.trans (le_add_of_nonneg_right (norm_nonneg h))
  have h₂ : z + h ∈ closedBall (0 : ℂ) (R + ‖h‖) := by
    rw [mem_closedBall, dist_zero_right]
    exact (norm_add_le z h).trans (add_le_add_left hz _)
  constructor
  · have hh : DifferentiableAt ℂ (fun w : ℂ => w + h) z :=
      differentiableAt_id.add_const h
    exact ((diff z h₁).sub ((diff (z+h) h₂).comp z hh)).div_const _
  · have est := (convex_closedBall (0 : ℂ) (R + ‖h‖)).norm_image_sub_le_of_norm_deriv_le
      diff derivBound h₁ h₂
    rw [add_sub_cancel_left, norm_sub_rev] at est
    rw [norm_div, Complex.norm_ofNat]
    calc
      _ ≤ (M / r * ‖h‖) / 2 := by gcongr
      _ = _ := by ring

theorem alternating {r M E : ℝ} (hr : 0 < r) {f : ℂ → ℂ} (h a : ℂ) (n : ℕ)
    (hd : ∀ z, ‖z‖ ≤ n * (r + ‖h‖) → DifferentiableAt ℂ f z)
    (hb : ∀ z, ‖z‖ ≤ n * (r + ‖h‖) → ‖f z‖ ≤ M)
    (hs : ∀ j : ℕ, j ≤ n → ‖f (↑j*h) - (-1)^j * a‖ ≤ E) :
    ‖a‖ ≤ M * (‖h‖ / (2*r))^n + E := by
  induction n generalizing f M with
  | zero =>
    have h₁ : ‖f 0‖ ≤ M := hb 0 (by simp)
    have h₂ : ‖a - f 0‖ ≤ E := by
      rw [norm_sub_rev]
      simpa using hs 0 le_rfl
    rw [pow_zero, mul_one]
    linarith only [norm_le_norm_sub_add a (f 0), h₁, h₂]
  | succ n ih =>
    rw [Nat.cast_succ, add_mul, one_mul] at hd hb
    have step := halfStep hr h hd hb
    let g : ℂ → ℂ := fun w => (f w - f (w+h))/2
    have gs (j : ℕ) (hj : j ≤ n) : ‖g (↑j*h) - (-1)^j * a‖ ≤ E := by
      have hb' := hs (j+1) (Nat.succ_le_succ hj)
      rw [Nat.cast_succ, add_mul, one_mul, pow_succ] at hb'
      have eq : g (↑j*h) - (-1)^j * a =
          ((f (↑j*h) - (-1)^j * a) - (f (↑j*h+h) - (-1)^j * (-1) * a)) / 2 := by
        dsimp [g]
        ring
      rw [eq, norm_div, Complex.norm_ofNat]
      have he := norm_sub_le (f (↑j*h) - (-1)^j * a)
        (f (↑j*h+h) - (-1)^j * (-1) * a)
      linarith only [he, hs j (Nat.le_succ_of_le hj), hb']
    have hi := ih (f := g) (fun z hz => (step z hz).1) (fun z hz => (step z hz).2) gs
    rw [pow_succ]
    convert hi using 1
    ring

end InverseScattering.HolomorphicSamples
