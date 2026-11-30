module

public import Mathlib.Analysis.Complex.Basic
public import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Calculus.FDeriv.RestrictScalars
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Abel

/-! # A slice-wise Goursat integral identity on a Schwarz rectangle -/

public noncomputable section

set_option autoImplicit false

namespace InverseScattering

open MeasureTheory Set
open scoped Interval

/-- Bochner Fubini for a continuous function on a closed real rectangle.
The first integration keeps its characteristic orientation from `xₑ` to `x`. -/
theorem intervalIntegral_schwarz_rectangle_swap {g : ℝ → ℝ → ℂ} {x xₑ b y : ℝ}
    (hx : x ≤ xₑ) (hy : b ≤ y)
    (hg : ContinuousOn (Function.uncurry g) (Icc x xₑ ×ˢ Icc b y)) :
    (∫ t in b..y, ∫ s in xₑ..x, g s t) =
      ∫ s in xₑ..x, ∫ t in b..y, g s t := by
  have hi : IntegrableOn (Function.uncurry g) (Icc x xₑ ×ˢ Icc b y)
      ((volume : Measure ℝ).prod volume) :=
    hg.integrableOn_compact (isCompact_Icc.prod isCompact_Icc)
  have hProd : Integrable (Function.uncurry g)
      (((volume : Measure ℝ).restrict (Ioc x xₑ)).prod (volume.restrict (Ioc b y))) := by
    rw [Measure.prod_restrict]
    exact hi.mono_set (Set.prod_mono Ioc_subset_Icc_self Ioc_subset_Icc_self)
  have hSwap :
      (∫ s in x..xₑ, ∫ t in b..y, g s t) =
        ∫ t in b..y, ∫ s in x..xₑ, g s t := by
    simp_rw [intervalIntegral.integral_of_le hx, intervalIntegral.integral_of_le hy]
    exact integral_integral_swap hProd
  calc
    _ = -(∫ t in b..y, ∫ s in x..xₑ, g s t) := by
      simp_rw [intervalIntegral.integral_symm x xₑ, intervalIntegral.integral_neg]
    _ = -(∫ s in x..xₑ, ∫ t in b..y, g s t) := congrArg Neg.neg hSwap.symm
    _ = _ := (intervalIntegral.integral_symm x xₑ).symm

/-- Integrating the mixed derivative on a Schwarz rectangle gives the
Goursat identity in both orders of integration. Here `Fy` is the vertical
derivative, `F x (S x) = b x` is the wall value, and `φ = F xₑ` is the seed.
The assumptions are local to the single rectangle. -/
theorem schwarzGoursat_identity_of_hasDerivAt
    {F Fy Q : ℝ → ℝ → ℂ} {S : ℝ → ℝ} {b φ : ℝ → ℂ} {x xₑ y : ℝ}
    (hx : x ≤ xₑ) (hy : S x ≤ y)
    (hwall : F x (S x) = b x)
    (hseed : ∀ t ∈ Icc (S x) y, F xₑ t = φ t)
    (hF : ∀ s ∈ Icc x xₑ, ∀ t ∈ Icc (S x) y,
      HasDerivAt (F s) (Fy s t) t)
    (hxy : ∀ s ∈ Icc x xₑ, ∀ t ∈ Icc (S x) y,
      HasDerivAt (fun p => Fy p t) (Q s t * F s t) s)
    (hFy : ∀ s ∈ Icc x xₑ, ContinuousOn (Fy s) (Icc (S x) y))
    (hQF : ContinuousOn (fun p : ℝ × ℝ => Q p.1 p.2 * F p.1 p.2)
      (Icc x xₑ ×ˢ Icc (S x) y)) :
    F x y = b x + φ y - φ (S x) + (∫ t in S x..y, ∫ s in xₑ..x, Q s t * F s t) ∧
      F x y = b x + φ y - φ (S x) + (∫ s in xₑ..x, ∫ t in S x..y, Q s t * F s t) := by
  have hleft : x ∈ Icc x xₑ := ⟨le_rfl, hx⟩
  have hright : xₑ ∈ Icc x xₑ := ⟨hx, le_rfl⟩
  have hbottom : S x ∈ Icc (S x) y := ⟨le_rfl, hy⟩
  have htop : y ∈ Icc (S x) y := ⟨hy, le_rfl⟩
  have hSlice (t : ℝ) (ht : t ∈ Icc (S x) y) :
      (∫ s in xₑ..x, Q s t * F s t) = Fy x t - Fy xₑ t := by
    have hc : ContinuousOn (fun s : ℝ => Q s t * F s t) (Icc x xₑ) := by
      exact hQF.comp (continuous_id.prodMk continuous_const).continuousOn
        (fun _ hs => ⟨hs, ht⟩)
    have hi : IntervalIntegrable (fun s : ℝ => Q s t * F s t) volume xₑ x :=
      (hc.intervalIntegrable_of_Icc hx).symm
    apply intervalIntegral.integral_eq_sub_of_hasDerivAt _ hi
    intro s hs
    rw [uIcc_of_ge hx] at hs
    exact hxy s hs t ht
  have hFTC :
      (∫ t in S x..y, Fy x t - Fy xₑ t) =
        (F x y - F xₑ y) - (F x (S x) - F xₑ (S x)) := by
    apply intervalIntegral.integral_eq_sub_of_hasDerivAt _
      (((hFy x hleft).sub (hFy xₑ hright)).intervalIntegrable_of_Icc hy)
    intro t ht
    rw [uIcc_of_le hy] at ht
    exact (hF x hleft t ht).sub (hF xₑ hright t ht)
  have hEval :
      (∫ t in S x..y, ∫ s in xₑ..x, Q s t * F s t) =
        (F x y - φ y) - (b x - φ (S x)) := by
    calc
      _ = ∫ t in S x..y, Fy x t - Fy xₑ t := by
        apply intervalIntegral.integral_congr
        intro t ht
        rw [uIcc_of_le hy] at ht
        exact hSlice t ht
      _ = _ := by rw [hFTC, hwall, hseed y htop, hseed (S x) hbottom]
  have hFirst :
      F x y = b x + φ y - φ (S x) + (∫ t in S x..y, ∫ s in xₑ..x, Q s t * F s t) := by
    rw [hEval]
    abel
  refine ⟨hFirst, ?_⟩
  rw [← intervalIntegral_schwarz_rectangle_swap hx hy
    (g := fun s t => Q s t * F s t) hQF]
  exact hFirst

