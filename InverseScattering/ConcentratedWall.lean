module

public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Normed.Module.FiniteDimension
public import Mathlib.RingTheory.Ideal.Operations
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Concentrated wall perturbations at an isolated one-wave match

We separate the germ identity, the mass obstruction for a hidden
marker, and the energy calculation for an inclusion. The PDE
trace and approximation estimates are inputs to these lemmas.
-/

public noncomputable section
open scoped ComplexConjugate
set_option autoImplicit false
namespace InverseScattering

/-- A functional annihilating the product of the maximal ideal and
the remote observation ideal can see only one frequency coefficient. -/
theorem marker_frequency_evaluation {R : Type*} [CommRing R] [Algebra ℂ R]
    (ev : R →ₐ[ℂ] ℂ) (I : Ideal R) (s : R) (hs : s ∈ I)
    (b : R →ₗ[ℂ] ℂ)
    (hb : ∀ f ∈ RingHom.ker ev.toRingHom * I, b f = 0) (g : R) :
    b (s*g) = ev g * b s := by
  have h : g - algebraMap ℂ R (ev g) ∈ RingHom.ker ev.toRingHom := by
    change ev (g - algebraMap ℂ R (ev g)) = 0
    rw [map_sub, AlgHom.commutes]
    exact sub_self (ev g)
  have ht := hb _ (Ideal.mul_mem_mul h hs)
  rw [sub_mul, ← Algebra.smul_def, map_sub, map_smul, smul_eq_mul,
    sub_eq_zero, mul_comm g] at ht
  exact ht

/-- The Hermitian and bilinear point readings have equal modulus.
A travelling chamber has a strict mass gap, hence a quantitative cost
for representing a frequency coefficient by one point source. -/
theorem marker_two_phase_gap (l M B a q : ℂ) :
    ‖l‖ * (‖M‖ - ‖B‖) ≤ ‖l*M - a*q*conj q‖ + ‖l*B - a*q*q‖ := by
  have h₁ := norm_sub_norm_le (l*M) (a*q*conj q)
  have h₂ := norm_sub_norm_le (a*q*q) (l*B)
  rw [norm_sub_rev] at h₂
  simp only [norm_mul, Complex.norm_conj] at h₁ h₂
  linarith only [h₁, h₂]

/-- The coefficient of a hidden marker must vanish along with the
frequency drift. The parameter coefficient may itself be complex. -/
theorem marker_hidden_independent {l M B a q : ℂ}
    (hgap : ‖B‖ < ‖M‖) (hq : q ≠ 0)
    (hm : l*M = a*q*conj q) (hb : l*B = a*q*q) :
    l = 0 ∧ a = 0 := by
  have hl : l = 0 := by
    by_contra h
    have ht := marker_two_phase_gap l M B a q
    rw [hm, hb, sub_self, sub_self, norm_zero, add_zero] at ht
    exact (mul_pos (norm_pos_iff.mpr h) (sub_pos.mpr hgap)).not_ge ht
  rw [hl, zero_mul] at hb
  exact ⟨hl, (mul_eq_zero.mp ((mul_eq_zero.mp hb.symm).resolve_right hq)).resolve_right hq⟩

/-- A symmetric variational form, the larger trial on the smaller test
space, and Galerkin orthogonality give the exact response difference.
The variables L and S refer to the larger and smaller function spaces. -/
theorem marker_response_difference {X : Type*} [AddCommGroup X] [Module ℂ X]
    (A : X →ₗ[ℂ] X →ₗ[ℂ] ℂ) (load : X →ₗ[ℂ] ℂ)
    (uL uS vL vS : X)
    (hload : ∀ x, A x vL = load x)
    (horth : A (uL - uS) vS = 0) :
    load uL - load uS = A (uL - uS) (vL - vS) := by
  rw [map_sub (A (uL - uS)), horth, sub_zero, hload, map_sub]

