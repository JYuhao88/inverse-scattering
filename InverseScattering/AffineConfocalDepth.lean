module

public import Mathlib.Analysis.SpecialFunctions.Arsinh
public import Mathlib.Analysis.SpecialFunctions.Artanh
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-! # Exact inward radial threshold for an affine triaxial perturbation -/

public section

namespace InverseScattering

/-- The radius at which the angular width equals the accumulated radial growth. -/
noncomputable def affineConfocalDepth (a b c : ℝ) : ℝ :=
  c * (a - b) / Real.sqrt (a ^ 2 - c ^ 2)

private theorem sqrt_one_sub_div_sq {a c : ℝ} (ha : 0 < a) :
    Real.sqrt (1 - (c / a) ^ 2) = Real.sqrt (a ^ 2 - c ^ 2) / a := by
  rw [show 1 - (c / a) ^ 2 = (a ^ 2 - c ^ 2) / a ^ 2 by
    field_simp [ha.ne']]
  rw [Real.sqrt_div' _ (sq_nonneg a), Real.sqrt_sq ha.le]

/-- The exact hyperbolic subtraction formula at the confocal threshold. -/
theorem sqrt_beta_sinh_artanh_sub_eq_affineConfocalDepth {a b c : ℝ}
    (hc : 0 < c) (hcb : c < b) (hca : c < a) :
    Real.sqrt (b ^ 2 - c ^ 2) * Real.sinh (Real.artanh (c / b) - Real.artanh (c / a)) =
      affineConfocalDepth a b c := by
  have ha : 0 < a := hc.trans hca
  have hb : 0 < b := hc.trans hcb
  have hda : 0 < Real.sqrt (a ^ 2 - c ^ 2) := Real.sqrt_pos_of_pos (by nlinarith)
  have hdb : 0 < Real.sqrt (b ^ 2 - c ^ 2) := Real.sqrt_pos_of_pos (by nlinarith)
  have hxa : c / a ∈ Set.Ioo (-1 : ℝ) 1 :=
    ⟨(by norm_num : (-1 : ℝ) < 0).trans (div_pos hc ha), (div_lt_one ha).2 hca⟩
  have hxb : c / b ∈ Set.Ioo (-1 : ℝ) 1 :=
    ⟨(by norm_num : (-1 : ℝ) < 0).trans (div_pos hc hb), (div_lt_one hb).2 hcb⟩
  rw [Real.sinh_sub, Real.sinh_artanh hxa, Real.sinh_artanh hxb,
    Real.cosh_artanh hxa, Real.cosh_artanh hxb,
    sqrt_one_sub_div_sq ha, sqrt_one_sub_div_sq hb, affineConfocalDepth]
  field_simp [ha.ne', hb.ne', hda.ne', hdb.ne']

/-- The integral budget expressed with inverse hyperbolic functions holds
exactly at the radii strictly larger than the explicit threshold. -/
theorem affineConfocalDepth_lt_iff {a b c r : ℝ}
    (hc : 0 < c) (hcb : c < b) (hca : c < a) :
    affineConfocalDepth a b c < r ↔
      Real.arsinh (c / Real.sqrt (b ^ 2 - c ^ 2)) -
        Real.arsinh (r / Real.sqrt (b ^ 2 - c ^ 2)) < Real.artanh (c / a) := by
  have hb : 0 < b := hc.trans hcb
  have hdb : 0 < Real.sqrt (b ^ 2 - c ^ 2) := Real.sqrt_pos_of_pos (by nlinarith)
  have hxb : c / b ∈ Set.Ioo (-1 : ℝ) 1 :=
    ⟨(by norm_num : (-1 : ℝ) < 0).trans (div_pos hc hb), (div_lt_one hb).2 hcb⟩
  have hab : Real.arsinh (c / Real.sqrt (b ^ 2 - c ^ 2)) = Real.artanh (c / b) := by
    apply Real.sinh_injective
    rw [Real.sinh_arsinh, Real.sinh_artanh hxb, sqrt_one_sub_div_sq hb]
    field_simp [hb.ne', hdb.ne']
  rw [hab, sub_lt_comm,
    ← Real.sinh_lt_sinh (x := Real.artanh (c / b) - Real.artanh (c / a))
      (y := Real.arsinh (r / Real.sqrt (b ^ 2 - c ^ 2))),
    Real.sinh_arsinh, lt_div_iff₀ hdb]
  rw [mul_comm, sqrt_beta_sinh_artanh_sub_eq_affineConfocalDepth hc hcb hca]

/-- For a strictly triaxial reference the threshold lies strictly between
the focal level and the physical wall. -/
theorem affineConfocalDepth_mem_Ioo {a b c : ℝ}
    (hc : 0 < c) (hcb : c < b) (hba : b < a) :
    affineConfocalDepth a b c ∈ Set.Ioo 0 c := by
  have hb : 0 < b := hc.trans hcb
  have ha : 0 < a := hb.trans hba
  have hd : 0 < a ^ 2 - c ^ 2 := by nlinarith
  have hroot := Real.sqrt_pos_of_pos hd
  have hsq : (a - b) ^ 2 < a ^ 2 - c ^ 2 := by
    nlinarith [mul_pos hb (sub_pos.mpr hba), mul_pos (add_pos hb hc) (sub_pos.mpr hcb)]
  have hlt : a - b < Real.sqrt (a ^ 2 - c ^ 2) := by
    by_contra! h
    have hl := mul_le_mul h h hroot.le ((sub_pos.mpr hba).le)
    nlinarith [Real.sq_sqrt hd.le]
  unfold affineConfocalDepth
  exact ⟨div_pos (mul_pos hc (sub_pos.mpr hba)) hroot,
    (div_lt_iff₀ hroot).mpr (mul_lt_mul_of_pos_left hlt hc)⟩

/-- Equal long axes have zero algebraic continuation threshold. -/
@[simp] theorem affineConfocalDepth_equal_axes (a c : ℝ) :
    affineConfocalDepth a a c = 0 := by
  simp [affineConfocalDepth]

/-- Exact threshold and the three squared semiaxes of the limiting benchmark core. -/
theorem affineConfocalDepth_benchmark :
    let r := affineConfocalDepth 3 2 1
    r ^ 2 = 1 / 8 ∧ r ^ 2 + 8 = 65 / 8 ∧ r ^ 2 + 3 = 25 / 8 := by
  dsimp only
  have h : (affineConfocalDepth 3 2 1) ^ 2 = 1 / 8 := by
    unfold affineConfocalDepth
    rw [div_pow, Real.sq_sqrt (by norm_num)]
    norm_num
  rw [h]
  norm_num

end InverseScattering
