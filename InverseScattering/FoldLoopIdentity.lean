module

public import InverseScattering.SchwarzGoursatIdentity
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Ring

/-! # The characteristic loop identity on a lifted rectangle -/

public noncomputable section

open MeasureTheory Set
open scoped Interval

set_option autoImplicit false

namespace InverseScattering

/-- A closed projected path gives equal adjoint kernel values at its two
vertical edges. The returning field minus the starting field is then a single
bottom integral. All differential assumptions are on the indicated rectangle. -/
theorem foldLoop_difference_eq_bottomIntegral
    {B By R Rs Q : ℝ → ℝ → ℂ} {b' : ℝ → ℂ} {a b L U : ℝ}
    (hab : a ≤ b) (hLU : L ≤ U)
    (hBy : ∀ s ∈ Icc a b, ∀ t ∈ Icc L U, HasDerivAt (B s) (By s t) t)
    (hBsy : ∀ s ∈ Icc a b, ∀ t ∈ Icc L U,
      HasDerivAt (fun z => By z t) (Q s t * B s t) s)
    (hRs : ∀ s ∈ Icc a b, ∀ t ∈ Icc L U,
      HasDerivAt (fun z => R z t) (Rs s t) s)
    (hRsy : ∀ s ∈ Icc a b, ∀ t ∈ Icc L U,
      HasDerivAt (Rs s) (Q s t * R s t) t)
    (hBottom : ∀ s ∈ Icc a b, HasDerivAt (fun z => B z L) (b' s) s)
    (hSides : ∀ t ∈ Icc L U, R a t = 1 ∧ R b t = 1)
    (hTop : ∀ s ∈ Icc a b, Rs s U = 0)
    (hCurrent : ContinuousOn (fun z : ℝ × ℝ =>
      Rs z.1 z.2 * By z.1 z.2 + R z.1 z.2 * (Q z.1 z.2 * B z.1 z.2))
      (Icc a b ×ˢ Icc L U))
    (hBySides : IntervalIntegrable (fun t => By b t - By a t) volume L U)
    (hBL : IntervalIntegrable (fun s => R s L * b' s) volume a b)
    (hRL : IntervalIntegrable (fun s => Rs s L * B s L) volume a b) :
    B b U - B a U = ∫ s in a..b, R s L * b' s := by
  let J := fun s t => Rs s t * By s t + R s t * (Q s t * B s t)
  have ha : a ∈ Icc a b := left_mem_Icc.mpr hab
  have hb : b ∈ Icc a b := right_mem_Icc.mpr hab
  have hL : L ∈ Icc L U := left_mem_Icc.mpr hLU
  have hx (t : ℝ) (ht : t ∈ Icc L U) :
      (∫ s in a..b, J s t) = By b t - By a t := by
    have hCont := hCurrent.comp (continuous_id.prodMk continuous_const).continuousOn
      (fun s (hs : s ∈ Icc a b) => show (s, t) ∈ Icc a b ×ˢ Icc L U from ⟨hs, ht⟩)
    have hFTC : (∫ s in a..b, J s t) = R b t * By b t - R a t * By a t := by
      apply intervalIntegral.integral_eq_sub_of_hasDerivAt _ (hCont.intervalIntegrable_of_Icc hab)
      intro s hs
      rw [uIcc_of_le hab] at hs
      exact (hRs s hs t ht).mul (hBsy s hs t ht)
    simpa [(hSides t ht).1, (hSides t ht).2] using hFTC
  have hy (s : ℝ) (hs : s ∈ Icc a b) :
      (∫ t in L..U, J s t) = -(Rs s L * B s L) := by
    have hCont := hCurrent.comp (continuous_const.prodMk continuous_id).continuousOn
      (fun t (ht : t ∈ Icc L U) => show (s,t) ∈ Icc a b ×ˢ Icc L U from ⟨hs,ht⟩)
    have hFTC : (∫ t in L..U, J s t) = Rs s U * B s U - Rs s L * B s L := by
      apply intervalIntegral.integral_eq_sub_of_hasDerivAt _ (hCont.intervalIntegrable_of_Icc hLU)
      intro t ht
      rw [uIcc_of_le hLU] at ht
      apply ((hRsy s hs t ht).mul (hBy s hs t ht)).congr_deriv
      dsimp [J]
      ring
    simpa [hTop s hs] using hFTC
  have hSwap : (∫ t in L..U, ∫ s in a..b, J s t) =
      ∫ s in a..b, ∫ t in L..U, J s t := by
    have hReverse := intervalIntegral_schwarz_rectangle_swap (g := J) hab hLU hCurrent
    simp_rw [intervalIntegral.integral_symm a b, intervalIntegral.integral_neg] at hReverse
    exact neg_injective hReverse
  have hSideFTC : (∫ t in L..U, By b t - By a t) =
      (B b U - B a U) - (B b L - B a L) := by
    apply intervalIntegral.integral_eq_sub_of_hasDerivAt _ hBySides
    intro t ht
    rw [uIcc_of_le hLU] at ht
    exact (hBy b hb t ht).sub (hBy a ha t ht)
  have hFlux : (∫ t in L..U, By b t - By a t) = -(∫ s in a..b, Rs s L * B s L) := by
    calc
      _ = ∫ t in L..U, ∫ s in a..b, J s t := by
        apply intervalIntegral.integral_congr
        intro t ht
        rw [uIcc_of_le hLU] at ht
        exact (hx t ht).symm
      _ = ∫ s in a..b, ∫ t in L..U, J s t := hSwap
      _ = ∫ s in a..b, -(Rs s L * B s L) := by
        apply intervalIntegral.integral_congr
        intro s hs
        rw [uIcc_of_le hab] at hs
        exact hy s hs
      _ = _ := intervalIntegral.integral_neg
  have hBottomFTC : (∫ s in a..b, Rs s L * B s L + R s L * b' s) =
      R b L * B b L - R a L * B a L := by
    apply intervalIntegral.integral_eq_sub_of_hasDerivAt _ (hRL.add hBL)
    intro s hs
    rw [uIcc_of_le hab] at hs
    exact (hRs s hs L hL).mul (hBottom s hs)
  rw [intervalIntegral.integral_add hRL hBL, (hSides L hL).1, (hSides L hL).2,
    one_mul, one_mul] at hBottomFTC
  calc
    _ = ((B b U - B a U) - (B b L - B a L)) + (B b L - B a L) :=
      (sub_add_cancel _ _).symm
    _ = _ := by
      rw [← hSideFTC, hFlux, ← hBottomFTC]
      abel

end InverseScattering
