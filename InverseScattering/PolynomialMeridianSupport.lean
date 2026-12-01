module

public import Mathlib.Analysis.Complex.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-! # Characteristic source clearance on a polynomial meridian -/

public section

open scoped ComplexConjugate

set_option autoImplicit false

namespace InverseScattering

/-- Throughout the closed characteristic disk, the transverse real
displacement is bounded by the imaginary longitudinal coordinate. -/
theorem meridian_characteristic_transverse_le
    {A B C v y : ℝ} (hrad : A ^ 2 + B ^ 2 + C ^ 2 ≤ v ^ 2 + y ^ 2)
    (horth : A * v + B * y = 0) : |A| ≤ |y| := by
  have hAv : A * v = -(B * y) := by linarith
  have hAvsq : A ^ 2 * v ^ 2 = B ^ 2 * y ^ 2 := by
    rw [← mul_pow, hAv, neg_sq, mul_pow]
  have hsplit : A ^ 2 * (v ^ 2 + y ^ 2) = (A ^ 2 + B ^ 2) * y ^ 2 := by
    nlinarith only [hAvsq]
  have hsum : 0 ≤ v ^ 2 + y ^ 2 := add_nonneg (sq_nonneg _) (sq_nonneg _)
  apply sq_le_sq.mp
  rcases hsum.eq_or_lt with hzero | hpos
  · nlinarith only [hzero, hrad, sq_nonneg B, sq_nonneg C, sq_nonneg y]
  · apply (mul_le_mul_iff_left₀ hpos).mp
    rw [hsplit, mul_comm (y ^ 2) (v ^ 2 + y ^ 2)]
    apply mul_le_mul_of_nonneg_right _ (sq_nonneg y)
    linarith [sq_nonneg C]

/-- The bilinear squared distance from `(u + iv, 0, x + iy)` to `(a,c,b)`. -/
@[expose] noncomputable def meridianSquaredDistance (u v x y a b c : ℝ) : ℂ :=
  ((u : ℂ) + (v : ℂ) * Complex.I - (a : ℂ)) ^ 2 + (c : ℂ) ^ 2 +
    ((x : ℂ) + (y : ℂ) * Complex.I - (b : ℂ)) ^ 2

private theorem meridianSquaredDistance_re (u v x y a b c : ℝ) :
    (meridianSquaredDistance u v x y a b c).re =
      (a - u) ^ 2 + (b - x) ^ 2 + c ^ 2 - (v ^ 2 + y ^ 2) := by
  simp [meridianSquaredDistance, pow_two, Complex.add_re, Complex.sub_re, Complex.mul_re]
  ring

private theorem meridianSquaredDistance_im (u v x y a b c : ℝ) :
    (meridianSquaredDistance u v x y a b c).im =
      -(2 * ((a - u) * v + (b - x) * y)) := by
  simp [meridianSquaredDistance, pow_two, Complex.add_im, Complex.sub_im, Complex.mul_im]
  ring

/-- Every real source whose squared distance lies on the closed negative
real axis satisfies the transverse bound. -/
theorem abs_meridian_source_sub_le_of_squaredDistance_re_nonpos_im_zero
    {u v x y a b c : ℝ} (hre : (meridianSquaredDistance u v x y a b c).re ≤ 0)
    (him : (meridianSquaredDistance u v x y a b c).im = 0) : |a - u| ≤ |y| := by
  rw [meridianSquaredDistance_re] at hre
  rw [meridianSquaredDistance_im] at him
  apply meridian_characteristic_transverse_le (B := b - x) (C := c) (v := v)
  · linarith only [hre]
  · linarith only [him]

/-- The characteristic circle is included in the closed disk. -/
theorem abs_meridian_source_sub_le_of_squaredDistance_eq_zero
    {u v x y a b c : ℝ}
    (hQ : ((u : ℂ) + (v : ℂ) * Complex.I - (a : ℂ)) ^ 2 + (c : ℂ) ^ 2 +
      ((x : ℂ) + (y : ℂ) * Complex.I - (b : ℂ)) ^ 2 = 0) :
    |a - u| ≤ |y| := by
  change meridianSquaredDistance u v x y a b c = 0 at hQ
  apply abs_meridian_source_sub_le_of_squaredDistance_re_nonpos_im_zero (v := v)
    (x := x) (b := b) (c := c) <;> simp [hQ]

