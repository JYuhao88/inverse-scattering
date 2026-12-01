module

public import Mathlib.Analysis.InnerProductSpace.GramMatrix
public import Mathlib.Analysis.Normed.Operator.LinearIsometry
public import Mathlib.LinearAlgebra.Eigenspace.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Ring

/-! # Pressure rigidity for a frequency–translation cancellation -/

public noncomputable section

open scoped InnerProductSpace

set_option autoImplicit false

namespace InverseScattering

variable {E O : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    [NormedAddCommGroup O] [InnerProductSpace ℝ O]

/-- The four quarter-turn relations force a scalar square on both physical
quadrature planes. -/
theorem axialPressure_composition_on_spans
    (B : O →ₗ[ℝ] E) (C : E →ₗ[ℝ] O)
    {r : ℝ} {e₁ e₂ : E} {o₁ o₂ : O}
    (h₁ : B o₁ = (-r) • e₂) (h₂ : B o₂ = r • e₁)
    (h₃ : C e₁ = r • o₂) (h₄ : C e₂ = (-r) • o₁) :
    (∀ x ∈ Submodule.span ℝ ({e₁, e₂} : Set E), B (C x) = r ^ 2 • x) ∧
    (∀ y ∈ Submodule.span ℝ ({o₁, o₂} : Set O), C (B y) = r ^ 2 • y) := by
  have hE₁ : B (C e₁) = r ^ 2 • e₁ := by rw [h₃, map_smul, h₂, smul_smul, pow_two]
  have hE₂ : B (C e₂) = r ^ 2 • e₂ := by
    rw [h₄, map_smul, h₁, smul_smul, neg_mul_neg, pow_two]
  have hO₁ : C (B o₁) = r ^ 2 • o₁ := by
    rw [h₁, map_smul, h₄, smul_smul, neg_mul_neg, pow_two]
  have hO₂ : C (B o₂) = r ^ 2 • o₂ := by rw [h₂, map_smul, h₃, smul_smul, pow_two]
  constructor
  · intro x hx
    obtain ⟨a, b, rfl⟩ := Submodule.mem_span_pair.mp hx
    simp only [map_add, map_smul, hE₁, hE₂, smul_add, smul_smul]
    rw [mul_comm a (r ^ 2), mul_comm b (r ^ 2)]
  · intro y hy
    obtain ⟨a, b, rfl⟩ := Submodule.mem_span_pair.mp hy
    simp only [map_add, map_smul, hO₁, hO₂, smul_add, smul_smul]
    rw [mul_comm a (r ^ 2), mul_comm b (r ^ 2)]

/-- The odd composition eigenspace has dimension at least two when the two
odd quadratures are independent. For adjoint blocks this is the eigenspace
of the squared singular value. -/
theorem axialPressure_two_le_finrank_odd_eigenspace [FiniteDimensional ℝ O]
    (B : O →ₗ[ℝ] E) (C : E →ₗ[ℝ] O)
    {r : ℝ} {e₁ e₂ : E} {o₁ o₂ : O}
    (h₁ : B o₁ = (-r) • e₂) (h₂ : B o₂ = r • e₁)
    (h₃ : C e₁ = r • o₂) (h₄ : C e₂ = (-r) • o₁)
    (hInd : LinearIndependent ℝ ![o₁, o₂]) :
    2 ≤ Module.finrank ℝ (Module.End.eigenspace (C.comp B) (r ^ 2)) := by
  have hsp := (axialPressure_composition_on_spans B C h₁ h₂ h₃ h₄).2
  calc
    2 = Module.finrank ℝ (Submodule.span ℝ (Set.range ![o₁, o₂])) := by
      rw [finrank_span_eq_card hInd, Fintype.card_fin]
    _ ≤ _ := Submodule.finrank_mono (Submodule.span_le.mpr ?_)
  rintro _ ⟨i, rfl⟩
  apply Module.End.mem_eigenspace_iff.mpr
  apply hsp
  fin_cases i
  · exact Submodule.subset_span (by simp)
  · exact Submodule.subset_span (by simp)

/-- When the quadratures span both parity spaces, cancellation makes the
pressure block a nonzero scalar times a linear isometric equivalence. -/
theorem axialPressure_exists_linearIsometryEquiv_of_spans
    (B : O →ₗ[ℝ] E) (C : E →ₗ[ℝ] O)
    {r : ℝ} {e₁ e₂ : E} {o₁ o₂ : O}
    (hr : r ≠ 0)
    (hAdj : ∀ x y, ⟪B x, y⟫_ℝ = ⟪x, C y⟫_ℝ)
    (h₁ : B o₁ = (-r) • e₂) (h₂ : B o₂ = r • e₁)
    (h₃ : C e₁ = r • o₂) (h₄ : C e₂ = (-r) • o₁)
    (he : Submodule.span ℝ ({e₁, e₂} : Set E) = ⊤)
    (ho : Submodule.span ℝ ({o₁, o₂} : Set O) = ⊤) :
    ∃ U : O ≃ₗᵢ[ℝ] E, ∀ x, B x = r • U x := by
  obtain ⟨hEven, hOdd⟩ := axialPressure_composition_on_spans B C h₁ h₂ h₃ h₄
  have hE (y : E) : B (C y) = r ^ 2 • y := hEven y (by rw [he]; exact Submodule.mem_top)
  have hO (x : O) : C (B x) = r ^ 2 • x := hOdd x (by rw [ho]; exact Submodule.mem_top)
  have hscalar : r⁻¹ * (r⁻¹ * r ^ 2) = 1 := by field_simp
  let U : O ≃ₗ[ℝ] E :=
    { (r⁻¹ • B) with
      invFun := r⁻¹ • C
      left_inv := fun x => by
        change r⁻¹ • C (r⁻¹ • B x) = x
        rw [map_smul, hO, smul_smul, smul_smul, mul_assoc, hscalar, one_smul]
      right_inv := fun y => by
        change r⁻¹ • B (r⁻¹ • C y) = y
        rw [map_smul, hE, smul_smul, smul_smul, mul_assoc, hscalar, one_smul] }
  have hnorm (x : O) : ‖B x‖ = |r| * ‖x‖ := by
    apply (sq_eq_sq₀ (norm_nonneg _) (mul_nonneg (abs_nonneg _) (norm_nonneg _))).mp
    rw [mul_pow, sq_abs, ← real_inner_self_eq_norm_sq (B x), hAdj, hO,
      real_inner_smul_right, real_inner_self_eq_norm_sq]
  have hU (x : O) : ‖U x‖ = ‖x‖ := by
    change ‖r⁻¹ • B x‖ = ‖x‖
    rw [norm_smul, Real.norm_eq_abs, abs_inv, hnorm, ← mul_assoc,
      inv_mul_cancel₀ (abs_ne_zero.mpr hr), one_mul]
  refine ⟨⟨U, hU⟩, fun x => ?_⟩
  change B x = r • (r⁻¹ • B x)
  rw [smul_smul, mul_inv_cancel₀ hr, one_smul]

/-- The two measured cross pressures have zero Hermitian real part and a
strict difference of squared moduli at a cancellation. The leading
identity uses the real Gram determinant of the even quadratures. -/
theorem axialPressure_mixed_gram_criterion
    (B : O →ₗ[ℝ] E) {r : ℝ} {e₁ e₂ : E} {o₁ o₂ : O}
    (hr : r ≠ 0) (hInd : LinearIndependent ℝ ![e₁, e₂])
    (h₁ : B o₁ = (-r) • e₂) (h₂ : B o₂ = r • e₁) :
    let a := ⟪e₁, B o₁⟫_ℝ
    let b := ⟪e₁, B o₂⟫_ℝ
    let c := ⟪e₂, B o₁⟫_ℝ
    let d := ⟪e₂, B o₂⟫_ℝ
    let Q : ℂ := ⟨a - d, b + c⟩
    let H : ℂ := ⟨a + d, c - b⟩
    H.re = 0 ∧ ‖H‖ ^ 2 - ‖Q‖ ^ 2 = 4 * r ^ 2 * (Matrix.gram ℝ ![e₁, e₂]).det ∧
      ‖Q‖ < ‖H‖ := by
  dsimp only
  have hRe : ⟪e₁, B o₁⟫_ℝ + ⟪e₂, B o₂⟫_ℝ = 0 := by
    rw [h₁, h₂, real_inner_smul_right, real_inner_smul_right, real_inner_comm e₂ e₁]
    ring
  have hdiff :
      ‖(⟨⟪e₁, B o₁⟫_ℝ + ⟪e₂, B o₂⟫_ℝ, ⟪e₂, B o₁⟫_ℝ - ⟪e₁, B o₂⟫_ℝ⟩ : ℂ)‖ ^ 2 -
      ‖(⟨⟪e₁, B o₁⟫_ℝ - ⟪e₂, B o₂⟫_ℝ, ⟪e₁, B o₂⟫_ℝ + ⟪e₂, B o₁⟫_ℝ⟩ : ℂ)‖ ^ 2 =
        4 * r ^ 2 * (Matrix.gram ℝ ![e₁, e₂]).det := by
    rw [Matrix.det_fin_two]
    simp only [Complex.sq_norm, Complex.normSq_apply, h₁, h₂, real_inner_smul_right,
      Matrix.gram_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
      real_inner_self_eq_norm_sq, real_inner_comm e₂ e₁]
    ring
  refine ⟨hRe, hdiff, (sq_lt_sq₀ (norm_nonneg _) (norm_nonneg _)).mp ?_⟩
  apply sub_pos.mp
  rw [hdiff]
  exact mul_pos (mul_pos (by norm_num) (sq_pos_of_ne_zero hr))
    ((Matrix.posDef_gram_iff_linearIndependent (𝕜 := ℝ)).mpr hInd).det_pos

end InverseScattering
