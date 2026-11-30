module

public import Mathlib.Algebra.Module.Prod
public import Mathlib.Analysis.Real.Sqrt
public import Mathlib.MeasureTheory.Measure.Lebesgue.VolumeOfBalls
public import Mathlib.MeasureTheory.Measure.Map
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Elementary reflected-ray geometry in a meridian plane -/

public section

open MeasureTheory Set
open scoped MeasureTheory

set_option autoImplicit false

namespace InverseScattering

/-- Two points on one outgoing line with equal transverse coordinates and
distinct axial coordinates force its direction to be purely axial. -/
theorem outgoing_transverse_eq_zero_of_common_line
    {base p q direction : ℝ × ℝ} {a b : ℝ}
    (hp : p = base + a • direction) (hq : q = base + b • direction)
    (hTransverse : p.1 = q.1) (hAxial : p.2 ≠ q.2) :
    direction.1 = 0 := by
  have hParameters : a ≠ b := by
    intro h
    apply hAxial
    rw [hp, hq, h]
  have hp₁ := congrArg Prod.fst hp
  have hq₁ := congrArg Prod.fst hq
  change p.1 = base.1 + a * direction.1 at hp₁
  change q.1 = base.1 + b * direction.1 at hq₁
  have hProduct : (a - b) * direction.1 = 0 := by
    rw [sub_mul]
    linarith only [hp₁, hq₁, hTransverse]
  exact (mul_eq_zero.mp hProduct).resolve_left (sub_ne_zero.mpr hParameters)

/-- On the branch where both tangent slopes have magnitude less than one,
opposite transverse components of the reflected momenta give opposite
signed slopes. -/
theorem slope_eq_neg_of_opposite_reflected_transverse
    {s t : ℝ} (hs : |s| < 1) (ht : |t| < 1)
    (h : 2 * s / (1 + s ^ 2) = -(2 * t / (1 + t ^ 2))) :
    s = -t := by
  have hsDen : 1 + s ^ 2 ≠ 0 := by positivity
  have htDen : 1 + t ^ 2 ≠ 0 := by positivity
  rw [← neg_div] at h
  have hCross := (div_eq_div_iff hsDen htDen).mp h
  have hProduct : (s + t) * (1 + s * t) = 0 := by
    nlinarith only [hCross]
  have hAbs : |s * t| < 1 := by
    rw [abs_mul]
    calc
      |s| * |t| ≤ 1 * |t| := mul_le_mul_of_nonneg_right hs.le (abs_nonneg _)
      _ < 1 := by simpa only [one_mul] using ht
  have hNonzero : 1 + s * t ≠ 0 := by
    have hLower := (abs_lt.mp hAbs).1
    linarith only [hLower]
  exact eq_neg_of_add_eq_zero_left ((mul_eq_zero.mp hProduct).resolve_right hNonzero)

/-- A signed optical length to a fixed axial focus gives the corresponding
paraboloid equation. The sign condition retains the original branch when
recovering the optical length from the squared equation. -/
theorem signed_optical_path_iff_paraboloid
    {r f focus length sign : ℝ} (hSign : sign ^ 2 = 1) :
    f + sign * Real.sqrt (r ^ 2 + (f - focus) ^ 2) = length ↔
      r ^ 2 = 2 * (focus - length) * f + length ^ 2 - focus ^ 2 ∧
        0 ≤ sign * (length - f) := by
  constructor
  · intro hPath
    have hDiff : length - f = sign * Real.sqrt (r ^ 2 + (f - focus) ^ 2) := by
      linarith only [hPath]
    have hSq := congrArg (fun x : ℝ => x ^ 2) hDiff
    rw [mul_pow, hSign, one_mul, Real.sq_sqrt (by positivity)] at hSq
    refine ⟨by nlinarith only [hSq], ?_⟩
    rw [hDiff, ← mul_assoc, ← pow_two, hSign, one_mul]
    exact Real.sqrt_nonneg _
  · rintro ⟨hParaboloid, hBranch⟩
    have hSq : r ^ 2 + (f - focus) ^ 2 = (sign * (length - f)) ^ 2 := by
      rw [mul_pow, hSign, one_mul]
      nlinarith only [hParaboloid]
    rw [hSq, Real.sqrt_sq hBranch, ← mul_assoc, ← pow_two, hSign, one_mul]
    ring

