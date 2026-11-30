module

public import InverseScattering.RellichCore
public import Mathlib.Data.Finsupp.Weight
import Mathlib.Data.Finsupp.Order

/-! # The degree induction for polynomial moments in three dimensions -/

public section

open Filter Set Topology
open scoped BigOperators

set_option autoImplicit false

namespace InverseScattering

/-- The radial system obtained by projecting onto all coordinate monomials
on the unit sphere. Here `v d` is the angular moment multiplied by radius.
The Laplacian of the homogeneous monomial indexed by `d` gives the sum of
moments of degree two less on the right of the projected equation. -/
@[expose] def SatisfiesPolynomialMomentODEOn (k : ℝ) (I : Set ℝ)
    (v dv : (Fin 3 →₀ ℕ) → ℝ → ℂ) : Prop :=
  ∀ (d : Fin 3 →₀ ℕ) (r : ℝ), r ∈ I →
    HasDerivAt (v d) (dv d r) r ∧
    HasDerivAt (dv d)
      (-((k ^ 2 - ((d.degree : ℝ) * ((d.degree : ℝ) + 1)) / r ^ 2 : ℝ) : ℂ) * v d r -
        (∑ i ∈ Finset.univ.filter (fun i => 2 ≤ d i),
          ((d i : ℂ) * ((d i : ℂ) - 1)) * v (d - Finsupp.single i 2) r) / (r : ℂ) ^ 2) r

/-- The polynomial moment system outside the ball of radius `R`. -/
abbrev SatisfiesPolynomialMomentODE (k R : ℝ)
    (v dv : (Fin 3 →₀ ℕ) → ℝ → ℂ) : Prop :=
  SatisfiesPolynomialMomentODEOn k (Ioi R) v dv

private theorem homogeneousMode_hasDerivAt_of_lower_zero {k r : ℝ} {I : Set ℝ}
    {v dv : (Fin 3 →₀ ℕ) → ℝ → ℂ} {d : Fin 3 →₀ ℕ}
    (hODE : SatisfiesPolynomialMomentODEOn k I v dv) (hr : r ∈ I)
    (hLower : ∀ e : Fin 3 →₀ ℕ, e.degree < d.degree → v e r = 0) :
    HasDerivAt (dv d)
      (-((k ^ 2 - ((d.degree : ℝ) * ((d.degree : ℝ) + 1)) / r ^ 2 : ℝ) : ℂ) * v d r) r := by
  have hForcing :
      (∑ i ∈ Finset.univ.filter (fun i => 2 ≤ d i),
        ((d i : ℂ) * ((d i : ℂ) - 1)) * v (d - Finsupp.single i 2) r) = 0 := by
    apply Finset.sum_eq_zero
    intro i hi
    have hle : Finsupp.single i 2 ≤ d :=
      Finsupp.single_le_iff.mpr (Finset.mem_filter.mp hi).2
    have hdegree : (d - Finsupp.single i 2).degree + 2 = d.degree := by
      have heq := congrArg Finsupp.degree (tsub_add_cancel_of_le hle)
      simpa only [map_add, Finsupp.degree_single] using heq
    rw [hLower _ (by omega), mul_zero]
  simpa only [hForcing, zero_div, sub_zero] using (hODE d r hr).2

/-- Every decaying moment is zero throughout the exterior. Induction on total
degree removes the lower-degree terms and leaves a homogeneous radial ODE. -/
theorem polynomialMoments_eq_zero_of_tendsto_zero {k R : ℝ}
    {v dv : (Fin 3 →₀ ℕ) → ℝ → ℂ} (hk : 0 < k) (hR : 0 ≤ R)
    (hODE : SatisfiesPolynomialMomentODE k R v dv)
    (hlim : ∀ d, Tendsto (v d) atTop (𝓝 0)) :
    ∀ (d : Fin 3 →₀ ℕ) (r : ℝ), R < r → v d r = 0 := by
  suffices h : ∀ n : ℕ, ∀ d : Fin 3 →₀ ℕ, d.degree = n → ∀ r > R, v d r = 0 by
    exact fun d => h d.degree d rfl
  intro n
  induction n using Nat.strong_induction_on with
  | h n ih =>
    intro d hd
    refine radialMode_eq_zero_of_tendsto_zero (dv := dv d) hk
      (a := (d.degree : ℝ) * ((d.degree : ℝ) + 1)) (by positivity) hR
      (fun r hr => (hODE d r hr).1) ?_ (hlim d)
    intro r hr
    exact homogeneousMode_hasDerivAt_of_lower_zero hODE (show r ∈ Ioi R from hr)
      (fun e he => ih e.degree (he.trans_eq hd) e rfl r hr)

/-- Zero initial data for every moment gives zero moments throughout a
bounded radial interval. Degree induction removes the lower-degree forcing. -/
theorem polynomialMoments_eq_zero_of_initial_data {k r₀ r₁ : ℝ}
    {v dv : (Fin 3 →₀ ℕ) → ℝ → ℂ} (hk : 0 < k) (hr₀ : 0 < r₀)
    (hODE : SatisfiesPolynomialMomentODEOn k (Ico r₀ r₁) v dv)
    (hinit : ∀ d, v d r₀ = 0) (hdinit : ∀ d, dv d r₀ = 0) :
    ∀ (d : Fin 3 →₀ ℕ) (r : ℝ), r ∈ Ico r₀ r₁ → v d r = 0 := by
  suffices h : ∀ n : ℕ, ∀ d : Fin 3 →₀ ℕ, d.degree = n →
      ∀ r ∈ Ico r₀ r₁, v d r = 0 by
    exact fun d => h d.degree d rfl
  intro n
  induction n using Nat.strong_induction_on with
  | h n ih =>
    intro d hd
    refine radialMode_eq_zero_of_initial_data (dv := dv d) hk
      (a := (d.degree : ℝ) * ((d.degree : ℝ) + 1)) (by positivity) hr₀
      (fun r hr => (hODE d r hr).1) ?_ (hinit d) (hdinit d)
    intro r hr
    exact homogeneousMode_hasDerivAt_of_lower_zero hODE hr
      (fun e he => ih e.degree (he.trans_eq hd) e rfl r hr)

end InverseScattering
