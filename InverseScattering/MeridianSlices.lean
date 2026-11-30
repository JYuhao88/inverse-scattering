module

public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Order.IntermediateValue
public import Mathlib.Analysis.Complex.Basic
import Mathlib.Topology.Instances.Rat

/-! # Rational slices of a meridian patch

A nontrivial preconnected meridian patch meets a rational radius or height.
This converts countably many residual slice exclusions into exclusion of
matching boundaries that carry such a patch.
-/

public section

open Filter Set Topology

set_option autoImplicit false

namespace InverseScattering

/-- A continuous coordinate that differs at two points of a preconnected
patch attains an intermediate rational value on that patch. -/
theorem exists_rat_value_on_preconnected {X : Type*} [TopologicalSpace X]
    {s : Set X} {f : X → ℝ} (hconn : IsPreconnected s) (hf : ContinuousOn f s)
    {x y : X} (hx : x ∈ s) (hy : y ∈ s) (hneq : f x ≠ f y) :
    ∃ z ∈ s, ∃ q : ℚ, f z = (q : ℝ) := by
  have hit {a b : X} (ha : a ∈ s) (hb : b ∈ s) (hab : f a < f b) :
      ∃ z ∈ s, ∃ q : ℚ, f z = (q : ℝ) := by
    obtain ⟨q, haq, hqb⟩ := exists_rat_btwn hab
    obtain ⟨z, hz, hzq⟩ := hconn.intermediate_value ha hb hf ⟨haq.le, hqb.le⟩
    exact ⟨z, hz, q, hzq⟩
  rcases lt_or_gt_of_ne hneq with hxy | hyx
  · exact hit hx hy hxy
  · exact hit hy hx hyx

/-- Two distinct points in a preconnected meridian patch force a rational
radius or a rational height somewhere on the patch. -/
theorem meridianPatch_hits_rational_slice {s : Set (ℝ × ℝ)}
    (hconn : IsPreconnected s) {x y : ℝ × ℝ} (hx : x ∈ s) (hy : y ∈ s) (hxy : x ≠ y) :
    ∃ z ∈ s, ∃ q : ℚ, z.1 = (q : ℝ) ∨ z.2 = (q : ℝ) := by
  by_cases hfst : x.1 = y.1
  · have hsnd : x.2 ≠ y.2 := fun h => hxy (Prod.ext hfst h)
    obtain ⟨z, hz, q, hq⟩ :=
      exists_rat_value_on_preconnected hconn continuous_snd.continuousOn hx hy hsnd
    exact ⟨z, hz, q, Or.inr hq⟩
  · obtain ⟨z, hz, q, hq⟩ :=
      exists_rat_value_on_preconnected hconn continuous_fst.continuousOn hx hy hfst
    exact ⟨z, hz, q, Or.inl hq⟩

/-- The joint zeros of the two fields in the exterior where the probe is
nonzero. The exterior may be restricted to the upper half-meridian. -/
@[expose] def meridianProbedJointZeros {A : Type*}
    (exterior : A → Set (ℝ × ℝ)) (evenField oddField probe : A → (ℝ × ℝ) → ℂ)
    (a : A) : Set (ℝ × ℝ) :=
  {x | x ∈ exterior a ∧ evenField a x = 0 ∧ oddField a x = 0 ∧ probe a x ≠ 0}

/-- If each rational radius and height generically avoids a probed joint zero,
then generically the probed joint zero set contains no nontrivial
preconnected patch. -/
theorem eventually_residual_probedJointZeroPatch_subsingleton
    {A : Type*} [TopologicalSpace A]
    (exterior : A → Set (ℝ × ℝ)) (evenField oddField probe : A → (ℝ × ℝ) → ℂ)
    (hRadius : ∀ q : ℚ, ∀ᶠ a in residual A,
      Disjoint (meridianProbedJointZeros exterior evenField oddField probe a)
        {x | x.1 = (q : ℝ)})
    (hHeight : ∀ q : ℚ, ∀ᶠ a in residual A,
      Disjoint (meridianProbedJointZeros exterior evenField oddField probe a)
        {x | x.2 = (q : ℝ)}) :
    ∀ᶠ a in residual A, ∀ s : Set (ℝ × ℝ), IsPreconnected s →
      s ⊆ meridianProbedJointZeros exterior evenField oddField probe a → s.Subsingleton := by
  filter_upwards [eventually_countable_forall.mpr hRadius,
    eventually_countable_forall.mpr hHeight] with a hR hH
  intro s hconn hsub x hx y hy
  by_contra hxy
  obtain ⟨z, hz, q, hq | hq⟩ := meridianPatch_hits_rational_slice hconn hx hy hxy
  · exact Set.disjoint_left.mp (hR q) (hsub hz) hq
  · exact Set.disjoint_left.mp (hH q) (hsub hz) hq

/-- A residual exclusion of joint zeros on rational slices rules out every
matching candidate whose meridian boundary contains a nontrivial
preconnected exterior patch on which the probe is nonzero. The two
standing-wave Dirichlet conditions are supplied separately. -/
theorem eventually_residual_no_match_of_meridian_slices
    {A B : Type*} [TopologicalSpace A]
    (exterior : A → Set (ℝ × ℝ)) (boundary : A → B → Set (ℝ × ℝ))
    (evenField oddField probe : A → (ℝ × ℝ) → ℂ) (isMatch : A → B → Prop)
    (hRadius : ∀ q : ℚ, ∀ᶠ a in residual A,
      Disjoint (meridianProbedJointZeros exterior evenField oddField probe a)
        {x | x.1 = (q : ℝ)})
    (hHeight : ∀ q : ℚ, ∀ᶠ a in residual A,
      Disjoint (meridianProbedJointZeros exterior evenField oddField probe a)
        {x | x.2 = (q : ℝ)})
    (hzero : ∀ a b, isMatch a b → ∀ x ∈ boundary a b,
      evenField a x = 0 ∧ oddField a x = 0)
    (hpatch : ∀ᶠ a in residual A, ∀ b, isMatch a b →
      ∃ s : Set (ℝ × ℝ), IsPreconnected s ∧ ¬ s.Subsingleton ∧
        s ⊆ boundary a b ∩ exterior a ∧ ∀ x ∈ s, probe a x ≠ 0) :
    ∀ᶠ a in residual A, ∀ b, ¬ isMatch a b := by
  filter_upwards [eventually_residual_probedJointZeroPatch_subsingleton exterior evenField
    oddField probe hRadius hHeight, hpatch] with a ha hpatchA
  intro b hb
  obtain ⟨s, hconn, hnontrivial, hsub, hprobe⟩ := hpatchA b hb
  refine hnontrivial (ha s hconn ?_)
  intro x hx
  obtain ⟨hxBoundary, hxExterior⟩ := hsub hx
  obtain ⟨hEven, hOdd⟩ := hzero a b hb x hxBoundary
  exact ⟨hxExterior, hEven, hOdd, hprobe x hx⟩

end InverseScattering
