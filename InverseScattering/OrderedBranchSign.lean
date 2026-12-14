module

public import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Tactic.Linarith

/-! # One sign argument for both characteristic triangles

On the reversed triangle the unknown is minus the real part of the field.
The operator acts on ambient functions but only compares their restrictions to K.
-/

public section
set_option autoImplicit false

namespace InverseScattering

/-- A positive kernel with a strict positive supersolution preserves the source
lower bound on a compact set. No norm bound for the unweighted kernel is needed. -/
theorem orderedBranch_source_le {X : Type*} [TopologicalSpace X] {K : Set X}
    (hK : IsCompact K) {u g w : X → ℝ} (hu : ContinuousOn u K)
    (hw : ContinuousOn w K) (hwpos : ∀ x ∈ K, 0 < w x)
    (A : (X → ℝ) → X → ℝ)
    (hmono : ∀ f f' : X → ℝ, (∀ x ∈ K, f x ≤ f' x) → ∀ y ∈ K, A f y ≤ A f' y)
    (hhom : ∀ t : ℝ, ∀ y ∈ K, A (fun x => t * w x) y = t * A w y)
    (hsmall : ∀ x ∈ K, A w x < w x)
    (hg : ∀ x ∈ K, 0 ≤ g x)
    (heq : ∀ x ∈ K, g x + A u x ≤ u x) :
    ∀ x ∈ K, g x ≤ u x := by
  intro x hx
  obtain ⟨z, hz, hmin⟩ := hK.exists_isMinOn ⟨x,hx⟩
    (hu.div hw (fun y hy => (hwpos y hy).ne'))
  let t := u z / w z
  have hm : ∀ y ∈ K, t * w y ≤ u y := by
    intro y hy
    apply (le_div_iff₀ (hwpos y hy)).mp
    exact hmin hy
  have ht : 0 ≤ t := by
    by_contra! hn
    have h := hmono _ _ hm z hz
    rw [hhom t z hz] at h
    have hs := mul_lt_mul_of_neg_left (hsmall z hz) hn
    have he : t * w z = u z := div_mul_cancel₀ _ (hwpos z hz).ne'
    linarith only [hs,he,h,heq z hz,hg z hz]
  have h := hmono (fun y => (0 : ℝ) * w y) u
    (fun y hy => by
      rw [zero_mul]
      exact (mul_nonneg ht (hwpos y hy).le).trans (hm y hy)) x hx
  rw [hhom 0 x hx, zero_mul] at h
  exact (le_add_of_nonneg_right h).trans (heq x hx)

end InverseScattering
