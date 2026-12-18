module

public import InverseScattering.ChamberGround
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Local boundary energy and a five-node comparison

The harmonic extension estimates and the scattering problem are external.
The last three identities refer to a finite network coupled to the exterior.
-/

public section
set_option autoImplicit false
namespace InverseScattering.WallCutoff

variable {V : Type*} [AddCommGroup V] [Module ℝ V]

/-- Symmetric form of the double commutator with a real cutoff.
The last application of symmetry moves multiplication across the pairing. -/
theorem cutoff (P : V →ₗ[ℝ] V →ₗ[ℝ] ℝ) (A M : V →ₗ[ℝ] V)
    (sym : ∀ x y, P x y = P y x)
    (adj : ∀ x y, P x (A y) = P (A x) y)
    (mult : ∀ x y, P x (M y) = P (M x) y)
    (g : V) :
    P g (A (M (M g)) - 2 • M (A (M g)) + M (M (A g))) =
      2 * (P (M (M g)) (A g) - P (M g) (A (M g))) := by
  rw [map_add, map_sub, two_smul, map_add, adj g, sym (A g),
      mult g (A (M g)), mult g (M (A g)), mult (M g) (A g)]
  ring

/-- A weighted trace cost is absorbed using the local missing volume. -/
theorem absorb (x y t r C : ℝ)
    (h : x^2 + y ≤ C*r + C*t) (ht : t^2 ≤ r*x^2) (hr : 0 < r) :
    x^2 + 2*y ≤ (2*C+C^2)*r := by
  apply le_of_mul_le_mul_left _ hr
  nlinarith [sq_nonneg (C*r - t), mul_le_mul_of_nonneg_left h hr.le]

/-- Schur complement of the lower two nodes at frequency one. -/
theorem schur (h l x y z u v : ℝ) :
    let a := u - h*(2*l*x+l*y+3*z)
    let b := v - h*(l*x+2*l*y+3*z)
    h^2*(l^2*(x^2+y^2)-3*z^2) - 2*h*((l*x+z)*u+(l*y+z)*v)
      + 2*(u^2-u*v+v^2)/3 =
    -h^2*(l*x+l*y+3*z)^2 + (a^2+b^2+(a-b)^2)/3 := by
  dsimp
  ring

/-- The two real modes, tested simultaneously for arbitrary coefficients. -/
theorem modes (h l x y : ℝ) :
    let z := -(l/3)*(x+y)
    let u := h*l*x
    let v := h*l*y
    h^2*l^2*x - h*l*u = 0 ∧ h^2*l^2*y - h*l*v = 0 ∧
    -3*h^2*z - h*(u+v) = 0 ∧
    (2*u-v)/3 - h*(l*x+z) = 0 ∧
    (2*v-u)/3 - h*(l*y+z) = 0 := by
  dsimp
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> ring

/-- The same conductances read out both components at every wall point. -/
theorem wall (h l M B q₁ q₂ x y g₃ g₄ g₅ : ℝ)
    (a : M*l*g₃ = 3*B) (b : M*h*l*g₄ = B-q₁) (c : M*h*l*g₅ = B-q₂) :
    -M*(g₃*(-(l/3)*(x+y)) + g₄*h*l*x + g₅*h*l*y) = x*q₁ + y*q₂ := by
  linarith [congrArg (fun t : ℝ => t*(x+y)) a,
    congrArg (fun t : ℝ => t*x) b, congrArg (fun t : ℝ => t*y) c]

end InverseScattering.WallCutoff
