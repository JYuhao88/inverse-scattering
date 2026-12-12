module

public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.Tactic.LinearCombination

/-! # Translation defects on two real source columns

A rank drop can be tested at all pairs of observation points. A nonzero
minor of two directions on the first column is a separate hypothesis,
provided in the application by the real-layer exclusion.
-/

public section
set_option autoImplicit false
namespace InverseScattering

variable {𝕜 X A : Type*} [Field 𝕜]

/-- If every axis and every pairwise sum has dependent columns, then
all axes share a single null vector. In dimension three these are six
tests. Zero columns in some of the directions are allowed. -/
theorem wall_common_ratio (U V : A → X → 𝕜) (p q : A) (x y : X)
    (hp : U p x ≠ 0)
    (hd : U p x * U q y - U p y * U q x ≠ 0)
    (ha : ∀ i s t, U i s * V i t - U i t * V i s = 0)
    (hs : ∀ i j s t, (U i s + U j s) * (V i t + V j t) -
      (U i t + U j t) * (V i s + V j s) = 0) :
    ∃ c : 𝕜, ∀ i z, V i z = c * U i z := by
  let c := V p x / U p x
  let E := fun i z => V i z - c * U i z
  have sep (Z : X → 𝕜)
      (a : ∀ s t, U p s * Z t - U p t * Z s = 0)
      (b : ∀ s t, U q s * Z t - U q t * Z s = 0) (z : X) : Z z = 0 := by
    have hx : Z x = 0 := by
      apply (mul_eq_zero.mp (show (U p x * U q y - U p y * U q x) * Z x = 0 from
        by linear_combination U q x * a x y - U p x * b x y)).resolve_left hd
    have hz := a x z
    rw [hx, mul_zero, sub_zero] at hz
    exact (mul_eq_zero.mp hz).resolve_left hp
  have ep (z : X) : E p z = 0 := by
    have h0 : c * U p x = V p x := div_mul_cancel₀ _ hp
    apply (mul_eq_zero.mp (show U p x * E p z = 0 from by
      dsimp [E]
      linear_combination ha p x z - U p z * h0)).resolve_left hp
  have cross (i : A) (h : ∀ z, E i z = 0) (j : A) (s t : X) :
      U i s * E j t - U i t * E j s = 0 := by
    have a := h s
    have b := h t
    dsimp [E] at a b ⊢
    linear_combination hs i j s t - ha i s t - ha j s t + U j t * a - U j s * b
  have eq (z : X) : E q z = 0 := by
    apply sep (E q) (cross p ep q) _ z
    intro s t
    dsimp [E]
    linear_combination ha q s t
  exact ⟨c, fun i z => sub_eq_zero.mp (sep (E i) (cross p ep i) (cross q eq i) z)⟩

/-- A space of decaying solutions embeds in a chamber along with an
independent selection of incident asymptotics. -/
theorem wall_chamber_budget {G P W : Type*}
    [AddCommGroup G] [Module 𝕜 G]
    [AddCommGroup P] [Module 𝕜 P] [FiniteDimensional 𝕜 P]
    [AddCommGroup W] [Module 𝕜 W] [FiniteDimensional 𝕜 W]
    (D : G →ₗ[𝕜] W) (L : P →ₗ[𝕜] W) (hinj : Function.Injective D)
    (hsep : ∀ g p, D g + L p = 0 → p = 0) :
    FiniteDimensional 𝕜 G ∧
    Module.finrank 𝕜 G + Module.finrank 𝕜 P ≤ Module.finrank 𝕜 W := by
  have : FiniteDimensional 𝕜 G := Module.Finite.of_injective D hinj
  have hi : Function.Injective (D.coprod L) := by
    apply (injective_iff_map_eq_zero _).mpr
    rintro ⟨g, p⟩ h
    change D g + L p = 0 at h
    obtain rfl := hsep g p h
    rw [map_zero, add_zero] at h
    have hg := hinj (h.trans (map_zero D).symm)
    exact Prod.ext hg rfl
  refine ⟨inferInstance, ?_⟩
  simpa only [Module.finrank_prod] using (D.coprod L).finrank_le_finrank_of_injective hi

end InverseScattering
