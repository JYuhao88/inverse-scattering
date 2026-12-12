module

public import Mathlib.Analysis.InnerProductSpace.Basic
public import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
public import Mathlib.LinearAlgebra.Span.Defs
import Mathlib.Tactic.FieldSimp

/-! # Quadratic gap on two-wall tests

Use a real inner product space for the symmetric matrices with Frobenius
metric. The identity and the moment matrix impose two orthogonality tests.
The reduction of the physical gap to a squared pairing and nonsingularity
of the moment matrix are inputs to this algebraic step.
-/

public section

open scoped InnerProductSpace

set_option autoImplicit false

namespace InverseScattering

variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H]

/-- Remove the component parallel to the moment matrix. -/
noncomputable def twoWallQuadraticProjection (M R : H) : H :=
  R - (⟪M, R⟫_ℝ / ‖M‖ ^ 2) • M

theorem twoWall_projection_orthogonal {M : H} (hM : M ≠ 0) (R : H) :
    ⟪M, twoWallQuadraticProjection M R⟫_ℝ = 0 := by
  rw [twoWallQuadraticProjection, inner_sub_right, real_inner_smul_right,
    real_inner_self_eq_norm_sq, div_mul_cancel₀ _ (pow_ne_zero _ (norm_ne_zero_iff.mpr hM)),
    sub_self]

theorem twoWall_projection_trace {I M R : H} (hIM : ⟪I, M⟫_ℝ = 0) (hIR : ⟪I, R⟫_ℝ = 0) :
    ⟪I, twoWallQuadraticProjection M R⟫_ℝ = 0 := by
  rw [twoWallQuadraticProjection, inner_sub_right, real_inner_smul_right,
    hIM, hIR, mul_zero, sub_zero]

theorem twoWall_projection_pairing {M : H} (hM : M ≠ 0) (R : H) :
    ⟪R, twoWallQuadraticProjection M R⟫_ℝ = ‖twoWallQuadraticProjection M R‖ ^ 2 := by
  let B := twoWallQuadraticProjection M R
  have h : ⟪R - (⟪M, R⟫_ℝ / ‖M‖ ^ 2) • M, B⟫_ℝ = ‖B‖ ^ 2 :=
    real_inner_self_eq_norm_sq B
  rw [inner_sub_left, real_inner_smul_left,
    show ⟪M, B⟫_ℝ = 0 from twoWall_projection_orthogonal hM R, mul_zero, sub_zero] at h
  exact h

/-- Upper bound for every unit test orthogonal to the moment matrix. -/
theorem twoWall_quadratic_gap_le {M U : H} (R : H) {K : ℝ} (hK : 0 ≤ K)
    (hU : ‖U‖ = 1) (hMU : ⟪M, U⟫_ℝ = 0) :
    K * ⟪R, U⟫_ℝ ^ 2 ≤ K * ‖twoWallQuadraticProjection M R‖ ^ 2 := by
  have h := abs_real_inner_le_norm (twoWallQuadraticProjection M R) U
  rw [twoWallQuadraticProjection, inner_sub_left, real_inner_smul_left, hMU, mul_zero,
    sub_zero, hU, mul_one] at h
  apply mul_le_mul_of_nonneg_left _ hK
  rw [← sq_abs]
  exact (sq_le_sq₀ (abs_nonneg _) (norm_nonneg _)).mpr h

/-- A normalized admissible test attaining the upper bound for a nonzero residual. -/
theorem twoWall_quadratic_gap_attained {I M R : H} (hM : M ≠ 0)
    (hIM : ⟪I, M⟫_ℝ = 0) (hIR : ⟪I, R⟫_ℝ = 0)
    (hLine : R ∈ ℝ ∙ M → R = 0) (hR : R ≠ 0) :
    ∃ U : H, ‖U‖ = 1 ∧ ⟪M, U⟫_ℝ = 0 ∧ ⟪I, U⟫_ℝ = 0 ∧
      ⟪R, U⟫_ℝ = ‖twoWallQuadraticProjection M R‖ ∧ 0 < ⟪R, U⟫_ℝ := by
  let B := twoWallQuadraticProjection M R
  have hB : B ≠ 0 := by
    intro h
    exact hR (hLine (Submodule.mem_span_singleton.mpr ⟨_, (sub_eq_zero.mp h).symm⟩))
  have hn := norm_ne_zero_iff.mpr hB
  have heq : ⟪R, ‖B‖⁻¹ • B⟫_ℝ = ‖B‖ := by
    rw [real_inner_smul_right, show ⟪R, B⟫_ℝ = ‖B‖ ^ 2 from twoWall_projection_pairing hM R,
      sq, ← mul_assoc, inv_mul_cancel₀ hn, one_mul]
  refine ⟨‖B‖⁻¹ • B, ?_, ?_, ?_, heq, heq.symm ▸ norm_pos_iff.mpr hB⟩
  · rw [norm_smul, Real.norm_of_nonneg (inv_nonneg.mpr (norm_nonneg B)), inv_mul_cancel₀ hn]
  · rw [real_inner_smul_right, show ⟪M, B⟫_ℝ = 0 from twoWall_projection_orthogonal hM R,
      mul_zero]
  · rw [real_inner_smul_right, show ⟪I, B⟫_ℝ = 0 from twoWall_projection_trace hIM hIR,
      mul_zero]

