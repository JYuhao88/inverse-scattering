module

public import InverseScattering.ComplexEscape
public import Mathlib.Topology.Maps.Proper.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! # Obstruction to continuing the Green kernel along a complex ellipse -/

public section

namespace InverseScattering

/-- On the plane where the squared distance is real, the continued ellipse
meets the square-root cut exactly on one side of its focal hyperbola.
Here D = A² − B², p is the axial coordinate and l the out-of-plane one. -/
theorem ellipse_meets_slit_iff {A B D p l : ℝ}
    (hB : 0 < B) (hA : B < A) (hD : D = A ^ 2 - B ^ 2) :
    (∃ u : ℝ, 1 ≤ u ∧ D * u ^ 2 - 2 * A * p * u + B ^ 2 + p ^ 2 + l ^ 2 ≤ 0) ↔
      0 < p ∧ D * (B ^ 2 + l ^ 2) ≤ B ^ 2 * p ^ 2 := by
  have ha : 0 < A := hB.trans hA
  have hd : 0 < D := by nlinarith [sq_nonneg (A - B), mul_pos hB (sub_pos.mpr hA)]
  have identity (u : ℝ) :
      D * (D * u ^ 2 - 2 * A * p * u + B ^ 2 + p ^ 2 + l ^ 2) =
        (D * u - A * p) ^ 2 + D * (B ^ 2 + l ^ 2) - B ^ 2 * p ^ 2 := by
    rw [hD]; ring
  constructor
  · rintro ⟨u, hu, hCut⟩
    have hPos : 0 < p := by
      by_contra! hn
      have : 0 ≤ -(2 * A * p) * u :=
        mul_nonneg (neg_nonneg.mpr (mul_nonpos_of_nonneg_of_nonpos (by positivity) hn))
          (by linarith)
      nlinarith [mul_nonneg hd.le (sq_nonneg u), sq_pos_of_pos hB, sq_nonneg p, sq_nonneg l]
    have h := mul_nonpos_of_nonneg_of_nonpos hd.le hCut
    rw [identity] at h
    exact ⟨hPos, by linarith [sq_nonneg (D * u - A * p)]⟩
  · rintro ⟨hp, hLobe⟩
    have hdpp : D ≤ p ^ 2 := by
      apply le_of_mul_le_mul_left (a := B ^ 2) _ (by positivity)
      nlinarith [mul_nonneg hd.le (sq_nonneg l)]
    have hDA : D ≤ A * p := by
      by_contra! hlt
      have hOne : (A * p) ^ 2 < D ^ 2 := (sq_lt_sq₀ (mul_pos ha hp).le hd.le).mpr hlt
      have hTwo := mul_le_mul_of_nonneg_left hdpp (sq_nonneg A)
      have hThree : D ^ 2 ≤ A ^ 2 * D := by nlinarith [mul_nonneg hd.le (sq_nonneg B), hD]
      nlinarith [hTwo]
    refine ⟨A * p / D, (le_div_iff₀ hd).mpr (by simpa using hDA), ?_⟩
    apply nonpos_of_mul_nonpos_right _ hd
    rw [identity]
    have : D * (A * p / D) = A * p := by field_simp
    rw [this, sub_self, zero_pow (by decide), zero_add]
    linarith

/-- On a circular section the quadratic term disappears. Only real
sources strictly ahead of the center in the cut plane can obstruct the ray. -/
theorem circle_meets_slit_iff {A p l : ℝ} (hA : 0 < A) :
    (∃ u : ℝ, 1 ≤ u ∧ A ^ 2 + p ^ 2 + l ^ 2 - 2 * A * p * u ≤ 0) ↔ 0 < p := by
  constructor
  · rintro ⟨u, hu, h⟩
    by_contra! hp
    have : 2 * A * p * u ≤ 0 :=
      mul_nonpos_of_nonpos_of_nonneg (mul_nonpos_of_nonneg_of_nonpos (by positivity) hp)
        (by linarith)
    nlinarith [sq_pos_of_pos hA, sq_nonneg p, sq_nonneg l]
  · intro hp
    let c := (A ^ 2 + p ^ 2 + l ^ 2) / (2 * A * p)
    have hDen : 0 < 2 * A * p := by positivity
    refine ⟨c, (le_div_iff₀ hDen).mpr ?_, ?_⟩
    · nlinarith [sq_nonneg (A - p), sq_nonneg l]
    · dsimp [c]
      have he : 2 * A * p * ((A ^ 2 + p ^ 2 + l ^ 2) / (2 * A * p)) =
          A ^ 2 + p ^ 2 + l ^ 2 := by field_simp
      rw [he, sub_self]

/-- Cartesian squared distance on the meridian (A u, -i B v, 0), where
u² - v² = 1. The source coordinates are (p,h,l) in its real orthonormal frame. -/
theorem ellipse_cartesian_squaredDistance {A B u v p h l : ℝ} (huv : u ^ 2 - v ^ 2 = 1) :
    (((A * u - p : ℝ) : ℂ) ^ 2 +
      (-((B * v : ℝ) : ℂ) * Complex.I - (h : ℂ)) ^ 2 + (l : ℂ) ^ 2) =
      (⟨(A ^ 2 - B ^ 2) * u ^ 2 - 2 * A * p * u + B ^ 2 + p ^ 2 + h ^ 2 + l ^ 2,
        2 * B * h * v⟩ : ℂ) := by
  apply Complex.ext
  · simp only [pow_two, Complex.add_re, Complex.mul_re, Complex.mul_im, Complex.sub_re,
      Complex.sub_im, Complex.neg_re, Complex.neg_im, Complex.ofReal_re, Complex.ofReal_im,
      Complex.I_re, Complex.I_im]
    nlinarith [congrArg (fun t : ℝ => B ^ 2 * t) huv]
  · simp only [pow_two, Complex.add_im, Complex.mul_im, Complex.mul_re, Complex.sub_im,
      Complex.sub_re, Complex.neg_re, Complex.neg_im, Complex.ofReal_re, Complex.ofReal_im,
      Complex.I_re, Complex.I_im]
    ring

