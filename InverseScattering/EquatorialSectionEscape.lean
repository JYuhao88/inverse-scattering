module

public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Complex.Trigonometric
public import Mathlib.Analysis.Real.Sqrt
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Complex equatorial escape with a narrow real source section -/

public section

set_option autoImplicit false

namespace InverseScattering

/-- A compact source set with a strict radius bound on its equator has
the same radius bound in some real slab around that equator. -/
theorem equatorialSection_exists_narrow_slab {X : Type*} [TopologicalSpace X]
    {K : Set X} (hK : IsCompact K) {height radius : X → ℝ}
    (hz : Continuous height) (hρ : Continuous radius) {r : ℝ}
    (hcut : ∀ x ∈ K, height x = 0 → radius x < r) :
    ∃ ε > 0, ∀ x ∈ K, |height x| < ε → radius x < r := by
  let bad : Set ℝ := height '' (K ∩ {x | r ≤ radius x})
  have hbad : IsClosed bad :=
    ((hK.inter_right (isClosed_le continuous_const hρ)).image hz).isClosed
  have hzero : (0 : ℝ) ∉ bad := by
    rintro ⟨x, ⟨hx, hrx⟩, hzx⟩
    exact (hcut x hx hzx).not_ge hrx
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hbad.isOpen_compl 0 hzero
  refine ⟨ε, hε, fun x hx hsmall => lt_of_not_ge fun hrx => ?_⟩
  have hm : height x ∈ Metric.ball 0 ε := by simpa [Real.dist_eq] using hsmall
  exact (hball hm) ⟨x, ⟨hx, hrx⟩, rfl⟩

/-- Bilinear squared distance from the rotated complex meridian point to a
real source. The last coordinate is the signed height relative to the source. -/
@[expose] def equatorialSectionDistanceSq (t τ C S x y z : ℝ) : ℂ :=
  (((t * C : ℝ) : ℂ) - (x : ℂ)) ^ 2 +
    (((t * S : ℝ) : ℂ) * Complex.I - (y : ℂ)) ^ 2 +
    ((z : ℂ) - (τ : ℂ) * Complex.I) ^ 2

theorem equatorialSectionDistanceSq_re {t τ C S x y z : ℝ} (hCS : C ^ 2 - S ^ 2 = 1) :
    (equatorialSectionDistanceSq t τ C S x y z).re =
      t ^ 2 - τ ^ 2 - 2 * t * C * x + x ^ 2 + y ^ 2 + z ^ 2 := by
  simp only [equatorialSectionDistanceSq, pow_two, Complex.sub_re, Complex.sub_im,
    Complex.add_re, Complex.mul_re, Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im,
    Complex.I_re, Complex.I_im, mul_zero, mul_one, zero_sub, sub_zero, add_zero]
  linear_combination t ^ 2 * hCS

theorem equatorialSectionDistanceSq_im (t τ C S x y z : ℝ) :
    (equatorialSectionDistanceSq t τ C S x y z).im = -2 * (t * S * y + τ * z) := by
  simp only [equatorialSectionDistanceSq, pow_two, Complex.sub_re, Complex.sub_im,
    Complex.add_im, Complex.mul_re, Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im,
    Complex.I_re, Complex.I_im, mul_zero, mul_one, zero_mul, zero_sub, sub_zero, add_zero]
  ring

