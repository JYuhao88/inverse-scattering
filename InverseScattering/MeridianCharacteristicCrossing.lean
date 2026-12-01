module

public import InverseScattering.EscapeRay
import Mathlib.Analysis.Complex.Basic

/-! # Source characteristics along a complex meridian path -/

public section

open Set

set_option autoImplicit false

namespace InverseScattering

/-- A real characteristic source for the complex meridian point `z`,
obtained by rotating its imaginary part by a right angle. -/
@[expose] def meridianCharacteristicSource (z : ℂ × ℂ) : ℝ × ℝ :=
  (z.1.re - z.2.im, z.2.re + z.1.im)

theorem continuous_meridianCharacteristicSource : Continuous meridianCharacteristicSource :=
  ((Complex.continuous_re.comp continuous_fst).sub
    (Complex.continuous_im.comp continuous_snd)).prodMk
      ((Complex.continuous_re.comp continuous_snd).add
        (Complex.continuous_im.comp continuous_fst))

/-- The chosen source has vanishing bilinear squared distance from `z`. -/
theorem meridianCharacteristicSource_sq_dist_eq_zero (z : ℂ × ℂ) :
    (z.1 - (meridianCharacteristicSource z).1) ^ 2 +
      (z.2 - (meridianCharacteristicSource z).2) ^ 2 = 0 := by
  apply Complex.ext <;>
    simp [meridianCharacteristicSource, pow_two, Complex.mul_re, Complex.mul_im,
      Complex.sub_re, Complex.sub_im]

/-- Any continuous complex meridian path from a real point inside an open
section to a real point outside its closure encounters a zero radicand for
an actual source on that section's frontier. -/
theorem exists_meridian_frontier_characteristic_on_path {D : Set (ℝ × ℝ)}
    (hD : IsOpen D) {z : ℝ → ℂ × ℂ} (hz : Continuous z) {T : ℝ} (hT : 0 < T)
    (h0real : (z 0).1.im = 0 ∧ (z 0).2.im = 0)
    (hTreal : (z T).1.im = 0 ∧ (z T).2.im = 0)
    (h0 : ((z 0).1.re, (z 0).2.re) ∈ D)
    (hEnd : ((z T).1.re, (z T).2.re) ∉ closure D) :
    ∃ t ∈ Ioo 0 T, ∃ y ∈ frontier D,
      ((z t).1 - (y.1 : ℂ)) ^ 2 + ((z t).2 - (y.2 : ℂ)) ^ 2 = 0 := by
  obtain ⟨t, ht, hy⟩ := exists_frontier_on_path hD
    (continuous_meridianCharacteristicSource.comp hz) hT
    (by simpa [Function.comp_def, meridianCharacteristicSource, h0real.1, h0real.2] using h0)
    (by simpa [Function.comp_def, meridianCharacteristicSource, hTreal.1, hTreal.2] using hEnd)
  exact ⟨t, ht, meridianCharacteristicSource (z t), hy,
    meridianCharacteristicSource_sq_dist_eq_zero (z t)⟩

end InverseScattering