/-- Equality of outgoing planar area pushforwards recovers the radii of
input disks selected by a common measurable output set. The source windows
and the disk centers may differ, and the preimages may agree only almost
everywhere with the disks. -/
theorem input_disk_radii_eq_of_equal_restricted_area_pushforward
    {Y : Type*} [MeasurableSpace Y] {f g : EuclideanSpace ℝ (Fin 2) → Y}
    {windowF windowG : Set (EuclideanSpace ℝ (Fin 2))} {target : Set Y}
    {centerF centerG : EuclideanSpace ℝ (Fin 2)} {radiusF radiusG : ℝ}
    (hWindowF : MeasurableSet windowF) (hWindowG : MeasurableSet windowG)
    (hf : AEMeasurable f (volume.restrict windowF))
    (hg : AEMeasurable g (volume.restrict windowG)) (hTarget : MeasurableSet target)
    (hMap : (volume.restrict windowF).map f = (volume.restrict windowG).map g)
    (hPreF : f ⁻¹' target ∩ windowF =ᵐ[volume] Metric.ball centerF radiusF)
    (hPreG : g ⁻¹' target ∩ windowG =ᵐ[volume] Metric.ball centerG radiusG)
    (hrF : 0 ≤ radiusF) (hrG : 0 ≤ radiusG) :
    radiusF = radiusG := by
  have hMass : volume (Metric.ball centerF radiusF) = volume (Metric.ball centerG radiusG) :=
    calc
      volume (Metric.ball centerF radiusF) = volume (f ⁻¹' target ∩ windowF) :=
        (measure_congr hPreF).symm
      _ = (volume.restrict windowF).map f target := by
        rw [Measure.map_apply_of_aemeasurable hf hTarget, Measure.restrict_apply' hWindowF]
      _ = (volume.restrict windowG).map g target := by rw [hMap]
      _ = volume (g ⁻¹' target ∩ windowG) := by
        rw [Measure.map_apply_of_aemeasurable hg hTarget, Measure.restrict_apply' hWindowG]
      _ = volume (Metric.ball centerG radiusG) := measure_congr hPreG
  simp only [EuclideanSpace.volume_ball_fin_two] at hMass
  have hReal := congrArg ENNReal.toReal hMass
  simp only [ENNReal.toReal_mul, ENNReal.toReal_pow, ENNReal.toReal_ofReal hrF,
    ENNReal.toReal_ofReal hrG, ENNReal.toReal_ofReal Real.pi_pos.le] at hReal
  have hSq := mul_right_cancel₀ Real.pi_ne_zero hReal
  simpa only [abs_of_nonneg hrF, abs_of_nonneg hrG] using
    (sq_eq_sq_iff_abs_eq_abs radiusF radiusG).mp hSq

/-- For full planar area and a common output ball, no support window data
are required. -/
theorem input_disk_radii_eq_of_equal_area_pushforward
    {Y : Type*} [PseudoMetricSpace Y] [MeasurableSpace Y] [OpensMeasurableSpace Y]
    {f g : EuclideanSpace ℝ (Fin 2) → Y}
    {outputCenter : Y} {outputRadius : ℝ}
    {centerF centerG : EuclideanSpace ℝ (Fin 2)} {radiusF radiusG : ℝ}
    (hf : AEMeasurable f volume) (hg : AEMeasurable g volume) (hMap : volume.map f = volume.map g)
    (hPreF : f ⁻¹' Metric.ball outputCenter outputRadius =ᵐ[volume] Metric.ball centerF radiusF)
    (hPreG : g ⁻¹' Metric.ball outputCenter outputRadius =ᵐ[volume] Metric.ball centerG radiusG)
    (hrF : 0 ≤ radiusF) (hrG : 0 ≤ radiusG) :
    radiusF = radiusG :=
  input_disk_radii_eq_of_equal_restricted_area_pushforward
    (windowF := univ) (windowG := univ) MeasurableSet.univ MeasurableSet.univ
    (by simpa only [Measure.restrict_univ] using hf) (by simpa only [Measure.restrict_univ] using hg)
    measurableSet_ball (by simpa only [Measure.restrict_univ] using hMap)
    (by simpa only [inter_univ] using hPreF) (by simpa only [inter_univ] using hPreG) hrF hrG

end InverseScattering
