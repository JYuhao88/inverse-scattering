module

public import Mathlib.Analysis.InnerProductSpace.Continuous
import Mathlib.Analysis.Normed.Group.Constructions
import Mathlib.Topology.Compactness.Compact
import Mathlib.Tactic.FunProp

/-! # Finite negative frames lift through a dense range -/

public section

open Set
open scoped InnerProductSpace

set_option autoImplicit false

namespace InverseScattering

/-- A strictly negative finite frame for a continuous quadratic form can be
approximated by a frame lifted through any map of dense range. The compact
unit coefficient sphere supplies a neighborhood uniform over combinations. -/
theorem exists_negative_frame_through_dense_range {X Y : Type*}
    [NormedAddCommGroup X] [NormedSpace ℂ X]
    (T : Y → X) (hDense : DenseRange T) {n : ℕ}
    (q : X → ℝ) (hq : Continuous q)
    (hScale : ∀ (c : ℂ) (x : X), q (c • x) = ‖c‖ ^ 2 * q x)
    (v : Fin n → X) (hNeg : ∀ a : Fin n → ℂ, a ≠ 0 → q (∑ i, a i • v i) < 0) :
    ∃ w : Fin n → Y, ∀ a : Fin n → ℂ, a ≠ 0 → q (∑ i, a i • T (w i)) < 0 := by
  let Q : (Fin n → X) × (Fin n → ℂ) → ℝ := fun p => q (∑ i, p.2 i • p.1 i)
  let V : Set (Fin n → ℂ) := Metric.sphere 0 1
  have hQ : Continuous Q := by
    apply hq.comp
    fun_prop
  have hOpen : IsOpen (Q ⁻¹' Iio 0) := isOpen_Iio.preimage hQ
  have hInside : {v} ×ˢ V ⊆ Q ⁻¹' Iio 0 := by
    rintro ⟨v', a⟩ ⟨hv, ha⟩
    change v' = v at hv
    subst v'
    apply hNeg
    intro hz
    change a = 0 at hz
    subst a
    simp [V] at ha
  obtain ⟨U', V', hU', _, hU, hV, hProd⟩ :=
    generalized_tube_lemma isCompact_singleton (isCompact_sphere (0 : Fin n → ℂ) 1)
      hOpen hInside
  have hFrameDense : DenseRange (Pi.map (fun _ : Fin n => T)) :=
    DenseRange.piMap (fun _ => hDense)
  obtain ⟨w, hw⟩ := hFrameDense.exists_mem_open hU' ⟨v, hU (mem_singleton v)⟩
  refine ⟨w, fun a ha => ?_⟩
  let c : ℂ := (‖a‖ : ℂ)⁻¹
  let b : Fin n → ℂ := c • a
  have hnorm : ‖b‖ = 1 := by
    simp [b, c, norm_smul, norm_inv, Complex.norm_real,
      inv_mul_cancel₀ (norm_ne_zero_iff.mpr ha)]
  have hb : b ∈ V := by simpa [V, Metric.mem_sphere, dist_zero_right] using hnorm
  have htest := hProd (show (Pi.map (fun _ : Fin n => T) w, b) ∈ U' ×ˢ V' from ⟨hw, hV hb⟩)
  change q (∑ i, b i • T (w i)) < 0 at htest
  have hSum : (∑ i, b i • T (w i)) = c • (∑ i, a i • T (w i)) := by
    simp [b, Pi.smul_apply, mul_smul, Finset.smul_sum]
  rw [hSum, hScale] at htest
  by_contra! hn
  exact (not_lt.mpr (mul_nonneg (sq_nonneg ‖c‖) hn)) htest

/-- A concrete complex Hilbert-space version for the real quadratic
form of a bounded linear operator. -/
theorem exists_negative_operator_frame_through_dense_range {X Y : Type*}
    [NormedAddCommGroup X] [InnerProductSpace ℂ X]
    (T : Y → X) (hDense : DenseRange T) {n : ℕ}
    (A : X →L[ℂ] X) (v : Fin n → X)
    (hNeg : ∀ a : Fin n → ℂ, a ≠ 0 →
      (⟪A (∑ i, a i • v i), ∑ i, a i • v i⟫_ℂ).re < 0) :
    ∃ w : Fin n → Y, ∀ a : Fin n → ℂ, a ≠ 0 →
      (⟪A (∑ i, a i • T (w i)), ∑ i, a i • T (w i)⟫_ℂ).re < 0 := by
  apply exists_negative_frame_through_dense_range T hDense
    (fun x => (⟪A x, x⟫_ℂ).re) (by fun_prop) ?_ v hNeg
  intro c x
  rw [map_smul, inner_smul_left, inner_smul_right, ← mul_assoc, Complex.conj_mul']
  simp [← Complex.ofReal_pow]

end InverseScattering
