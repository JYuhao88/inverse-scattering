module

public import InverseScattering.RationalLineWitness
import Mathlib.Analysis.Calculus.InverseFunctionTheorem.ContDiff
import Mathlib.Analysis.Normed.Module.FiniteDimension

/-! # Regular surface patches have an open Cartesian projection -/

public section

open Set Filter Topology
set_option autoImplicit false

namespace InverseScattering

private theorem planar_columns (A : (ℝ × ℝ) →L[ℝ] Space3) (t : ℝ × ℝ) :
    A t = t.1 • A (1, 0) + t.2 • A (0, 1) := by
  rw [← map_smul, ← map_smul, ← map_add]
  congr 1
  ext <;> simp

/-- An injective map from the plane to physical space has two Cartesian rows
that give an injective map back to the plane. -/
theorem exists_injective_wall_coordinate_minor (A : (ℝ × ℝ) →L[ℝ] Space3)
    (hA : Function.Injective A) :
    ∃ i j : Fin 3, i ≠ j ∧ Function.Injective (wallCoordinatePair i j ∘ A) := by
  let u := A (1, 0)
  let v := A (0, 1)
  have hu : u ≠ 0 := by
    intro h
    have hz : ((1, 0) : ℝ × ℝ) = 0 := hA (h.trans (map_zero A).symm)
    have h1 := congrArg Prod.fst hz
    norm_num at h1
  have hex : ∃ i j : Fin 3, i ≠ j ∧ u i * v j - u j * v i ≠ 0 := by
    obtain ⟨i, hi⟩ : ∃ i : Fin 3, u i ≠ 0 := by
      by_contra! h
      apply hu
      ext l
      exact h l
    by_contra! h
    have hv (j : Fin 3) : v j = (v i / u i) * u j := by
      by_cases hji : i = j
      · subst j
        field_simp
      · rw [div_mul_eq_mul_div, eq_div_iff hi]
        have hj := h i j hji
        linarith
    have hz : A (-(v i / u i), 1) = 0 := by
      rw [planar_columns]
      ext j
      change -(v i / u i) * u j + 1 * v j = 0
      rw [hv j]
      ring
    have hh : ((-(v i / u i), 1) : ℝ × ℝ) = 0 := hA (hz.trans (map_zero A).symm)
    have h1 := congrArg Prod.snd hh
    norm_num at h1
  obtain ⟨i, j, hij, hdet⟩ := hex
  let P : Space3 →L[ℝ] (ℝ × ℝ) :=
    ContinuousLinearMap.prod (PiLp.proj 2 (fun _ : Fin 3 => ℝ) i)
      (PiLp.proj 2 (fun _ : Fin 3 => ℝ) j)
  let B := P.comp A
  refine ⟨i, j, hij, ?_⟩
  change Function.Injective B
  apply (injective_iff_map_eq_zero B).mpr
  intro t ht
  have hi : t.1 * u i + t.2 * v i = 0 := by
    have hh := congrArg Prod.fst ht
    change (A t) i = 0 at hh
    rw [planar_columns] at hh
    exact hh
  have hj : t.1 * u j + t.2 * v j = 0 := by
    have hh := congrArg Prod.snd ht
    change (A t) j = 0 at hh
    rw [planar_columns] at hh
    exact hh
  have h₁ : t.1 = 0 := (mul_eq_zero.mp (show t.1 * (u i * v j - u j * v i) = 0 by
    linear_combination v j * hi - v i * hj)).resolve_right hdet
  have h₂ : t.2 = 0 := (mul_eq_zero.mp (show t.2 * (u i * v j - u j * v i) = 0 by
    linear_combination u i * hj - u j * hi)).resolve_right hdet
  exact Prod.ext h₁ h₂

