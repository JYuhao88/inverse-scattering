module

public import Mathlib.Analysis.Calculus.Deriv.Basic
public import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.Tactic.Ring

/-! # Closed mixed-equation currents on characteristic rectangles -/

public noncomputable section

open MeasureTheory Set
open scoped Interval

set_option autoImplicit false

namespace InverseScattering

variable {A : Type*} [NormedCommRing A] [NormedAlgebra ℝ A]

/-- A field, its two characteristic derivatives, and the mixed equation on
the indicated closed real rectangle. -/
structure FoldMixedSolutionOn (Q U Us Ut : ℝ → ℝ → A) (a b L T : ℝ) : Prop where
  horizontal : ∀ s ∈ Icc a b, ∀ t ∈ Icc L T,
    HasDerivAt (fun z => U z t) (Us s t) s
  vertical : ∀ s ∈ Icc a b, ∀ t ∈ Icc L T,
    HasDerivAt (U s) (Ut s t) t
  horizontal_vertical : ∀ s ∈ Icc a b, ∀ t ∈ Icc L T,
    HasDerivAt (Us s) (Q s t * U s t) t
  vertical_horizontal : ∀ s ∈ Icc a b, ∀ t ∈ Icc L T,
    HasDerivAt (fun z => Ut z t) (Q s t * U s t) s

/-- The oriented derivative of the two-component profile. -/
@[expose] def foldEdgeCurrent (u v du dv : A) : A :=
  u * dv - v * du

/-- The two signed components of the current are closed for any pair of
solutions of the same mixed scalar equation. -/
theorem foldEdgeCurrent_closed
    {Q U Us Ut V Vs Vt : ℝ → ℝ → A} {a b L T s t : ℝ}
    (hU : FoldMixedSolutionOn Q U Us Ut a b L T)
    (hV : FoldMixedSolutionOn Q V Vs Vt a b L T)
    (hs : s ∈ Icc a b) (ht : t ∈ Icc L T) :
    HasDerivAt (fun z => foldEdgeCurrent (U s z) (V s z) (Us s z) (Vs s z))
      (Ut s t * Vs s t - Vt s t * Us s t) t ∧
    HasDerivAt (fun z => foldEdgeCurrent (V z t) (U z t) (Vt z t) (Ut z t))
      (Ut s t * Vs s t - Vt s t * Us s t) s := by
  constructor
  · apply (((hU.vertical s hs t ht).fun_mul (hV.horizontal_vertical s hs t ht)).fun_sub
      ((hV.vertical s hs t ht).fun_mul (hU.horizontal_vertical s hs t ht))).congr_deriv
    ring
  · apply (((hV.horizontal s hs t ht).fun_mul (hU.vertical_horizontal s hs t ht)).fun_sub
      ((hU.horizontal s hs t ht).fun_mul (hV.vertical_horizontal s hs t ht))).congr_deriv
    ring

/-- Integration of the closed current around a characteristic rectangle.
The horizontal and vertical differences use opposite signs of the Wronskian. -/
theorem foldEdgeCurrent_rectangle [CompleteSpace A]
    {Q U Us Ut V Vs Vt : ℝ → ℝ → A} {a b L T : ℝ}
    (hab : a ≤ b) (hLT : L ≤ T)
    (hU : FoldMixedSolutionOn Q U Us Ut a b L T)
    (hV : FoldMixedSolutionOn Q V Vs Vt a b L T)
    (hC : ContinuousOn (fun p : ℝ × ℝ =>
      Ut p.1 p.2 * Vs p.1 p.2 - Vt p.1 p.2 * Us p.1 p.2)
      (Icc a b ×ˢ Icc L T)) :
    (∫ s in a..b, foldEdgeCurrent (U s T) (V s T) (Us s T) (Vs s T) -
      foldEdgeCurrent (U s L) (V s L) (Us s L) (Vs s L)) =
    ∫ t in L..T, foldEdgeCurrent (V b t) (U b t) (Vt b t) (Ut b t) -
      foldEdgeCurrent (V a t) (U a t) (Vt a t) (Ut a t) := by
  let C := fun s t => Ut s t * Vs s t - Vt s t * Us s t
  have hv (s : ℝ) (hs : s ∈ Icc a b) :
      (∫ t in L..T, C s t) =
        foldEdgeCurrent (U s T) (V s T) (Us s T) (Vs s T) -
        foldEdgeCurrent (U s L) (V s L) (Us s L) (Vs s L) := by
    have hc : ContinuousOn (C s) (Icc L T) :=
      hC.comp (continuous_const.prodMk continuous_id).continuousOn
        (fun t ht => ⟨hs, ht⟩)
    apply intervalIntegral.integral_eq_sub_of_hasDerivAt _ (hc.intervalIntegrable_of_Icc hLT)
    intro t ht
    rw [uIcc_of_le hLT] at ht
    exact (foldEdgeCurrent_closed hU hV hs ht).1
  have hh (t : ℝ) (ht : t ∈ Icc L T) :
      (∫ s in a..b, C s t) =
        foldEdgeCurrent (V b t) (U b t) (Vt b t) (Ut b t) -
        foldEdgeCurrent (V a t) (U a t) (Vt a t) (Ut a t) := by
    have hc : ContinuousOn (fun s => C s t) (Icc a b) :=
      hC.comp (continuous_id.prodMk continuous_const).continuousOn
        (fun s hs => ⟨hs, ht⟩)
    apply intervalIntegral.integral_eq_sub_of_hasDerivAt _ (hc.intervalIntegrable_of_Icc hab)
    intro s hs
    rw [uIcc_of_le hab] at hs
    exact (foldEdgeCurrent_closed hU hV hs ht).2
  have hi : IntegrableOn (Function.uncurry C) (Icc a b ×ˢ Icc L T)
      ((volume : Measure ℝ).prod volume) :=
    hC.integrableOn_compact (isCompact_Icc.prod isCompact_Icc)
  have hi' : Integrable (Function.uncurry C)
      (((volume : Measure ℝ).restrict (Ioc a b)).prod (volume.restrict (Ioc L T))) := by
    rw [Measure.prod_restrict]
    exact hi.mono_set (Set.prod_mono Ioc_subset_Icc_self Ioc_subset_Icc_self)
  calc
    _ = ∫ s in a..b, ∫ t in L..T, C s t := by
      apply intervalIntegral.integral_congr
      intro s hs
      rw [uIcc_of_le hab] at hs
      exact (hv s hs).symm
    _ = ∫ t in L..T, ∫ s in a..b, C s t := by
      simp_rw [intervalIntegral.integral_of_le hab, intervalIntegral.integral_of_le hLT]
      exact integral_integral_swap hi'
    _ = _ := by
      apply intervalIntegral.integral_congr
      intro t ht
      rw [uIcc_of_le hLT] at ht
      exact hh t ht

