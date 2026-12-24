module

public import Mathlib.Algebra.Order.Archimedean.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Round 1484. A uniform cap-volume estimate

The Caccioppoli estimate and the smallness of the outer cap are inputs.
The conclusion keeps the additive error without a logarithmic loss. -/

public section
set_option autoImplicit false
namespace InverseScattering.CapLeakage

theorem weightedStep {a b e w : ℝ} (hw : 0 < w) (ha : 0 ≤ a)
    (hsmall : w*a ≤ 1/64) (hlarge : 2*e < b)
    (h : b ≤ e + w*a^2) : (w*32)*b ≤ 1/64 := by
  have h' : b ≤ 2*w*a^2 := by linarith
  calc
    (w*32)*b ≤ (w*32)*(2*w*a^2) := mul_le_mul_of_nonneg_left h' (by positivity)
    _ = 64*(w*a)^2 := by ring
    _ ≤ 1/64 := by nlinarith [mul_nonneg (mul_nonneg hw.le ha) (sub_nonneg.mpr hsmall)]

theorem capBound (H : ℕ → ℝ) (C E m : ℝ) (hC : 0 < C)
    (hE : 0 ≤ E) (hlower : ∀ j, m ≤ H j)
    (hsmall : C*H 0 ≤ 1/64)
    (hstep : ∀ j, H (j+1) ≤ E + (C*32^j)*(H j)^2) : m ≤ 2*E := by
  by_contra! hbad
  have hm : 0 < m := by linarith
  have hbound : ∀ j : ℕ, (C*32^j)*H j ≤ 1/64 := by
    intro j
    induction j with
    | zero => simpa using hsmall
    | succ j ih =>
      rw [pow_succ, ← mul_assoc]
      exact weightedStep (by positivity) (hm.le.trans (hlower j)) ih
        (hbad.trans_le (hlower (j+1))) (hstep j)
  obtain ⟨j,hj⟩ := pow_unbounded_of_one_lt ((1/64)/(C*m)) (show (1 : ℝ) < 32 by norm_num)
  have hm' : 1/64 < (32:ℝ)^j * (C*m) := (div_lt_iff₀ (by positivity : 0 < C*m)).mp hj
  apply hm'.not_ge
  calc
    (32:ℝ)^j * (C*m) = C*32^j*m := by ring
    _ ≤ C*32^j*H j := mul_le_mul_of_nonneg_left (hlower j) (by positivity)
    _ ≤ 1/64 := hbound j

end InverseScattering.CapLeakage
