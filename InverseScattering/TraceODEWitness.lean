module

public import Mathlib.Analysis.Calculus.ContDiff.Deriv
public import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Analysis.Calculus.ContDiff.Operations
import Mathlib.Analysis.Calculus.Deriv.Add
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Tactic.Ring

/-! # A finite derivative witness against a two-dimensional trace span -/

public section

open Filter Topology

set_option autoImplicit false

namespace InverseScattering

/-- The Wronskian at an ordinary meridional point, using function value,
first derivative, and second derivative as rows. -/
@[expose] noncomputable def traceJetDet (t₁ t₂ g : ℝ → ℝ) (x : ℝ) : ℝ :=
  Matrix.det !![t₁ x, t₂ x, g x;
    deriv t₁ x, deriv t₂ x, deriv g x;
    deriv (deriv t₁) x, deriv (deriv t₂) x, deriv (deriv g) x]

private theorem deriv_two_const_mul_add
    {f₁ f₂ : ℝ → ℝ} {x : ℝ} (a b : ℝ)
    (h₁ : DifferentiableAt ℝ f₁ x) (h₂ : DifferentiableAt ℝ f₂ x) :
    deriv (fun y => a * f₁ y + b * f₂ y) x = a * deriv f₁ x + b * deriv f₂ x := by
  exact ((h₁.hasDerivAt.const_mul a).add (h₂.hasDerivAt.const_mul b)).deriv

/-- A neighborhood identity with a constant linear combination supplies
the same identity in all three jets. Only the two spanning functions need
a separately supplied regularity hypothesis. -/
theorem trace_jets_eq_of_eventuallyEq_const_mul_add
    {t₁ t₂ g : ℝ → ℝ} {x a b : ℝ}
    (ht₁ : ContDiffAt ℝ 2 t₁ x) (ht₂ : ContDiffAt ℝ 2 t₂ x)
    (h : g =ᶠ[𝓝 x] fun y => a * t₁ y + b * t₂ y) :
    g x = a * t₁ x + b * t₂ x ∧
      deriv g x = a * deriv t₁ x + b * deriv t₂ x ∧
      deriv (deriv g) x = a * deriv (deriv t₁) x + b * deriv (deriv t₂) x := by
  have hd : deriv g =ᶠ[𝓝 x] fun y => a * deriv t₁ y + b * deriv t₂ y := by
    filter_upwards [h.eventuallyEq_nhds, ht₁.eventually (by simp), ht₂.eventually (by simp)]
      with y hy h₁ h₂
    exact hy.deriv_eq.trans (deriv_two_const_mul_add a b
      (h₁.differentiableAt (by decide)) (h₂.differentiableAt (by decide)))
  refine ⟨h.eq_of_nhds, hd.eq_of_nhds, hd.deriv_eq.trans ?_⟩
  exact deriv_two_const_mul_add a b
    ((ht₁.derivWithin (m := 1) (by decide)).differentiableAt (by decide))
    ((ht₂.derivWithin (m := 1) (by decide)).differentiableAt (by decide))

/-- A nonzero jet determinant rules out a constant-coefficient expansion
of the prescribed trace on any neighborhood of the chosen point. -/
theorem no_local_trace_expansion_of_traceJetDet_ne_zero
    {t₁ t₂ g : ℝ → ℝ} {x : ℝ}
    (ht₁ : ContDiffAt ℝ 2 t₁ x) (ht₂ : ContDiffAt ℝ 2 t₂ x)
    (hDet : traceJetDet t₁ t₂ g x ≠ 0) :
    ¬ ∃ a b : ℝ, g =ᶠ[𝓝 x] fun y => a * t₁ y + b * t₂ y := by
  rintro ⟨a, b, h⟩
  obtain ⟨h₀, h₁, h₂⟩ := trace_jets_eq_of_eventuallyEq_const_mul_add ht₁ ht₂ h
  apply hDet
  simp [traceJetDet, Matrix.det_fin_three, h₀, h₁, h₂]
  ring

/-- Subtracting any constant combination of the spanning traces from a
regular prescribed trace preserves the jet determinant. -/
theorem traceJetDet_sub_const_mul_add
    {t₁ t₂ g : ℝ → ℝ} {x : ℝ} (a b : ℝ)
    (ht₁ : ContDiffAt ℝ 2 t₁ x) (ht₂ : ContDiffAt ℝ 2 t₂ x)
    (hg : ContDiffAt ℝ 2 g x) :
    traceJetDet t₁ t₂ (fun y => g y - (a * t₁ y + b * t₂ y)) x =
      traceJetDet t₁ t₂ g x := by
  let lin (y : ℝ) := a * t₁ y + b * t₂ y
  let residual (y : ℝ) := g y - lin y
  have hLin : ContDiffAt ℝ 2 lin x := by
    simpa only [lin, smul_eq_mul] using (ht₁.const_smul a).add (ht₂.const_smul b)
  have hResidual : ContDiffAt ℝ 2 residual x := hg.sub hLin
  have hSum : g =ᶠ[𝓝 x] fun y => 1 * residual y + 1 * lin y :=
    Eventually.of_forall fun y => by simp [residual]
  obtain ⟨h₀, h₁, h₂⟩ := trace_jets_eq_of_eventuallyEq_const_mul_add hResidual hLin hSum
  obtain ⟨e₀, e₁, e₂⟩ := trace_jets_eq_of_eventuallyEq_const_mul_add
    (g := lin) (a := a) (b := b) ht₁ ht₂ (show lin =ᶠ[𝓝 x] lin from EventuallyEq.rfl)
  change traceJetDet t₁ t₂ residual x = traceJetDet t₁ t₂ g x
  simp [traceJetDet, Matrix.det_fin_three, h₀, h₁, h₂, e₀, e₁, e₂]
  ring

end InverseScattering
