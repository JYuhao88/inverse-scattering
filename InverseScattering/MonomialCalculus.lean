module

public import InverseScattering.AngularLaplacian
public import Mathlib.Algebra.MvPolynomial.PDeriv
public import Mathlib.Data.Finsupp.Weight
import Mathlib.Analysis.Calculus.ContDiff.Operations
import Mathlib.Analysis.Calculus.FDeriv.Mul
import Mathlib.Data.Finsupp.Order
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Euclidean derivatives of multivariate polynomials -/

public section

open scoped BigOperators ContDiff Laplacian

set_option autoImplicit false

namespace InverseScattering

variable {ι : Type*}

/-- Evaluate a polynomial at the orthonormal Euclidean coordinates. -/
@[expose] noncomputable def ambientPolynomial (P : MvPolynomial ι ℝ)
    (x : EuclideanSpace ℝ ι) : ℝ :=
  MvPolynomial.eval (fun i => x i) P

@[simp] theorem ambientPolynomial_C (c : ℝ) :
    ambientPolynomial (MvPolynomial.C c : MvPolynomial ι ℝ) = fun _ => c := by
  funext x
  simp [ambientPolynomial]

@[simp] theorem ambientPolynomial_X (i : ι) :
    ambientPolynomial (MvPolynomial.X i) = (EuclideanSpace.proj (𝕜 := ℝ) i : _ → ℝ) := by
  funext x
  simp [ambientPolynomial]

theorem ambientPolynomial_add (P Q : MvPolynomial ι ℝ) :
    ambientPolynomial (P + Q) = ambientPolynomial P + ambientPolynomial Q := by
  funext x
  simp [ambientPolynomial]

theorem ambientPolynomial_mul (P Q : MvPolynomial ι ℝ) :
    ambientPolynomial (P * Q) = ambientPolynomial P * ambientPolynomial Q := by
  funext x
  simp [ambientPolynomial]

variable [Fintype ι]

/-- The continuous linear map with the evaluated formal partial derivatives
as coefficients. -/
noncomputable def ambientPolynomialDerivative (P : MvPolynomial ι ℝ)
    (x : EuclideanSpace ℝ ι) : EuclideanSpace ℝ ι →L[ℝ] ℝ :=
  ∑ i, ambientPolynomial (MvPolynomial.pderiv i P) x • EuclideanSpace.proj i

private theorem ambientPolynomialDerivative_X (j : ι) (x : EuclideanSpace ℝ ι) :
    ambientPolynomialDerivative (MvPolynomial.X j) x = EuclideanSpace.proj j := by
  classical
  unfold ambientPolynomialDerivative
  rw [Finset.sum_eq_single j]
  · simp [ambientPolynomial]
  · intro i _ hij
    simp [MvPolynomial.pderiv_X_of_ne hij.symm, ambientPolynomial]
  · simp

/-- The formal partial derivatives give the actual Fréchet derivative of
polynomial evaluation. -/
theorem hasFDerivAt_ambientPolynomial (P : MvPolynomial ι ℝ) (x : EuclideanSpace ℝ ι) :
    HasFDerivAt (ambientPolynomial P) (ambientPolynomialDerivative P x) x := by
  induction P using MvPolynomial.induction_on with
  | C c =>
    have hc : HasFDerivAt (fun _ : EuclideanSpace ℝ ι => c)
        (0 : EuclideanSpace ℝ ι →L[ℝ] ℝ) x := hasFDerivAt_const c x
    simpa [ambientPolynomialDerivative, ambientPolynomial, MvPolynomial.pderiv_C] using hc
  | add P Q hP hQ =>
    rw [ambientPolynomial_add]
    simpa [ambientPolynomialDerivative, ambientPolynomial, add_smul, Finset.sum_add_distrib]
      using hP.add hQ
  | mul_X P j hP =>
    have hX : HasFDerivAt (ambientPolynomial (MvPolynomial.X j))
        (EuclideanSpace.proj (𝕜 := ℝ) j) x := by
      rw [ambientPolynomial_X]
      exact (EuclideanSpace.proj (𝕜 := ℝ) j).hasFDerivAt (x := x)
    have hDerivative : ambientPolynomialDerivative (P * MvPolynomial.X j) x =
        ambientPolynomial P x • EuclideanSpace.proj j +
          ambientPolynomial (MvPolynomial.X j) x • ambientPolynomialDerivative P x := by
      conv_lhs =>
        unfold ambientPolynomialDerivative
        simp only [Derivation.leibniz, smul_eq_mul, ambientPolynomial, map_add, map_mul,
          add_smul, mul_smul, Finset.sum_add_distrib, ← Finset.smul_sum]
      change ambientPolynomial P x • ambientPolynomialDerivative (MvPolynomial.X j) x +
        ambientPolynomial (MvPolynomial.X j) x • ambientPolynomialDerivative P x = _
      rw [ambientPolynomialDerivative_X]
    rw [ambientPolynomial_mul, hDerivative]
    exact hP.mul hX

