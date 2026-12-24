module

public import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! Weight separation for two Helmholtz germs on a common complex branch. -/

public section
set_option autoImplicit false
namespace InverseScattering.CuspWeight

/-- Divide the first mixed coefficient by the leading weight. -/
theorem mixed {p q n : ℝ} (hp : 0 < p) (hq : 0 < q) (hn : 0 < n) :
    (1 / (1 + n / p) - 1 / (1 + n / q)) / n =
      (p - q) / ((n + p) * (n + q)) := by
  field_simp
  ring

/-- Different leading weights cannot require the same normalized coefficient. -/
theorem distinct {p q n m : ℝ} (hp : 0 < p) (hq : 0 < q)
    (hpq : p ≠ q) (hn : 0 < n) (hnm : n < m) :
    (1 / (1 + n / p) - 1 / (1 + n / q)) / n ≠
      (1 / (1 + m / p) - 1 / (1 + m / q)) / m := by
  have hm := lt_trans hn hnm
  rw [mixed hp hq hn, mixed hp hq hm]
  intro h
  have hnz : (n + p) * (n + q) ≠ 0 := by positivity
  have hmz : (m + p) * (m + q) ≠ 0 := by positivity
  have he := mul_left_cancel₀ (sub_ne_zero.mpr hpq) ((div_eq_div_iff hnz hmz).mp h)
  have hpos := mul_pos (sub_pos.mpr hnm)
    (add_pos (add_pos hn hm) (add_pos hp hq))
  nlinarith only [he, hpos]

end InverseScattering.CuspWeight
