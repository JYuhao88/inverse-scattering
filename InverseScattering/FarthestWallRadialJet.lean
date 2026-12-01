module

public import Mathlib.Analysis.SpecialFunctions.ExpDeriv
public import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Complex.RealDeriv
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-! # Reduced radial jets at a Dirichlet wall -/

public noncomputable section

set_option autoImplicit false

namespace InverseScattering

@[expose] def radialWeightedPhase (q : ℂ) (s : ℝ) : ℂ :=
  (s : ℂ) * Complex.exp ((s : ℂ) * q)

@[expose] def radialWeightedPhaseDerivative (q : ℂ) (s : ℝ) : ℂ :=
  Complex.exp ((s : ℂ) * q) * (1 + (s : ℂ) * q)

@[expose] def radialWeightedPhaseSecondDerivative (q : ℂ) (s : ℝ) : ℂ :=
  Complex.exp ((s : ℂ) * q) * (2 * q + (s : ℂ) * q ^ 2)

private theorem hasDerivAt_radialPhase (q : ℂ) (s : ℝ) :
    HasDerivAt (fun y : ℝ => Complex.exp ((y : ℂ) * q))
      (Complex.exp ((s : ℂ) * q) * q) s := by
  simpa only [id_eq, Complex.ofReal_one, one_mul] using
    ((hasDerivAt_id s).ofReal_comp.mul_const q).cexp

theorem hasDerivAt_radialWeightedPhase (q : ℂ) (s : ℝ) :
    HasDerivAt (radialWeightedPhase q) (radialWeightedPhaseDerivative q s) s := by
  have h := ((hasDerivAt_id s).ofReal_comp).mul (hasDerivAt_radialPhase q s)
  refine h.congr_deriv ?_
  simp only [radialWeightedPhaseDerivative, id_eq, Complex.ofReal_one]
  ring

theorem hasDerivAt_radialWeightedPhaseDerivative (q : ℂ) (s : ℝ) :
    HasDerivAt (radialWeightedPhaseDerivative q) (radialWeightedPhaseSecondDerivative q s) s := by
  have hPhase := hasDerivAt_radialPhase q s
  have hProduct : HasDerivAt (fun y : ℝ => 1 + (y : ℂ) * q) q s := by
    simpa only [id_eq, Complex.ofReal_one, one_mul, zero_add] using
      HasDerivAt.fun_add (hasDerivAt_const s (1 : ℂ)) (((hasDerivAt_id s).ofReal_comp).mul_const q)
  refine (hPhase.mul hProduct).congr_deriv ?_
  simp only [radialWeightedPhaseSecondDerivative]
  ring

/-- First product-jet component of a field after multiplication by the radial factor. -/
@[expose] def radialReducedDerivative (q : ℂ) (u u₁ : ℝ → ℂ) (s : ℝ) : ℂ :=
  radialWeightedPhaseDerivative q s * u s + radialWeightedPhase q s * u₁ s

/-- Second product-jet component, evaluated at a single radius. -/
@[expose] def radialReducedSecondDerivative (q : ℂ) (u u₁ u₂ : ℂ) (s : ℝ) : ℂ :=
  radialWeightedPhaseSecondDerivative q s * u +
    2 * radialWeightedPhaseDerivative q s * u₁ + radialWeightedPhase q s * u₂

theorem hasDerivWithinAt_radialReduced {u u₁ : ℝ → ℂ} {T : Set ℝ} {r : ℝ}
    (q : ℂ) (hu : HasDerivWithinAt u (u₁ r) T r) :
    HasDerivWithinAt (fun s => radialWeightedPhase q s * u s)
      (radialReducedDerivative q u u₁ r) T r :=
  (hasDerivAt_radialWeightedPhase q r).hasDerivWithinAt.mul hu

theorem hasDerivWithinAt_radialReducedDerivative {u u₁ : ℝ → ℂ} {u₂ : ℂ}
    {T : Set ℝ} {r : ℝ} (q : ℂ) (hu : HasDerivWithinAt u (u₁ r) T r)
    (hu₁ : HasDerivWithinAt u₁ u₂ T r) :
    HasDerivWithinAt (radialReducedDerivative q u u₁)
      (radialReducedSecondDerivative q (u r) (u₁ r) u₂ r) T r := by
  have hA := (hasDerivAt_radialWeightedPhaseDerivative q r).hasDerivWithinAt.mul hu
  have hB := (hasDerivAt_radialWeightedPhase q r).hasDerivWithinAt.mul hu₁
  refine (HasDerivWithinAt.add hA hB).congr_deriv ?_
  unfold radialReducedSecondDerivative
  ring

