module

public import Mathlib.Topology.Order.IntermediateValue
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
public import Mathlib.Analysis.Complex.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Orientation and phase tests on the complex support slices

The orientation, connected crossing and bounds on the remainder are inputs.
This checks the integer balance, and rules out cancellation of a rapidly
varying quadratic phase by a term whose continuous argument varies slowly.
No holomorphic continuation of an exterior field is assumed by Lean. -/

public section
set_option autoImplicit false
namespace InverseScattering

/-- Gluing reflected initial rectangles kills both nonnegative indices.
The side integers need not agree, and can incorporate a center correction. -/
theorem supportDegree_balance {Nm Np Wm Wp M Em Ep : ℤ}
    (h₁ : Em = Nm + 2*Wm) (h₂ : Ep = Np + 2*Wp)
    (hm : 2*M = Nm + Np) (hs : M = -Wm - Wp)
    (hem : 0 ≤ Em) (hep : 0 ≤ Ep) :
    Em = 0 ∧ Ep = 0 ∧ Nm = -2*Wm ∧ Np = -2*Wp := by
  have hz : Em + Ep = 0 := by linarith
  exact ⟨by linarith, by linarith, by linarith, by linarith⟩

/-- A positive real count, paired complex roots and zero degree force
at least two positive real roots counted with multiplicity. -/
theorem supportDegree_real {N W P C : ℤ} (h : N + 2*W = 0)
    (hpair : N = P + 2*C) (hP : 0 < P) : 2 ≤ P ∧ ∃ m : ℤ, P = 2*m := by
  have he : P = 2 * (-W-C) := by linarith
  have hpos : 0 < -W-C := by linarith
  have hge : 1 ≤ -W-C := hpos
  exact ⟨by linarith, -W-C, he⟩

/-- A small relative error puts the phase in the open left semicircle. -/
theorem escapingPhase_cos {A θ : ℝ} (ha : 0 < A)
    (h : ‖(1:ℂ) + (A:ℂ) * Complex.exp ((θ:ℂ) * Complex.I)‖ < 1) :
    Real.cos θ < 0 := by
  have hr := lt_of_le_of_lt (Complex.re_le_norm _) h
  simp [Complex.exp_re, Complex.mul_re] at hr
  by_contra! hc
  linarith [mul_nonneg ha.le hc]

/-- A continuous phase cannot change by π on a connected cancellation set. -/
theorem escapingPhase_arc {X : Type*} [TopologicalSpace X]
    {K : Set X} (hk : IsPreconnected K) {θ : X → ℝ}
    (ht : ContinuousOn θ K) (hc : ∀ p ∈ K, Real.cos (θ p) < 0)
    {p q : X} (hp : p ∈ K) (hq : q ∈ K) :
    θ q - θ p < Real.pi := by
  by_contra! h
  have hmem : θ p + Real.pi ∈ Set.Icc (θ p) (θ q) :=
    ⟨by linarith [Real.pi_pos], by linarith⟩
  obtain ⟨x,hx,he⟩ := hk.intermediate_value hp hq ht hmem
  have hneg := hc x hx
  rw [he, Real.cos_add_pi] at hneg
  linarith [hc p hp]

/-- Rectangle obstruction. The phase at a point is the positive quadratic
oscillation plus a continuous phase correction. For the opposite sign,
conjugate the cancellation relation first. -/
theorem escapingPhase_crossing {X : Type*} [TopologicalSpace X]
    {K : Set X} (hk : IsPreconnected K)
    {x y b A : X → ℝ} {a L d B V : ℝ}
    (ha : 0 < a) (hd : 0 < d) (hy : ∀ p ∈ K, (y p)^2 ≤ B)
    (ht : ContinuousOn (fun p => a*((x p)^2-(y p)^2)+b p) K)
    (hamp : ∀ p ∈ K, 0 < A p)
    (herr : ∀ p ∈ K, ‖(1:ℂ) + (A p:ℂ) *
      Complex.exp (((a*((x p)^2-(y p)^2)+b p:ℝ):ℂ) * Complex.I)‖ < 1)
    {p q : X} (hp : p ∈ K) (hq : q ∈ K)
    (hL : L ≤ x p) (hdx : x q = x p + d) (hb : b p - b q ≤ V)
    (hfast : Real.pi + V ≤ a*(2*L*d + d^2 - B)) :
    False := by
  have harc := escapingPhase_arc hk ht
    (fun z hz => escapingPhase_cos (hamp z hz) (herr z hz)) hp hq
  rw [hdx] at harc
  have hxy : 2*L*d + d^2 - B ≤
      ((x p+d)^2 - (y q)^2) - ((x p)^2 - (y p)^2) := by
    nlinarith [hy q hq, sq_nonneg (y p)]
  linarith [mul_le_mul_of_nonneg_left hxy ha.le]

end InverseScattering