/-- If both Dirichlet fields vanish on the sides and lower edge, their
upper horizontal profile has zero integrated current. -/
theorem foldEdgeCurrent_top_integral_eq_zero [CompleteSpace A]
    {Q U Us Ut V Vs Vt : ℝ → ℝ → A} {a b L T : ℝ}
    (hab : a ≤ b) (hLT : L ≤ T)
    (hU : FoldMixedSolutionOn Q U Us Ut a b L T)
    (hV : FoldMixedSolutionOn Q V Vs Vt a b L T)
    (hC : ContinuousOn (fun p : ℝ × ℝ =>
      Ut p.1 p.2 * Vs p.1 p.2 - Vt p.1 p.2 * Us p.1 p.2)
      (Icc a b ×ˢ Icc L T))
    (hSides : ∀ t ∈ Icc L T, U a t = 0 ∧ V a t = 0 ∧ U b t = 0 ∧ V b t = 0)
    (hBottom : ∀ s ∈ Icc a b, U s L = 0 ∧ V s L = 0) :
    (∫ s in a..b, foldEdgeCurrent (U s T) (V s T) (Us s T) (Vs s T)) = 0 := by
  have h := foldEdgeCurrent_rectangle hab hLT hU hV hC
  have hleft :
      (∫ s in a..b, foldEdgeCurrent (U s T) (V s T) (Us s T) (Vs s T) -
      foldEdgeCurrent (U s L) (V s L) (Us s L) (Vs s L)) =
      ∫ s in a..b, foldEdgeCurrent (U s T) (V s T) (Us s T) (Vs s T) := by
    apply intervalIntegral.integral_congr
    intro s hs
    rw [uIcc_of_le hab] at hs
    rcases hBottom s hs with ⟨hu, hv⟩
    simp [foldEdgeCurrent, hu, hv]
  have hright :
      (∫ t in L..T, foldEdgeCurrent (V b t) (U b t) (Vt b t) (Ut b t) -
      foldEdgeCurrent (V a t) (U a t) (Vt a t) (Ut a t)) = 0 := by
    rw [← intervalIntegral.integral_zero]
    apply intervalIntegral.integral_congr
    intro t ht
    rw [uIcc_of_le hLT] at ht
    rcases hSides t ht with ⟨hUa, hVa, hUb, hVb⟩
    simp [foldEdgeCurrent, hUa, hVa, hUb, hVb]
  rw [hleft, hright] at h
  exact h

/-- One strict orientation of an integrable real profile excludes zero
integrated current. -/
theorem foldEdgeCurrent_area_pos {u v du dv : ℝ → ℝ} {a b : ℝ}
    (hab : a < b)
    (hi : IntervalIntegrable (fun t => foldEdgeCurrent (u t) (v t) (du t) (dv t))
      volume a b)
    (hPos : ∀ t ∈ Ioo a b, 0 < foldEdgeCurrent (u t) (v t) (du t) (dv t)) :
    0 < ∫ t in a..b, foldEdgeCurrent (u t) (v t) (du t) (dv t) :=
  intervalIntegral.intervalIntegral_pos_of_pos_on hi hPos hab

/-- On a real profile chart where its first component is nonzero, the
current is the derivative of the projective ratio times the square of that
component. -/
theorem foldEdgeCurrent_hasDerivAt_ratio {u v : ℝ → ℝ} {du dv t : ℝ}
    (hu : HasDerivAt u du t) (hv : HasDerivAt v dv t) (h0 : u t ≠ 0) :
    HasDerivAt (fun y => v y / u y)
      (foldEdgeCurrent (u t) (v t) du dv / u t ^ 2) t := by
  simpa only [foldEdgeCurrent, mul_comm dv (u t)] using hv.fun_div hu h0

end InverseScattering