/-- Horizontal support clearance excludes the entire branch cut of the
principal square root, including the origin. -/
theorem meridianSquaredDistance_mem_slitPlane_of_transverse_lt
    {u v x y a b c : ℝ} (ha : a < u - |y|) :
    meridianSquaredDistance u v x y a b c ∈ Complex.slitPlane := by
  rw [Complex.mem_slitPlane_iff]
  by_contra! h
  have hdisp := abs_meridian_source_sub_le_of_squaredDistance_re_nonpos_im_zero h.1 h.2
  have hle := (abs_le.mp hdisp).1
  linarith

/-- On a positive real radial level, the positive transverse real part
strictly dominates the longitudinal imaginary part in squared magnitude. -/
theorem meridian_transverse_sq_sub_im_sq_pos
    {u v x y : ℝ} (hu : 0 < u) (horth : u * v + x * y = 0)
    (hσ : 0 < u ^ 2 - v ^ 2 + x ^ 2 - y ^ 2) : 0 < u ^ 2 - y ^ 2 := by
  have huv : u * v = -(x * y) := by linarith
  have hsquares : (u * v) ^ 2 = (x * y) ^ 2 := by rw [huv, neg_sq]
  have hid : u ^ 2 * (u ^ 2 - v ^ 2 + x ^ 2 - y ^ 2) =
      (u ^ 2 - y ^ 2) * (u ^ 2 + x ^ 2) := by nlinarith only [hsquares]
  have hprod := mul_pos (sq_pos_of_pos hu) hσ
  rw [hid] at hprod
  by_contra! hn
  exact (not_lt_of_ge (mul_nonpos_of_nonpos_of_nonneg hn
    (add_nonneg (sq_nonneg u) (sq_nonneg x)))) hprod

/-- Uniform clearance at the quartic radial level. The rational constant
`3/5` has a strict algebraic margin, certified by two completed squares. -/
theorem quartic_meridian_clearance
    {u s c : ℝ} (hu : 0 < u) (hs : 0 ≤ s) (hc : 0 < c) (hc2 : c ^ 2 = 1 / 2)
    (hrad : 1 + s ^ 4 ≤ u ^ 2) : 3 / 5 < u - c * s := by
  have hcupper : c ≤ 5 / 7 := by
    by_contra! hn
    have hc' := pow_lt_pow_left₀ hn (by norm_num : (0 : ℝ) ≤ 5 / 7) (by decide : 2 ≠ 0)
    norm_num [hc2] at hc'
  have hcs := mul_le_mul_of_nonneg_right hcupper hs
  have hquartic : 0 < s ^ 4 - (1 / 2) * s ^ 2 - (6 / 7) * s + 16 / 25 := by
    nlinarith only [sq_nonneg (s ^ 2 - (9 / 16)), sq_nonneg (s - (24 / 35))]
  have hcsq : (c * s) ^ 2 = (1 / 2) * s ^ 2 := by rw [mul_pow, hc2]
  by_contra! hn
  have hle : u ≤ 3 / 5 + c * s := by linarith
  have hrhs : 0 ≤ (3 / 5 : ℝ) + c * s := add_nonneg (by norm_num) (mul_nonneg hc.le hs)
  have hsq := (sq_le_sq₀ hu.le hrhs).mpr hle
  nlinarith only [hsq, hrad, hquartic, hcs, hcsq]

/-- Along the positive diagonal of the quartic level, a characteristic
source lies above the equator and beyond the tilted support plane. -/
theorem quartic_meridian_characteristic_source_tilted
    {a b u x : ℝ} (hx : 0 < x) (hux : 2 * x ≤ u) (hu : 1 < u)
    (ha : |a - u| ≤ x) (horth : (b - x) * u = (a - u) * x) :
    0 < b ∧ 1 < a + 2 * b := by
  have ha' : -x ≤ a - u := (abs_le.mp ha).1
  have hlin := mul_le_mul_of_nonneg_right ha' hx.le
  rw [← horth] at hlin
  have hxu := mul_le_mul_of_nonneg_right hux hx.le
  have hu0 : 0 < u := by linarith
  have hb : x / 2 ≤ b := by
    apply (mul_le_mul_iff_left₀ hu0).mp
    nlinarith only [hlin, hxu]
  constructor <;> linarith

