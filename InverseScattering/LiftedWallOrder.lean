module

public import Mathlib.Topology.Order.IntermediateValue
public import Mathlib.Analysis.Complex.Basic
import Mathlib.Tactic.Linarith

/-! # Order and clearance for a lifted wall
Real normalization and PDE continuation are separate analytic inputs.
-/

public section

open Set

set_option autoImplicit false

namespace InverseScattering

/-- Strict separation of projections prevents the child map from
passing the current point on a real parameter interval. -/
theorem liftedWall_earlier {a b : ℝ} (hab : a ≤ b) {φ U : ℝ → ℝ}
    (hc : ContinuousOn φ (Icc a b)) (ha : φ a < a)
    (hgap : ∀ t ∈ Icc a b, U t < U (φ t)) : φ b < b := by
  by_contra! hb
  have hd : ContinuousOn (fun t => φ t - t) (Icc a b) :=
    hc.sub continuous_id.continuousOn
  obtain ⟨t, ht, he⟩ := intermediate_value_Icc hab hd
    (show (0 : ℝ) ∈ Icc (φ a - a) (φ b - b) from ⟨by linarith, by linarith⟩)
  have heq : φ t = t := sub_eq_zero.mp he
  have h := hgap t ht
  rw [heq] at h
  exact (lt_irrefl _ h)

/-- Compactness gives a uniform step after the initial germ. -/
theorem liftedWall_uniform {a b : ℝ} (hab : a ≤ b) {φ U : ℝ → ℝ}
    (hc : ContinuousOn φ (Icc a b)) (ha : φ a < a)
    (hgap : ∀ t ∈ Icc a b, U t < U (φ t)) :
    ∃ d : ℝ, 0 < d ∧ ∀ r t : ℝ, a ≤ r → r ≤ t → t ≤ b → t ≤ r + d → φ t < r := by
  have hd : ContinuousOn (fun t => t - φ t) (Icc a b) :=
    continuous_id.continuousOn.sub hc
  obtain ⟨s, hs, hm⟩ := isCompact_Icc.exists_isMinOn ⟨a, left_mem_Icc.mpr hab⟩ hd
  have hsub : Icc a s ⊆ Icc a b := Icc_subset_Icc le_rfl hs.2
  have hlt := liftedWall_earlier (U := U) hs.1 (hc.mono hsub) ha
    (fun t ht => hgap t (hsub ht))
  refine ⟨(s - φ s) / 2, by linarith, ?_⟩
  intro r t hr hrt htb htr
  have ht : s - φ s ≤ t - φ t := hm (show t ∈ Icc a b from ⟨hr.trans hrt, htb⟩)
  linarith

/-- Any geometric lower bound for Y = U ∘ φ holds on the entire
child prefix, even if the child reverses direction. -/
theorem liftedWall_child_lower {t m q : ℝ} (ht : 0 ≤ t) {φ U : ℝ → ℝ}
    (hc : ContinuousOn φ (Icc 0 t)) (h0 : φ 0 = 0)
    (hray : ∀ p ≤ 0, m ≤ U p)
    (hy : ∀ p ∈ Icc 0 t, m ≤ U (φ p)) (hq : q ≤ φ t) : m ≤ U q := by
  rcases le_total q 0 with h | h
  · exact hray q h
  obtain ⟨p, hp, he⟩ := intermediate_value_Icc ht hc
    (show q ∈ Icc (φ 0) (φ t) from ⟨by rw [h0]; exact h, hq⟩)
  rw [← he]
  exact hy p hp

/-- Both orders of the wall graph generate safe rectangles if the
two lower bounds add to a strictly positive number. -/
theorem liftedWall_rectangles {t m n p q : ℝ} (ht : 0 ≤ t) {φ U : ℝ → ℝ}
    (hc : ContinuousOn φ (Icc 0 t)) (h0 : φ 0 = 0)
    (hray : ∀ v ≤ 0, m ≤ U v)
    (hy : ∀ v ∈ Icc 0 t, m ≤ U (φ v))
    (hx : ∀ v ≤ t, n ≤ U v) (hpos : 0 < n + m)
    (hpq : (p ≤ t ∧ q ≤ φ t) ∨ (q ≤ t ∧ p ≤ φ t)) : 0 < U p + U q := by
  rcases hpq with h | h
  · exact hpos.trans_le (add_le_add (hx p h.1) (liftedWall_child_lower ht hc h0 hray hy h.2))
  · rw [add_comm]
    exact hpos.trans_le (add_le_add (hx q h.1) (liftedWall_child_lower ht hc h0 hray hy h.2))

end InverseScattering
