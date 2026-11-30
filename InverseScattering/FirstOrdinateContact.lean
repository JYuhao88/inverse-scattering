module

public import InverseScattering.OrdinateRootPassage
public import Mathlib.Analysis.Calculus.Deriv.Basic
import Mathlib.Analysis.Calculus.Deriv.Slope
import Mathlib.Tactic.Linarith

/-! # Denominator and characteristic direction at a first ordinate contact -/

public section

open Filter Set
open scoped Topology

set_option autoImplicit false

namespace InverseScattering

/-- The reduced denominator is the exact arithmetic condition on all
analytic covering orders. -/
theorem firstOrdinateContact_cover_iff {m d e : ℕ}
    (hm : 0 < m) (hd : 0 < d) :
    d ∣ m * e ↔ d / m.gcd d ∣ e := by
  constructor
  · rintro ⟨K, hK⟩
    have he : e * m = d * K := (Nat.mul_comm _ _).trans hK
    obtain ⟨q, hq, _⟩ := (ordinateRootPassage_eq_iff_multiple hm hd).mp he
    exact ⟨q, hq⟩
  · rintro ⟨q, hq⟩
    refine ⟨(m / m.gcd d) * q, ?_⟩
    rw [Nat.mul_comm m e]
    exact (ordinateRootPassage_eq_iff_multiple hm hd).mpr ⟨q, hq, rfl⟩

/-- An even primitive root and odd ordinate contact require an even
horizontal covering order. -/
theorem firstOrdinateContact_denominator_even_of_odd {m d : ℕ}
    (hm : Odd m) (hd : Even d) :
    Even (d / m.gcd d) := by
  have hg : Odd (m.gcd d) := by
    obtain ⟨q, hq⟩ := Nat.gcd_dvd_left m d
    exact (Nat.odd_mul.mp (hq ▸ hm)).1
  have hProd : Even ((d / m.gcd d) * (m.gcd d)) := by
    rw [Nat.div_mul_cancel (Nat.gcd_dvd_right m d)]
    exact hd
  rcases Nat.even_or_odd (d / m.gcd d) with h | h
  · exact h
  · exact ((Nat.not_even_iff_odd.mpr (h.mul hg)) hProd).elim

theorem firstOrdinateContact_cover_even_of_odd {m d e : ℕ}
    (hm : 0 < m) (hd : 0 < d) (hmOdd : Odd m) (hdEven : Even d)
    (h : d ∣ m * e) : Even e := by
  obtain ⟨q, hq⟩ := (firstOrdinateContact_cover_iff hm hd).mp h
  rw [hq]
  exact (firstOrdinateContact_denominator_even_of_odd hmOdd hdEven).mul_right q

/-- Approaching a level from above along the left half-neighborhood forces
the derivative there to be nonpositive. -/
theorem firstOrdinateContact_derivative_nonpos {y : ℝ → ℝ} {H a dy : ℝ}
    (hy : HasDerivAt y dy H) (hAt : y H = a)
    (hLeft : ∀ᶠ t in 𝓝[<] H, a ≤ y t) :
    dy ≤ 0 := by
  have ht := (hasDerivAt_iff_tendsto_slope_left_right.mp hy).1
  apply le_of_tendsto ht
  filter_upwards [hLeft, self_mem_nhdsWithin (a := H) (s := Iio H)] with t htY htH
  rw [slope_def_field, hAt]
  exact div_nonpos_of_nonneg_of_nonpos (sub_nonneg.mpr htY) (sub_nonpos.mpr htH.le)

/-- The conjugate characteristic is strictly decreasing at a first ordinate
contact and already lies below the contact level on a whole neighborhood. -/
theorem firstOrdinateContact_conjugate_characteristic {F : ℝ → ℝ} {H a dF : ℝ}
    (hH : 0 < H) (hF : HasDerivAt F dF H)
    (hAt : F H + H = a) (hLeft : ∀ᶠ t in 𝓝[<] H, a ≤ F t + t) :
    deriv (fun t => F t - t) H ≤ -2 ∧
      F H - H = a - 2 * H ∧
      ∀ᶠ t in 𝓝 H, F t - t < a := by
  have hy : HasDerivAt (fun t => F t + t) (dF + 1) H :=
    hF.fun_add (hasDerivAt_id' H)
  have hx : HasDerivAt (fun t => F t - t) (dF - 1) H :=
    hF.fun_sub (hasDerivAt_id' H)
  have hy' := firstOrdinateContact_derivative_nonpos hy hAt hLeft
  refine ⟨?_, by linarith only [hAt], ?_⟩
  · rw [hx.deriv]
    linarith only [hy']
  · exact hx.continuousAt.tendsto.eventually_lt_const (by linarith only [hAt, hH])

end InverseScattering
