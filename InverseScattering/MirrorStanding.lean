module

public import InverseScattering.HelmholtzSymmetry
public import InverseScattering.PlaneWaveEquation
public import InverseScattering.ShellMatching
public import InverseScattering.StandingModes
import Mathlib.Tactic.Ring

/-! # Standing sectors obtained from a single plane-wave total field -/

public section

open Filter Set Topology
open scoped InnerProductSpace

set_option autoImplicit false

namespace InverseScattering

/-- The even standing combination, normalized to have cosine incidence. -/
@[expose] noncomputable def mirrorEven {X : Type*} (A : X → X) (u : X → ℂ) : X → ℂ :=
  (2 : ℂ)⁻¹ • (u + u ∘ A)

/-- The odd standing combination, normalized to have sine incidence. -/
@[expose] noncomputable def mirrorOdd {X : Type*} (A : X → X) (u : X → ℂ) : X → ℂ :=
  (-Complex.I * (2 : ℂ)⁻¹) • (u - u ∘ A)

theorem mirrorEven_parity {X : Type*} (A : X → X) (hInv : Function.Involutive A)
    (u : X → ℂ) (x : X) : mirrorEven A u (A x) = mirrorEven A u x := by
  simp [mirrorEven, Function.comp_apply, hInv x, add_comm]

theorem mirrorOdd_parity {X : Type*} (A : X → X) (hInv : Function.Involutive A)
    (u : X → ℂ) (x : X) : mirrorOdd A u (A x) = -(mirrorOdd A u x) := by
  simp only [mirrorOdd, Pi.smul_apply, Pi.sub_apply, Function.comp_apply, hInv x, smul_eq_mul]
  ring

theorem mirrorEven_eqOn_zero {X : Type*} {A : X → X} {U : Set X} {u : X → ℂ}
    (hA : MapsTo A U U) (hu : EqOn u 0 U) : EqOn (mirrorEven A u) 0 U := by
  intro x hx
  have h₁ : u x = 0 := hu hx
  have h₂ : u (A x) = 0 := hu (hA hx)
  simp [mirrorEven, Function.comp_apply, h₁, h₂]

theorem mirrorOdd_eqOn_zero {X : Type*} {A : X → X} {U : Set X} {u : X → ℂ}
    (hA : MapsTo A U U) (hu : EqOn u 0 U) : EqOn (mirrorOdd A u) 0 U := by
  intro x hx
  have h₁ : u x = 0 := hu hx
  have h₂ : u (A x) = 0 := hu (hA hx)
  simp [mirrorOdd, Function.comp_apply, h₁, h₂]

