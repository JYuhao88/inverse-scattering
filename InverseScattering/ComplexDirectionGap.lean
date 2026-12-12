module

public import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-! # A quantitative gap for small imaginary parts

Scalar steps from the radial response bound to a uniform excluded interval
and from an excluded interval to the calibrated quadratic gap. The PDE
estimates, the free-sphere argument and the calibration are separate inputs.
-/

public section
set_option autoImplicit false
namespace InverseScattering

/-- The weighted estimate absorbs the complex incident growth in each degree. -/
theorem complexDirectionGap_table :
    let a : ℝ := 1.0001
    1.845 + 1.663*a + 1.065*a^2 + 0.276*a^3 + 0.0284*a^4 +
    0.00157*a^5 + 0.000056*a^6 + 0.0000015*81*a^7/(1-0.46*a) < 4.90 := by
  norm_num

/-- The low degrees and the higher-degree second moment control the
scattered modulus on the auxiliary sphere and the exterior ray. -/
theorem complexDirectionGap_sphere {f D V : ℝ}
    (hd : 0 ≤ D) (hd' : D ≤ 4.90)
    (hv : V ≤ 1.845+1.663*1.05+37/9) (he : f^2 ≤ 2*D*V) : f < 9 := by
  have hv' : V ≤ 8 := by linarith
  nlinarith only [he, mul_le_mul_of_nonneg_left hv' hd, hd', sq_nonneg (f-9)]

/-- A common modulus is incompatible with the perturbed incident lower
bound and the outgoing radial bound. Here L is the reference lower bound,
p the attenuation factor and δ the additive perturbation. -/
theorem complexDirectionGap_radial {R t η L δ p z : ℝ}
    (hR : R ≤ 10) (ht : 0 ≤ t) (ht' : t ≤ 0.00001) (he : 0 ≤ η)
    (hL : 0 ≤ L) (hL' : L^2 = 3.8 + η^2)
    (hd : δ ≤ (8+2*η)*(R*t)) (hp : 1-R*t ≤ p)
    (hi : p*(L-δ) ≤ z)
    (ho : 4.48^4*z^2 ≤ 2*4.90*(4*37+40.5*η^2)) : False := by
  have hRt : R*t ≤ 0.0001 := by nlinarith
  have hl : 1 ≤ L := by nlinarith [sq_nonneg η]
  have hl' : η ≤ L := by nlinarith
  have hδ : δ ≤ 0.001*L := by
    linarith only [hd, hl, hl', mul_le_mul_of_nonneg_left hRt
      (by positivity : 0 ≤ 8+2*η)]
  have hz : 0.998*L ≤ z := by
    have haux := mul_le_mul_of_nonneg_right (show 0.9999 ≤ p by linarith)
      (show 0 ≤ L-δ by linarith)
    linarith only [haux, hδ, hi, hL]
  have hz' := pow_le_pow_left₀ (show 0 ≤ 0.998*L by positivity) hz 2
  nlinarith only [hz', ho, hL', sq_nonneg η]

/-- C is the positive calibration factor including the least singular
value. The strict bound no longer contains the generator direction. -/
theorem complexDirectionGap_quadratic {G C t : ℝ}
    (hc : 0 < C) (ht : 0.00001 < t) (hg : C*(1+t^2)*t^2 ≤ G) :
    C*(1+0.0000000001)*0.0000000001 < G := by
  have hs : 0.0000000001 < t^2 := by nlinarith
  have hpoly : (1+0.0000000001)*0.0000000001 < (1+t^2)*t^2 := by
    nlinarith only [hs, sq_nonneg (t^2-0.0000000001)]
  rw [mul_assoc] at hg ⊢
  exact (mul_lt_mul_of_pos_left hpoly hc).trans_le hg

end InverseScattering
