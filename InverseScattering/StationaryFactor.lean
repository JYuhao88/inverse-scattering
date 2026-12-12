module

public import InverseScattering.DifferentialCore
public import InverseScattering.SphericalDecay
public import Mathlib.Analysis.InnerProductSpace.Adjoint
import Mathlib.Tactic.Linarith

/-! # From a stationary operator product to a real unit direction

The input is the operator identity C B† + B C† = 0, not just its trace.
The derivative operators need only be algebraic endomorphisms. We assume
their action, commutation and Helmholtz identity on the image of B. The
result identifies a spectral direction. It does not identify that direction
with a prescribed incident direction or prove any radiation condition.
-/

public section

open scoped InnerProduct InnerProductSpace ComplexConjugate

set_option autoImplicit false

namespace InverseScattering

variable {U H ι : Type*} [NormedAddCommGroup U] [InnerProductSpace ℂ U] [CompleteSpace U]
  [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]

/-- Right multiplication by L† gives C = -B C† L†. Left multiplication
by L then proves skew-adjointness of L C. No dimension bound is needed
if a continuous left inverse is given. -/
theorem stationary_factor_of_leftInverse
    {B C : U →L[ℂ] H} {L : H →L[ℂ] U}
    (hL : L ∘L B = ContinuousLinearMap.id ℂ U)
    (hStat : C ∘L B† + B ∘L C† = 0) :
    C = B ∘L (L ∘L C) ∧ (L ∘L C)† = -(L ∘L C) := by
  have hLB (x : U) : L (B x) = x := congrArg (fun f : U →L[ℂ] U => f x) hL
  have hStar : B† ∘L L† = ContinuousLinearMap.id ℂ U := by
    rw [← ContinuousLinearMap.adjoint_comp, hL, ContinuousLinearMap.adjoint_id]
  have hF (x : U) : C x = -B ((C†) ((L†) x)) := by
    have h := congrArg (fun f : H →L[ℂ] H => f ((L†) x)) hStat
    change C ((B†) ((L†) x)) + B ((C†) ((L†) x)) = 0 at h
    have hId : (B†) ((L†) x) = x := congrArg (fun f : U →L[ℂ] U => f x) hStar
    rw [hId] at h
    exact eq_neg_of_add_eq_zero_left h
  have hR (x : U) : L (C x) = -(C†) ((L†) x) := by rw [hF x, map_neg, hLB]
  constructor
  · ext x
    change C x = B (L (C x))
    rw [hR, map_neg, hF]
  · rw [ContinuousLinearMap.adjoint_comp]
    ext x
    change (C†) ((L†) x) = -L (C x)
    rw [hR, neg_neg]

/-- An injective synthesis map on a finite-dimensional source has a bounded
left inverse, also for an infinite-dimensional Hilbert target. -/
theorem exists_continuous_leftInverse_of_finite_source
    [FiniteDimensional ℂ U] {B : U →L[ℂ] H} (hB : Function.Injective B) :
    ∃ L : H →L[ℂ] U, L ∘L B = ContinuousLinearMap.id ℂ U := by
  let A := (B† ∘L B).toLinearMap
  have hA : Function.Injective A := B.adjoint_comp_self_injective_iff.mpr hB
  obtain ⟨g, hg⟩ := A.exists_leftInverse_of_injective (LinearMap.ker_eq_bot.mpr hA)
  refine ⟨g.toContinuousLinearMap ∘L B†, ?_⟩
  ext x
  exact congrArg (fun f : Module.End ℂ U => f x) hg

/-- Stationarity forces a skew-adjoint internal generator. -/
theorem exists_skewAdjoint_factor_of_stationary
    [FiniteDimensional ℂ U] {B C : U →L[ℂ] H} (hB : Function.Injective B)
    (hStat : C ∘L B† + B ∘L C† = 0) :
    ∃ R : U →L[ℂ] U, C = B ∘L R ∧ R† = -R := by
  obtain ⟨L, hL⟩ := exists_continuous_leftInverse_of_finite_source hB
  exact ⟨L ∘L C, stationary_factor_of_leftInverse hL hStat⟩

/-- An eigenvalue of a skew-adjoint operator is purely imaginary. -/
theorem eigenvalue_re_eq_zero_of_skewAdjoint
    {R : U →L[ℂ] U} (hR : R† = -R) {x : U} (hx : x ≠ 0) {z : ℂ}
    (hEig : R x = z • x) : z.re = 0 := by
  have h := R.adjoint_inner_right x x
  rw [hR, neg_apply, hEig, inner_neg_right,
    inner_smul_right, inner_smul_left, ← neg_mul] at h
  have hz : -z = conj z := mul_right_cancel₀ (inner_self_ne_zero.mpr hx) h
  have hre := congrArg Complex.re hz
  rw [Complex.neg_re, Complex.conj_re] at hre
  linarith

/-- Every derivative eigenvalue represented on the image of B is imaginary.
This step needs no commutation between different derivatives. -/
theorem eigenvalue_re_eq_zero_of_stationary
    [FiniteDimensional ℂ U] {B C : U →L[ℂ] H} (hB : Function.Injective B)
    (hStat : C ∘L B† + B ∘L C† = 0) {x : U} (hx : x ≠ 0) {z : ℂ}
    (hEig : C x = z • B x) : z.re = 0 := by
  obtain ⟨R, hC, hR⟩ := exists_skewAdjoint_factor_of_stationary hB hStat
  apply eigenvalue_re_eq_zero_of_skewAdjoint hR hx
  apply hB
  rw [map_smul, ← hEig, hC]
  rfl

