module

public import Mathlib.Basic.Complex.Basic
import Mathlib.Tactic.LinearCombination

/-!
# Local eliminations for angular traces and curved boundary limits

The angular coordinates, elliptic equations and blow-up limits are inputs.
The checks here eliminate finite jets once these have been obtained.
-/

public section
set_option autoImplicit false
namespace InverseScattering

/-- After dividing the leading kernel column by its second entry, it is
(-S₁-t S₂,1,t). The projective slope satisfies tₓ + t tᵧ = 0. -/
theorem coherent_frame_minor (s sx sy ux uy t tx ty : ℂ) (ht : tx + t * ty = 0) :
    tx * (-sy - ty * s - t * uy) - ty * (-sx - tx * s - t * ux) =
      ty * (sx + t * (sy + ux) + t^2 * uy) := by
  linear_combination (-sy - t * uy) * ht

/-- Compatibility after differentiating the scalar spherical eigenmode
equation in a transverse and a tangential direction. -/
theorem coherent_transport_minor (m l mt lt b w f g e₁ e₂ : ℂ)
    (h₁ : m * f + l * g = e₁)
    (h₂ : (mt - l * w) * f + (m + lt - l * b) * g = e₂) :
    (m^2 + m * (lt - l * b) - l * mt + l^2 * w) * f =
      (m + lt - l * b) * e₁ - l * e₂ := by
  linear_combination (m + lt - l * b) * h₁ - l * h₂

/-- Scaled ellipse transport. B=b/a, C=c/a, E=e/a, T=τ/a, D=ȧ/a.
The directional derivative of G along J∇f is denoted by v. -/
theorem ellipse_jet_transport (B C E T D r G v L L₀ : ℂ)
    (h₁ : L + r*C*G = (4*r+6)*G)
    (h₂ : r*B*L + L₀ + r*(r-1)*B*C*G + r*E*G = (4*r+6)*r*B*G)
    (h₃ : L₀ = B*(L-6*G) + 2*T*v)
    (h₄ : E = 2*B*C + 2*T*D) :
    2 * (T*v + r*T*D*G + 2*r*B*G) = 0 := by
  linear_combination h₂ - (r+1)*B*h₁ - h₃ - r*G*h₄

/-- At an isotropic cone of squared slope 3/2, J is the radial moment
and g the endpoint derivative times the endpoint. The two integrated
equations force the total degree L in terms of the leading angular mode. -/
theorem circular_cone_order (L l J g : ℂ) (hg : g ≠ 0)
    (hh : 2*(L-l+2)*(L+l+2)*J + 5*g = 0)
    (hr : 2*(L-l)*(L-l+2)*J + 3*g = 0) :
    L = 4*l+3 := by
  have h : (L - (4*l+3))*g = 0 := by
    linear_combination ((L-l)/2)*hh - ((L+l+2)/2)*hr
  exact sub_eq_zero.mp ((mul_eq_zero.mp h).resolve_right hg)

end InverseScattering
