module

public import Mathlib.Analysis.Complex.Basic
public import Mathlib.LinearAlgebra.Span.Basic

/-! # Taylor filtration for a dilating transversal return

The flat connection, the analytic curve and the transport equation are inputs.
The filtration can have repeated terms and the Taylor basis can have gaps.
-/

public section
set_option autoImplicit false
namespace InverseScattering.LeafReturn

/-- A positive real multiplier different from one has no positive power one. -/
theorem no_resonance (r : ℝ) (hr : 0 < r) (hne : r ≠ 1) (n : ℕ) :
    (r : ℂ) ^ (n + 1) ≠ 1 := by
  have h : r ^ (n + 1) ≠ 1 := by
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · exact ne_of_lt (pow_lt_one₀ hr.le hlt (Nat.succ_ne_zero n))
    · exact ne_of_gt (one_lt_pow₀ hgt (Nat.succ_ne_zero n))
  simpa only [Complex.ofReal_pow, Complex.ofReal_one] using
    (show (↑(r ^ (n + 1)) : ℂ) ≠ ↑(1 : ℝ) from mt Complex.ofReal_injective h)

variable {E : Type*} [AddCommGroup E] [Module ℂ E]

/-- The coefficient equation gives the step on the whole next subspace. -/
theorem quotient_step (L : E →ₗ[ℂ] E) (V : Submodule ℂ E) (z : ℂ) (u : E)
    (hs : ∀ y ∈ V, L y ∈ V) (hu : L u - z • u ∈ V)
    (y : E) (hy : y ∈ V) (c : ℂ) :
    L (y + c • u) - z • (y + c • u) ∈ V := by
  have ht := V.add_mem (V.sub_mem (hs y hy) (V.smul_mem z hy)) (V.smul_mem c hu)
  rw [map_add, map_smul, smul_add, smul_comm z c, add_sub_add_comm]
  rwa [smul_sub] at ht

/-- Every fixed vector in a Taylor prefix belongs to the constant line. -/
theorem fixed_prefix (L : E →ₗ[ℂ] E) (V : ℕ → Submodule ℂ E)
    (r : ℝ) (hr : 0 < r) (hne : r ≠ 1)
    (step : ∀ (n : ℕ) (x : E), x ∈ V (n + 1) →
      L x - (r : ℂ) ^ (n + 1) • x ∈ V n)
    (x : E) (hx : L x = x) (n : ℕ) (hn : x ∈ V n) : x ∈ V 0 := by
  induction n with
  | zero => exact hn
  | succ n ih =>
    apply ih
    have ht := step n x hn
    rw [hx] at ht
    have ht' : (1 - (r : ℂ) ^ (n + 1)) • x ∈ V n := by
      rwa [sub_smul, one_smul]
    have hne' := sub_ne_zero.mpr (Ne.symm (no_resonance r hr hne n))
    have h := (V n).smul_mem (1 - (r : ℂ) ^ (n + 1))⁻¹ ht'
    rwa [inv_smul_smul₀ hne'] at h

/-- Exhaustion contradicts a second fixed vector off the initial line. -/
theorem fixed_obstruction (L : E →ₗ[ℂ] E) (V : ℕ → Submodule ℂ E)
    (r : ℝ) (hr : 0 < r) (hne : r ≠ 1)
    (step : ∀ (n : ℕ) (x : E), x ∈ V (n + 1) →
      L x - (r : ℂ) ^ (n + 1) • x ∈ V n)
    (hex : ∀ x : E, ∃ n, x ∈ V n)
    (x : E) (hx : L x = x) (hout : x ∉ V 0) : False := by
  obtain ⟨n, hn⟩ := hex x
  exact hout (fixed_prefix L V r hr hne step x hx n hn)

end InverseScattering.LeafReturn