/-- With u = cosh(s), the imaginary part of the squared distance vanishes off
the source plane only at the real vertex. This criterion includes that vertex. -/
theorem ellipse_path_hits_cut_iff {A B p h l : ℝ} (hB : 0 < B) (hA : B < A) :
    (∃ u : ℝ, 1 ≤ u ∧
      (⟨(A ^ 2 - B ^ 2) * u ^ 2 - 2 * A * p * u + B ^ 2 + p ^ 2 + h ^ 2 + l ^ 2,
         2 * B * h * Real.sqrt (u ^ 2 - 1)⟩ : ℂ) ∉ Complex.slitPlane) ↔
      h = 0 ∧ 0 < p ∧ (A ^ 2 - B ^ 2) * (B ^ 2 + l ^ 2) ≤ B ^ 2 * p ^ 2 := by
  constructor
  · rintro ⟨u, hu, hCut⟩
    rw [Complex.mem_slitPlane_iff, not_or] at hCut
    obtain ⟨hNonpos, hIm⟩ := hCut
    change ¬ 0 < _ at hNonpos
    have hReal := le_of_not_gt hNonpos
    change (A ^ 2 - B ^ 2) * u ^ 2 - 2 * A * p * u + B ^ 2 + p ^ 2 + h ^ 2 + l ^ 2 ≤ 0 at hReal
    change ¬ (2 * B * h * Real.sqrt (u ^ 2 - 1) ≠ 0) at hIm
    have hPlane : h = 0 := by
      by_contra hh
      rcases hu.eq_or_lt with he | ht
      · subst u
        nlinarith [sq_nonneg (A - p), sq_pos_of_ne_zero hh, sq_nonneg l]
      · have hSqrt : 0 < Real.sqrt (u ^ 2 - 1) := Real.sqrt_pos.2 (by nlinarith)
        exact hIm (mul_ne_zero (mul_ne_zero (mul_ne_zero two_ne_zero hB.ne') hh) hSqrt.ne')
    refine ⟨hPlane, (ellipse_meets_slit_iff hB hA rfl).mp ⟨u, hu, ?_⟩⟩
    simpa [hPlane] using hReal
  · rintro ⟨rfl, hp, hLobe⟩
    obtain ⟨u, hu, hHit⟩ := (ellipse_meets_slit_iff hB hA rfl).mpr ⟨hp, hLobe⟩
    refine ⟨u, hu, ?_⟩
    simpa [Complex.mem_slitPlane_iff] using hHit

open Set Filter
open scoped Topology

/-- The parameters admitting a compact-source witness on a moving plane and
in a moving closed half-space form a closed set. -/
theorem isClosed_compactWitness_plane_halfSpace
    {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {W : Set Y} (hW : IsCompact W) {h p : X × Y → ℝ}
    (hh : Continuous h) (hp : Continuous p) :
    IsClosed {x : X | ∃ y ∈ W, h (x, y) = 0 ∧ 0 ≤ p (x, y)} := by
  let : CompactSpace W := isCompact_iff_compactSpace.mp hW
  let V : Set (X × W) := {q | h (q.1, q.2) = 0 ∧ 0 ≤ p (q.1, q.2)}
  have hIncl : Continuous (fun q : X × W => (q.1, (q.2 : Y))) :=
    continuous_fst.prodMk (continuous_subtype_val.comp continuous_snd)
  have hV : IsClosed V :=
    (isClosed_eq (hh.comp hIncl) continuous_const).inter
      (isClosed_le continuous_const (hp.comp hIncl))
  have hProjection : Prod.fst '' V = {x : X | ∃ y ∈ W, h (x, y) = 0 ∧ 0 ≤ p (x, y)} := by
    ext x
    constructor
    · rintro ⟨⟨_, y⟩, hy, rfl⟩
      exact ⟨y, y.property, hy⟩
    · rintro ⟨y, hy, hConstraints⟩
      exact ⟨(x, ⟨y, hy⟩), hConstraints, rfl⟩
  rw [← hProjection]
  exact isClosedMap_fst_of_compactSpace V hV

/-- A limit of angles with compact-source witnesses still has a witness
satisfying the limiting plane and weak half-space constraints. -/
theorem exists_compactWitness_plane_halfSpace_of_tendsto
    {X Y ι : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {W : Set Y} (hW : IsCompact W) {h p : X × Y → ℝ}
    (hh : Continuous h) (hp : Continuous p)
    {l : Filter ι} [NeBot l] {angles : ι → X} {x : X} (hLim : Tendsto angles l (𝓝 x))
    (hWitness : ∀ᶠ i in l, ∃ y ∈ W, h (angles i, y) = 0 ∧ 0 ≤ p (angles i, y)) :
    ∃ y ∈ W, h (x, y) = 0 ∧ 0 ≤ p (x, y) :=
  (isClosed_compactWitness_plane_halfSpace hW hh hp).mem_of_tendsto hLim hWitness

end InverseScattering