/-- Work on the range of B, so the commutation hypothesis only concerns
the given image. The image need not be the full ambient Hilbert space. -/
theorem exists_imaginary_jointEigenvector_of_stationary
    [FiniteDimensional ℂ U] [Nontrivial U] {B : U →L[ℂ] H} (hB : Function.Injective B)
    (D : ι → Module.End ℂ H) (C : ι → U →L[ℂ] H)
    (hDeriv : ∀ i x, C i x = D i (B x))
    (hStat : ∀ i, C i ∘L B† + B ∘L (C i)† = 0)
    (hComm : ∀ i j x, D i (D j (B x)) = D j (D i (B x))) :
    ∃ (x : U) (χ : ι → ℂ), B x ≠ 0 ∧
      (∀ i, D i (B x) = χ i • B x) ∧ ∀ i, (χ i).re = 0 := by
  let V := LinearMap.range B.toLinearMap
  have hV : V ≠ ⊥ := by
    obtain ⟨x, hx⟩ := exists_ne (0 : U)
    exact V.ne_bot_iff.mpr ⟨B x, ⟨x, rfl⟩, fun h => hx (hB (h.trans (map_zero B).symm))⟩
  have hInv : ∀ i, ∀ y ∈ V, D i y ∈ V := by
    rintro i _ ⟨x, rfl⟩
    obtain ⟨R, hR, -⟩ := exists_skewAdjoint_factor_of_stationary hB (hStat i)
    refine ⟨R x, ?_⟩
    change B (R x) = D i (B x)
    rw [← hDeriv, hR]
    rfl
  have hCommV : ∀ i j, ∀ y ∈ V, D i (D j y) = D j (D i y) := by
    rintro i j _ ⟨x, rfl⟩
    exact hComm i j x
  obtain ⟨y, χ, ⟨x, rfl⟩, hy, hEig⟩ :=
    exists_jointEigenvector_of_invariant D V hV hInv hCommV
  have hx : x ≠ 0 := fun h => hy (h ▸ map_zero B)
  refine ⟨x, χ, hy, hEig, fun i => ?_⟩
  exact eigenvalue_re_eq_zero_of_stationary hB (hStat i) hx ((hDeriv i x).trans (hEig i))

/-- Purely imaginary Helmholtz spectral parameters give an actual real
unit vector, with the same positive wave number. -/
theorem exists_unitDirection_of_imaginary_helmholtz
    {k : ℝ} (hk : 0 < k) {χ : Fin 3 → ℂ}
    (hRe : ∀ i, (χ i).re = 0) (hQuad : ∑ i, χ i ^ 2 = -((k : ℂ) ^ 2)) :
    ∃ d : UnitSphere3, ∀ i, χ i = Complex.I * k * ((d : Space3) i : ℂ) := by
  have hSum : ∑ i, (χ i).im ^ 2 = k ^ 2 := by
    simpa only [pow_two, Complex.re_sum, Complex.mul_re, hRe, zero_mul, zero_sub,
      Complex.neg_re, Complex.ofReal_re, Complex.ofReal_im, sub_zero,
      Finset.sum_neg_distrib, neg_inj] using congrArg Complex.re hQuad
  let d : Space3 := WithLp.toLp 2 (fun i => (χ i).im / k)
  have hd : ‖d‖ ^ 2 = 1 := by
    rw [EuclideanSpace.real_norm_sq_eq]
    change ∑ i, ((χ i).im / k) ^ 2 = 1
    simp only [div_pow, ← Finset.sum_div]
    rw [hSum, div_self (pow_ne_zero _ hk.ne')]
  have hdS : d ∈ Metric.sphere (0 : Space3) 1 := by
    rw [Metric.mem_sphere, dist_zero_right]
    nlinarith [norm_nonneg d]
  refine ⟨⟨d, hdS⟩, fun i => ?_⟩
  change χ i = Complex.I * k * (((χ i).im / k : ℝ) : ℂ)
  apply Complex.ext <;>
    simp [Complex.mul_re, Complex.mul_im, hRe, mul_div_cancel₀ _ hk.ne']

/-- Stationary derivative products, pointwise commutation on the synthesis
image and Helmholtz yield a common eigenvector with a real unit direction. -/
theorem exists_unitDirection_of_stationary_helmholtz
    [FiniteDimensional ℂ U] [Nontrivial U] {B : U →L[ℂ] H} (hB : Function.Injective B)
    (D : Fin 3 → Module.End ℂ H) (C : Fin 3 → U →L[ℂ] H)
    (hDeriv : ∀ i x, C i x = D i (B x))
    (hStat : ∀ i, C i ∘L B† + B ∘L (C i)† = 0)
    (hComm : ∀ i j x, D i (D j (B x)) = D j (D i (B x)))
    {k : ℝ} (hk : 0 < k)
    (hHelm : ∀ x, ∑ i, D i (D i (B x)) = -((k : ℂ) ^ 2) • B x) :
    ∃ (x : U) (d : UnitSphere3), B x ≠ 0 ∧
      ∀ i, D i (B x) = (Complex.I * k * ((d : Space3) i : ℂ)) • B x := by
  obtain ⟨x, χ, hx, hEig, hRe⟩ :=
    exists_imaginary_jointEigenvector_of_stationary hB D C hDeriv hStat hComm
  have hQuad := sum_sq_jointEigenvalues_of_helmholtz hx hEig (hHelm x)
  obtain ⟨d, hd⟩ := exists_unitDirection_of_imaginary_helmholtz hk hRe hQuad
  exact ⟨x, d, hx, fun i => by rw [hEig i, hd i]⟩

end InverseScattering
