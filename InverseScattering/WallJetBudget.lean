module

public import Mathlib.Analysis.InnerProductSpace.Orthonormal
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # The joint three-row obstruction for a farthest wall point

The two unit probes represent the normalized value and tangential derivative.
The last probe is the curvature row after subtracting its value component.
The identities identifying these probes in spherical harmonics and the
interval certificate are separate inputs. -/

public section

open scoped InnerProductSpace
set_option autoImplicit false
namespace InverseScattering

/-- Bessel with the last row left unnormalized, including the zero row. -/
theorem wall_jet_budget
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E]
    (p q r x : E) {B : ℝ} (hB : ‖x‖ ^ 2 ≤ B)
    (hp : ‖p‖ = 1) (hq : ‖q‖ = 1)
    (hpq : ⟪p, q⟫_ℂ = 0) (hpr : ⟪p, r⟫_ℂ = 0) (hqr : ⟪q, r⟫_ℂ = 0) :
    let R := B - ‖⟪p, x⟫_ℂ‖ ^ 2 - ‖⟪q, x⟫_ℂ‖ ^ 2
    0 ≤ R ∧ ‖⟪r, x⟫_ℂ‖ ^ 2 ≤ R * ‖r‖ ^ 2 := by
  dsimp only
  have hON : Orthonormal ℂ ![p, q] := by simp [hp, hq, hpq]
  have h := hON.sum_inner_products_le x (s := Finset.univ)
  simp only [Fin.sum_univ_two, Matrix.cons_val_zero, Matrix.cons_val_one] at h
  change ‖⟪p, x⟫_ℂ‖ ^ 2 + ‖⟪q, x⟫_ℂ‖ ^ 2 ≤ ‖x‖ ^ 2 at h
  refine ⟨by linarith, ?_⟩
  by_cases hr : r = 0
  · simp [hr]
  have hpos := norm_pos_iff.mpr hr
  let u : E := (((‖r‖)⁻¹ : ℝ) : ℂ) • r
  have hu : ‖u‖ = 1 := by simp [u, norm_smul, hpos.ne']
  have hpu : ⟪p, u⟫_ℂ = 0 := by simp only [u, inner_smul_right, hpr, mul_zero]
  have hqu : ⟪q, u⟫_ℂ = 0 := by simp only [u, inner_smul_right, hqr, mul_zero]
  have hON3 : Orthonormal ℂ ![p, q, u] := by simp [hp, hq, hu, hpq, hpu, hqu]
  have h3 := hON3.sum_inner_products_le x (s := Finset.univ)
  simp only [Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_one,
    Matrix.cons_val_two] at h3
  change ‖⟪p, x⟫_ℂ‖ ^ 2 + ‖⟪q, x⟫_ℂ‖ ^ 2 + ‖⟪u, x⟫_ℂ‖ ^ 2 ≤ ‖x‖ ^ 2 at h3
  have huval : ‖⟪u, x⟫_ℂ‖ = ‖⟪r, x⟫_ℂ‖ / ‖r‖ := by
    dsimp only [u]
    rw [inner_smul_left, norm_mul]
    simp [div_eq_mul_inv, mul_comm]
  rw [huval, div_pow] at h3
  apply (div_le_iff₀ (sq_pos_of_pos hpos)).mp
  linarith only [h3, hB]

/-- A positive test on the closed curvature half-line. -/
theorem wall_jet_positive {a b c η : ℝ} (ha : 0 < a) (hc : 0 < c)
    (ht : 0 ≤ b ∨ b ^ 2 < a * c) (he : 0 ≤ η) :
    0 < a + 2 * b * η + c * η ^ 2 := by
  rcases ht with ht | ht
  · positivity
  · apply pos_of_mul_pos_right _ hc.le
    nlinarith only [ht, sq_nonneg (b + c * η)]

/-- The scalar check eliminates every possible nonnegative excess curvature,
without dividing by the physical radial derivative. -/
theorem wall_jet_exclusion {R A B C η : ℝ} (X Y : ℂ)
    (he : 0 ≤ η) (hr : 0 ≤ R)
    (h : ‖X + (η : ℂ) * Y‖ ^ 2 ≤ R * (A + 2 * B * η + C * η ^ 2))
    (hc :
      let a := ‖X‖ ^ 2 - R * A
      let b := X.re * Y.re + X.im * Y.im - R * B
      let c := ‖Y‖ ^ 2 - R * C
      R < 0 ∨ (0 < a ∧ 0 < c ∧ (0 ≤ b ∨ b ^ 2 < a * c))) :
    False := by
  dsimp only at hc
  rcases hc with hneg | ⟨ha, hc, ht⟩
  · exact (not_lt.mpr hr) hneg
  have hpos := wall_jet_positive ha hc ht he
  simp only [Complex.sq_norm, Complex.normSq_apply, Complex.add_re, Complex.add_im,
    Complex.mul_re, Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im] at h hpos
  linarith only [hpos, h]

end InverseScattering