/-- If both residuals use the same real capacitary direction, the
coefficient is a bilinear product with no conjugation. -/
theorem marker_common_energy {X : Type*} [AddCommGroup X] [Module ℂ X]
    (A : X →ₗ[ℂ] X →ₗ[ℂ] ℂ) (P u v : X) (q r E : ℂ) :
    A (q • P + u) (r • P + v) - q*r*E =
      q*r*(A P P-E) + q*A P v + r*A u P + A u v := by
  simp only [map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply,
    smul_eq_mul]
  ring

/-- A uniform estimate for finitely sampled data survives the Taylor
and capacitary remainders, including an arbitrarily small signal. -/
theorem marker_sampling_absorb {X : Type*} [NormedAddCommGroup X]
    (signal residual : X) {c mass : ℝ}
    (h : c * mass ≤ ‖signal‖) (he : ‖residual‖ ≤ c/2 * mass) :
    c/2 * mass ≤ ‖signal + residual‖ := by
  have hh := norm_sub_norm_le signal (-residual)
  rw [norm_neg, sub_neg_eq_add] at hh
  linarith only [hh,h,he]

private theorem marker_zero_factor (u g : ℕ → ℂ) (hu : u 0 = 1)
    (h : ∀ n, u (n+1) = g n * u n) {N : ℕ} (hn : u N = 0) :
    ∃ n, g n = 0 := by
  induction N with
  | zero => exact (one_ne_zero (hu.symm.trans hn)).elim
  | succ n ih =>
    rw [h] at hn
    rcases mul_eq_zero.mp hn with hf | hz
    · exact ⟨n, hf⟩
    · exact ih hz

/-- The two pure monomials alone do not force equal coefficients.
On the third line x + y = 0 the transport vanishes. Euler's relation
and nilpotence then force the entire zeroth order part to vanish. -/
theorem marker_orbit_three_lines (a b h : ℂ) (hh : h ≠ 0)
    (F U V : ℕ → ℂ → ℂ → ℂ)
    (h0 : ∀ x y, F 0 x y = 1)
    (he : ∀ n x y, x * U n x y + y * V n x y = (n : ℂ) * F n x y)
    (hs : ∀ n x y, F (n+1) x y =
      (a*x + b*y) * F n x y - h*(x+y) * (x*U n x y - y*V n x y))
    {N : ℕ} (hz : ∀ x y, F N x y = 0) : a = 0 ∧ b = 0 := by
  obtain ⟨_, hab⟩ := marker_zero_factor (fun n => F n 1 (-1)) (fun _ => a-b)
    (h0 _ _) (fun n => by rw [hs]; ring) (hz _ _)
  obtain ⟨i, hi⟩ := marker_zero_factor (fun n => F n 1 0) (fun n => a-h*(n : ℂ))
    (h0 _ _) (fun n => by
      rw [hs]
      have he' := he n 1 0
      simp only [one_mul, zero_mul, add_zero] at he'
      rw [he']
      ring) (hz _ _)
  obtain ⟨j, hj⟩ := marker_zero_factor (fun n => F n 0 1) (fun n => b+h*(n : ℂ))
    (h0 _ _) (fun n => by
      rw [hs]
      have he' := he n 0 1
      simp only [one_mul, zero_mul, zero_add] at he'
      rw [he']
      ring) (hz _ _)
  have ht : h * ((i : ℂ) + (j : ℂ)) = 0 := by
    rw [mul_add, ← sub_eq_zero.mp hi, sub_eq_zero.mp hab, hj]
  have ht' := (mul_eq_zero.mp ht).resolve_left hh
  rw [← Nat.cast_add, Nat.cast_eq_zero] at ht'
  have hi0 := (Nat.add_eq_zero_iff.mp ht').1
  rw [hi0, Nat.cast_zero, mul_zero, sub_zero] at hi
  exact ⟨hi, (sub_eq_zero.mp hab).symm.trans hi⟩

end InverseScattering