/-- Reduction of the second normal wall equation at a zero of the total
field. The product-jet lemmas apply in particular to exterior right derivatives. -/
theorem radialReduced_wall_equation {k H r : ℝ} {u u₁ : ℝ → ℂ} {u₂ : ℂ}
    (hr : r ≠ 0) (hZero : u r = 0) (hWall : u₂ + (H : ℂ) * u₁ r = 0) :
    let q : ℂ := -(k : ℂ) * Complex.I
    radialReducedSecondDerivative q (u r) (u₁ r) u₂ r +
      (2 * (k : ℂ) * Complex.I + (H : ℂ) - 2 / (r : ℂ)) *
        radialReducedDerivative q u u₁ r = 0 := by
  have hrC : (r : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr hr
  have h₂ : u₂ = -((H : ℂ) * u₁ r) := eq_neg_of_add_eq_zero_left hWall
  simp only [radialReducedSecondDerivative, radialReducedDerivative, radialWeightedPhase,
    radialWeightedPhaseDerivative, hZero, h₂, mul_zero, zero_add]
  field_simp
  ring

/-- Factor out the incident phase from the reduced wall equation. The
frequency parameter μ is the cosine between incident and radial directions. -/
theorem radialWall_scatteredJet_factor {k μ η r : ℝ} {F₁ F₂ : ℂ}
    (hReduced :
      radialWeightedPhaseSecondDerivative (-(k * (1 - μ) : ℝ) * Complex.I) r + F₂ +
        (2 * (k : ℂ) * Complex.I + (η : ℂ)) *
          (radialWeightedPhaseDerivative (-(k * (1 - μ) : ℝ) * Complex.I) r + F₁) = 0) :
    (k : ℂ) ^ 2 * (1 - (μ : ℂ) ^ 2) * (r : ℂ) + 2 * (k : ℂ) * Complex.I * (μ : ℂ) +
      (η : ℂ) * (1 - (k : ℂ) * (1 - (μ : ℂ)) * (r : ℂ) * Complex.I) =
      -Complex.exp (((k : ℂ) * (1 - (μ : ℂ)) * (r : ℂ)) * Complex.I) *
        (F₂ + 2 * (k : ℂ) * Complex.I * F₁ + (η : ℂ) * F₁) := by
  let freq := (k : ℂ) * (1 - (μ : ℂ))
  let p := freq * (r : ℂ) * Complex.I
  let B := (k : ℂ) ^ 2 * (1 - (μ : ℂ) ^ 2) * (r : ℂ) + 2 * (k : ℂ) * Complex.I * (μ : ℂ) +
    (η : ℂ) * (1 - freq * (r : ℂ) * Complex.I)
  let g := F₂ + 2 * (k : ℂ) * Complex.I * F₁ + (η : ℂ) * F₁
  have hexp : (r : ℂ) * (-(k * (1 - μ) : ℝ) * Complex.I) = -p := by
    push_cast
    dsimp [p, freq]
    ring
  have hEq : Complex.exp (-p) * B + g = 0 := by
    unfold radialWeightedPhaseSecondDerivative radialWeightedPhaseDerivative at hReduced
    rw [hexp] at hReduced
    push_cast at hReduced
    generalize Complex.exp (-p) = e at hReduced ⊢
    convert hReduced using 1
    dsimp [B, g, p, freq]
    ring_nf
    simp
    ring
  have hProd := congrArg (Complex.exp p * ·) hEq
  change B = -Complex.exp p * g
  have hCancel : Complex.exp p * Complex.exp (-p) = 1 := by
    rw [← Complex.exp_add, add_neg_cancel, Complex.exp_zero]
  rw [mul_add, ← mul_assoc, hCancel, one_mul, mul_zero] at hProd
  simpa only [neg_mul] using eq_neg_of_add_eq_zero_left hProd

private theorem radialReduced_plane_first
    (q a : ℂ) (r : ℝ) (f f₁ : ℝ → ℂ) :
    radialReducedDerivative q
        (fun s : ℝ => Complex.exp ((s : ℂ) * a) + f s)
        (fun s : ℝ => Complex.exp ((s : ℂ) * a) * a + f₁ s) r =
      radialWeightedPhaseDerivative (q + a) r + radialReducedDerivative q f f₁ r := by
  simp only [radialReducedDerivative, radialWeightedPhaseDerivative, radialWeightedPhase,
    mul_add, Complex.exp_add]
  ring

private theorem radialReduced_plane_second (q a : ℂ) (r : ℝ) (f f₁ f₂ : ℂ) :
    radialReducedSecondDerivative q (Complex.exp ((r : ℂ) * a) + f)
        (Complex.exp ((r : ℂ) * a) * a + f₁) (Complex.exp ((r : ℂ) * a) * a ^ 2 + f₂) r =
      radialWeightedPhaseSecondDerivative (q + a) r +
        radialReducedSecondDerivative q f f₁ f₂ r := by
  simp only [radialReducedSecondDerivative, radialWeightedPhaseSecondDerivative,
    radialWeightedPhaseDerivative, radialWeightedPhase, mul_add, Complex.exp_add]
  ring

/-- The actual weighted scattered field has these two exterior radial jets,
and the Dirichlet and second normal wall conditions force the incident
factorization at the endpoint. -/
theorem radialWall_scatteredJet_of_exterior_derivatives
    {k H μ r : ℝ} {f f₁ : ℝ → ℂ} {f₂ : ℂ} (hr : r ≠ 0)
    (hf : HasDerivWithinAt f (f₁ r) (Set.Ici r) r)
    (hf₁ : HasDerivWithinAt f₁ f₂ (Set.Ici r) r)
    (hZero : Complex.exp ((r : ℂ) * ((k : ℂ) * (μ : ℂ) * Complex.I)) + f r = 0)
    (hWall : Complex.exp ((r : ℂ) * ((k : ℂ) * (μ : ℂ) * Complex.I)) *
        ((k : ℂ) * (μ : ℂ) * Complex.I) ^ 2 + f₂ +
      (H : ℂ) * (Complex.exp ((r : ℂ) * ((k : ℂ) * (μ : ℂ) * Complex.I)) *
        ((k : ℂ) * (μ : ℂ) * Complex.I) + f₁ r) = 0) :
    let q : ℂ := -(k : ℂ) * Complex.I
    let η : ℝ := H - 2 / r
    let F₁ := radialReducedDerivative q f f₁ r
    let F₂ := radialReducedSecondDerivative q (f r) (f₁ r) f₂ r
    HasDerivWithinAt (fun s => radialWeightedPhase q s * f s) F₁ (Set.Ici r) r ∧
      HasDerivWithinAt (radialReducedDerivative q f f₁) F₂ (Set.Ici r) r ∧
      (k : ℂ) ^ 2 * (1 - (μ : ℂ) ^ 2) * (r : ℂ) + 2 * (k : ℂ) * Complex.I * (μ : ℂ) +
        (η : ℂ) * (1 - (k : ℂ) * (1 - (μ : ℂ)) * (r : ℂ) * Complex.I) =
        -Complex.exp (((k : ℂ) * (1 - (μ : ℂ)) * (r : ℂ)) * Complex.I) *
          (F₂ + 2 * (k : ℂ) * Complex.I * F₁ + (η : ℂ) * F₁) := by
  dsimp only
  let q := -(k : ℂ) * Complex.I
  let a := (k : ℂ) * (μ : ℂ) * Complex.I
  let u (s : ℝ) := Complex.exp ((s : ℂ) * a) + f s
  let u₁ (s : ℝ) := Complex.exp ((s : ℂ) * a) * a + f₁ s
  let u₂ := Complex.exp ((r : ℂ) * a) * a ^ 2 + f₂
  refine ⟨hasDerivWithinAt_radialReduced q hf,
    hasDerivWithinAt_radialReducedDerivative q hf hf₁, ?_⟩
  apply radialWall_scatteredJet_factor
  have h := radialReduced_wall_equation (k := k) (u := u) (u₁ := u₁) (u₂ := u₂) hr hZero hWall
  dsimp only at h
  change radialReducedSecondDerivative q (u r) (u₁ r) u₂ r +
    (2 * (k : ℂ) * Complex.I + (H : ℂ) - 2 / (r : ℂ)) * radialReducedDerivative q u u₁ r = 0 at h
  have hPhase : q + a = -(k * (1 - μ) : ℝ) * Complex.I := by
    dsimp [q, a]
    push_cast
    ring
  have hCoeff : 2 * (k : ℂ) * Complex.I + (H : ℂ) - 2 / (r : ℂ) =
      2 * (k : ℂ) * Complex.I + ((H - 2 / r : ℝ) : ℂ) := by
    push_cast
    ring
  dsimp only [u, u₁, u₂] at h
  rw [radialReduced_plane_second, radialReduced_plane_first, hPhase, hCoeff] at h
  exact h

end InverseScattering