theorem mirrorEven_solvesHelmholtzOn
    {k : ℝ} {U : Set Space3} {u : Space3 → ℂ}
    (A : Space3 ≃ₗᵢ[ℝ] Space3) (hSym : A ⁻¹' U = U) (hu : SolvesHelmholtzOn k u U) :
    SolvesHelmholtzOn k (mirrorEven A u) U := by
  have hComp := hu.comp_isometry A
  rw [hSym] at hComp
  exact (hu.add hComp).smul (2 : ℂ)⁻¹

theorem mirrorOdd_solvesHelmholtzOn
    {k : ℝ} {U : Set Space3} {u : Space3 → ℂ}
    (A : Space3 ≃ₗᵢ[ℝ] Space3) (hSym : A ⁻¹' U = U) (hu : SolvesHelmholtzOn k u U) :
    SolvesHelmholtzOn k (mirrorOdd A u) U := by
  have hComp := hu.comp_isometry A
  rw [hSym] at hComp
  exact (hu.sub hComp).smul (-Complex.I * (2 : ℂ)⁻¹)

private theorem HasPhysicalFarField.add_fields {k : ℝ} {s t : Space3 → ℂ}
    {a b : UnitSphere3 → ℂ} (hs : HasPhysicalFarField k s a) (ht : HasPhysicalFarField k t b) :
    HasPhysicalFarField k (s + t) (a + b) := by
  unfold HasPhysicalFarField HasFarField at hs ht ⊢
  have h := hs.add ht
  rw [add_zero] at h
  exact h.congr fun _ => by simp only [Function.comp_apply, Pi.add_apply]; ring

private theorem HasPhysicalFarField.sub_fields {k : ℝ} {s t : Space3 → ℂ}
    {a b : UnitSphere3 → ℂ} (hs : HasPhysicalFarField k s a) (ht : HasPhysicalFarField k t b) :
    HasPhysicalFarField k (s - t) (a - b) := by
  simpa only [HasPhysicalFarField, Function.comp_def, Pi.sub_apply] using
    farField_sub (show HasFarField _ _ _ _ _ from hs) (show HasFarField _ _ _ _ _ from ht)

private theorem HasPhysicalFarField.smul_field {k : ℝ} {s : Space3 → ℂ}
    {a : UnitSphere3 → ℂ} (hs : HasPhysicalFarField k s a) (c : ℂ) :
    HasPhysicalFarField k (c • s) (c • a) := by
  unfold HasPhysicalFarField HasFarField at hs ⊢
  have h := hs.const_mul c
  rw [mul_zero] at h
  exact h.congr fun _ => by simp only [Function.comp_apply, Pi.smul_apply, smul_eq_mul]; ring

private theorem planeWave_neg_direction {k : ℝ} {d x : Space3} :
    planeWave k (-d) x = star (planeWave k d x) := by
  simp only [planeWave, inner_neg_left, mul_neg, Complex.star_def, ← Complex.exp_conj,
    map_mul, Complex.conj_ofReal, Complex.conj_I, Complex.ofReal_neg, neg_mul]

private theorem normalized_add_conj (z : ℂ) :
    (2 : ℂ)⁻¹ * (z + star z) = (z.re : ℂ) := by
  rw [Complex.star_def, Complex.add_conj, Complex.ofReal_mul, Complex.ofReal_ofNat,
    ← mul_assoc, inv_mul_cancel₀ two_ne_zero, one_mul]

private theorem normalized_sub_conj (z : ℂ) :
    (-Complex.I * (2 : ℂ)⁻¹) * (z - star z) = (z.im : ℂ) := by
  have h : z - star z = (2 : ℂ) * (z.im : ℂ) * Complex.I := by
    apply Complex.ext
    · simp [Complex.sub_re, Complex.mul_re, Complex.mul_im]
    · simp [Complex.sub_im, Complex.mul_re, Complex.mul_im]
      ring
  calc
    _ = ((2 : ℂ)⁻¹ * 2) * (-(Complex.I * Complex.I)) * (z.im : ℂ) := by rw [h]; ring
    _ = _ := by rw [inv_mul_cancel₀ two_ne_zero, Complex.I_mul_I, neg_neg, one_mul, one_mul]

/-- The reflected total and scattered fields give the two sound-soft
standing records without a second measurement. -/
theorem soundSoftStandingFields_of_planeWave
    {k : ℝ} {d : UnitSphere3} {D : Set Space3} {u s : Space3 → ℂ} {a : UnitSphere3 → ℂ}
    (A : Space3 ≃ₗᵢ[ℝ] Space3) (hReverse : A (d : Space3) = -(d : Space3))
    (hSym : A ⁻¹' D = D)
    (hu : SoundSoftPlaneWaveField k d D u s a) :
    SoundSoftStandingField k D (fun x => (planeWave k d x).re)
      (mirrorEven A u) (mirrorEven A s) (mirrorEven (sphereIsometry A) a) ∧
    SoundSoftStandingField k D (fun x => (planeWave k d x).im)
      (mirrorOdd A u) (mirrorOdd A s) (mirrorOdd (sphereIsometry A) a) := by
  have hClos : A ⁻¹' closure D = closure D := by
    simpa only [LinearIsometryEquiv.coe_toHomeomorph, hSym] using A.toHomeomorph.preimage_closure D
  have hExt : A ⁻¹' (closure D)ᶜ = (closure D)ᶜ := by rw [preimage_compl, hClos]
  have hFront : A ⁻¹' frontier D = frontier D := by
    simpa only [LinearIsometryEquiv.coe_toHomeomorph, hSym] using A.toHomeomorph.preimage_frontier D
  have hComp : A ⁻¹' Dᶜ = Dᶜ := by rw [preimage_compl, hSym]
  have hExtMap : MapsTo A (closure D)ᶜ (closure D)ᶜ := by
    intro x hx
    change x ∈ A ⁻¹' (closure D)ᶜ
    rwa [hExt]
  have hFrontMap : MapsTo A (frontier D) (frontier D) := by
    intro x hx
    change x ∈ A ⁻¹' frontier D
    rwa [hFront]
  have hCompMap : MapsTo A Dᶜ Dᶜ := by
    intro x hx
    change x ∈ A ⁻¹' Dᶜ
    rwa [hComp]
  have hs : SolvesHelmholtzOn k s (closure D)ᶜ := by
    apply (hu.equation.sub (solvesHelmholtzOn_planeWave k d _)).congr_of_eqOn
      isClosed_closure.isOpen_compl
    intro x hx
    have h := hu.decomposition hx
    change u x = planeWave k d x + s x at h
    simp only [Pi.sub_apply, h, add_sub_cancel_left]
  have hCont := hu.continuousUpTo.comp A.continuous.continuousOn hCompMap
  have hFar := hu.farField.comp_isometry A
  have hValue (x : Space3) (hx : x ∈ (closure D)ᶜ) :
      u x = planeWave k d x + s x ∧ u (A x) = star (planeWave k d x) + s (A x) := by
    refine ⟨hu.decomposition hx, ?_⟩
    have h := hu.decomposition (hExtMap hx)
    change u (A x) = planeWave k d (A x) + s (A x) at h
    rwa [planeWave_of_axis_reversed k (d : Space3) x A hReverse, planeWave_neg_direction] at h
  constructor
  · refine ⟨mirrorEven_solvesHelmholtzOn A hExt hu.equation,
      mirrorEven_solvesHelmholtzOn A hExt hs, (hu.continuousUpTo.add hCont).const_smul _,
      mirrorEven_eqOn_zero hFrontMap hu.zeroBoundary, ?_, (hu.farField.add_fields hFar).smul_field _⟩
    intro x hx
    obtain ⟨h₁, h₂⟩ := hValue x hx
    change mirrorEven A u x = (planeWave k d x).re + mirrorEven A s x
    calc
      _ = (2 : ℂ)⁻¹ * (planeWave k d x + star (planeWave k d x)) + mirrorEven A s x := by
        simp only [mirrorEven, Pi.smul_apply, Pi.add_apply, Function.comp_apply, smul_eq_mul, h₁, h₂]
        ring
      _ = _ := by rw [normalized_add_conj]
  · refine ⟨mirrorOdd_solvesHelmholtzOn A hExt hu.equation,
      mirrorOdd_solvesHelmholtzOn A hExt hs, (hu.continuousUpTo.sub hCont).const_smul _,
      mirrorOdd_eqOn_zero hFrontMap hu.zeroBoundary, ?_, (hu.farField.sub_fields hFar).smul_field _⟩
    intro x hx
    obtain ⟨h₁, h₂⟩ := hValue x hx
    change mirrorOdd A u x = (planeWave k d x).im + mirrorOdd A s x
    calc
      _ = (-Complex.I * (2 : ℂ)⁻¹) * (planeWave k d x - star (planeWave k d x)) + mirrorOdd A s x := by
        simp only [mirrorOdd, Pi.smul_apply, Pi.sub_apply, Function.comp_apply, smul_eq_mul, h₁, h₂]
        ring
      _ = _ := by rw [normalized_sub_conj]

/-- A single plane-wave field supplies four independent real functions on
every nonempty open mirror-invariant part of the connected exterior. -/
theorem linearIndependent_four_mirrorStanding_parts
    {k R : ℝ} {d : UnitSphere3} {D V : Set Space3}
    {u s : Space3 → ℂ} {a : UnitSphere3 → ℂ}
    (hk : 0 < k) (hR : 0 ≤ R) (A : Space3 ≃ₗᵢ[ℝ] Space3)
    (hInv : Function.Involutive A) (hReverse : A (d : Space3) = -(d : Space3))
    (hSym : A ⁻¹' D = D)
    (hD : IsOpen D) (hDne : D.Nonempty) (hBounded : Bornology.IsBounded D)
    (hConn : IsPreconnected (closure D)ᶜ)
    (hTail : {x : Space3 | R < ‖x‖} ⊆ (closure D)ᶜ)
    (hAccessible : frontier D ⊆ closure (closure D)ᶜ)
    (hV : IsOpen V) (hVne : V.Nonempty) (hVU : V ⊆ (closure D)ᶜ)
    (hMap : MapsTo A V V)
    (hu : SoundSoftPlaneWaveField k d D u s a) :
    LinearIndependent ℝ
      ![fun x : V => (mirrorEven A u x).re, fun x : V => (mirrorEven A u x).im,
        fun x : V => (mirrorOdd A u x).re, fun x : V => (mirrorOdd A u x).im] := by
  obtain ⟨he, ho⟩ := soundSoftStandingFields_of_planeWave A hReverse hSym hu
  exact linearIndependent_four_physical_standing_parts hk hR d hD hDne hBounded hConn hTail
    hAccessible hV hVne hVU hMap (fun x _ => mirrorEven_parity A hInv u x)
    (fun x _ => mirrorOdd_parity A hInv u x) he ho

end InverseScattering