theorem fderiv_ambientPolynomial (P : MvPolynomial ι ℝ) (x : EuclideanSpace ℝ ι) :
    fderiv ℝ (ambientPolynomial P) x = ambientPolynomialDerivative P x :=
  (hasFDerivAt_ambientPolynomial P x).fderiv

/-- Polynomial evaluation in Euclidean coordinates is smooth. -/
theorem contDiff_ambientPolynomial (P : MvPolynomial ι ℝ) :
    ContDiff ℝ ∞ (ambientPolynomial P) := by
  induction P using MvPolynomial.induction_on with
  | C c =>
    simpa only [ambientPolynomial_C] using
      (contDiff_const : ContDiff ℝ ∞ (fun _ : EuclideanSpace ℝ ι => c))
  | add P Q hP hQ => rw [ambientPolynomial_add]; exact hP.add hQ
  | mul_X P j hP =>
    rw [ambientPolynomial_mul, ambientPolynomial_X]
    exact hP.mul (EuclideanSpace.proj (𝕜 := ℝ) j).contDiff

/-- The Hessian coefficients are the evaluated iterated formal partial
derivatives. -/
theorem fderiv_fderiv_ambientPolynomial (P : MvPolynomial ι ℝ) (x y z : EuclideanSpace ℝ ι) :
    fderiv ℝ (fderiv ℝ (ambientPolynomial P)) x y z =
      ∑ i, (∑ j, ambientPolynomial (MvPolynomial.pderiv j (MvPolynomial.pderiv i P)) x *
        y j) * z i := by
  rw [funext (fderiv_ambientPolynomial P)]
  unfold ambientPolynomialDerivative at *
  have hAt := HasFDerivAt.fun_sum (u := Finset.univ) fun i _ =>
    (hasFDerivAt_ambientPolynomial (MvPolynomial.pderiv i P) x).smul_const
      (EuclideanSpace.proj (𝕜 := ℝ) i)
  rw [hAt.fderiv]
  simp only [ambientPolynomialDerivative, sum_apply,
    ContinuousLinearMap.smulRight_apply, smul_apply, smul_eq_mul, EuclideanSpace.coe_proj]