/-- A C¹ parametrization with injective derivative whose neighborhood lies
in S supplies an open Cartesian projection of S. -/
theorem exists_open_wall_projection_of_regular_parametrization
    {S : Set Space3} {γ : (ℝ × ℝ) → Space3} {a : ℝ × ℝ}
    {A : (ℝ × ℝ) →L[ℝ] Space3} (hγ : ContDiffAt ℝ 1 γ a)
    (hderiv : HasFDerivAt γ A a) (hA : Function.Injective A)
    (hImage : ∀ᶠ t in 𝓝 a, γ t ∈ S) :
    ∃ i j : Fin 3, i ≠ j ∧ ∃ V : Set (ℝ × ℝ),
      IsOpen V ∧ wallCoordinatePair i j (γ a) ∈ V ∧ V ⊆ wallCoordinatePair i j '' S := by
  obtain ⟨i, j, hij, hinj⟩ := exists_injective_wall_coordinate_minor A hA
  let P : Space3 →L[ℝ] (ℝ × ℝ) :=
    ContinuousLinearMap.prod (PiLp.proj 2 (fun _ : Fin 3 => ℝ) i)
      (PiLp.proj 2 (fun _ : Fin 3 => ℝ) j)
  let B := P.comp A
  let e := (LinearEquiv.ofInjectiveEndo B.toLinearMap hinj).toContinuousLinearEquiv
  have he : (e : (ℝ × ℝ) →L[ℝ] (ℝ × ℝ)) = B := by
    rfl
  let f := P ∘ γ
  have hF : ContDiffAt ℝ 1 f a := P.contDiff.contDiffAt.comp a hγ
  have hD : HasFDerivAt f (e : (ℝ × ℝ) →L[ℝ] (ℝ × ℝ)) a := by
    rw [he]
    exact P.hasFDerivAt.comp a hderiv
  have hMap : map f (𝓝 a) = 𝓝 (f a) :=
    (hF.hasStrictFDerivAt' hD one_ne_zero).map_nhds_eq_of_equiv
  have hV : wallCoordinatePair i j '' S ∈ 𝓝 (f a) := by
    rw [← hMap]
    exact hImage.mono (fun t ht => ⟨γ t, ht, rfl⟩)
  obtain ⟨V, hSub, hOpen, hMem⟩ := mem_nhds_iff.mp hV
  exact ⟨i, j, hij, V, hOpen, hMem, hSub⟩

/-- A genuine regular local parametrization gives arbitrarily many rational
coordinate line witnesses without assuming an open projection. -/
theorem exists_rational_line_sites_of_regular_parametrization
    {S : Set Space3} {γ : (ℝ × ℝ) → Space3} {a : ℝ × ℝ}
    {A : (ℝ × ℝ) →L[ℝ] Space3} (hγ : ContDiffAt ℝ 1 γ a)
    (hderiv : HasFDerivAt γ A a) (hA : Function.Injective A)
    (hImage : ∀ᶠ t in 𝓝 a, γ t ∈ S) (n : ℕ) :
    ∃ i j : Fin 3, i ≠ j ∧ ∃ q : Fin n ↪ ℚ × ℚ, ∃ x : Fin n ↪ Space3,
      ∀ t, x t ∈ S ∧ wallCoordinatePair i j (x t) = rationalCoordinatePair (q t) := by
  obtain ⟨i, j, hij, V, hV, haV, hSub⟩ :=
    exists_open_wall_projection_of_regular_parametrization hγ hderiv hA hImage
  exact ⟨i, j, hij, exists_distinct_rational_fiber_sites _ hV ⟨_, haV⟩ hSub n⟩

/-- For regular parametrized reference walls the four-line criterion uses
actual charts, with no separate assumption about their projections. -/
theorem subset_of_same_farField_of_no_four_rational_line_zeros_of_regular_charts
    {k R : ℝ} {d : UnitSphere3} {D C : Set Space3} {base : Space3}
    {u v su sv : Space3 → ℂ} {amp : UnitSphere3 → ℂ}
    (hk : 0 < k) (hR : 0 ≤ R) (hD : IsOpen D)
    (hRegC : interior (closure C) = C) (hConn : IsPreconnected (closure C)ᶜ)
    (hb : base ∈ (closure C)ᶜ ∩ (closure D)ᶜ)
    (hTail : {x | R < ‖x‖} ⊆ connectedComponentIn ((closure C)ᶜ ∩ (closure D)ᶜ) base)
    (hCharts : HasConnectedExteriorCharts D)
    (hAccess : frontier D ⊆ closure (closure D)ᶜ)
    (hu : SoundSoftPlaneWaveField k d D u su amp)
    (hv : SoundSoftPlaneWaveField k d C v sv amp)
    (hParam : ∀ p ∈ frontier D, ∃ (γ : (ℝ × ℝ) → Space3) (a : ℝ × ℝ)
      (A : (ℝ × ℝ) →L[ℝ] Space3), ContDiffAt ℝ 1 γ a ∧ HasFDerivAt γ A a ∧
      Function.Injective A ∧ γ a = p ∧ ∀ᶠ t in 𝓝 a, γ t ∈ frontier D)
    (hNoFour : ∀ i j : Fin 3, i ≠ j → ∀ (q : Fin 4 ↪ ℚ × ℚ) (x : Fin 4 ↪ Space3),
      ¬ ∀ t, x t ∈ (closure C)ᶜ ∧
        wallCoordinatePair i j (x t) = rationalCoordinatePair (q t) ∧ v (x t) = 0) :
    D ⊆ C := by
  apply subset_of_same_farField_of_no_four_rational_line_zeros hk hR hD hRegC hConn hb hTail
    hCharts hAccess hu hv _ hNoFour
  intro p hp W hW hpW _
  obtain ⟨γ, a, A, hγ, hderiv, hA, hEq, hImage⟩ := hParam p hp
  have haW : γ a ∈ W := hEq.symm ▸ hpW
  have hNear : ∀ᶠ t in 𝓝 a, γ t ∈ W := hγ.continuousAt (hW.mem_nhds haW)
  obtain ⟨i, j, hij, V, hOpen, hMem, hSub⟩ :=
    exists_open_wall_projection_of_regular_parametrization (S := frontier D ∩ W)
      hγ hderiv hA (hImage.and hNear)
  exact ⟨i, j, hij, V, hOpen, ⟨_, hMem⟩, hSub⟩

end InverseScattering
