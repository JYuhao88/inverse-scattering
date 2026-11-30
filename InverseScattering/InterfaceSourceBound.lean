module

public import Mathlib.Basic.Real.Basic
import Mathlib.Algebra.Order.Ring.Pow
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Uniform trace bound for a localized interface source -/

public section

set_option autoImplicit false

namespace InverseScattering

/-- Closing the scaled energy and multiplicative trace estimates does not
require division by the size of the source. In particular the conclusions
also hold when the source vanishes. -/
theorem interfaceSource_scaled_bound {A U V Z C : ℝ}
    (hC : 1 ≤ C) (hA : 0 ≤ A) (hU : 0 ≤ U) (hV : 0 ≤ V) (hZ : 0 ≤ Z)
    (hu : U ≤ C * A) (hv : V ^ 2 ≤ C * A ^ 2 + C * A * Z)
    (hz : Z ^ 2 ≤ C * U * (U + V)) :
    V ≤ 2 * C ^ 2 * A ∧ Z ≤ 2 * C ^ 2 * A := by
  let M := max V Z
  let B := C ^ 2 * A
  have hC₀ : 0 ≤ C := by linarith
  have hM : 0 ≤ M := hV.trans (le_max_left V Z)
  have hB : 0 ≤ B := mul_nonneg (sq_nonneg C) hA
  have hC₂ : C ≤ C ^ 2 := by
    nlinarith only [mul_nonneg hC₀ (sub_nonneg.mpr hC)]
  have hCA : C * A ≤ B := mul_le_mul_of_nonneg_right hC₂ hA
  have hAB : A ≤ B := by
    calc
      A ≤ C * A := by
        simpa only [one_mul] using mul_le_mul_of_nonneg_right hC hA
      _ ≤ B := hCA
  have hv' : V ^ 2 ≤ B ^ 2 + B * M := by
    calc
      _ ≤ C * A ^ 2 + C * A * Z := hv
      _ = (C * A) * A + (C * A) * Z := by ring
      _ ≤ B * B + B * M :=
        add_le_add (mul_le_mul hCA hAB hA hB)
          (mul_le_mul hCA (le_max_right V Z) hZ hB)
      _ = _ := by rw [pow_two]
  have hz' : Z ^ 2 ≤ B ^ 2 + B * M := by
    have hcU : C * U ≤ B := by
      calc
        _ ≤ C * (C * A) := mul_le_mul_of_nonneg_left hu hC₀
        _ = _ := by dsimp [B]; ring
    calc
      _ ≤ C * U * (U + V) := hz
      _ ≤ B * (B + M) :=
        mul_le_mul hcU (add_le_add (hu.trans hCA) (le_max_left V Z))
          (add_nonneg hU hV) hB
      _ = _ := by ring
  have hm : M ^ 2 ≤ B ^ 2 + B * M := by
    rcases le_total V Z with h | h
    · rw [show M = Z from max_eq_right h] at hz' ⊢
      exact hz'
    · rw [show M = V from max_eq_left h] at hv' ⊢
      exact hv'
  have hbound : M ≤ 2 * B := by
    by_contra! hlt
    have hprod : 0 < (M - 2 * B) * (M + B) :=
      mul_pos (sub_pos.mpr hlt) (by linarith)
    nlinarith only [hprod, sq_nonneg B, hm]
  have hfinal : M ≤ 2 * C ^ 2 * A := by
    calc
      _ ≤ 2 * B := hbound
      _ = _ := by dsimp [B]; ring
  exact ⟨(le_max_left V Z).trans hfinal, (le_max_right V Z).trans hfinal⟩

/-- The physical estimates with scale h can be closed by setting
U = X/h and V = hY. The constant is independent of the scale. -/
theorem interfaceSource_trace_bound {A X Y Z C h : ℝ}
    (hC : 1 ≤ C) (hh : 0 < h) (hh₁ : h ≤ 1)
    (hA : 0 ≤ A) (hX : 0 ≤ X) (hY : 0 ≤ Y) (hZ : 0 ≤ Z)
    (hx : X ≤ C * h * A) (hy : Y ^ 2 ≤ C * A ^ 2 / h ^ 2 + C * A * Z)
    (hz : Z ^ 2 ≤ C * X * (X + Y)) :
    h * Y ≤ 2 * C ^ 2 * A ∧ Z ≤ 2 * C ^ 2 * A := by
  have hC₀ : 0 ≤ C := by linarith
  have hh₂ : h ^ 2 ≤ 1 := by
    simpa only [one_pow] using pow_le_pow_left₀ hh.le hh₁ 2
  have hu : X / h ≤ C * A := (div_le_iff₀ hh).mpr (by
    calc
      X ≤ C * h * A := hx
      _ = C * A * h := by ring)
  have hv : (h * Y) ^ 2 ≤ C * A ^ 2 + C * A * Z := by
    calc
      _ = h ^ 2 * Y ^ 2 := mul_pow _ _ _
      _ ≤ h ^ 2 * (C * A ^ 2 / h ^ 2 + C * A * Z) :=
        mul_le_mul_of_nonneg_left hy (sq_nonneg h)
      _ = C * A ^ 2 + h ^ 2 * (C * A * Z) := by
        field_simp [hh.ne']
      _ ≤ _ := by
        simpa only [one_mul] using
          add_le_add (le_refl (C * A ^ 2))
            (mul_le_mul_of_nonneg_right hh₂ (by positivity : 0 ≤ C * A * Z))
  have hz' : Z ^ 2 ≤ C * (X / h) * (X / h + h * Y) := by
    calc
      _ ≤ C * X * (X + Y) := hz
      _ = C * (X / h) * (h ^ 2 * (X / h) + h * Y) := by
        field_simp [hh.ne']
      _ ≤ _ := by
        apply mul_le_mul_of_nonneg_left _ (by positivity)
        simpa only [one_mul] using
          add_le_add (mul_le_mul_of_nonneg_right hh₂ (by positivity : 0 ≤ X / h)) (le_refl (h * Y))
  exact interfaceSource_scaled_bound hC hA (by positivity) (by positivity) hZ hu hv hz'

end InverseScattering
