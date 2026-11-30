module

public import InverseScattering.ProlateAngularCutoff
public import InverseScattering.SpheroidalRadial

/-! # The prolate two-boundary obstruction in separated coordinates -/

public section

open Set Filter Topology

set_option autoImplicit false

namespace InverseScattering

/-- Complete biorthogonal angular tests reconstruct a profile with finitely
many nonzero coefficients as the corresponding finite sum. -/
theorem eq_sum_of_high_angular_coeff_zero (mode : ℕ → AngularProfile)
    (coeff : ℕ → AngularProfile →ₗ[ℂ] ℂ)
    (hPair : ∀ n j, coeff n (mode j) = if j = n then 1 else 0)
    (hTotal : ∀ v, (∀ n, coeff n v = 0) → v = 0)
    {N : ℕ} (u : AngularProfile) (hHigh : ∀ n, N ≤ n → coeff n u = 0) :
    u = ∑ j ∈ Finset.range N, coeff j u • mode j := by
  apply sub_eq_zero.mp
  apply hTotal
  intro n
  rw [map_sub, map_sum]
  simp only [map_smul, smul_eq_mul, hPair, mul_ite, mul_one, mul_zero, Finset.sum_ite_eq',
    Finset.mem_range]
  split_ifs with h
  · exact sub_self _
  · simp only [hHigh n (le_of_not_gt h), sub_zero]

/-- After the spheroidal coordinates have supplied the projected ODE and a
complete regular angular system, an axial total field cannot have zero
Dirichlet profiles on both confocal surfaces. Eigenvalue growth is the only
spectral size input. The coordinate projection and completeness of the
spheroidal tests are explicit hypotheses. -/
theorem prolate_profiles_not_both_zero_of_separation
    {k f R a b : ℝ} {s : Space3 → ℂ} {amp : UnitSphere3 → ℂ}
    (hk : 0 < k) (hf : 0 < f) (ha : 1 < a) (hab : a < b)
    (hs : HasPhysicalFarField k s amp) (hc : ContinuousOn s {x | R < ‖x‖})
    (U : ℝ → AngularProfile)
    (hField : ∀ᶠ ξ : ℝ in atTop, ∀ η : AngularCoordinate, U ξ η =
      planeWave k (EuclideanSpace.single 2 1) (prolateMeridian f ξ η) + s (prolateMeridian f ξ η))
    (mode : ℕ → AngularProfile) (coeff : ℕ → AngularProfile →ₗ[ℂ] ℂ)
    (hPair : ∀ n j, coeff n (mode j) = if j = n then 1 else 0)
    (hTotal : ∀ v, (∀ n, coeff n v = 0) → v = 0)
    (eigenvalue : ℕ → ℝ) (hGrowth : Tendsto eigenvalue atTop atTop)
    (dR : ℕ → ℝ → ℂ)
    (hODE : ∀ n, SatisfiesProlateRadialODE (k * f) (eigenvalue n) (fun ξ => coeff n (U ξ)) (dR n) (Ioi a))
    (hCont : ∀ n, ContinuousOn (fun ξ => coeff n (U ξ)) (Icc a b)) :
    ¬ (U a = 0 ∧ U b = 0) := by
  classical
  rintro ⟨hza, hzb⟩
  obtain ⟨N, hN⟩ := eventually_atTop.mp
    (hGrowth.eventually (eventually_ge_atTop ((k * f) ^ 2 * b ^ 2)))
  let basisPoints := (Finset.range N).image mode
  let W := Submodule.span ℂ (basisPoints : Set AngularProfile)
  apply no_prolate_angular_cutoff_of_farField hk hf hs hc W
  filter_upwards [hField, eventually_ge_atTop a] with ξ hξ haξ
  have hHigh (n : ℕ) (hn : N ≤ n) : coeff n (U ξ) = 0 :=
    prolateRadial_eqOn_zero_of_shell_dirichlet ha hab (mul_pos hk hf) (hN n hn)
      (hODE n) (hCont n) (by simp [hza]) (by simp [hzb]) haξ
  have hMem : U ξ ∈ W := by
    rw [eq_sum_of_high_angular_coeff_zero mode coeff hPair hTotal (U ξ) hHigh]
    exact W.sum_mem fun j hj => W.smul_mem _ (Submodule.subset_span (Finset.mem_image.mpr ⟨j, hj, rfl⟩))
  exact ⟨⟨U ξ, hMem⟩, hξ⟩

end InverseScattering
