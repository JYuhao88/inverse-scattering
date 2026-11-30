module

public import Mathlib.LinearAlgebra.LinearIndependent.Basic
public import Mathlib.RingTheory.PowerSeries.Order
import Mathlib.Tactic.FinCases

/-! # Distinct orders certify independence of resonant trace products -/

public section

open Finset
open scoped PowerSeries

set_option autoImplicit false

namespace InverseScattering

/-- Finite-order series at distinct orders are linearly independent.
The lowest active coefficient of any proposed relation detects it. -/
theorem linearIndependent_of_distinct_powerSeries_orders
    {K ι : Type*} [Field K] [Fintype ι] (f : ι → K⟦X⟧) (orders : ι → ℕ)
    (hOrder : ∀ i, (f i).order = orders i) (hDistinct : Function.Injective orders) :
    LinearIndependent K f := by
  classical
  apply Fintype.linearIndependent_iff.mpr
  intro c hsum i
  by_contra hi
  let active := univ.filter (fun i : ι => c i ≠ 0)
  have hActive : active.Nonempty := ⟨i, mem_filter.mpr ⟨mem_univ i, hi⟩⟩
  obtain ⟨j, hj, hMin⟩ := active.exists_min_image orders hActive
  have hcj : c j ≠ 0 := (mem_filter.mp hj).2
  have hfj : f j ≠ 0 := by
    intro hzero
    have ht := hOrder j
    rw [hzero, PowerSeries.order_zero] at ht
    exact ENat.natCast_ne_top (orders j) ht.symm
  have hLeading : PowerSeries.coeff (orders j) (f j) ≠ 0 := by
    simpa only [hOrder j, ENat.toNat_natCast] using PowerSeries.coeff_order hfj
  have hOther (a : ι) (ha : a ≠ j) : PowerSeries.coeff (orders j) (c a • f a) = 0 := by
    by_cases hca : c a = 0
    · simp [hca]
    have hle := hMin a (mem_filter.mpr ⟨mem_univ a, hca⟩)
    have hlt : orders j < orders a :=
      lt_of_le_of_ne hle (fun he => ha (hDistinct he.symm))
    have hlt' : (orders j : ℕ∞) < (f a).order := by
      rw [hOrder a]
      exact_mod_cast hlt
    rw [map_smul, PowerSeries.coeff_of_lt_order _ hlt', smul_zero]
  have hEval : ∑ a, PowerSeries.coeff (orders j) (c a • f a) = 0 := by
    simpa only [map_sum, map_zero] using congrArg (PowerSeries.coeff (orders j)) hsum
  rw [Finset.sum_eq_single j (fun a _ ha => hOther a ha)
      (fun hn => (hn (mem_univ j)).elim), map_smul, smul_eq_mul] at hEval
  exact mul_ne_zero hcj hLeading hEval

/-- The three products in each of the two parity blocks. -/
@[expose] noncomputable def resonantTraceProducts {K : Type*} [Field K]
    (q₁ q₂ r₁ r₂ : K⟦X⟧) : Fin 6 → K⟦X⟧ :=
  ![q₁ * q₁, q₁ * q₂, q₂ * q₂, r₁ * r₁, r₁ * r₂, r₂ * r₂]

/-- The predicted orders for these products at an equatorial circle. -/
@[expose] def resonantTraceProductOrders (a b c d : ℕ) : Fin 6 → ℕ :=
  ![4 * a, 2 * (a + b), 4 * b, 4 * c + 2, 2 * (c + d + 1), 4 * d + 2]

/-- Even in the presence of collisions of mixed products, the four squares
are independent. Their orders have different residues across parities. -/
theorem resonantTraceSquares_linearIndependent
    {K : Type*} [Field K] {q₁ q₂ r₁ r₂ : K⟦X⟧} {a b c d : ℕ}
    (hq₁ : q₁.order = (2 * a : ℕ)) (hq₂ : q₂.order = (2 * b : ℕ))
    (hr₁ : r₁.order = (2 * c + 1 : ℕ)) (hr₂ : r₂.order = (2 * d + 1 : ℕ))
    (hab : a < b) (hcd : c < d) :
    LinearIndependent K ![q₁ * q₁, q₂ * q₂, r₁ * r₁, r₂ * r₂] := by
  apply linearIndependent_of_distinct_powerSeries_orders _
    ![4 * a, 4 * b, 4 * c + 2, 4 * d + 2]
  · intro i
    fin_cases i <;> simp [PowerSeries.order_mul, hq₁, hq₂, hr₁, hr₂, ← Nat.cast_add] <;>
      norm_cast <;> omega
  · intro i j h
    fin_cases i <;> fin_cases j <;> simp at h ⊢ <;> omega

/-- When the six parity-product orders are distinct, no nonzero quadratic
relation is possible in the formal jets at that wall point. This uses
formal series and therefore also allows smooth, nonanalytic jets. -/
theorem resonantTraceProducts_linearIndependent_of_distinct_orders
    {K : Type*} [Field K] {q₁ q₂ r₁ r₂ : K⟦X⟧} {a b c d : ℕ}
    (hq₁ : q₁.order = (2 * a : ℕ)) (hq₂ : q₂.order = (2 * b : ℕ))
    (hr₁ : r₁.order = (2 * c + 1 : ℕ)) (hr₂ : r₂.order = (2 * d + 1 : ℕ))
    (hDistinct : Function.Injective (resonantTraceProductOrders a b c d)) :
    LinearIndependent K (resonantTraceProducts q₁ q₂ r₁ r₂) := by
  apply linearIndependent_of_distinct_powerSeries_orders _ _ _ hDistinct
  intro i
  fin_cases i <;>
    simp [resonantTraceProducts, resonantTraceProductOrders, PowerSeries.order_mul,
      hq₁, hq₂, hr₁, hr₂, ← Nat.cast_add] <;> norm_cast <;> omega

/-- One concrete sufficient condition for distinct product orders is that
the two trace orders in each parity differ by a positive multiple of four. -/
theorem resonantTraceProductOrders_injective_of_same_mod_two {a b c d : ℕ}
    (hab : a < b) (hcd : c < d) (hEven : a % 2 = b % 2) (hOdd : c % 2 = d % 2) :
    Function.Injective (resonantTraceProductOrders a b c d) := by
  intro i j hij
  fin_cases i <;> fin_cases j <;>
    simp [resonantTraceProductOrders] at hij ⊢ <;> omega

end InverseScattering
