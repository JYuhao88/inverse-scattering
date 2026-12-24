module

public import Mathlib.Data.Int.Basic
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-! Integer exclusions after two odd reflections. The geometric
compactness and the Fourier support argument are paper proofs. -/

public section

set_option autoImplicit false
namespace InverseScattering.TiltedPlanes

private theorem small (m : ℤ) (h : 3*m^2 ≤ 24) : -2 ≤ m ∧ m ≤ 2 := by
  constructor
  · by_contra! h'
    have : m ≤ -3 := by omega
    nlinarith
  · by_contra! h'
    have : 3 ≤ m := by omega
    nlinarith

theorem thirty (m n : ℤ) (hm : m ≠ 0) (hn : n ≠ 0) (hd : m ≠ n)
    (hs : m+n ≠ 0) (ht : 2*m+n ≠ 0) (hu : m+2*n ≠ 0) :
    7 ≤ m^2 + m*n + n^2 := by
  by_contra! h
  have hb : m^2 + m*n + n^2 ≤ 6 := by omega
  obtain ⟨ma, mb⟩ := small m (by nlinarith [sq_nonneg (m+2*n)])
  obtain ⟨na, nb⟩ := small n (by nlinarith [sq_nonneg (2*m+n)])
  interval_cases m <;> interval_cases n <;> norm_num at *

theorem fortyFive (m n : ℤ) (hm : m ≠ 0) (hn : n ≠ 0) (hd : m ≠ n)
    (hs : m+n ≠ 0) : 5 ≤ m^2+n^2 := by
  by_contra! h
  have hb : m^2+n^2 ≤ 4 := by omega
  obtain ⟨ma, mb⟩ := small m (by nlinarith [sq_nonneg n])
  obtain ⟨na, nb⟩ := small n (by nlinarith [sq_nonneg m])
  interval_cases m <;> interval_cases n <;> norm_num at *

theorem sixty (m n : ℤ) (hm : m ≠ 0) (hn : n ≠ 0) (hd : m ≠ n) :
    3 ≤ m^2 - m*n + n^2 := by
  by_contra! h
  have hb : m^2 - m*n + n^2 ≤ 2 := by omega
  obtain ⟨ma, mb⟩ := small m (by nlinarith [sq_nonneg (m-2*n)])
  obtain ⟨na, nb⟩ := small n (by nlinarith [sq_nonneg (2*m-n)])
  interval_cases m <;> interval_cases n <;> norm_num at *

end InverseScattering.TiltedPlanes
