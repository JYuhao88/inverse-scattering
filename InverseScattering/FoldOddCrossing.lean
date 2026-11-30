module

public import Mathlib.Analysis.Analytic.IsolatedZeros
public import Mathlib.Analysis.Complex.Basic

/-! # Excluding odd crossings of a measured fold

On a double parametrization, the lifted transverse coordinate changes sign and
the characteristic height is even. The odd sheet difference has a nonvanishing
leading factor. A zero trace on even a one-sided interval is then impossible.
-/

public section

open Set Filter Topology

set_option autoImplicit false

namespace InverseScattering

/-- A one-sided analytic zero would identify two sheet values whose difference
has a nonvanishing factored odd part. The sheet comparison only needs the
factorization on the reached side of the real parameter. -/
theorem foldOddCrossing_no_right_zero
    {W : ℝ → ℝ → ℂ} {p y : ℝ → ℝ} {unit : ℝ → ℂ} {j : ℕ}
    (hAnalytic : AnalyticAt ℝ (fun t => W (p t) (y t)) 0)
    (hParity : ∀ᶠ t in 𝓝[>] (0 : ℝ), p (-t) = -p t ∧ y (-t) = y t)
    (hp : ∀ᶠ t in 𝓝[>] (0 : ℝ), p t ≠ 0)
    (hUnit : ContinuousAt unit 0) (hUnit₀ : unit 0 ≠ 0)
    (hDifference : ∀ᶠ t in 𝓝[>] (0 : ℝ),
      W (p t) (y t) - W (-p t) (y t) = (p t : ℂ) ^ j * unit t) :
    ¬ (∀ᶠ t in 𝓝[>] (0 : ℝ), W (p t) (y t) = 0) := by
  intro hZero
  have hLe : 𝓝[>] (0 : ℝ) ≤ 𝓝[≠] (0 : ℝ) := nhdsWithin_mono _ (by
    intro t ht
    exact ne_of_gt ht)
  have hBoth := hAnalytic.frequently_zero_iff_eventually_zero.mp
    (hZero.frequently.filter_mono hLe)
  have hNeg : Tendsto (fun t : ℝ => -t) (𝓝[>] (0 : ℝ)) (𝓝 0) := by
    simpa using (continuous_neg.continuousAt (x := (0 : ℝ))).tendsto.mono_left
      (nhdsWithin_le_nhds (s := Ioi 0))
  have hUnitTail := (hUnit.tendsto.eventually_ne hUnit₀).filter_mono
    (nhdsWithin_le_nhds (s := Ioi 0))
  have hOpp := hNeg.eventually hBoth
  obtain ⟨t, ht, htOpp, ⟨htp, hty⟩, hpt, hut, hd⟩ :=
    (hZero.and (hOpp.and (hParity.and (hp.and (hUnitTail.and hDifference))))).exists
  change W (p (-t)) (y (-t)) = 0 at htOpp
  rw [htp, hty] at htOpp
  rw [ht, htOpp, sub_self] at hd
  exact (mul_ne_zero (pow_ne_zero _ (Complex.ofReal_ne_zero.mpr hpt)) hut) hd.symm

end InverseScattering