/-- In the slab of narrow real sources, the positive real part controls the
radicand on the entire complex path. -/
theorem equatorialSectionDistanceSq_re_near {t τ δ C S x y z r : ℝ}
    (hCS : C ^ 2 - S ^ 2 = 1) (hC : 1 ≤ C) (hτ : 0 ≤ τ) (hr : 0 ≤ r)
    (hrδ : r < δ) (hgap : δ ≤ t - τ) (hx : x ≤ r) :
    ((δ - r) * (1 - r / δ) - 2 * r * (C - 1)) * t ≤
      (equatorialSectionDistanceSq t τ C S x y z).re := by
  have hδ : 0 < δ := hr.trans_lt hrδ
  have hδt : δ ≤ t := by linarith
  have ht : 0 ≤ t := hδ.le.trans hδt
  have htR : 0 ≤ t - r := sub_nonneg.mpr (hrδ.le.trans hδt)
  have hsq : (t - r) ^ 2 ≤ (t - x) ^ 2 :=
    (sq_le_sq₀ htR (sub_nonneg.mpr (hx.trans (hrδ.le.trans hδt)))).mpr (by linarith)
  have hpert : 2 * t * (C - 1) * x ≤ 2 * t * (C - 1) * r :=
    mul_le_mul_of_nonneg_left hx (by positivity : 0 ≤ 2 * t * (C - 1))
  have hfrac : r ≤ r / δ * t := by
    calc
      r = r / δ * δ := by field_simp
      _ ≤ r / δ * t := mul_le_mul_of_nonneg_left hδt (div_nonneg hr hδ.le)
  have ha : δ - r ≤ t - τ - r := by linarith
  have hb : (1 - r / δ) * t ≤ t + τ - r := by linarith
  have hprod : (δ - r) * ((1 - r / δ) * t) ≤ (t - τ - r) * (t + τ - r) := by
    apply mul_le_mul ha hb
    · apply mul_nonneg _ ht
      exact sub_nonneg.mpr ((div_le_iff₀ hδ).2 (by simpa using hrδ.le))
    · linarith
  rw [equatorialSectionDistanceSq_re hCS]
  nlinarith only [hprod, hsq, hpert, sq_nonneg y, sq_nonneg z]

/-- Away from the equator at large imaginary height, the imaginary part
itself controls the radicand, even if its real part is negative. -/
theorem equatorialSectionDistanceSq_abs_im_far {t τ ε C S x y z : ℝ}
    (ht : 0 ≤ t) (hτ : 0 ≤ τ) (hε : 0 ≤ ε) (htτ : t ≤ 2 * τ)
    (hz : ε ≤ |z|) (hpert : |S * y| ≤ ε / 4) :
    τ * ε ≤ |(equatorialSectionDistanceSq t τ C S x y z).im| := by
  rw [equatorialSectionDistanceSq_im, abs_mul, abs_neg, abs_of_nonneg (by norm_num : 0 ≤ (2 : ℝ))]
  have htri : |τ * z| ≤ |t * S * y + τ * z| + |t * S * y| := by
    simpa [abs_neg] using abs_add_le (t * S * y + τ * z) (-(t * S * y))
  have hzτ : τ * ε ≤ |τ * z| := by
    rw [abs_mul, abs_of_nonneg hτ]
    exact mul_le_mul_of_nonneg_left hz hτ
  have htS : |t * S * y| ≤ τ * ε / 2 := by
    rw [mul_assoc, abs_mul, abs_of_nonneg ht]
    calc
      t * |S * y| ≤ t * (ε / 4) := mul_le_mul_of_nonneg_left hpert ht
      _ ≤ τ * ε / 2 := by
        have h := mul_le_mul_of_nonneg_right htτ (div_nonneg hε (by norm_num : 0 ≤ (4 : ℝ)))
        linarith
  linarith