/-- The radial and axial coordinates of the real Schwarz slice. -/
@[expose] def schwarzComplexSlicePoint (x y : ℝ) : ℂ × ℂ :=
  x • ((1 / 2, Complex.I / 2) : ℂ × ℂ) +
    y • ((1 / 2, -Complex.I / 2) : ℂ × ℂ)

theorem schwarzComplexSlicePoint_coordinates (x y : ℝ) :
    schwarzComplexSlicePoint x y =
      ((((x + y : ℝ) : ℂ) / 2), (((x - y : ℝ) : ℂ) * Complex.I / 2)) := by
  apply Prod.ext
  · simp [schwarzComplexSlicePoint, Complex.real_smul]
    ring
  · simp [schwarzComplexSlicePoint, Complex.real_smul]
    ring

/-- The potential on the real slice after multiplying the meridional field
by the square root of its radius. -/
@[expose] def schwarzSlicePotential (k x y : ℝ) : ℂ :=
  -(k : ℂ) ^ 2 / 4 - 1 / (4 * ((x + y : ℝ) : ℂ) ^ 2)

private theorem hasDerivAt_schwarzComplexSlicePoint_x (x y : ℝ) :
    HasDerivAt (fun s => schwarzComplexSlicePoint s y)
      ((1 / 2, Complex.I / 2) : ℂ × ℂ) x := by
  unfold schwarzComplexSlicePoint
  simpa only [one_smul] using
    (((hasDerivAt_id' x).smul_const ((1 / 2, Complex.I / 2) : ℂ × ℂ)).add_const
      (y • ((1 / 2, -Complex.I / 2) : ℂ × ℂ)))

private theorem hasDerivAt_schwarzComplexSlicePoint_y (x y : ℝ) :
    HasDerivAt (schwarzComplexSlicePoint x) ((1 / 2, -Complex.I / 2) : ℂ × ℂ) y := by
  unfold schwarzComplexSlicePoint
  simpa only [one_smul] using
    (((hasDerivAt_id' y).smul_const ((1 / 2, -Complex.I / 2) : ℂ × ℂ)).const_add
      (x • ((1 / 2, Complex.I / 2) : ℂ × ℂ)))

/-- The vertical derivative of a complex meridian restricted to the
real Schwarz slice, obtained by the real chain rule. -/
theorem hasDerivAt_schwarzSlice_y {V : ℂ × ℂ → ℂ} {x y : ℝ}
    {D : (ℂ × ℂ) →L[ℂ] ℂ} (hD : HasFDerivAt V D (schwarzComplexSlicePoint x y)) :
    HasDerivAt (fun t => V (schwarzComplexSlicePoint x t))
      (D (1 / 2, -Complex.I / 2)) y :=
  (hD.restrictScalars ℝ).comp_hasDerivAt y (hasDerivAt_schwarzComplexSlicePoint_y x y)

private theorem schwarzSlice_mixedHessian
    (H : (ℂ × ℂ) →L[ℂ] ((ℂ × ℂ) →L[ℂ] ℂ))
    (hSym : H (1, 0) (0, 1) = H (0, 1) (1, 0)) :
    H (1 / 2, Complex.I / 2) (1 / 2, -Complex.I / 2) =
      (H (1, 0) (1, 0) + H (0, 1) (0, 1)) / 4 := by
  have hx : ((1 / 2, Complex.I / 2) : ℂ × ℂ) =
      (1 / 2 : ℂ) • ((1, 0) : ℂ × ℂ) + (Complex.I / 2) • ((0, 1) : ℂ × ℂ) := by
    ext <;> simp [smul_eq_mul]
  have hy : ((1 / 2, -Complex.I / 2) : ℂ × ℂ) =
      (1 / 2 : ℂ) • ((1, 0) : ℂ × ℂ) + (-Complex.I / 2) • ((0, 1) : ℂ × ℂ) := by
    ext <;> simp [smul_eq_mul]
  have hI : (Complex.I / 2) * (-Complex.I / 2) = 1 / 4 := by
    calc
      _ = -Complex.I ^ 2 / 4 := by ring
      _ = _ := by rw [Complex.I_sq]; ring
  rw [hx, hy]
  simp only [map_add, map_smul, add_apply, smul_apply,
    smul_eq_mul, hSym]
  calc
    _ = (1 / 2 : ℂ) ^ 2 * H (1, 0) (1, 0) +
          ((Complex.I / 2) * (-Complex.I / 2)) * H (0, 1) (0, 1) := by ring
    _ = _ := by rw [hI]; ring

/-- The gauged complex meridian equation yields the actual mixed derivative
`∂x(∂y F) = Q F` used in the real Goursat identity. The symmetry assumption
is the equality of the two mixed complex Hessian entries. -/
theorem hasDerivAt_schwarzSlice_mixed_of_gaugedHelmholtz
    {V : ℂ × ℂ → ℂ} {D : (ℂ × ℂ) → ((ℂ × ℂ) →L[ℂ] ℂ)}
    {H : (ℂ × ℂ) →L[ℂ] ((ℂ × ℂ) →L[ℂ] ℂ)}
    {k x y : ℝ} (hxy : x + y ≠ 0)
    (hD : HasFDerivAt D H (schwarzComplexSlicePoint x y))
    (hSym : H (1, 0) (0, 1) = H (0, 1) (1, 0))
    (hEq : H (1, 0) (1, 0) + H (0, 1) (0, 1) +
      ((k : ℂ) ^ 2 + 1 / (4 * (schwarzComplexSlicePoint x y).1 ^ 2)) *
        V (schwarzComplexSlicePoint x y) = 0) :
    HasDerivAt (fun s => D (schwarzComplexSlicePoint s y) (1 / 2, -Complex.I / 2))
      (schwarzSlicePotential k x y * V (schwarzComplexSlicePoint x y)) x := by
  have h := (hD.restrictScalars ℝ).comp_hasDerivAt x (hasDerivAt_schwarzComplexSlicePoint_x x y)
  let evalY := (ContinuousLinearMap.apply ℂ ℂ ((1 / 2, -Complex.I / 2) : ℂ × ℂ)).restrictScalars ℝ
  have ha : HasDerivAt (fun s => D (schwarzComplexSlicePoint s y) (1 / 2, -Complex.I / 2))
      (H (1 / 2, Complex.I / 2) (1 / 2, -Complex.I / 2)) x :=
    evalY.hasFDerivAt.comp_hasDerivAt x h
  have hrad := congrArg Prod.fst (schwarzComplexSlicePoint_coordinates x y)
  have hc : (((x + y : ℝ) : ℂ)) ≠ 0 := Complex.ofReal_ne_zero.mpr hxy
  have hv := eq_neg_of_add_eq_zero_left hEq
  rw [schwarzSlice_mixedHessian H hSym, hv, hrad] at ha
  convert ha using 1
  unfold schwarzSlicePotential
  field_simp [hc]
  ring

/-- The square-root radial weight cancels the first-order term in the
cylindrical equation. Here `g² = ρ`, and the two added radial terms are
the cross term and the second derivative of the weight. -/
theorem gauged_cylindricalHelmholtz_identity
    {k ρ g U Uρ Uρρ Uzz : ℂ} (hg : g ≠ 0) (hSquare : g ^ 2 = ρ)
    (hEq : Uρρ + Uzz + Uρ / ρ + k ^ 2 * U = 0) :
    (g * Uρρ + Uρ / g - U / (4 * g ^ 3)) + g * Uzz +
      (k ^ 2 + 1 / (4 * ρ ^ 2)) * (g * U) = 0 := by
  rw [← hSquare] at hEq ⊢
  calc
    _ = g * (Uρρ + Uzz + Uρ / g ^ 2 + k ^ 2 * U) := by
      field_simp [hg]
      ring
    _ = 0 := by rw [hEq, mul_zero]

end InverseScattering