theorem twoWall_quadratic_gap_iff {I M R : H} {K : ℝ} (hK : 0 < K) (hM : M ≠ 0)
    (hIM : ⟪I, M⟫_ℝ = 0) (hIR : ⟪I, R⟫_ℝ = 0) (hLine : R ∈ ℝ ∙ M → R = 0) :
    (∃ U : H, ‖U‖ = 1 ∧ ⟪M, U⟫_ℝ = 0 ∧ ⟪I, U⟫_ℝ = 0 ∧ 0 < K * ⟪R, U⟫_ℝ ^ 2) ↔
      R ≠ 0 := by
  constructor
  · rintro ⟨U, _, _, _, hp⟩ rfl
    simp at hp
  · intro hR
    obtain ⟨U, hU, hMU, hIU, _, hp⟩ := twoWall_quadratic_gap_attained hM hIM hIR hLine hR
    exact ⟨U, hU, hMU, hIU, mul_pos hK (pow_pos hp 2)⟩

theorem twoWall_projection_gram {M : H} (hM : M ≠ 0) (R : H) :
    ‖M‖ ^ 2 * ‖twoWallQuadraticProjection M R‖ ^ 2 =
      ‖M‖ ^ 2 * ‖R‖ ^ 2 - ⟪M, R⟫_ℝ ^ 2 := by
  rw [← twoWall_projection_pairing hM R, twoWallQuadraticProjection,
    inner_sub_right, real_inner_smul_right, real_inner_self_eq_norm_sq, real_inner_comm R M]
  have hn := norm_ne_zero_iff.mpr hM
  field_simp

/-- For singular R, evaluating M - aR at a unit vector in the kernel of R
gives the input bound with s the least singular value of M. -/
theorem twoWall_projection_lower {M R : H} (hM : M ≠ 0)
    {s : ℝ} (hs : 0 ≤ s) (hTest : ∀ a : ℝ, s ≤ ‖M - a • R‖) :
    ‖R‖ ^ 2 * s ^ 2 ≤ ‖M‖ ^ 2 * ‖twoWallQuadraticProjection M R‖ ^ 2 := by
  by_cases hR : R = 0
  · rw [hR, norm_zero, zero_pow (by decide : 2 ≠ 0), zero_mul]
    exact mul_nonneg (sq_nonneg _) (sq_nonneg _)
  calc
    _ ≤ ‖R‖ ^ 2 * ‖twoWallQuadraticProjection R M‖ ^ 2 :=
      mul_le_mul_of_nonneg_left ((sq_le_sq₀ hs (norm_nonneg _)).mpr (hTest _)) (sq_nonneg _)
    _ = _ := by
      rw [twoWall_projection_gram hR M, twoWall_projection_gram hM R,
        real_inner_comm R M, mul_comm (‖R‖ ^ 2)]

/-- A contractive observation killing R yields a quantitative lower bound.
For matrices one can take evaluation at a unit kernel vector of R. -/
theorem twoWall_quadratic_gap_lower_of_observation
    {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
    {M R : H} (hM : M ≠ 0) {K s : ℝ} (hK : 0 ≤ K) (hs : 0 ≤ s)
    (E : H →ₗ[ℝ] V) (hE : ∀ A, ‖E A‖ ≤ ‖A‖) (hR : E R = 0) (hsM : s ≤ ‖E M‖) :
    K * (‖R‖ ^ 2 * s ^ 2) ≤ ‖M‖ ^ 2 * (K * ‖twoWallQuadraticProjection M R‖ ^ 2) := by
  rw [mul_left_comm (‖M‖ ^ 2) K]
  apply mul_le_mul_of_nonneg_left _ hK
  apply twoWall_projection_lower hM hs
  intro a
  have h := hE (M - a • R)
  rw [map_sub, map_smul, hR, smul_zero, sub_zero] at h
  exact hsM.trans h

/-- Singularity excludes every nonzero multiple of an invertible matrix. -/
theorem twoWall_matrix_singular_exclusion {M R : Matrix (Fin 3) (Fin 3) ℝ}
    (hM : M.det ≠ 0) (hR : R.det = 0) (hLine : R ∈ ℝ ∙ M) : R = 0 := by
  obtain ⟨a, rfl⟩ := Submodule.mem_span_singleton.mp hLine
  rw [Matrix.det_smul] at hR
  have ha : a = 0 := by
    by_contra h
    exact (mul_ne_zero (pow_ne_zero _ h) hM) hR
  rw [ha, zero_smul]

/-- A faithful linear representation suffices, without picking a matrix norm
instance or assuming an inner product on the ambient general matrices. -/
theorem twoWall_matrix_quadratic_gap_iff {I M R : H} {K : ℝ}
    (J : H →ₗ[ℝ] Matrix (Fin 3) (Fin 3) ℝ) (hJ : Function.Injective J)
    (hK : 0 < K) (hM : (J M).det ≠ 0) (hR : (J R).det = 0)
    (hIM : ⟪I, M⟫_ℝ = 0) (hIR : ⟪I, R⟫_ℝ = 0) :
    (∃ U : H, ‖U‖ = 1 ∧ ⟪M, U⟫_ℝ = 0 ∧ ⟪I, U⟫_ℝ = 0 ∧ 0 < K * ⟪R, U⟫_ℝ ^ 2) ↔
      R ≠ 0 := by
  have hM' : M ≠ 0 := by
    rintro rfl
    simp at hM
  apply twoWall_quadratic_gap_iff hK hM' hIM hIR
  intro hLine
  apply hJ
  rw [map_zero]
  apply twoWall_matrix_singular_exclusion hM hR
  obtain ⟨a, ha⟩ := Submodule.mem_span_singleton.mp hLine
  exact Submodule.mem_span_singleton.mpr ⟨a, by rw [← map_smul, ha]⟩

end InverseScattering
