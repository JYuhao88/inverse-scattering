module

public import InverseScattering.CauchyWallTrace
public import InverseScattering.PointEvaluationMatrix

/-! # A square nonsingular set of Neumann observations on a matching wall -/

public section

open Set Filter Topology

set_option autoImplicit false

namespace InverseScattering

/-- At each regular two-sided wall patch of a mirror-symmetric strict match,
four distinct sampling points detect the four real standing Neumann modes.
The matrix rows correspond to sampling points and columns to modes. -/
theorem exists_four_pointWallNormalTrace_matrix_of_same_farField
    {k R : ℝ} {d : UnitSphere3} {inner outer L : Set Space3}
    {u v su sv : Space3 → ℂ} {ν : Space3 → Space3} {a : UnitSphere3 → ℂ}
    (hk : 0 < k) (hR : 0 ≤ R) (A : Space3 ≃ₗᵢ[ℝ] Space3)
    (hInv : Function.Involutive A) (hReverse : A (d : Space3) = -(d : Space3))
    (hSymIn : A ⁻¹' inner = inner) (hSymOut : A ⁻¹' outer = outer)
    (hInner : IsOpen inner) (hOuter : IsOpen outer)
    (hInnerNe : inner.Nonempty) (hBounded : Bornology.IsBounded inner)
    (hNested : closure inner ⊆ outer)
    (hConnIn : IsPreconnected (closure inner)ᶜ) (hConnOut : IsPreconnected (closure outer)ᶜ)
    (hTail : {x : Space3 | R < ‖x‖} ⊆ (closure outer)ᶜ)
    (hAccessIn : frontier inner ⊆ closure (closure inner)ᶜ)
    (hOutside : ∀ x ∈ frontier outer, IsExteriorNormalRay (closure outer)ᶜ x (ν x))
    (hInside : ∀ x ∈ frontier outer, ∀ᶠ t in 𝓝[<] (0 : ℝ), normalRay x (ν x) t ∈ outer)
    (hL : IsOpen L) (hLConn : IsPreconnected L) (hLU : L ⊆ (closure inner)ᶜ)
    (hLeft : (L ∩ outer).Nonempty) (hRight : (L ∩ (closure outer)ᶜ).Nonempty)
    (hWall : HasWallTangents (L ∩ frontier outer) ν)
    (hu : SoundSoftPlaneWaveField k d inner u su a)
    (hv : SoundSoftPlaneWaveField k d outer v sv a) :
    ∃ x : Fin 4 ↪ (L ∩ frontier outer : Set Space3), ∃ M : Matrix (Fin 4) (Fin 4) ℝ,
      M.det ≠ 0 ∧ ∀ i j : Fin 4,
        HasOuterNormalTrace (standingShellComponent (mirrorEven A v) (mirrorOdd A v) j)
          (x i) (ν (x i)) (M i j) := by
  obtain ⟨q, hInd, hTrace⟩ := exists_independent_mirrorShellWallNormalTraces_of_same_farField
    hk hR A hInv hReverse hSymIn hSymOut hInner hOuter hInnerNe hBounded hNested
    hConnIn hConnOut hTail hAccessIn hOutside hInside hL hLConn hLU hLeft hRight hWall hu hv
  obtain ⟨x, hDet⟩ := (linearIndependent_iff_exists_det_pointEvaluation_ne_zero q).mp hInd
  exact ⟨x, Matrix.of (fun i j => q j (x i)), hDet, fun i j => hTrace j (x i)⟩

end InverseScattering
