module

public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Data.Fin.VecNotation
public import Mathlib.LinearAlgebra.LinearIndependent.Defs
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-! # A real phase relation contradicts independent standing Neumann traces -/

public section

open Set

set_option autoImplicit false

namespace InverseScattering

/-- The real and imaginary Neumann traces restricted to the given wall patch. -/
@[expose] def axialDerivativeQuadratures {X : Type*} (W : Set X) (g : X → ℂ) :
    Fin 2 → (W → ℝ) :=
  ![fun x => (g x).re, fun x => (g x).im]

/-- Multiplication by a real nonzero normal component cannot conceal a
constant phase. The zero-line case is included. -/
theorem axialDerivative_exists_real_annihilator {X : Type*} {W : Set X}
    {νz : X → ℝ} {g : X → ℂ} {c : ℂ}
    (hν : ∀ x ∈ W, νz x ≠ 0)
    (hline : ∀ x ∈ W, ∃ t : ℝ, (νz x : ℂ) * g x = c * (t : ℂ)) :
    ∃ a b : ℝ, (a ≠ 0 ∨ b ≠ 0) ∧
      ∀ x ∈ W, a * (g x).re + b * (g x).im = 0 := by
  by_cases hc : c = 0
  · refine ⟨1, 0, Or.inl one_ne_zero, ?_⟩
    intro x hx
    obtain ⟨t, ht⟩ := hline x hx
    have hr := congrArg Complex.re ht
    simp only [hc, Complex.mul_re, Complex.ofReal_re, Complex.ofReal_im,
      Complex.zero_re, zero_mul, sub_zero] at hr
    simpa using (mul_eq_zero.mp hr).resolve_left (hν x hx)
  · have hcoeff : -c.im ≠ 0 ∨ c.re ≠ 0 := by
      by_contra! h
      have him : c.im = 0 := neg_eq_zero.mp h.1
      exact hc (Complex.ext h.2 him)
    refine ⟨-c.im, c.re, hcoeff, ?_⟩
    intro x hx
    obtain ⟨t, ht⟩ := hline x hx
    have hr := congrArg Complex.re ht
    have hi := congrArg Complex.im ht
    simp only [Complex.mul_re, Complex.ofReal_re, Complex.ofReal_im, zero_mul,
      mul_zero, sub_zero] at hr
    simp only [Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im, zero_mul,
      mul_zero, zero_add, add_zero] at hi
    have hzero : νz x * (-c.im * (g x).re + c.re * (g x).im) = 0 := by
      linear_combination (-c.im) * hr + c.re * hi
    exact (mul_eq_zero.mp hzero).resolve_left (hν x hx)

/-- A constant line for the axial derivative contradicts independence of the
two actual real Neumann quadratures on the patch. -/
theorem axialDerivative_not_constant_real_line {X : Type*} {W : Set X}
    {νz : X → ℝ} {g : X → ℂ} (hν : ∀ x ∈ W, νz x ≠ 0)
    (hLI : LinearIndependent ℝ (axialDerivativeQuadratures W g)) (c : ℂ) :
    ¬ ∀ x ∈ W, ∃ t : ℝ, (νz x : ℂ) * g x = c * (t : ℂ) := by
  intro hline
  obtain ⟨a, b, hab, hzero⟩ := axialDerivative_exists_real_annihilator hν hline
  let c : Fin 2 → ℝ := ![a, b]
  have hsum : ∑ i, c i • axialDerivativeQuadratures W g i = 0 := by
    rw [Fin.sum_univ_two]
    funext x
    simpa [c, axialDerivativeQuadratures, smul_eq_mul] using hzero x x.property
  have hc := Fintype.linearIndependent_iff.mp hLI c hsum
  exact hab.elim (fun ha => ha (hc 0)) (fun hb => hb (hc 1))

/-- If an axial derivative's wall trace is the axial normal component times
the Neumann trace, it cannot be a constant complex multiple of any real
wall function. -/
theorem axialDerivative_not_eqOn_real_multiple {X : Type*} {W : Set X}
    {νz I : X → ℝ} {g dAx : X → ℂ}
    (hν : ∀ x ∈ W, νz x ≠ 0)
    (hLI : LinearIndependent ℝ (axialDerivativeQuadratures W g))
    (hAx : ∀ x ∈ W, dAx x = (νz x : ℂ) * g x) (c : ℂ) :
    ¬ EqOn dAx (fun x => c * (I x : ℂ)) W := by
  intro heq
  exact axialDerivative_not_constant_real_line hν hLI c
    (fun x hx => ⟨I x, (hAx x hx).symm.trans (heq hx)⟩)

/-- For standing incidence the differentiated incident term is a real
multiple of the opposite incidence. Its scattered derivative on the patch
therefore cannot be proportional to the opposite scattered trace. -/
theorem axialScatteredDerivative_not_proportional {X : Type*} {W : Set X}
    {νz I : X → ℝ} {g dSc otherSc : X → ℂ} {κ : ℝ}
    (hν : ∀ x ∈ W, νz x ≠ 0)
    (hLI : LinearIndependent ℝ (axialDerivativeQuadratures W g))
    (hAx : ∀ x ∈ W, dSc x + (κ : ℂ) * (I x : ℂ) = (νz x : ℂ) * g x)
    (hSoft : ∀ x ∈ W, otherSc x = -(I x : ℂ)) (c : ℂ) :
    ¬ EqOn dSc (fun x => c * otherSc x) W := by
  intro heq
  apply axialDerivative_not_eqOn_real_multiple (I := I) hν hLI hAx ((κ : ℂ) - c)
  intro x hx
  change dSc x + (κ : ℂ) * (I x : ℂ) = ((κ : ℂ) - c) * (I x : ℂ)
  have htrace : dSc x = c * otherSc x := heq hx
  rw [htrace, hSoft x hx]
  ring

end InverseScattering