/-- The tilted support condition also excludes the full branch cut on the
positive diagonal of the quartic level. -/
theorem meridianSquaredDistance_mem_slitPlane_of_quartic_tilted
    {u v x a b c : ℝ} (hx : 0 < x) (hux : 2 * x ≤ u) (hu : 1 < u)
    (hv : u * v = -(x ^ 2)) (hsource : b ≤ 0 ∨ a + 2 * b ≤ 1) :
    meridianSquaredDistance u v x x a b c ∈ Complex.slitPlane := by
  rw [Complex.mem_slitPlane_iff]
  by_contra! h
  have ha := abs_meridian_source_sub_le_of_squaredDistance_re_nonpos_im_zero h.1 h.2
  rw [abs_of_pos hx] at ha
  have him := h.2
  rw [meridianSquaredDistance_im] at him
  have horth : (a - u) * v + (b - x) * x = 0 := by linarith only [him]
  have hzero : x * ((b - x) * u - (a - u) * x) = 0 := by
    calc
      _ = u * ((a - u) * v + (b - x) * x) - (a - u) * (u * v + x ^ 2) := by ring
      _ = 0 := by rw [horth, hv, neg_add_cancel, mul_zero, mul_zero, sub_self]
  have hlin : (b - x) * u = (a - u) * x :=
    sub_eq_zero.mp ((mul_eq_zero.mp hzero).resolve_left hx.ne')
  have htilt := quartic_meridian_characteristic_source_tilted hx hux hu ha hlin
  exact hsource.elim (not_le_of_gt htilt.1) (not_le_of_gt htilt.2)

/-- Complex conjugation of the observation point conjugates the squared
distance to any real source. -/
theorem meridianSquaredDistance_neg_im_eq_conj (u v x y a b c : ℝ) :
    meridianSquaredDistance u (-v) x (-y) a b c =
      conj (meridianSquaredDistance u v x y a b c) := by
  apply Complex.ext
  · simp only [Complex.conj_re, meridianSquaredDistance_re, neg_sq]
  · simp only [Complex.conj_im, meridianSquaredDistance_im]
    ring

/-- Reflecting both imaginary observation coordinates preserves the slit
plane condition. -/
theorem meridianSquaredDistance_mem_slitPlane_neg_im_iff {u v x y a b c : ℝ} :
    meridianSquaredDistance u (-v) x (-y) a b c ∈ Complex.slitPlane ↔
      meridianSquaredDistance u v x y a b c ∈ Complex.slitPlane := by
  rw [meridianSquaredDistance_neg_im_eq_conj]
  simp [Complex.mem_slitPlane_iff]

/-- Tilted clearance on the conjugate diagonal, with longitudinal
coordinate `x - ix`. -/
theorem meridianSquaredDistance_mem_slitPlane_of_quartic_tilted_neg_im
    {u v x a b c : ℝ} (hx : 0 < x) (hux : 2 * x ≤ u) (hu : 1 < u)
    (hv : u * v = x ^ 2) (hsource : b ≤ 0 ∨ a + 2 * b ≤ 1) :
    meridianSquaredDistance u v x (-x) a b c ∈ Complex.slitPlane := by
  have hneg : u * (-v) = -(x ^ 2) := by rw [mul_neg, hv]
  have hpos := meridianSquaredDistance_mem_slitPlane_of_quartic_tilted
    (a := a) (b := b) (c := c) hx hux hu hneg hsource
  simpa only [neg_neg] using (meridianSquaredDistance_mem_slitPlane_neg_im_iff).2 hpos

/-- At the real start, a strict tilted support inequality prevents the
source from coinciding with the observation point. -/
theorem meridianSquaredDistance_mem_slitPlane_real_start_of_tilted_lt
    {u a b c : ℝ} (hsource : a + 2 * b < u) :
    meridianSquaredDistance u 0 0 0 a b c ∈ Complex.slitPlane := by
  apply Complex.mem_slitPlane_iff.mpr
  left
  rw [meridianSquaredDistance_re]
  simp only [sub_zero, zero_pow (by decide : 2 ≠ 0), add_zero]
  by_cases hb : b = 0
  · have hau : a < u := by simpa [hb] using hsource
    nlinarith only [sq_pos_of_ne_zero (sub_ne_zero.mpr hau.ne), sq_nonneg b, sq_nonneg c]
  · nlinarith only [sq_pos_of_ne_zero hb, sq_nonneg (a - u), sq_nonneg c]

end InverseScattering