/-- For small imaginary height relative to the transverse coordinate, the
quadratic transverse term dominates the linear source term. -/
theorem equatorialSectionDistanceSq_re_low {t τ C S x y z R : ℝ}
    (hCS : C ^ 2 - S ^ 2 = 1) (hC : 0 ≤ C) (hτ : 0 ≤ τ)
    (htτ : τ ≤ t / 2) (htR : 4 * C * R ≤ t) (hx : x ≤ R) :
    t ^ 2 / 4 ≤ (equatorialSectionDistanceSq t τ C S x y z).re := by
  have ht : 0 ≤ t := by linarith
  have hsq : τ ^ 2 ≤ (t / 2) ^ 2 := (sq_le_sq₀ hτ (by linarith)).mpr htτ
  have hlin := mul_le_mul_of_nonneg_left hx (show 0 ≤ 2 * t * C by positivity)
  have hlin' := mul_le_mul_of_nonneg_right htR ht
  rw [equatorialSectionDistanceSq_re hCS]
  nlinarith only [hsq, hlin, hlin', sq_nonneg x, sq_nonneg y, sq_nonneg z]

/-- The root grows at most like the square root of the bounds on the negative
real part and imaginary part of its radicand, on either sheet. -/
theorem equatorialSection_root_im_sq_le {q w : ℂ} {M N : ℝ}
    (hw : w ^ 2 = q) (hM : 0 ≤ M) (hre : -M ≤ q.re) (him : |q.im| ≤ N) :
    w.im ^ 2 ≤ M + N / 2 := by
  have hnorm : ‖q‖ = ‖w‖ ^ 2 := by rw [← hw, norm_pow]
  have hsq : ‖w‖ ^ 2 = w.re ^ 2 + w.im ^ 2 := by
    rw [Complex.sq_norm, Complex.normSq_apply]
    ring
  have hq : q.re = w.re ^ 2 - w.im ^ 2 := by
    rw [← hw, pow_two, Complex.mul_re]
    ring
  have habs : |q.re| ≤ q.re + 2 * M := abs_le.2 (by constructor <;> linarith)
  have h := Complex.norm_le_abs_re_add_abs_im q
  linarith only [h, hnorm, hsq, hq, habs, him]

/-- Either a real-part separation or an imaginary-part separation gives a
lower bound on the squared root modulus. -/
theorem equatorialSection_root_norm_sq_lower {q w : ℂ} {c : ℝ}
    (hw : w ^ 2 = q) (hsep : c ≤ q.re ∨ c ≤ |q.im|) : c ≤ ‖w‖ ^ 2 := by
  have hnorm : ‖q‖ = ‖w‖ ^ 2 := by rw [← hw, norm_pow]
  rw [← hnorm]
  rcases hsep with hr | hi
  · exact hr.trans ((le_abs_self _).trans (Complex.abs_re_le_norm _))
  · exact hi.trans (Complex.abs_im_le_norm _)

/-- Explicit square-root exponential bound for the continued scalar
Green kernel. -/
theorem equatorialSection_kernel_le {q w : ℂ} {M N : ℝ}
    (hw : w ^ 2 = q) (hM : 0 ≤ M) (hre : -M ≤ q.re) (him : |q.im| ≤ N) (k : ℝ) :
    ‖Complex.exp (((k : ℂ) * w) * Complex.I) / w‖ ≤
      Real.exp (|k| * Real.sqrt (M + N / 2)) / ‖w‖ := by
  have hN : 0 ≤ N := (abs_nonneg _).trans him
  have hsum : 0 ≤ M + N / 2 := by positivity
  have hroot : |w.im| ≤ Real.sqrt (M + N / 2) := by
    apply (sq_le_sq₀ (abs_nonneg _) (Real.sqrt_nonneg _)).mp
    rw [sq_abs, Real.sq_sqrt hsum]
    exact equatorialSection_root_im_sq_le hw hM hre him
  rw [norm_div, Complex.norm_exp_mul_I]
  simp only [Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im, zero_mul, add_zero]
  apply div_le_div_of_nonneg_right _ (norm_nonneg _)
  apply Real.exp_le_exp.mpr
  exact (neg_le_abs _).trans (by rw [abs_mul]; gcongr)

/-- The exact minimizer of the rationalized gap satisfies the stationarity
relation; the remaining factor is nonnegative on the positive half-line. -/
theorem equatorialSection_gap_factor {A B s q : ℝ} (hs : 0 < s) (hq : 0 < q)
    (hcrit : A - B / 2 = B / 4 * q ^ 2 - 3 * B / (4 * q ^ 2)) :
    B / 4 * s + (A - B / 2) / s + B / (4 * s ^ 3) -
        (B / 2 * (q - 1 / q ^ 3)) =
      B / 4 * (s - q) ^ 2 * (s ^ 2 + 2 * s / q ^ 3 + 1 / q ^ 2) / s ^ 3 := by
  rw [hcrit]
  field_simp
  ring

/-- The parameter `s = sqrt (1 + h²) + h` rationalizes the meridian gap
for the outer profile `A - B μ²`. -/
theorem equatorialSection_gap_rationalize (A B h : ℝ) (hh : 0 ≤ h) :
    let s := Real.sqrt (1 + h ^ 2) + h
    (A + B * h ^ 2) / s = B / 4 * s + (A - B / 2) / s + B / (4 * s ^ 3) := by
  let s := Real.sqrt (1 + h ^ 2) + h
  change (A + B * h ^ 2) / s = B / 4 * s + (A - B / 2) / s + B / (4 * s ^ 3)
  have hrad : 0 < 1 + h ^ 2 := by positivity
  have hs : 0 < s := add_pos_of_pos_of_nonneg (Real.sqrt_pos.2 hrad) hh
  have hprod : s * (s - 2 * h) = 1 := by
    dsimp only [s]
    nlinarith only [Real.sq_sqrt hrad.le]
  have hh' : h = (s - 1 / s) / 2 := by
    field_simp
    linarith only [hprod]
  rw [hh']
  field_simp
  ring

/-- The stationary parameter computed by radicals is positive and satisfies
the exact relation used by the minimum factorization. -/
theorem equatorialSection_gap_critical {A B : ℝ} (hB : 0 < B) (hAB : B < A) :
    let ℓ := 4 * A / B - 2
    let q := Real.sqrt ((ℓ + Real.sqrt (ℓ ^ 2 + 12)) / 2)
    1 < q ∧ A - B / 2 = B / 4 * q ^ 2 - 3 * B / (4 * q ^ 2) := by
  let ℓ := 4 * A / B - 2
  let D := Real.sqrt (ℓ ^ 2 + 12)
  let u := (ℓ + D) / 2
  let q := Real.sqrt u
  change 1 < q ∧ A - B / 2 = B / 4 * q ^ 2 - 3 * B / (4 * q ^ 2)
  have hℓ : 2 < ℓ := by
    have hm : (4 : ℝ) < 4 * A / B := (lt_div_iff₀ hB).2 (by linarith)
    dsimp only [ℓ]
    linarith
  have hD : 0 ≤ D := Real.sqrt_nonneg _
  have hu : 1 < u := by dsimp only [u]; linarith
  have hq : 0 < q := Real.sqrt_pos.2 (by linarith)
  have hq₂ : q ^ 2 = u := Real.sq_sqrt (by linarith)
  have hD₂ : D ^ 2 = ℓ ^ 2 + 12 := Real.sq_sqrt (by positivity)
  have heq : u ^ 2 - ℓ * u = 3 := by
    dsimp only [u]
    nlinarith only [hD₂]
  have hdiv : ℓ = u - 3 / u := by
    field_simp
    nlinarith only [heq]
  refine ⟨(sq_lt_sq₀ zero_le_one hq.le).mp (by rw [hq₂]; simpa using hu), ?_⟩
  rw [hq₂]
  calc
    A - B / 2 = B / 4 * ℓ := by unfold ℓ; field_simp; ring
    _ = B / 4 * (u - 3 / u) := by rw [hdiv]
    _ = _ := by field_simp

/-- The exact minimum of the meridional gap for the quadratic outer
profile is attained at a nonnegative imaginary latitude. -/
theorem equatorialSection_gap_minimum {A B : ℝ} (hB : 0 < B) (hAB : B < A) :
    let ℓ := 4 * A / B - 2
    let q := Real.sqrt ((ℓ + Real.sqrt (ℓ ^ 2 + 12)) / 2)
    IsLeast ((fun h : ℝ => (A + B * h ^ 2) / (Real.sqrt (1 + h ^ 2) + h)) '' Set.Ici 0)
      (B / 2 * (q - 1 / q ^ 3)) := by
  let ℓ := 4 * A / B - 2
  let q := Real.sqrt ((ℓ + Real.sqrt (ℓ ^ 2 + 12)) / 2)
  change IsLeast ((fun h : ℝ => (A + B * h ^ 2) / (Real.sqrt (1 + h ^ 2) + h)) '' Set.Ici 0)
    (B / 2 * (q - 1 / q ^ 3))
  have hcrit := equatorialSection_gap_critical hB hAB
  change 1 < q ∧ A - B / 2 = B / 4 * q ^ 2 - 3 * B / (4 * q ^ 2) at hcrit
  have hq : 0 < q := zero_lt_one.trans hcrit.1
  constructor
  · let h := (q - 1 / q) / 2
    have hh : 0 ≤ h := by
      have hq' : 1 / q ≤ q := (div_le_iff₀ hq).2 (by nlinarith [hcrit.1])
      dsimp only [h]
      linarith
    have hsqrt : Real.sqrt (1 + h ^ 2) = (q + 1 / q) / 2 := by
      apply (Real.sqrt_eq_iff_eq_sq (by positivity) (by positivity)).2
      dsimp only [h]
      field_simp
      ring
    have hs : Real.sqrt (1 + h ^ 2) + h = q := by
      rw [hsqrt]
      dsimp only [h]
      ring
    refine ⟨h, hh, ?_⟩
    have hr := equatorialSection_gap_rationalize A B h hh
    dsimp only at hr
    rw [hs] at hr
    change (A + B * h ^ 2) / (Real.sqrt (1 + h ^ 2) + h) = _
    rw [hs, hr]
    apply sub_eq_zero.mp
    simpa using equatorialSection_gap_factor hq hq hcrit.2
  · rintro _ ⟨h, hh, rfl⟩
    have h₀ : 0 ≤ h := hh
    let s := Real.sqrt (1 + h ^ 2) + h
    have hs : 0 < s := add_pos_of_pos_of_nonneg (Real.sqrt_pos.2 (by positivity)) h₀
    have hr := equatorialSection_gap_rationalize A B h h₀
    change (A + B * h ^ 2) / s = B / 4 * s + (A - B / 2) / s + B / (4 * s ^ 3) at hr
    change B / 2 * (q - 1 / q ^ 3) ≤ (A + B * h ^ 2) / s
    rw [hr]
    apply sub_nonneg.mp
    rw [equatorialSection_gap_factor hs hq hcrit.2]
    positivity

/-- The quartic meridian has transverse clearance strictly greater than
two throughout its escaping branch. -/
theorem equatorialSection_quartic_gap_gt_two {h : ℝ} (h₀ : 0 ≤ h) (h₁ : h < 1) :
    2 < Real.sqrt ((4 + h ^ 2) * (2 - h ^ 2) / (1 - h ^ 2)) - h := by
  have hd : 0 < 1 - h ^ 2 :=
    sub_pos.mpr (by simpa using (sq_lt_sq₀ h₀ zero_le_one).mpr h₁)
  have hfactor :
      (4 + h ^ 2) * (2 - h ^ 2) - (2 + h) ^ 2 * (1 - h ^ 2) =
        (2 - h) ^ 2 + 4 * h ^ 3 := by ring
  have hpos : 0 < (2 - h) ^ 2 + 4 * h ^ 3 := by
    have hn : 0 < 2 - h := by linarith
    exact add_pos_of_pos_of_nonneg (sq_pos_of_pos hn) (by positivity)
  have hsq : (2 + h) ^ 2 < (4 + h ^ 2) * (2 - h ^ 2) / (1 - h ^ 2) :=
    (lt_div_iff₀ hd).2 (by linarith only [hfactor, hpos])
  exact lt_sub_iff_add_lt.mpr (Real.lt_sqrt_of_sq_lt hsq)

/-- The same quartic meridian has uniform transverse clearance greater than
thirteen fifths. The proof uses exact rational polynomial bounds. -/
theorem equatorialSection_quartic_gap_gt_thirteen_fifths {h : ℝ} (h₀ : 0 ≤ h)
    (h₁ : h < 1) :
    13 / 5 < Real.sqrt ((4 + h ^ 2) * (2 - h ^ 2) / (1 - h ^ 2)) - h := by
  let P (b : ℝ) := (4 + h ^ 2) * (2 - h ^ 2) - (1 - h ^ 2) * (b + h) ^ 2
  have hbase : 59 / 100 ≤ P (5 / 2) := by
    have hfactor : 4 * P (5 / 2) = (h - 2 / 5) ^ 2 * (20 * h + 29) + 59 / 25 := by
      unfold P
      ring
    have hnonneg : 0 ≤ (h - 2 / 5) ^ 2 * (20 * h + 29) :=
      mul_nonneg (sq_nonneg _) (by positivity)
    linarith only [hfactor, hnonneg]
  have hcost : (1 - h ^ 2) * (51 / 100 + h / 5) ≤ 53 / 100 := by
    have hnonneg : 0 ≤ h ^ 2 * (1 / 100 + h / 5) := by positivity
    nlinarith only [hnonneg, sq_nonneg (h - 1 / 5)]
  have hdiff : P (5 / 2) - P (13 / 5) = (1 - h ^ 2) * (51 / 100 + h / 5) := by
    unfold P
    ring
  have hP : 0 < P (13 / 5) := by linarith only [hbase, hcost, hdiff]
  have hd : 0 < 1 - h ^ 2 :=
    sub_pos.mpr (by simpa using (sq_lt_sq₀ h₀ zero_le_one).mpr h₁)
  have hsq : (13 / 5 + h) ^ 2 < (4 + h ^ 2) * (2 - h ^ 2) / (1 - h ^ 2) := by
    apply (lt_div_iff₀ hd).2
    rw [mul_comm]
    exact sub_pos.mp hP
  exact lt_sub_iff_add_lt.mpr (Real.lt_sqrt_of_sq_lt hsq)

end InverseScattering
