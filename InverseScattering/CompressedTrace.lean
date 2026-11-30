module

public import Mathlib.Analysis.InnerProductSpace.Adjoint

/-! # Solvability for a finite-dimensional compressed trace operator -/

public section

open scoped InnerProductSpace

set_option autoImplicit false

namespace InverseScattering

variable {W : Type*} [NormedAddCommGroup W] [InnerProductSpace ℂ W] [FiniteDimensional ℂ W]

/-- In finite dimension, one inclusion of the adjoint kernel in the kernel
forces equality because the two ranges have equal dimension. -/
theorem compressed_adjoint_ker_eq_of_le
    (A : W →ₗ[ℂ] W) (h : A.adjoint.ker ≤ A.ker) : A.adjoint.ker = A.ker := by
  have hDim := A.adjoint.finrank_range_add_finrank_ker.trans
    A.finrank_range_add_finrank_ker.symm
  rw [A.finrank_range_adjoint] at hDim
  exact Submodule.eq_of_le_of_finrank_eq h (Nat.add_left_cancel hDim)

/-- When the kernels agree, the image is exactly the orthogonal complement
of the kernel of the compressed operator. -/
theorem compressed_range_eq_orthogonal_ker
    (A : W →ₗ[ℂ] W) (h : A.adjoint.ker = A.ker) : A.range = A.kerᗮ := by
  rw [← h, A.adjoint.orthogonal_ker, LinearMap.adjoint_adjoint]

/-- Orthogonality to the kernel is the solvability test for a datum. -/
theorem compressed_solvable_iff_mem_orthogonal_ker
    (A : W →ₗ[ℂ] W) (h : A.adjoint.ker = A.ker) (datum : W) :
    (∃ x : W, A x = datum) ↔ datum ∈ A.kerᗮ := by
  rw [← compressed_range_eq_orthogonal_ker A h]
  exact LinearMap.mem_range.symm

omit [FiniteDimensional ℂ W] in
/-- All solutions differ from a prescribed solution by a kernel vector. -/
theorem compressed_apply_eq_iff_sub_mem_ker
    (A : W →ₗ[ℂ] W) {datum x₀ : W} (h₀ : A x₀ = datum) (x : W) :
    A x = datum ↔ x - x₀ ∈ A.ker := by
  rw [LinearMap.mem_ker, map_sub, h₀, sub_eq_zero]

/-- An orthogonal datum has a unique solution in the kernel's orthogonal complement. -/
theorem compressed_existsUnique_orthogonal_solution
    (A : W →ₗ[ℂ] W) (h : A.adjoint.ker = A.ker) {datum : W}
    (hDatum : datum ∈ A.kerᗮ) : ∃! y : A.kerᗮ, A y = datum := by
  obtain ⟨x, hx⟩ := (compressed_solvable_iff_mem_orthogonal_ker A h datum).mpr hDatum
  let y := x - A.ker.starProjection x
  have hyOrth : y ∈ A.kerᗮ := Submodule.sub_starProjection_mem_orthogonal x
  have hy : A y = datum := by
    dsimp [y]
    rw [map_sub, hx, LinearMap.mem_ker.mp (A.ker.starProjection_apply_mem x), sub_zero]
  refine ⟨⟨y, hyOrth⟩, hy, ?_⟩
  intro z hz
  apply Subtype.ext
  have hzKer := (compressed_apply_eq_iff_sub_mem_ker A hy (z : W)).mp hz
  have hzBoth : (z : W) - y ∈ A.ker ⊓ A.kerᗮ := ⟨hzKer, sub_mem z.property hyOrth⟩
  rwa [A.ker.inf_orthogonal_eq_bot, Submodule.mem_bot, sub_eq_zero] at hzBoth

variable {H : Type*} [NormedAddCommGroup H] [NormedSpace ℂ H]

omit [FiniteDimensional ℂ W] in
/-- A nonzero flux coefficient forces the observation to vanish when the
quadratic pairing vanishes. -/
private theorem observation_eq_zero_of_inner_eq_zero
    (A : W →ₗ[ℂ] W) (P : W →ₗ[ℂ] H) {c : ℝ} (hc : c ≠ 0)
    (hFlux : ∀ x, (⟪x, A x⟫_ℂ).im = c * ‖P x‖ ^ 2)
    {x : W} (hx : ⟪x, A x⟫_ℂ = 0) : P x = 0 := by
  have hSq : c * ‖P x‖ ^ 2 = 0 := by simpa [hx] using (hFlux x).symm
  exact norm_eq_zero.mp (sq_eq_zero_iff.mp ((mul_eq_zero.mp hSq).resolve_left hc))

/-- A dissipative flux identity and vanishing of the compressed operator
on the observation kernel identify both kernels with the observation kernel. -/
theorem compressed_kernels_eq_observation_ker
    (A : W →ₗ[ℂ] W) (P : W →ₗ[ℂ] H) {c : ℝ} (hc : c ≠ 0)
    (hFlux : ∀ x, (⟪x, A x⟫_ℂ).im = c * ‖P x‖ ^ 2)
    (hZero : P.ker ≤ A.ker) :
    A.adjoint.ker = P.ker ∧ A.ker = P.ker := by
  have hAdj : A.adjoint.ker ≤ P.ker := by
    intro x hx
    apply LinearMap.mem_ker.mpr
    apply observation_eq_zero_of_inner_eq_zero A P hc hFlux
    rw [← A.adjoint_inner_left x x, LinearMap.mem_ker.mp hx, inner_zero_left]
  have hKer : A.ker = P.ker := by
    refine le_antisymm (fun x hx => ?_) hZero
    apply LinearMap.mem_ker.mpr
    apply observation_eq_zero_of_inner_eq_zero A P hc hFlux
    rw [LinearMap.mem_ker.mp hx, inner_zero_right]
  exact ⟨(compressed_adjoint_ker_eq_of_le A (hAdj.trans hZero)).trans hKer, hKer⟩

