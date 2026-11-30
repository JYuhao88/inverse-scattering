module

public import InverseScattering.SphericalHankelEnergy
import Mathlib.Topology.Algebra.InfiniteSum.Order
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Real-part lower bounds on an equatorial ray of a sound-soft sphere -/

public section

set_option autoImplicit false

namespace InverseScattering

/-- A normalized outgoing transfer of modulus at most one cannot increase
the real part of a positive combination beyond its total weight. -/
theorem real_part_le_weight_sum {w : ℕ → ℝ} {z : ℕ → ℂ} {m : ℝ} {P : ℂ}
    (hw : ∀ j, 0 ≤ w j) (hz : ∀ j, ‖z j‖ ≤ 1) (hm : HasSum w m)
    (hP : HasSum (fun j => (w j : ℂ) * z j) P) : P.re ≤ m := by
  have hsum := Complex.reCLM.hasSum hP
  apply hasSum_le (g := w) (a₁ := P.re) (a₂ := m) _ hsum hm
  intro j
  change ((w j : ℂ) * z j).re ≤ w j
  simpa only [Complex.mul_re, Complex.ofReal_re, Complex.ofReal_im, zero_mul, sub_zero, mul_one]
    using mul_le_mul_of_nonneg_left ((Complex.re_le_norm (z j)).trans (hz j)) (hw j)

/-- In the equatorial partial-wave expansion, normalize each radial transfer
by t/b. Split the weights into a summable positive part and a finite negative
part. The remaining real-part loss comes only from the negative modes. -/
theorem equatorial_ray_real_lower_bound {ι : Type*} (N : Finset ι)
    {b t : ℝ} (hb : 0 ≤ b) {w : ℕ → ℝ} {H : ℕ → ℂ} {q : ι → ℝ} {A : ι → ℂ}
    {P u : ℂ} (hw : ∀ j, 0 ≤ w j) (hH : ∀ j, ‖H j‖ ≤ 1)
    (hm : HasSum w (1 + ∑ j ∈ N, q j))
    (hP : HasSum (fun j => (w j : ℂ) * H j) P)
    (hu : (t : ℂ) * u = (t : ℂ) - (b : ℂ) * (P - ∑ j ∈ N, (q j : ℂ) * A j)) :
    (t - b) - b * ∑ j ∈ N, q j * (1 - (A j).re) ≤ t * u.re := by
  have hMass := real_part_le_weight_sum hw hH hm hP
  have hEq := congrArg Complex.re hu
  simp only [Complex.mul_re, Complex.sub_re, Complex.ofReal_re, Complex.ofReal_im,
    zero_mul, sub_zero, Complex.re_sum] at hEq
  have hLoss : (∑ j ∈ N, q j * (1 - (A j).re)) =
      (∑ j ∈ N, q j) - ∑ j ∈ N, q j * (A j).re := by
    simp only [mul_sub, mul_one, Finset.sum_sub_distrib]
  rw [hLoss, hEq]
  linarith only [mul_le_mul_of_nonneg_left hMass hb]

/-- A signed-mode loss budget strictly below one gives a quantitative
real-part gap. The bound remains useful arbitrarily close to the inner wall. -/
theorem ray_margin_of_loss_budget {b t η L x : ℝ} (ht : 0 < t)
    (hRay : (t-b) - b*L ≤ t*x) (hBudget : b*L ≤ η*(t-b)) :
    (1-η)*(1-b/t) ≤ x := by
  apply (le_of_mul_le_mul_left (a := t) _ ht)
  field_simp [ht.ne']
  linarith only [hRay, hBudget]

/-- Exact outgoing spherical transfer in dimensionless radii. -/
@[expose] noncomputable def sphericalTransfer (l : ℕ) (b t : ℝ) : ℂ :=
  ((t / b : ℝ) : ℂ) * (outgoingSphericalHankel l t / outgoingSphericalHankel l b)

/-- The positive modes can have arbitrarily high degree. Their contraction
follows from the explicit outgoing Hankel polynomial. Each negative mode
only needs a bound on its individual real-part loss. -/
theorem spherical_ray_margin_of_mode_bounds (N : Finset ℕ)
    {b t L Q : ℝ} (hb : 0 < b) (hbt : b < t) (hL : 0 ≤ L)
    {w q : ℕ → ℝ} {P u : ℂ}
    (hw : ∀ j, 0 ≤ w j) (hq : ∀ j ∈ N, 0 ≤ q j)
    (hm : HasSum w (1 + ∑ j ∈ N, q j)) (hQ : b * ∑ j ∈ N, q j ≤ Q)
    (hP : HasSum (fun j => (w j : ℂ) * sphericalTransfer j b t) P)
    (hu : (t : ℂ) * u = (t : ℂ) - (b : ℂ) *
      (P - ∑ j ∈ N, (q j : ℂ) * sphericalTransfer j b t))
    (hLoss : ∀ j ∈ N, 1 - (sphericalTransfer j b t).re ≤ L * (t-b)) :
    (1 - Q * L) * (1 - b / t) ≤ u.re := by
  have hRay := equatorial_ray_real_lower_bound N hb.le hw
    (fun j => norm_normalized_outgoingSphericalHankel_le_one j hb hbt.le) hm hP hu
  refine ray_margin_of_loss_budget (hb.trans hbt) hRay ?_
  have hSum := Finset.sum_le_sum fun j hj =>
    mul_le_mul_of_nonneg_left (hLoss j hj) (hq j hj)
  rw [← Finset.sum_mul] at hSum
  calc
    _ ≤ b * ((∑ j ∈ N, q j) * (L * (t-b))) := mul_le_mul_of_nonneg_left hSum hb.le
    _ = (b * ∑ j ∈ N, q j) * (L * (t-b)) := by ring
    _ ≤ Q * (L * (t-b)) := mul_le_mul_of_nonneg_right hQ (mul_nonneg hL (sub_nonneg.mpr hbt.le))
    _ = _ := by ring

end InverseScattering
