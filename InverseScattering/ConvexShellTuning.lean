module

public import Mathlib.Analysis.Calculus.MeanValue
public import Mathlib.Topology.MetricSpace.Contracting
import Mathlib.Tactic.Linarith

/-! # Quantitative tuning by a preconditioned contraction -/

public section

set_option autoImplicit false

namespace InverseScattering

open Metric Set
open scoped NNReal

/-- A contracting map on a closed ball fixes a point in that ball when
the displacement of its center is at most the radius times one minus
the contraction constant. The fixed point obeys the sharper displacement
estimate for the actual center residual. -/
theorem exists_fixedPoint_of_closedBall_displacement {E : Type*}
    [NormedAddCommGroup E] [CompleteSpace E] {T : E → E} {K : ℝ≥0} {r : ℝ}
    (hr : 0 ≤ r) (hK : K < 1) (hLip : LipschitzOnWith K T (closedBall 0 r))
    (hzero : ‖T 0‖ ≤ (1 - (K : ℝ)) * r) :
    ∃ x ∈ closedBall (0 : E) r, T x = x ∧ ‖x‖ ≤ ‖T 0‖ / (1 - (K : ℝ)) := by
  have h0 : (0 : E) ∈ closedBall 0 r := by simpa only [mem_closedBall, dist_self] using hr
  have hinv : MapsTo T (closedBall 0 r) (closedBall 0 r) := by
    intro x hx
    have hd : ‖T x - T 0‖ ≤ (K : ℝ) * ‖x‖ := by
      simpa only [dist_eq_norm, sub_zero] using hLip.dist_le_mul x hx 0 h0
    have hxr : ‖x‖ ≤ r := mem_closedBall_zero_iff.mp hx
    apply mem_closedBall_zero_iff.mpr
    calc
      ‖T x‖ = ‖T x - T 0 + T 0‖ := by rw [sub_add_cancel]
      _ ≤ ‖T x - T 0‖ + ‖T 0‖ := norm_add_le _ _
      _ ≤ (K : ℝ) * r + (1 - (K : ℝ)) * r :=
        add_le_add (hd.trans (mul_le_mul_of_nonneg_left hxr K.coe_nonneg)) hzero
      _ = r := by linarith
  have hc : ContractingWith K (hinv.restrict T (closedBall 0 r) (closedBall 0 r)) :=
    ⟨hK, hLip.mapsToRestrict hinv⟩
  obtain ⟨x, hx, hfix, -, -⟩ :=
    ContractingWith.exists_fixedPoint' isClosed_closedBall.isComplete hinv hc h0
      (edist_ne_top _ _)
  have hfix' : Function.IsFixedPt (hinv.restrict T (closedBall 0 r) (closedBall 0 r))
      (⟨x, hx⟩ : closedBall (0 : E) r) := Subtype.ext hfix.eq
  have hd := hc.dist_le_of_fixedPoint (⟨0, h0⟩ : closedBall (0 : E) r) hfix'
  have hbound : dist (0 : E) x ≤ dist (0 : E) (T 0) / (1 - (K : ℝ)) := hd
  rw [dist_comm (0 : E) x, dist_comm (0 : E) (T 0), dist_zero_right, dist_zero_right]
    at hbound
  exact ⟨x, hx, hfix.eq, hbound⟩

/-- Tuning a nonlinear target by an injective linear preconditioner.
The Lipschitz assumption is only on the chosen parameter ball. -/
theorem exists_root_of_preconditioned_contraction {E V : Type*}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    [NormedAddCommGroup V] [NormedSpace ℝ V]
    {F : E → V} (A : V →L[ℝ] E) (hA : Function.Injective A)
    {K : ℝ≥0} {r : ℝ} (hr : 0 ≤ r) (hK : K < 1)
    (hLip : LipschitzOnWith K (fun x => x - A (F x)) (closedBall 0 r))
    (hzero : ‖A (F 0)‖ ≤ (1 - (K : ℝ)) * r) :
    ∃ x ∈ closedBall (0 : E) r, F x = 0 ∧ ‖x‖ ≤ ‖A (F 0)‖ / (1 - (K : ℝ)) := by
  obtain ⟨x, hx, hfix, hnorm⟩ := exists_fixedPoint_of_closedBall_displacement hr hK hLip
    (by simpa only [zero_sub, norm_neg] using hzero)
  have hfx : A (F x) = 0 := by
    have heq : x - A (F x) = x := hfix
    exact sub_eq_self.mp heq
  exact ⟨x, hx, hA (hfx.trans A.map_zero.symm), by
    simpa only [zero_sub, norm_neg] using hnorm⟩

/-- A small operator-norm defect for the preconditioned derivative supplies
the contraction hypothesis by the mean value theorem on a convex ball. -/
theorem exists_root_of_preconditioned_derivative {E V : Type*}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    [NormedAddCommGroup V] [NormedSpace ℝ V]
    {F : E → V} {DF : E → E →L[ℝ] V}
    (A : V →L[ℝ] E) (hA : Function.Injective A)
    {K : ℝ≥0} {r : ℝ} (hr : 0 ≤ r) (hK : K < 1)
    (hF : ∀ x ∈ closedBall (0 : E) r, HasFDerivAt F (DF x) x)
    (hD : ∀ x ∈ closedBall (0 : E) r,
      ‖ContinuousLinearMap.id ℝ E - A.comp (DF x)‖₊ ≤ K)
    (hzero : ‖A (F 0)‖ ≤ (1 - (K : ℝ)) * r) :
    ∃ x ∈ closedBall (0 : E) r, F x = 0 ∧ ‖x‖ ≤ ‖A (F 0)‖ / (1 - (K : ℝ)) := by
  apply exists_root_of_preconditioned_contraction A hA hr hK _ hzero
  apply (convex_closedBall (0 : E) r).lipschitzOnWith_of_nnnorm_hasFDerivWithin_le _ hD
  intro x hx
  exact ((hasFDerivAt_id x).sub (A.hasFDerivAt.comp x (hF x hx))).hasFDerivWithinAt

end InverseScattering
