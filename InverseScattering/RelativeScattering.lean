module

public import Mathlib.Analysis.Complex.Basic
public import Mathlib.LinearAlgebra.FiniteDimensional.Basic
import Mathlib.LinearAlgebra.LinearIndependent.Basic

/-! # Algebra of time reversal and common scattering data

The conjugation and reciprocity hypotheses model reversal of the incoming
and outgoing radiation channels. The finite-dimensional and regularity
hypotheses are supplied by the PDE and the far-field smoothing.
-/

public section

open Set
open scoped BigOperators

set_option autoImplicit false

namespace InverseScattering

variable {E : Type*} [AddCommGroup E] [Module ℂ E]

/-- Data on which two scattering operators coincide. -/
@[expose] def scatteringCoincidence (S₁ S₂ : Module.End ℂ E) : Submodule ℂ E :=
  LinearMap.ker (S₁ - S₂)

@[simp] theorem mem_scatteringCoincidence {S₁ S₂ : Module.End ℂ E} {x : E} :
    x ∈ scatteringCoincidence S₁ S₂ ↔ S₁ x = S₂ x :=
  sub_eq_zero

/-- Corrected time reversal of the incoming data. -/
@[expose] def timeReverseScattering (C : E →ₛₗ[starRingEnd ℂ] E)
    (S : Module.End ℂ E) : E →ₛₗ[starRingEnd ℂ] E := C.comp S

/-- Reciprocity stated as conjugation by an involution gives the outgoing
channel identity for the time-reversed incident density. -/
theorem scattering_reversal_channel
    (C : E →ₛₗ[starRingEnd ℂ] E) (S : E ≃ₗ[ℂ] E)
    (hC : Function.Involutive C) (hRecip : ∀ x, C (S (C x)) = S.symm x) (x : E) :
    S (timeReverseScattering C S.toLinearMap x) = C x := by
  have h := hRecip (C x)
  rw [hC x] at h
  change S (C (S x)) = C x
  rw [h, S.apply_symm_apply]

/-- The channel identity makes corrected time reversal itself an involution. -/
theorem timeReverseScattering_involutive
    {C : E →ₛₗ[starRingEnd ℂ] E} {S : Module.End ℂ E}
    (hC : Function.Involutive C) (hChannel : ∀ x, S (timeReverseScattering C S x) = C x) :
    Function.Involutive (timeReverseScattering C S) := by
  intro x
  change C (S (timeReverseScattering C S x)) = x
  rw [hChannel, hC]

/-- Time reversal preserves the matching data by exchanging both channels. -/
theorem timeReverseScattering_mem_coincidence
    {C : E →ₛₗ[starRingEnd ℂ] E} {S₁ S₂ : Module.End ℂ E}
    (h₁ : ∀ x, S₁ (timeReverseScattering C S₁ x) = C x)
    (h₂ : ∀ x, S₂ (timeReverseScattering C S₂ x) = C x)
    {x : E} (hx : x ∈ scatteringCoincidence S₁ S₂) :
    timeReverseScattering C S₁ x ∈ scatteringCoincidence S₁ S₂ := by
  have hEq : timeReverseScattering C S₁ x = timeReverseScattering C S₂ x :=
    congrArg C (mem_scatteringCoincidence.mp hx)
  exact mem_scatteringCoincidence.mpr ((h₁ x).trans ((h₂ x).symm.trans (congrArg S₂ hEq.symm)))

/-- The image of the matching space under ordinary scattering is its
conjugate image. This identifies the extra invariance needed for iteration. -/
theorem scatteringCoincidence_image_eq_conjugate_image
    {C : E →ₛₗ[starRingEnd ℂ] E} {S₁ S₂ : Module.End ℂ E}
    (hC : Function.Involutive C)
    (h₁ : ∀ x, S₁ (timeReverseScattering C S₁ x) = C x)
    (h₂ : ∀ x, S₂ (timeReverseScattering C S₂ x) = C x) :
    S₁ '' (scatteringCoincidence S₁ S₂ : Set E) =
      C '' (scatteringCoincidence S₁ S₂ : Set E) := by
  ext y
  constructor
  · rintro ⟨x, hx, rfl⟩
    exact ⟨timeReverseScattering C S₁ x, timeReverseScattering_mem_coincidence h₁ h₂ hx,
      hC (S₁ x)⟩
  · rintro ⟨x, hx, rfl⟩
    exact ⟨timeReverseScattering C S₁ x, timeReverseScattering_mem_coincidence h₁ h₂ hx, h₁ x⟩

