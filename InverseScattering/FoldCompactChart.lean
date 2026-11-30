module

public import InverseScattering.SchwarzVolterraBound
import Mathlib.Tactic.NormNum

/-! # Incident dominance on a compact part of a lifted meridian -/

public noncomputable section

open Filter Set Topology

set_option autoImplicit false

namespace InverseScattering

/-- On a finite range of abscissas the real gauged axial incident field
dominates every uniformly square-root-exponential scattered bound at large
ordinate. The parameter may revisit the same abscissa on different sheets. -/
theorem foldCompactChart_eventually_re_pos {α : Type*} {S : Set α}
    {x : α → ℝ} {W : α → ℝ → ℂ} {lo hi A C lam : ℝ} (hlam : 0 < lam)
    (hx : ∀ p ∈ S, x p ∈ Icc lo hi)
    (hsc : ∀ᶠ y : ℝ in atTop, ∀ p ∈ S,
      ‖W p y - (Real.sqrt ((x p + y) / 2) * Real.exp (lam * (y - x p)) : ℝ)‖ ≤
        A * Real.exp (C * Real.sqrt y)) :
    ∀ᶠ y : ℝ in atTop, ∀ p ∈ S, 0 < (W p y).re := by
  have hs := Real.tendsto_sqrt_atTop
  filter_upwards [hsc, eventually_ge_atTop (0 : ℝ), eventually_ge_atTop (2 - lo),
    hs.eventually (eventually_ge_atTop ((C + 1) / lam)),
    hs.eventually (eventually_gt_atTop (A + lam * hi))] with y hy hy₀ hylo ht hlarge
  intro p hp
  obtain ⟨hlo, hhi⟩ := hx p hp
  have ht' : C + 1 ≤ lam * Real.sqrt y := by
    simpa [mul_comm] using (div_le_iff₀ hlam).mp ht
  have hscale : A + C * Real.sqrt y < lam * (y - x p) := by
    have hprod := mul_le_mul_of_nonneg_right ht' (Real.sqrt_nonneg y)
    have hhi' := mul_le_mul_of_nonneg_left hhi hlam.le
    change A + lam * hi < Real.sqrt y at hlarge
    nlinarith only [hprod, hlarge, hhi', Real.sq_sqrt hy₀,
      show lam * Real.sqrt y * Real.sqrt y = lam * y by rw [mul_assoc, Real.mul_self_sqrt hy₀]]
  have hrad : 1 ≤ Real.sqrt ((x p + y) / 2) := by
    simpa using (Real.sqrt_le_sqrt (show 1 ≤ (x p + y) / 2 by linarith))
  let g := Real.sqrt ((x p + y) / 2) * Real.exp (lam * (y - x p))
  have hlt : ‖W p y - (g : ℂ)‖ < g := calc
    _ ≤ A * Real.exp (C * Real.sqrt y) := hy p hp
    _ ≤ Real.exp A * Real.exp (C * Real.sqrt y) :=
      mul_le_mul_of_nonneg_right (by linarith only [Real.add_one_le_exp A]) (Real.exp_pos _).le
    _ = Real.exp (A + C * Real.sqrt y) := (Real.exp_add _ _).symm
    _ < Real.exp (lam * (y - x p)) := Real.exp_lt_exp.mpr hscale
    _ ≤ g := le_mul_of_one_le_left (Real.exp_pos _).le hrad
  have hre := (abs_le.mp (Complex.abs_re_le_norm (W p y - (g : ℂ)))).1
  simp only [Complex.sub_re, Complex.ofReal_re] at hre
  linarith

end InverseScattering
