module

public import Mathlib.Basic.Complex.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.LinearCombination

/-! # Scalar steps for the focal disk of a quartic wall

These lemmas take the contact equations and the planar determinant reduction
as inputs. No analytic continuation or partial differential equation is assumed
to be formalized by this file. -/

public section

set_option autoImplicit false
namespace InverseScattering

/-- At a tangent contact on a null line the reciprocal offset is forced. -/
theorem focal_contact_reciprocal {δ v b c : ℂ}
    (h : -δ + 2 * c * v + c ^ 2 * b = 0) (hd : v + c * b = 0) :
    δ = c * v := by
  linear_combination -h + c * hd

/-- The off-diagonal entries coupling the short axis to a planar axis
cannot vanish when both coordinates are nonzero. -/
theorem focal_axis_zero {a r q w δ x y : ℝ} (ha : 0 ≤ a) (hr : 0 ≤ r)
    (hq : 0 < q) (hw : 0 < w) (hδ : 0 < δ) (hy : y ≠ 0)
    (h : x * y * (4 * a + (q + 2 * a * r) * (w + 2 * a * r) / δ) = 0) :
    x = 0 := by
  have hp : 0 < 4 * a + (q + 2 * a * r) * (w + 2 * a * r) / δ := by
    positivity
  exact (mul_eq_zero.mp ((mul_eq_zero.mp h).resolve_right hp.ne')).resolve_right hy

/-- Reduction of the planar rank-two determinant to a quartic oval. -/
theorem focal_pencil_identity (a r q m P : ℝ) :
    let z := q + 2 * a * r
    let δ := 1 - P - a * r ^ 2
    (1 + 4 * a * m) * (δ + P + (2 * z - q) * r + z ^ 2 * m) -
      4 * a * (r + z * m) ^ 2 = 1 - a * r ^ 2 + q * r + (q ^ 2 + 4 * a) * m := by
  dsimp only
  ring

/-- A common oval determines the coefficient of the isotropic fourth power.
Here x,y are the two squared radii and z the squared radius on the bisector. -/
theorem focal_oval_identifiable {a b c A B C x y z : ℝ}
    (hx : 0 < x) (hy : 0 < y) (hz : 0 < z) (hxy : x ≠ y)
    (h₁ : a * x ^ 2 + b * x = 1) (h₂ : a * y ^ 2 + c * y = 1)
    (h₃ : 2 * a * z ^ 2 + (b + c) * z = 2)
    (H₁ : A * x ^ 2 + B * x = 1) (H₂ : A * y ^ 2 + C * y = 1)
    (H₃ : 2 * A * z ^ 2 + (B + C) * z = 2) :
    a = A ∧ b = B ∧ c = C := by
  have e₁ : (a - A) * x + (b - B) = 0 := by
    apply (mul_eq_zero.mp (show ((a - A) * x + (b - B)) * x = 0 by
      linear_combination h₁ - H₁)).resolve_right hx.ne'
  have e₂ : (a - A) * y + (c - C) = 0 := by
    apply (mul_eq_zero.mp (show ((a - A) * y + (c - C)) * y = 0 by
      linear_combination h₂ - H₂)).resolve_right hy.ne'
  have e₃ : (a - A) * (2 * z - x - y) = 0 := by
    apply (mul_eq_zero.mp (show (a - A) * (2 * z - x - y) * z = 0 by
      linear_combination h₃ - H₃ - z * e₁ - z * e₂)).resolve_right hz.ne'
  have he : a = A := by
    rcases mul_eq_zero.mp e₃ with h | h
    · exact sub_eq_zero.mp h
    · have hm : z = (x + y) / 2 := by linarith
      rw [hm] at h₃
      have hsq : (x - y) ^ 2 = 0 := by
        linear_combination 2 * x * y * h₃ - y * (x + y) * h₁ - x * (x + y) * h₂
      exact (pow_ne_zero 2 (sub_ne_zero.mpr hxy) hsq).elim
  subst A
  simp only [sub_self, zero_mul, zero_add, sub_eq_zero] at e₁ e₂
  exact ⟨rfl, e₁, e₂⟩

/-- At fixed focal coefficient β, the recovered principal coefficient
increases strictly with the short-axis coefficient. -/
theorem focal_pencil_order {a β x y s t : ℝ} (ha : 0 ≤ a) (hb : 0 < β)
    (hs : 0 < s) (hst : s < t)
    (hx : (β + s) * x = β * s - 4 * a) (hy : (β + t) * y = β * t - 4 * a) :
    x < y := by
  have h : (β + s) * (β + t) * (y - x) = (β ^ 2 + 4 * a) * (t - s) := by
    linear_combination (β + s) * hy - (β + t) * hx
  have hp : 0 < (β ^ 2 + 4 * a) * (t - s) := mul_pos (by positivity) (sub_pos.mpr hst)
  rw [← h] at hp
  have ht : 0 < t := hs.trans hst
  exact sub_pos.mp (pos_of_mul_pos_right hp (by positivity))

end InverseScattering
