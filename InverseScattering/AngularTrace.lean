module

public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Topology.Algebra.InfiniteSum.Order
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! Angular trace in the upper sector. The parameter type can index
projection multiplicities. The analytic convergence hypothesis is explicit. -/

public section
set_option autoImplicit false
namespace InverseScattering.AngularTrace

/-- Both signs of the real part give the same sector after squaring. -/
theorem square (w : ℂ) (t : ℝ) (ht : 0 ≤ t) (hb : t ≤ 1/2)
    (hx : 0 < |w.re|) (hy : |w.im| ≤ t * |w.re|) :
    0 < (w ^ 2).re ∧ |(w ^ 2).im| ≤ 4*t*(w ^ 2).re := by
  rw [pow_two, Complex.mul_im, Complex.mul_re]
  have h : |w.im| ≤ (1/2 : ℝ) * |w.re| :=
    hy.trans (mul_le_mul_of_nonneg_right hb hx.le)
  have hq := mul_self_le_mul_self (abs_nonneg _) h
  rw [← pow_two, sq_abs, ← pow_two, mul_pow, sq_abs] at hq
  have hxq : 0 < w.re ^ 2 := by
    rw [← sq_abs]
    exact pow_pos hx 2
  constructor
  · nlinarith only [hq, hxq]
  · rw [mul_comm w.im w.re, ← two_mul, abs_mul, abs_mul, abs_of_pos (by norm_num : (0:ℝ) < 2)]
    have hc := mul_le_mul_of_nonneg_left hy hx.le
    rw [← mul_assoc, mul_comm |w.re| t, mul_assoc, ← pow_two, sq_abs] at hc
    nlinarith only [hc, mul_nonneg ht (show 0 ≤ w.re ^ 2 - 2 * w.im ^ 2 by
      nlinarith only [hq, hxq])]

/-- The same estimate for the inverse square, with no choice of argument. -/
theorem term (w : ℂ) (t : ℝ) (ht : 0 ≤ t) (hb : t ≤ 1/2)
    (hx : 0 < |w.re|) (hy : |w.im| ≤ t * |w.re|) :
    0 < (w ^ 2)⁻¹.re ∧ |(w ^ 2)⁻¹.im| ≤ 4*t*(w ^ 2)⁻¹.re := by
  obtain ⟨hr, hi⟩ := square w t ht hb hx hy
  have hn : 0 < Complex.normSq (w ^ 2) := by
    apply Complex.normSq_pos.mpr
    intro hz
    rw [hz, Complex.zero_re] at hr
    exact lt_irrefl _ hr
  rw [Complex.inv_re, Complex.inv_im, abs_div, abs_neg, abs_of_pos hn, ← mul_div_assoc]
  exact ⟨div_pos hr hn, div_le_div_of_nonneg_right hi hn.le⟩

/-- Any nonempty summable fiber has positive real trace with the same aperture. -/
theorem trace {ι : Type*} (w : ι → ℂ) (i : ι) (s : ℂ) (t : ℝ)
    (ht : 0 ≤ t) (hb : t ≤ 1/2)
    (hx : ∀ j, 0 < |(w j).re|) (hy : ∀ j, |(w j).im| ≤ t * |(w j).re|)
    (hs : HasSum (fun j => (w j ^ 2)⁻¹) s) :
    0 < s.re ∧ |s.im| ≤ 4*t*s.re := by
  have h := fun j => term (w j) t ht hb (hx j) (hy j)
  have hr := Complex.hasSum_re hs
  have hi := Complex.hasSum_im hs
  have hm := hr.mul_left (4*t)
  exact ⟨(h i).1.trans_le (le_hasSum hr i fun j _ => (h j).1.le),
    abs_le.mpr ⟨hasSum_le (fun j => (abs_le.mp (h j).2).1) hm.neg hi,
      hasSum_le (fun j => (abs_le.mp (h j).2).2) hi hm⟩⟩

end InverseScattering.AngularTrace