/-- Under the flux identity, the image is the orthogonal complement of the
observation kernel. -/
theorem compressed_range_eq_orthogonal_observation_ker
    (A : W →ₗ[ℂ] W) (P : W →ₗ[ℂ] H) {c : ℝ} (hc : c ≠ 0)
    (hFlux : ∀ x, (⟪x, A x⟫_ℂ).im = c * ‖P x‖ ^ 2)
    (hZero : P.ker ≤ A.ker) : A.range = P.kerᗮ := by
  obtain ⟨hAdj, hKer⟩ := compressed_kernels_eq_observation_ker A P hc hFlux hZero
  rw [compressed_range_eq_orthogonal_ker A (hAdj.trans hKer.symm), hKer]

/-- Under the flux identity, a datum is solvable exactly when it is orthogonal
to the observation kernel. -/
theorem compressed_solvable_iff_mem_orthogonal_observation_ker
    (A : W →ₗ[ℂ] W) (P : W →ₗ[ℂ] H) {c : ℝ} (hc : c ≠ 0)
    (hFlux : ∀ x, (⟪x, A x⟫_ℂ).im = c * ‖P x‖ ^ 2)
    (hZero : P.ker ≤ A.ker) (datum : W) :
    (∃ x : W, A x = datum) ↔ datum ∈ P.kerᗮ := by
  rw [← compressed_range_eq_orthogonal_observation_ker A P hc hFlux hZero]
  exact LinearMap.mem_range.symm

omit [FiniteDimensional ℂ W] in
/-- A singular-value bound for the observation gives a lower bound for the
compressed operator on the orthogonal complement of the observation kernel. -/
theorem compressed_norm_lower_bound_of_observation
    (A : W →ₗ[ℂ] W) (P : W →ₗ[ℂ] H) {c σ : ℝ} (hc : 0 < c) (hσ : 0 < σ)
    (hFlux : ∀ x, (⟪x, A x⟫_ℂ).im = c * ‖P x‖ ^ 2)
    (hLower : ∀ x ∈ P.kerᗮ, σ * ‖x‖ ≤ ‖P x‖)
    {x : W} (hx : x ∈ P.kerᗮ) :
    (c * σ ^ 2) * ‖x‖ ≤ ‖A x‖ := by
  by_cases hZero : x = 0
  · simp [hZero]
  have hSquare : (σ * ‖x‖) ^ 2 ≤ ‖P x‖ ^ 2 :=
    pow_le_pow_left₀ (mul_nonneg hσ.le (norm_nonneg x)) (hLower x hx) 2
  refine le_of_mul_le_mul_right ?_ (norm_pos_iff.mpr hZero)
  calc
    (c * σ ^ 2) * ‖x‖ * ‖x‖ = c * (σ * ‖x‖) ^ 2 := by ring
    _ ≤ c * ‖P x‖ ^ 2 := mul_le_mul_of_nonneg_left hSquare hc.le
    _ = (⟪x, A x⟫_ℂ).im := (hFlux x).symm
    _ ≤ ‖⟪x, A x⟫_ℂ‖ := Complex.im_le_norm _
    _ ≤ ‖x‖ * ‖A x‖ := norm_inner_le_norm _ _
    _ = ‖A x‖ * ‖x‖ := mul_comm _ _

omit [FiniteDimensional ℂ W] in
/-- A strict violation of the product bound excludes any orthogonal solution
that could realize the prescribed value under the given test norm bound. -/
theorem compressed_no_match_of_strict_test
    (A : W →ₗ[ℂ] W) (P : W →ₗ[ℂ] H) {c σ M : ℝ} (hc : 0 < c) (hσ : 0 < σ)
    (hFlux : ∀ x, (⟪x, A x⟫_ℂ).im = c * ‖P x‖ ^ 2)
    (hLower : ∀ x ∈ P.kerᗮ, σ * ‖x‖ ≤ ‖P x‖)
    {datum : W} {value : ℂ} (hM : 0 ≤ M)
    (hStrict : M * ‖datum‖ < (c * σ ^ 2) * ‖value‖) :
    ¬ ∃ x ∈ P.kerᗮ, A x = datum ∧ ‖value‖ ≤ M * ‖x‖ := by
  rintro ⟨x, hx, hDatum, hValue⟩
  have hNorm := compressed_norm_lower_bound_of_observation A P hc hσ hFlux hLower hx
  rw [hDatum] at hNorm
  apply (not_lt_of_ge ?_) hStrict
  calc
    (c * σ ^ 2) * ‖value‖ ≤ (c * σ ^ 2) * (M * ‖x‖) :=
      mul_le_mul_of_nonneg_left hValue (mul_nonneg hc.le (sq_nonneg σ))
    _ = M * ((c * σ ^ 2) * ‖x‖) := by ring
    _ ≤ M * ‖datum‖ := mul_le_mul_of_nonneg_left hNorm hM

end InverseScattering