/-- The Euclidean Laplacian equals the sum of formal unmixed second
partial derivatives of the polynomial. -/
theorem laplacian_ambientPolynomial (P : MvPolynomial ι ℝ) (x : EuclideanSpace ℝ ι) :
    Δ (ambientPolynomial P) x =
      ∑ i, ambientPolynomial (MvPolynomial.pderiv i (MvPolynomial.pderiv i P)) x := by
  classical
  rw [InnerProductSpace.laplacian_eq_iteratedFDeriv_orthonormalBasis _
    (EuclideanSpace.basisFun ι ℝ)]
  simp only [iteratedFDeriv_two_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
    fderiv_fderiv_ambientPolynomial, EuclideanSpace.basisFun_apply, PiLp.single_apply,
    mul_ite, mul_zero, mul_one, Finset.sum_ite_eq', Finset.mem_univ, ite_true]

/-- The first radial derivative of a homogeneous monomial, evaluated in the
direction of the position vector. -/
theorem fderiv_radial_monomial (d : ι →₀ ℕ) (x : EuclideanSpace ℝ ι) :
    fderiv ℝ (ambientPolynomial (MvPolynomial.monomial d 1)) x x =
      (d.degree : ℝ) * ambientPolynomial (MvPolynomial.monomial d 1) x := by
  rw [fderiv_ambientPolynomial]
  simp only [ambientPolynomialDerivative, sum_apply, smul_apply,
    smul_eq_mul, EuclideanSpace.coe_proj]
  have h (i : ι) :
      ambientPolynomial (MvPolynomial.pderiv i (MvPolynomial.monomial d 1)) x * x i =
        (d i : ℝ) * ambientPolynomial (MvPolynomial.monomial d 1) x := by
    calc
      _ = ambientPolynomial
          (MvPolynomial.X i * MvPolynomial.pderiv i (MvPolynomial.monomial d 1)) x := by
        simp [ambientPolynomial, mul_comm]
      _ = _ := by rw [MvPolynomial.X_mul_pderiv_monomial]; simp [ambientPolynomial, nsmul_eq_mul]
  simp_rw [h]
  rw [← Finset.sum_mul, ← Nat.cast_sum, Finsupp.degree_eq_sum]

/-- Two radial derivative slots on a homogeneous monomial give the falling
factorial of its degree. -/
theorem fderiv_fderiv_radial_monomial (d : ι →₀ ℕ) (x : EuclideanSpace ℝ ι) :
    fderiv ℝ (fderiv ℝ (ambientPolynomial (MvPolynomial.monomial d 1))) x x x =
      (d.degree : ℝ) * ((d.degree : ℝ) - 1) * ambientPolynomial (MvPolynomial.monomial d 1) x := by
  let P := MvPolynomial.monomial d (1 : ℝ)
  have hC2 : ContDiffAt ℝ 2 (ambientPolynomial P) x :=
    (contDiff_ambientPolynomial P).contDiffAt.of_le (by decide)
  have hD : ContDiffAt ℝ 1 (fderiv ℝ (ambientPolynomial P)) x := hC2.fderiv_right (by decide)
  have hFunction : (fun y => fderiv ℝ (ambientPolynomial P) y y) =
      (d.degree : ℝ) • ambientPolynomial P := by
    funext y
    exact fderiv_radial_monomial d y
  have hLeft := (hD.differentiableAt_one.hasFDerivAt.clm_apply (hasFDerivAt_id x)).fderiv
  simp only [id_eq] at hLeft
  rw [hFunction] at hLeft
  have hRight := ((hasFDerivAt_ambientPolynomial P x).const_smul (d.degree : ℝ)).fderiv
  have hPoint := congrArg (fun L : EuclideanSpace ℝ ι →L[ℝ] ℝ => L x) (hLeft.symm.trans hRight)
  simp only [add_apply, smul_apply, ContinuousLinearMap.comp_apply, ContinuousLinearMap.id_apply,
    ContinuousLinearMap.flip_apply, smul_eq_mul] at hPoint
  rw [← fderiv_ambientPolynomial] at hPoint
  change fderiv ℝ (fderiv ℝ (ambientPolynomial P)) x x x =
    (d.degree : ℝ) * ((d.degree : ℝ) - 1) * ambientPolynomial P x
  calc
    _ = (d.degree : ℝ) * fderiv ℝ (ambientPolynomial P) x x -
        fderiv ℝ (ambientPolynomial P) x x := by linarith only [hPoint]
    _ = _ := by rw [fderiv_radial_monomial]; ring

/-- Each unmixed second partial of a monomial lowers exactly one exponent
by two, with zero contribution when that exponent is below two. -/
theorem laplacian_ambientMonomial (d : ι →₀ ℕ) (x : EuclideanSpace ℝ ι) :
    Δ (ambientPolynomial (MvPolynomial.monomial d 1)) x =
      ∑ i ∈ Finset.univ.filter (fun i => 2 ≤ d i),
        (d i : ℝ) * ((d i : ℝ) - 1) *
          ambientPolynomial (MvPolynomial.monomial (d - Finsupp.single i 2) 1) x := by
  rw [laplacian_ambientPolynomial, Finset.sum_filter]
  apply Finset.sum_congr rfl
  intro i _
  have hSub : d - Finsupp.single i 1 - Finsupp.single i 1 = d - Finsupp.single i 2 := by
    rw [tsub_tsub, ← Finsupp.single_add]
  simp only [MvPolynomial.pderiv_monomial, hSub, Finsupp.tsub_apply, Finsupp.single_eq_same]
  by_cases hi : 2 ≤ d i
  · have hi' : 1 ≤ d i := by omega
    simp [hi, ambientPolynomial, MvPolynomial.eval_monomial, Nat.cast_sub hi']
  · have hd : d i = 0 ∨ d i = 1 := by omega
    rcases hd with hd | hd <;> simp [hd, ambientPolynomial]

/-- The angular Laplacian of a coordinate monomial on the unit sphere has
its degree term and the degree-two-lower Euclidean Laplacian terms. -/
theorem angular_laplacian_ambientMonomial (d : Fin 3 →₀ ℕ) (x : EuclideanSpace ℝ (Fin 3))
    (hx : ‖x‖ = 1) :
    let f := ambientPolynomial (MvPolynomial.monomial d 1)
    angularDerivative 0 1 (angularDerivative 0 1 f) x +
        angularDerivative 0 2 (angularDerivative 0 2 f) x +
        angularDerivative 1 2 (angularDerivative 1 2 f) x =
      (∑ i ∈ Finset.univ.filter (fun i => 2 ≤ d i),
        (d i : ℝ) * ((d i : ℝ) - 1) *
          ambientPolynomial (MvPolynomial.monomial (d - Finsupp.single i 2) 1) x) -
        (d.degree : ℝ) * ((d.degree : ℝ) + 1) * f x := by
  dsimp only
  have hf := (contDiff_ambientPolynomial (MvPolynomial.monomial d 1)).contDiffAt (x := x)
  rw [angular_laplacian_eq (hf.of_le (by decide)), hx, one_pow, one_smul,
    fderiv_fderiv_radial_monomial, fderiv_radial_monomial, laplacian_ambientMonomial, smul_eq_mul]
  ring

end InverseScattering
