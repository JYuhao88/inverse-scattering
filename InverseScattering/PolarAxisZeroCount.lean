module

public import Mathlib.Analysis.Calculus.IteratedDeriv.Defs
public import Mathlib.Analysis.Calculus.LocalExtr.Rolle
import Mathlib.Data.Fin.SuccPred

/-! # Real-axis root counts by repeated Rolle -/

public section

open Set

set_option autoImplicit false

namespace InverseScattering

/-- Between successive ordered roots a real derivative has ordered roots
of its own, all in the same open interval. -/
theorem exists_ordered_deriv_zeros_of_ordered_zeros {n : ℕ} {a b : ℝ} {f : ℝ → ℝ}
    (hcont : ContinuousOn f (Ioo a b)) (x : Fin (n + 1) → ℝ) (hx : StrictMono x)
    (hxI : ∀ i, x i ∈ Ioo a b) (hxzero : ∀ i, f (x i) = 0) :
    ∃ y : Fin n → ℝ, StrictMono y ∧ (∀ i, y i ∈ Ioo a b) ∧
      ∀ i, deriv f (y i) = 0 := by
  have hbetween (i : Fin n) : ∃ t ∈ Ioo (x i.castSucc) (x i.succ), deriv f t = 0 := by
    have hsub : Icc (x i.castSucc) (x i.succ) ⊆ Ioo a b := fun _ ht =>
      ⟨(hxI i.castSucc).1.trans_le ht.1, ht.2.trans_lt (hxI i.succ).2⟩
    have hij : i.castSucc < i.succ := Fin.castSucc_lt_succ
    exact exists_deriv_eq_zero (hx hij) (hcont.mono hsub)
      ((hxzero i.castSucc).trans (hxzero i.succ).symm)
  choose y hy hyzero using hbetween
  refine ⟨y, ?_, ?_, hyzero⟩
  · intro i j hij
    exact (((hy i).2.trans_le (hx.monotone (Fin.succ_le_castSucc_iff.mpr hij))).trans (hy j).1)
  · intro i
    exact ⟨(hxI i.castSucc).1.trans (hy i).1, (hy i).2.trans (hxI i.succ).2⟩

/-- Repeated Rolle gives a zero of the `m`-th derivative from `m+1`
strictly ordered zeros, using continuity of the lower derivatives. -/
theorem exists_iteratedDeriv_zero_of_ordered_zeros {m : ℕ} {a b : ℝ} {f : ℝ → ℝ}
    (hcont : ∀ j < m, ContinuousOn (iteratedDeriv j f) (Ioo a b))
    (x : Fin (m + 1) → ℝ) (hx : StrictMono x) (hxI : ∀ i, x i ∈ Ioo a b)
    (hxzero : ∀ i, f (x i) = 0) : ∃ t ∈ Ioo a b, iteratedDeriv m f t = 0 := by
  induction m generalizing f with
  | zero => exact ⟨x 0, hxI 0, by simpa using hxzero 0⟩
  | succ m ih =>
    have hc : ContinuousOn f (Ioo a b) := by simpa using hcont 0 (Nat.zero_lt_succ m)
    obtain ⟨y, hy, hyI, hyzero⟩ := exists_ordered_deriv_zeros_of_ordered_zeros hc x hx hxI hxzero
    have hcd (j : ℕ) (hj : j < m) : ContinuousOn (iteratedDeriv j (deriv f)) (Ioo a b) := by
      simpa only [iteratedDeriv_succ'] using hcont (j + 1) (Nat.succ_lt_succ hj)
    obtain ⟨t, ht, hzero⟩ := ih hcd y hy hyI hyzero
    exact ⟨t, ht, by simpa only [iteratedDeriv_succ'] using hzero⟩

/-- If the `m`-th derivative of a real `C^m` function has no zero on an open
interval, there cannot be `m+1` distinct ordered roots there. -/
theorem not_exists_ordered_zeros_of_iteratedDeriv_ne_zero {m : ℕ} {a b : ℝ} {f : ℝ → ℝ}
    (hf : ContDiffOn ℝ m f (Ioo a b))
    (hnz : ∀ t ∈ Ioo a b, iteratedDeriv m f t ≠ 0) :
    ¬ ∃ x : Fin (m + 1) → ℝ, StrictMono x ∧ (∀ i, x i ∈ Ioo a b) ∧
      ∀ i, f (x i) = 0 := by
  rintro ⟨x, hx, hxI, hxzero⟩
  have hcont (j : ℕ) (hj : j < m) : ContinuousOn (iteratedDeriv j f) (Ioo a b) := by
    refine (hf.continuousOn_iteratedDerivWithin (m := j) ?_ isOpen_Ioo.uniqueDiffOn).congr ?_
    · exact_mod_cast hj.le
    · exact (iteratedDerivWithin_of_isOpen isOpen_Ioo).symm
  obtain ⟨t, ht, hzero⟩ := exists_iteratedDeriv_zero_of_ordered_zeros hcont x hx hxI hxzero
  exact hnz t ht hzero

/-- A single strict derivative sign on the full open interval is enough for
the root count, for either sign. -/
theorem not_exists_ordered_zeros_of_iteratedDeriv_strict_sign
    {m : ℕ} {a b : ℝ} {f : ℝ → ℝ} (hf : ContDiffOn ℝ m f (Ioo a b))
    (hsign : (∀ t ∈ Ioo a b, 0 < iteratedDeriv m f t) ∨
      (∀ t ∈ Ioo a b, iteratedDeriv m f t < 0)) :
    ¬ ∃ x : Fin (m + 1) → ℝ, StrictMono x ∧ (∀ i, x i ∈ Ioo a b) ∧
      ∀ i, f (x i) = 0 := by
  apply not_exists_ordered_zeros_of_iteratedDeriv_ne_zero hf
  intro t ht
  exact hsign.elim (fun h => (h t ht).ne') (fun h => (h t ht).ne)

end InverseScattering
