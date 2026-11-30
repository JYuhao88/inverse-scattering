module

public import Mathlib.Analysis.Calculus.Deriv.Basic
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Topology.Semicontinuity.Basic

/-! # A positive inward barrier for radial equations with nonnegative potential -/

public section

open Set

set_option autoImplicit false

namespace InverseScattering

/-- On a terminal interval where the solution is nonnegative, the first
derivative is nondecreasing and the solution is nonincreasing. -/
private theorem inwardRadial_nonnegative_terminal
    {a b : ℝ} {y V : ℝ → ℝ} (hab : a ≤ b)
    (hY : ∀ x ∈ Icc a 1, DifferentiableAt ℝ y x)
    (hY' : ContinuousOn (deriv y) (Icc a 1))
    (hV : ∀ x ∈ Ioo a 1, 0 ≤ V x)
    (hODE : ∀ x ∈ Ioo a 1, HasDerivAt (deriv y) (V x * y x) x)
    (hSlope : deriv y 1 ≤ 0)
    (hPositive : ∀ x ∈ Ioo b 1, 0 ≤ y x) :
    ∀ x ∈ Icc b 1, y 1 ≤ y x ∧ deriv y x ≤ 0 := by
  have hSub : Icc b 1 ⊆ Icc a 1 := fun _ hx => ⟨hab.trans hx.1, hx.2⟩
  have hSubOpen : Ioo b 1 ⊆ Ioo a 1 := fun _ hx => ⟨hab.trans_lt hx.1, hx.2⟩
  have hMon : MonotoneOn (deriv y) (Icc b 1) := by
    refine monotoneOn_of_deriv_nonneg (convex_Icc b 1) (hY'.mono hSub) ?_ ?_
    · rw [interior_Icc]
      exact fun x hx => (hODE x (hSubOpen hx)).differentiableAt.differentiableWithinAt
    · rw [interior_Icc]
      intro x hx
      rw [(hODE x (hSubOpen hx)).deriv]
      exact mul_nonneg (hV x (hSubOpen hx)) (hPositive x hx)
  have hDeriv (x : ℝ) (hx : x ∈ Icc b 1) : deriv y x ≤ 0 :=
    (hMon hx ⟨hx.1.trans hx.2, le_rfl⟩ hx.2).trans hSlope
  have hAnti : AntitoneOn y (Icc b 1) := by
    refine antitoneOn_of_deriv_nonpos (convex_Icc b 1)
      (fun x hx => (hY x (hSub hx)).continuousAt.continuousWithinAt) ?_ ?_
    · exact fun x hx => (hY x (hSub (interior_subset hx))).differentiableWithinAt
    · exact fun x hx => hDeriv x (interior_subset hx)
  exact fun x hx => ⟨hAnti hx ⟨hx.1.trans hx.2, le_rfl⟩ hx.2, hDeriv x hx⟩

/-- A radial solution of y'' = V y with V ≥ 0 cannot drop below
its positive endpoint value as one moves inward from a nonpositive
outward derivative. The ODE is only needed on the open interval. -/
theorem inwardRadial_ge_one_and_deriv_nonpos
    {a : ℝ} {y V : ℝ → ℝ}
    (hY : ∀ x ∈ Icc a 1, DifferentiableAt ℝ y x)
    (hY' : ContinuousOn (deriv y) (Icc a 1))
    (hV : ∀ x ∈ Ioo a 1, 0 ≤ V x)
    (hODE : ∀ x ∈ Ioo a 1, HasDerivAt (deriv y) (V x * y x) x)
    (hVal : y 1 = 1) (hSlope : deriv y 1 ≤ 0) :
    ∀ x ∈ Icc a 1, 1 ≤ y x ∧ deriv y x ≤ 0 := by
  have hCont : ContinuousOn y (Icc a 1) :=
    fun x hx => (hY x hx).continuousAt.continuousWithinAt
  have hPositive : ∀ x ∈ Icc a 1, 0 < y x := by
    by_contra! hn
    let bad := Icc a (1 : ℝ) ∩ y ⁻¹' Iic 0
    have hCompact : IsCompact bad :=
      hCont.lowerSemicontinuousOn.isCompact_inter_preimage_Iic isCompact_Icc 0
    obtain ⟨b, hb⟩ := hCompact.exists_isGreatest hn
    have hTerminal : ∀ x ∈ Ioo b 1, 0 ≤ y x := by
      intro x hx
      by_contra! hNeg
      exact hx.1.not_ge (hb.2 (show x ∈ bad from
        ⟨⟨hb.1.1.1.trans hx.1.le, hx.2.le⟩, hNeg.le⟩))
    have h := (inwardRadial_nonnegative_terminal hb.1.1.1 hY hY' hV hODE
      hSlope hTerminal b (show b ∈ Icc b 1 from ⟨le_rfl, hb.1.1.2⟩)).1
    exact (not_le_of_gt zero_lt_one) (hVal ▸ h.trans hb.1.2)
  intro x hx
  simpa only [hVal] using inwardRadial_nonnegative_terminal le_rfl hY hY' hV hODE
    hSlope (fun r hr => (hPositive r (Ioo_subset_Icc_self hr)).le) x hx

/-- Dividing the same inward radial solution by its positive radius gives
a derivative bounded above by -1 / x². -/
theorem inwardRadial_quotient_deriv_le
    {a : ℝ} {y V : ℝ → ℝ} (ha : 0 < a)
    (hY : ∀ x ∈ Icc a 1, DifferentiableAt ℝ y x)
    (hY' : ContinuousOn (deriv y) (Icc a 1))
    (hV : ∀ x ∈ Ioo a 1, 0 ≤ V x)
    (hODE : ∀ x ∈ Ioo a 1, HasDerivAt (deriv y) (V x * y x) x)
    (hVal : y 1 = 1) (hSlope : deriv y 1 ≤ 0) :
    ∀ x ∈ Icc a 1, deriv (fun t => y t / t) x ≤ -1 / x ^ 2 := by
  intro x hx
  obtain ⟨hLower, hNonpos⟩ := inwardRadial_ge_one_and_deriv_nonpos hY hY' hV hODE hVal hSlope x hx
  have hxPos : 0 < x := ha.trans_le hx.1
  have hd := deriv_fun_div (hY x hx) differentiableAt_id hxPos.ne'
  simp only [id_eq, deriv_id, mul_one] at hd
  rw [hd]
  have hNumerator : deriv y x * x - y x ≤ -1 := calc
    _ ≤ 0 - y x := sub_le_sub_right (mul_nonpos_of_nonpos_of_nonneg hNonpos hxPos.le) _
    _ ≤ _ := by simpa only [zero_sub] using neg_le_neg hLower
  exact div_le_div_of_nonneg_right hNumerator (sq_nonneg x)

end InverseScattering
