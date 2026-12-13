module

public import Mathlib.Analysis.Normed.Operator.Bilinear
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Spectral transfer to a bounded common pocket

Squared masses before and after multiplication are p and q. The mixed
moment m comes from a positive multiplier. The screened equation supplies
the energy comparison, while the chamber spectral gap supplies strict
positivity on the kernel of projection onto the low pocket modes.
-/

public section
set_option autoImplicit false

namespace InverseScattering

theorem pocket_mass_transfer {p q m L : ℝ}
    (hp : 0 < p) (hl : 0 < L) (hm : L*p ≤ m) (cs : m^2 ≤ p*q) :
    0 < q ∧ L^2*p ≤ q ∧ L*m ≤ q := by
  have pos := (mul_pos hl hp).trans_le hm
  have step : L*m ≤ q := by
    apply le_of_mul_le_mul_left _ hp
    calc
      p*(L*m) = (L*p)*m := by ring
      _ ≤ m*m := mul_le_mul_of_nonneg_right hm pos.le
      _ ≤ p*q := by simpa only [sq] using cs
  refine ⟨(mul_pos hl pos).trans_le step, ?_, step⟩
  calc
    L^2*p = L*(L*p) := by ring
    _ ≤ L*m := mul_le_mul_of_nonneg_left hm hl.le
    _ ≤ q := step

theorem pocket_energy_transfer {p q m L s E : ℝ}
    (hp : 0 < p) (hl : 0 < L) (hs : 0 ≤ s)
    (hm : L*p ≤ m) (cs : m^2 ≤ p*q) (energy : E ≤ p + s*(m-q)) :
    0 < q ∧ L^2*E ≤ (1+s*L*(1-L))*q := by
  obtain ⟨hq, mass, cross⟩ := pocket_mass_transfer hp hl hm cs
  have h := mul_le_mul_of_nonneg_left energy (sq_nonneg L)
  have g := mul_le_mul_of_nonneg_left cross (mul_nonneg hs hl.le)
  exact ⟨hq, by linarith only [h, mass, g]⟩

/-- In the narrower window, the contraction error occurs linearly
in the energy deficit. Absorption makes the quotient loss quadratic
in the norm of that error. -/
theorem pocket_defect_absorb {u e r M H q t E : ℝ}
    (gain : E - t*q ≤ -u^2 + 2*u*e + r)
    (cost : e^2 + r ≤ M*H) (hq : 1 ≤ 4*q) (hn : 0 ≤ M*H) :
    E ≤ (t + 4*M*H)*q := by
  have h := mul_le_mul_of_nonneg_left hq hn
  linarith only [gain, cost, h, sq_nonneg (u-e)]

variable {V X W : Type*}
  [AddCommGroup V] [Module ℝ V]
  [AddCommGroup X] [Module ℝ X]
  [AddCommGroup W] [Module ℝ W] [Module.Finite ℝ W]

/-- T multiplies by the screened defect. P projects onto the pocket
modes at or below the bound. The intermediate space may be infinite. -/
theorem pocket_count_transfer (T : V →ₗ[ℝ] X) (P : X →ₗ[ℝ] W)
    (p m : V → ℝ) (q E : X → ℝ) {s L : ℝ}
    (hl : 0 < L) (hs : 0 ≤ s) (hq : q 0 = 0)
    (input : ∀ v : V, v ≠ 0 → 0 < p v ∧ L*p v ≤ m v ∧
      (m v)^2 ≤ p v*q (T v) ∧ E (T v) ≤ p v + s*(m v-q (T v)))
    (gap : ∀ x : X, x ≠ 0 → P x = 0 → (1+s*L*(1-L))*q x < L^2*E x) :
    Module.finrank ℝ V ≤ Module.finrank ℝ W := by
  apply (P.comp T).finrank_le_finrank_of_injective
  apply (injective_iff_map_eq_zero _).mpr
  intro v hv
  by_contra h
  obtain ⟨hp, hm, cs, he⟩ := input v h
  obtain ⟨pos, bound⟩ := pocket_energy_transfer hp hl hs hm cs he
  have ne : T v ≠ 0 := by
    intro ht
    rw [ht, hq] at pos
    exact (lt_irrefl _) pos
  exact (gap (T v) ne hv).not_ge bound

end InverseScattering
