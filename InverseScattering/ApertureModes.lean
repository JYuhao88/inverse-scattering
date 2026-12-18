module

public import Mathlib.Basic.Real.Basic
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Linarith

/-! Spectral square completion and prescribed aperture masses. -/

public section
set_option autoImplicit false
namespace InverseScattering.ApertureModes

/-- An arbitrary zero-trace coefficient above the energy level. -/
theorem mode_above (l z lam e : ℝ) (h : e < lam) :
    -(e * lam * l^2) / (lam - e) ≤ lam * z^2 - e * (l+z)^2 := by
  apply (div_le_iff₀ (sub_pos.mpr h)).mpr
  linarith only [show 0 ≤ ((lam-e)*z-e*l)^2 from sq_nonneg _]

/-- Exact resonance drops out of the constrained solution. -/
theorem resonant (l z e : ℝ) (he : 0 < e)
    (h : (e-e)*z = e*l) : e*z^2 - e*(l+z)^2 = 0 := by
  have hz : e*l = 0 := by rw [← h, sub_self, zero_mul]
  have hl := (mul_eq_zero.mp hz).resolve_left he.ne'
  rw [hl, zero_add, sub_self]

/-- Orthogonality of the full function to a low mode. -/
theorem mode_removed (l z lam e : ℝ) (h : 0 ≤ lam) (hz : l+z=0) :
    0 ≤ lam*z^2 - e*(l+z)^2 := by
  rw [hz, zero_pow (by decide : 2 ≠ 0), mul_zero, sub_zero]
  exact mul_nonneg h (sq_nonneg _)

/-- The fixed point equation after multiplying by the normalizing factor.
Here t is the vector of relative aperture radii, y the achieved masses,
w the target and m the sum of all positive deficits. -/
theorem prescribed {ι : Type*} [Fintype ι] (t y w : ι → ℝ) (m : ℝ)
    (ht : ∀ i, 0 ≤ t i) (hw : ∀ i, 0 ≤ w i)
    (hs : ∑ i, y i = ∑ i, w i) (hm : 0 ≤ m)
    (face : ∀ i, t i = 0 → y i = 0)
    (fixed : ∀ i, t i * m = max (w i - y i) 0) :
    y = w := by
  have noDeficit : ∀ i, w i ≤ y i := by
    intro i
    by_contra bad
    have hi : y i < w i := lt_of_not_ge bad
    have mp : 0 < m := by
      apply lt_of_le_of_ne hm
      intro he
      have h := fixed i
      rw [← he, mul_zero, max_eq_left (sub_nonneg.mpr hi.le)] at h
      linarith
    have all : ∀ j, y j ≤ w j := by
      intro j
      rcases (ht j).eq_or_lt with h | h
      · rw [face j h.symm]
        exact hw j
      by_contra badj
      have hj : w j < y j := lt_of_not_ge badj
      have heq := fixed j
      rw [max_eq_right (sub_nonpos.mpr hj.le)] at heq
      exact (mul_pos h mp).ne heq.symm
    have strict : (∑ j, y j) < ∑ j, w j :=
      Finset.sum_lt_sum (fun j _ => all j) ⟨i, Finset.mem_univ i, hi⟩
    exact strict.ne hs
  funext i
  apply le_antisymm _ (noDeficit i)
  by_contra bad
  have strict : (∑ j, w j) < ∑ j, y j :=
    Finset.sum_lt_sum (fun j _ => noDeficit j)
      ⟨i, Finset.mem_univ i, lt_of_not_ge bad⟩
  exact strict.ne hs.symm

end InverseScattering.ApertureModes