/-- If the conjugated incidence is already known to match, subtract it from
the time-reversed data. A smoothing scattered correction then produces a
new regular matching density. -/
theorem timeReverseScattering_correction
    {C : E →ₛₗ[starRingEnd ℂ] E} {S₁ S₂ : Module.End ℂ E} {Regular : Submodule ℂ E}
    (h₁ : ∀ x, S₁ (timeReverseScattering C S₁ x) = C x)
    (h₂ : ∀ x, S₂ (timeReverseScattering C S₂ x) = C x)
    (hRegular : ∀ x, S₁ x - x ∈ Regular)
    (hConjRegular : ∀ x ∈ Regular, C x ∈ Regular)
    {x : E} (hx : x ∈ scatteringCoincidence S₁ S₂)
    (hCx : C x ∈ scatteringCoincidence S₁ S₂)
    (hScat : S₁ x ≠ x) (hC : Function.Involutive C) :
    let y := timeReverseScattering C S₁ x - C x
    y ∈ scatteringCoincidence S₁ S₂ ∧ y ∈ Regular ∧ y ≠ 0 := by
  dsimp only
  refine ⟨Submodule.sub_mem _ (timeReverseScattering_mem_coincidence h₁ h₂ hx) hCx, ?_, ?_⟩
  · change C (S₁ x) - C x ∈ Regular
    rw [← map_sub]
    exact hConjRegular _ (hRegular x)
  · intro hy
    exact hScat (hC.injective (sub_eq_zero.mp hy))

/-- The smooth correction of a standing datum reverses sign on the next
time reversal, because corrected reversal is an additive involution. -/
theorem timeReverseScattering_standing_correction_neg
    {C : E →ₛₗ[starRingEnd ℂ] E} {S : Module.End ℂ E}
    (hC : Function.Involutive C) (hChannel : ∀ x, S (timeReverseScattering C S x) = C x)
    (x : E) :
    timeReverseScattering C S (timeReverseScattering C S x - x) =
      -(timeReverseScattering C S x - x) := by
  rw [map_sub, timeReverseScattering_involutive hC hChannel x, neg_sub]

/-- Commuting operators preserve their coincidence space. -/
theorem scatteringCoincidence_map_mem_of_commute
    {F G : Module.End ℂ E} (hCommute : Commute F G)
    {x : E} (hx : x ∈ scatteringCoincidence F G) :
    F x ∈ scatteringCoincidence F G := by
  have hFG : F (G x) = G (F x) := congrArg (fun L : Module.End ℂ E => L x) hCommute.eq
  rw [← mem_scatteringCoincidence.mp hx] at hFG
  exact mem_scatteringCoincidence.mpr hFG

/-- Starting from equality on one datum, commutation propagates equality
and matching to every power of either operator. -/
theorem scatteringCoincidence_powers_of_commute
    {F G : Module.End ℂ E} (hCommute : Commute F G)
    {x : E} (hx : x ∈ scatteringCoincidence F G) (n : ℕ) :
    (F ^ n) x = (G ^ n) x ∧ (F ^ n) x ∈ scatteringCoincidence F G := by
  induction n with
  | zero => simpa using hx
  | succ n ih =>
    rw [pow_succ', pow_succ', Module.End.mul_apply, Module.End.mul_apply]
    exact ⟨(mem_scatteringCoincidence.mp ih.2).trans (congrArg G ih.1),
      scatteringCoincidence_map_mem_of_commute hCommute ih.2⟩

/-- A finite-dimensional coincidence space containing a commuting orbit
gives a nonzero polynomial relation supported in degrees at most its rank. -/
theorem exists_scattering_power_relation_of_commute
    {F G : Module.End ℂ E} (hCommute : Commute F G)
    [Module.Finite ℂ (scatteringCoincidence F G)]
    {x : E} (hx : x ∈ scatteringCoincidence F G) :
    let n := Module.finrank ℂ (scatteringCoincidence F G) + 1
    ∃ c : Fin n → ℂ, (∑ i, c i • (F ^ (i : ℕ)) x) = 0 ∧ ∃ i, c i ≠ 0 := by
  dsimp only
  let Y := scatteringCoincidence F G
  let v : Fin (Module.finrank ℂ Y + 1) → Y :=
    fun i => ⟨(F ^ (i : ℕ)) x, (scatteringCoincidence_powers_of_commute hCommute hx i).2⟩
  have hDep : ¬ LinearIndependent ℂ v := by
    intro h
    have hCard : Module.finrank ℂ Y + 1 ≤ Module.finrank ℂ Y := by
      simpa only [Fintype.card_fin] using h.fintype_card_le_finrank
    exact Nat.not_succ_le_self _ hCard
  obtain ⟨c, hSum, hNonzero⟩ := Fintype.not_linearIndependent_iff.mp hDep
  refine ⟨c, ?_, hNonzero⟩
  have hCoerced := congrArg Y.subtype hSum
  simp only [map_sum, map_smul, map_zero] at hCoerced
  exact hCoerced

/-- The span of the positive powers, which lies in the regular range when
the operator is smoothing. -/
@[expose] def positiveScatteringOrbitSpan (F : Module.End ℂ E) (x : E) : Submodule ℂ E :=
  Submodule.span ℂ (range fun n : ℕ => (F ^ n.succ) x)

