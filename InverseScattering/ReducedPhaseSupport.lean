module

public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Real.Sqrt
public import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-! # A reduced outgoing phase obstruction at an upstream support point -/

public section

namespace InverseScattering

/-- The phase derivative forced by a nodal moving boundary has size at least
\(kr\) at an upstream point. The complex factor accounts for the incident phase. -/
theorem reducedPhase_support_derivative_norm_ge
    {k r μ : ℝ} {c : ℂ} (hk : 0 ≤ k) (hr : 0 ≤ r) (hμ : μ ≤ 0) (hc : ‖c‖ = 1) :
    k * r ≤ ‖c * ((μ : ℂ) + (↑(k * r * (1 - μ)) : ℂ) * Complex.I)‖ := by
  have hphase : 0 ≤ k * r * (1 - μ) := mul_nonneg (mul_nonneg hk hr) (by linarith)
  rw [norm_mul, hc, one_mul]
  calc
    _ ≤ k * r * (1 - μ) := by nlinarith [mul_nonneg (mul_nonneg hk hr) (neg_nonneg.mpr hμ)]
    _ = |(((μ : ℂ) + (↑(k * r * (1 - μ)) : ℂ) * Complex.I).im)| := by
      simp [abs_of_nonneg hphase]
    _ ≤ _ := Complex.abs_im_le_norm _

/-- The exact derivative along a wall curve. The variable \(r\) is its radius
and \(z\) is its axial coordinate, with the latter increasing at unit speed
at the transverse support point. -/
theorem reducedPhase_wall_hasDerivAt
    {r z : ℝ → ℝ} {k t μ : ℝ} (hr : HasDerivAt r μ t) (hz : HasDerivAt z 1 t) :
    HasDerivAt
      (fun s => -(r s : ℂ) * Complex.exp (↑(k * (z s - r s)) * Complex.I))
      (-Complex.exp (↑(k * (z t - r t)) * Complex.I) *
        ((μ : ℂ) + (↑(k * r t * (1 - μ)) : ℂ) * Complex.I)) t := by
  have hp := ((((hz.sub hr).const_mul k).ofReal_comp).mul_const Complex.I).cexp
  refine (hr.ofReal_comp.neg.mul hp).congr_deriv ?_
  simp only [Pi.sub_apply, Pi.neg_apply]
  push_cast
  ring

/-- A compact-layer derivative bound and the upstream phase constraint give a square-root
distance bound, provided the observed radius has \(kr\ge 2\). -/
theorem reducedPhase_support_radius_le
    {k r a M : ℝ} (hMa : 0 ≤ M * a) (hgap : a < r) (hkr : 2 ≤ k * r)
    (hbound : k * r ≤ M * a * (2 + k * r) / (r - a) ^ 2) :
    r ≤ a + Real.sqrt (2 * M * a) := by
  have h := (le_div_iff₀ (sq_pos_of_pos (sub_pos.mpr hgap))).mp hbound
  have hupper : M * a * (2 + k * r) ≤ M * a * (2 * (k * r)) :=
    mul_le_mul_of_nonneg_left (by linarith) hMa
  have hpos : 0 < k * r := by linarith
  have hle : (r - a) ^ 2 * (k * r) ≤ (2 * M * a) * (k * r) := calc
    _ = (k * r) * (r - a) ^ 2 := mul_comm _ _
    _ ≤ M * a * (2 * (k * r)) := h.trans hupper
    _ = _ := by ring
  have hs := le_of_mul_le_mul_right hle hpos
  exact sub_le_iff_le_add'.mp (Real.le_sqrt_of_sq_le hs)

end InverseScattering
