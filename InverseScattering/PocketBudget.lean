module

public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith

/-! # Low eigenvalues after cutting a chamber into pieces

All trial spaces are finite. Spectral sign, restriction of a global
eigenfunction to one piece, and continuation are analytic inputs.
-/

public section
set_option autoImplicit false

namespace InverseScattering.PocketBudget

variable {V L H : Type*} [AddCommGroup V] [Module ℝ V]
  [AddCommGroup L] [Module ℝ L]
  [AddCommGroup H] [Module ℝ H] [Module.Finite ℝ H]

/-- Keep all the cut pieces. In addition to the strict low modes it
suffices to read the critical coefficients of just one piece. -/
theorem cut [Module.Finite ℝ L] (low : V →ₗ[ℝ] L) (read : V →ₗ[ℝ] H)
    (total part : V → ℝ)
    (nonpos : ∀ v, total v ≤ part v) (piece : ∀ v, part v ≤ 0)
    (spectral : ∀ v, low v = 0 → 0 ≤ total v)
    (unique : ∀ v, low v = 0 → total v = 0 → part v = 0 → read v = 0 → v = 0) :
    Module.finrank ℝ V ≤ Module.finrank ℝ L + Module.finrank ℝ H := by
  have inj : Function.Injective (low.prod read) := by
    intro v w h
    have zero := (low.prod read).map_sub v w
    rw [h, sub_self] at zero
    have hl : low (v - w) = 0 := congrArg Prod.fst zero
    have hr : read (v - w) = 0 := congrArg Prod.snd zero
    have hs := spectral (v - w) hl
    have hn := nonpos (v - w)
    have hp := piece (v - w)
    exact sub_eq_zero.mp (unique (v - w) hl (by linarith) (by linarith) hr)
  simpa only [Module.finrank_prod] using
    (low.prod read).finrank_le_finrank_of_injective inj

/-- A higher eigenvalue multiplicity on the piece being read cancels
out. On the other pieces the whole multiplicity is retained. -/
theorem twoPhases {n s c trials m : ℕ}
    (cuts : 3 * s + 3 * c + m ≤ trials + 2)
    (budget : trials ≤ n + m) :
    3 * s + 3 * c ≤ n + 2 := by omega

/-- On a pocket the sum of two phase maps has kernel of dimension
four minus the observed rank. The common values inject into the
pocket eigenspace. -/
theorem common [Module.Finite ℝ V] (sumMap : V →ₗ[ℝ] L)
    (commonValue : LinearMap.ker sumMap →ₗ[ℝ] H)
    (inj : Function.Injective commonValue) (four : Module.finrank ℝ V = 4) :
    4 ≤ Module.finrank ℝ (LinearMap.range sumMap) + Module.finrank ℝ H := by
  have h := sumMap.finrank_range_add_finrank_ker
  have hle := commonValue.finrank_le_finrank_of_injective inj
  omega

end InverseScattering.PocketBudget