private theorem positiveScatteringOrbitSpan_le_range (F : Module.End ℂ E) (x : E) :
    positiveScatteringOrbitSpan F x ≤ LinearMap.range F := by
  refine Submodule.span_le.mpr ?_
  rintro _ ⟨n, rfl⟩
  refine ⟨(F ^ n) x, ?_⟩
  change F ((F ^ n) x) = (F ^ (n + 1)) x
  rw [pow_succ', Module.End.mul_apply]

/-- A finite positive orbit and separation of range from kernel give a
regular correction of the incident datum in the operator kernel. -/
theorem exists_regular_correction_of_finite_positiveOrbit
    {F : Module.End ℂ E} {x : E} {Regular : Submodule ℂ E}
    [Module.Finite ℂ (positiveScatteringOrbitSpan F x)]
    (hRegular : LinearMap.range F ≤ Regular)
    (hSep : Disjoint (LinearMap.range F) (LinearMap.ker F)) :
    ∃ h ∈ positiveScatteringOrbitSpan F x, h ∈ Regular ∧ F (x - h) = 0 := by
  let W := positiveScatteringOrbitSpan F x
  have hFW : ∀ y ∈ W, F y ∈ W := by
    apply (show W ≤ W.comap F from Submodule.span_le.mpr ?_)
    rintro _ ⟨n, rfl⟩
    change F ((F ^ n.succ) x) ∈ W
    rw [← Module.End.mul_apply, ← pow_succ']
    exact Submodule.subset_span (mem_range_self n.succ)
  let L : W →ₗ[ℂ] W := F.restrict hFW
  have hInj : Function.Injective L := by
    apply (LinearMap.ker_eq_bot).mp
    refine LinearMap.ker_eq_bot'.mpr fun y hy => Subtype.ext ?_
    exact Submodule.disjoint_def.mp hSep y (positiveScatteringOrbitSpan_le_range F x y.property)
      (LinearMap.mem_ker.mpr (congrArg Subtype.val hy))
  have hStart : F x ∈ W := by
    have hOne : (F ^ (0 : ℕ).succ) x ∈ positiveScatteringOrbitSpan F x :=
      Submodule.subset_span (mem_range_self (f := fun n : ℕ => (F ^ n.succ) x) 0)
    change F x ∈ positiveScatteringOrbitSpan F x
    simpa only [Nat.succ_eq_add_one, zero_add, pow_one] using hOne
  obtain ⟨y, hy⟩ := (LinearMap.injective_iff_surjective.mp hInj) ⟨F x, hStart⟩
  refine ⟨y, y.property, hRegular (positiveScatteringOrbitSpan_le_range F x y.property), ?_⟩
  rw [map_sub, sub_eq_zero]
  exact (congrArg Subtype.val hy).symm

/-- A finite-dimensional coincidence space and commutation force a matching
datum to differ from a joint kernel datum by regular matching data. -/
theorem exists_joint_regular_correction_of_commuting_match
    {F G : Module.End ℂ E} {x : E} {Regular : Submodule ℂ E}
    (hCommute : Commute F G) [Module.Finite ℂ (scatteringCoincidence F G)]
    (hRegular : LinearMap.range F ≤ Regular)
    (hSep : Disjoint (LinearMap.range F) (LinearMap.ker F))
    (hx : x ∈ scatteringCoincidence F G) :
    ∃ h ∈ Regular, h ∈ scatteringCoincidence F G ∧ F (x - h) = 0 ∧ G (x - h) = 0 := by
  have hSpan : positiveScatteringOrbitSpan F x ≤ scatteringCoincidence F G := by
    refine Submodule.span_le.mpr ?_
    rintro _ ⟨n, rfl⟩
    exact (scatteringCoincidence_powers_of_commute hCommute hx n.succ).2
  let : Module.Finite ℂ (positiveScatteringOrbitSpan F x) :=
    Module.Finite.of_injective (Submodule.inclusion hSpan) (Submodule.inclusion_injective hSpan)
  obtain ⟨h, hOrbit, hReg, hZero⟩ :=
    exists_regular_correction_of_finite_positiveOrbit (x := x) hRegular hSep
  have hMatch := hSpan hOrbit
  have hEq := mem_scatteringCoincidence.mp (Submodule.sub_mem _ hx hMatch)
  exact ⟨h, hReg, hMatch, hZero, hEq.symm.trans hZero⟩

/-- An obstruction to cancelling the singular incident component by a
regular density excludes a commuting match. -/
theorem scattering_ne_of_commute_of_no_regular_correction
    {F G : Module.End ℂ E} {x : E} {Regular : Submodule ℂ E}
    (hCommute : Commute F G) [Module.Finite ℂ (scatteringCoincidence F G)]
    (hRegular : LinearMap.range F ≤ Regular)
    (hSep : Disjoint (LinearMap.range F) (LinearMap.ker F))
    (hObstruction : ∀ h ∈ Regular, F (x - h) ≠ 0) : F x ≠ G x := by
  intro hEq
  obtain ⟨h, hReg, _, hZero, _⟩ := exists_joint_regular_correction_of_commuting_match hCommute
    hRegular hSep (mem_scatteringCoincidence.mpr hEq)
  exact hObstruction h hReg hZero

end InverseScattering
