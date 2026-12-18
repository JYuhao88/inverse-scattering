module

public import InverseScattering.ChamberGround
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Dirichlet layers and the two signs of a trial function

The hypotheses use the residual and the spectral gap of the high projection.
The order of the resolvent and the construction of the trial functions are
analytic inputs, as are the variational estimates on the two diagonal forms.
-/

public section
set_option autoImplicit false
namespace InverseScattering.LayerTransfer

/-- The projected defect is quadratic in the residual norm.
Here m is the squared norm of the high projection and b bounds the
squared dual norm of the residual as well as the cutoff energy. -/
theorem lowPart (g m b high low : ℝ) (hg : 0 < g) (hb : 0 ≤ b)
    (hm : 0 ≤ m) (gap : g*m ≤ high) (dual : high^2 ≤ b*m)
    (cut : 0 ≤ low + high) (upper : low + high ≤ b) :
    -b ≤ g*low ∧ low ≤ b := by
  have hh : 0 ≤ high := le_trans (mul_nonneg hg.le hm) gap
  have hgh : g*high ≤ b := by
    by_contra! h
    have pos : 0 < high := by
      apply lt_of_le_of_ne hh
      intro he
      rw [← he, mul_zero] at h
      exact (not_lt_of_ge hb) h
    have h1 := mul_le_mul_of_nonneg_left dual hg.le
    have h2 := mul_le_mul_of_nonneg_left gap hb
    have h3 := mul_lt_mul_of_pos_right h pos
    nlinarith
  constructor
  · linarith [mul_nonneg hg.le cut]
  · linarith

variable {V : Type*} [AddCommGroup V] [Module ℝ V]

/-- For R the resolvent pairing, u and v the positive and negative parts,
the shifted first eigenvalue and one trial energy control transmission. -/
theorem cross (R : V →ₗ[ℝ] V →ₗ[ℝ] ℝ) (u v : V) (s m b : ℝ)
    (hs : s < 2) (sym : R v u = R u v)
    (plus : (2-s)*R (u+v) (u+v) ≤ m)
    (minus : 2*m - b ≤ 4*R (u-v) (u-v)) :
    16*(2-s)*R u v ≤ 2*s*m + (2-s)*b := by
  have diff : R (u+v) (u+v) - R (u-v) (u-v) = 4*R u v := by
    simp only [map_add, map_sub, LinearMap.add_apply, LinearMap.sub_apply, sym]
    ring
  linarith [mul_le_mul_of_nonneg_left minus (sub_nonneg.mpr hs.le),
    congrArg (fun t : ℝ => (2-s)*t) diff]

end InverseScattering.LayerTransfer
