module

public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Ring

/-! # Finite trace commutators and stationary response, round 1470

The matrix calculation models separated boundary patches. The trace space,
Green kernel estimates, control of adjacent patches and passage to the
continuum are analytic inputs outside this file. All forms are bilinear.
-/

public section
set_option autoImplicit false

namespace InverseScattering.TraceCommutator

variable {ι : Type*} [Fintype ι]

/-- Off-diagonal jump kernel with quadrature weights w. The arbitrary
diagonal b may include both the row sum and a killing term. -/
noncomputable def form (w b : ι → ℂ) (K : ι → ι → ℂ) (F G : ι → ℂ) : ℂ :=
  (∑ i, b i * F i * G i) - ∑ i, ∑ j, K i j * (w i * F i) * (w j * G j)

/-- Only the kernel needs a symmetry hypothesis. -/
theorem form_symm (w b : ι → ℂ) (K : ι → ι → ℂ) (hs : ∀ i j, K i j = K j i)
    (F G : ι → ℂ) : form w b K F G = form w b K G F := by
  unfold form
  congr 1
  · refine Finset.sum_congr rfl fun i _ => ?_
    ring
  · rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
    rw [hs j i]
    ring

private theorem splitTerms (a b c d x y z t : ℂ) :
    (a - x) + (b - y) - (c - z) - (d - t) =
      (a + b - c - d) + (z + t - x - y) := by ring

/-- The diagonal disappears exactly. Each multiplier contributes one
difference, even when the matrix is not symmetric. -/
theorem double_identity (w b : ι → ℂ) (K : ι → ι → ℂ) (A C F G : ι → ℂ) :
    form w b K (A * F) (C * G) + form w b K (C * F) (A * G) -
      form w b K F (A * C * G) - form w b K (A * C * F) G =
    ∑ i, ∑ j, K i j * (A i - A j) * (C i - C j) * (w i * F i) * (w j * G j) := by
  unfold form
  rw [splitTerms]
  refine (congrArg₂ (fun x y : ℂ => x + y) ?_ ?_).trans (zero_add _)
  · simp only [← Finset.sum_add_distrib, ← Finset.sum_sub_distrib, Pi.mul_apply]
    refine Finset.sum_eq_zero fun i _ => ?_
    ring
  · simp only [← Finset.sum_add_distrib, ← Finset.sum_sub_distrib, Pi.mul_apply]
    refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
    ring

/-- Two Lipschitz differences compensate an inverse-square jump bound.
The formulation permits vanishing distance, including on the diagonal. -/
theorem kernel_bound {k a c : ℂ} {d H L M : ℝ} (hL : 0 ≤ L) (hM : 0 ≤ M)
    (hk : ‖k‖ * d ^ 2 ≤ H) (ha : ‖a‖ ≤ L * d) (hc : ‖c‖ ≤ M * d) :
    ‖k * a * c‖ ≤ H * L * M := by
  rw [norm_mul, norm_mul]
  calc
    _ ≤ ‖k‖ * (L * d) * (M * d) :=
      mul_le_mul (mul_le_mul_of_nonneg_left ha (norm_nonneg _)) hc (norm_nonneg _)
        (mul_nonneg (norm_nonneg _) ((norm_nonneg _).trans ha))
    _ = ‖k‖ * d ^ 2 * L * M := by ring
    _ ≤ _ := mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right hk hL) hM

/-- Weighted L¹ × L¹ control independent of the diagonal and index count. -/
theorem double_bound (w b : ι → ℂ) (K : ι → ι → ℂ) (A C F G : ι → ℂ)
    (d : ι → ι → ℝ) {H L M : ℝ} (hL : 0 ≤ L) (hM : 0 ≤ M)
    (hk : ∀ i j, ‖K i j‖ * d i j ^ 2 ≤ H)
    (ha : ∀ i j, ‖A i - A j‖ ≤ L * d i j) (hc : ∀ i j, ‖C i - C j‖ ≤ M * d i j) :
    ‖form w b K (A * F) (C * G) + form w b K (C * F) (A * G) -
      form w b K F (A * C * G) - form w b K (A * C * F) G‖ ≤
    H * L * M * (∑ i, ‖w i * F i‖) * (∑ j, ‖w j * G j‖) := by
  rw [double_identity]
  refine (norm_sum_le _ _).trans ?_
  calc
    _ ≤ ∑ i, ∑ j, H * L * M * ‖w i * F i‖ * ‖w j * G j‖ := by
      refine Finset.sum_le_sum fun i _ => (norm_sum_le _ _).trans ?_
      refine Finset.sum_le_sum fun j _ => ?_
      rw [norm_mul, norm_mul]
      exact mul_le_mul_of_nonneg_right
        (mul_le_mul_of_nonneg_right (kernel_bound hL hM (hk i j) (ha i j) (hc i j))
          (norm_nonneg _)) (norm_nonneg _)
    _ = _ := by simp only [← Finset.mul_sum, ← Finset.sum_mul]

/-- In the symmetric case the same trace in the two slots gives the
two-term estimate used for the static energy. -/
theorem diagonal_bound (w b : ι → ℂ) (K : ι → ι → ℂ) (hs : ∀ i j, K i j = K j i)
    (A C F : ι → ℂ) (d : ι → ι → ℝ) {H L M : ℝ} (hL : 0 ≤ L) (hM : 0 ≤ M)
    (hk : ∀ i j, ‖K i j‖ * d i j ^ 2 ≤ H)
    (ha : ∀ i j, ‖A i - A j‖ ≤ L * d i j) (hc : ∀ i j, ‖C i - C j‖ ≤ M * d i j) :
    2 * ‖form w b K (A * F) (C * F) - form w b K F (A * C * F)‖ ≤
    H * L * M * (∑ i, ‖w i * F i‖) ^ 2 := by
  have h := double_bound w b K A C F F d hL hM hk ha hc
  rw [form_symm w b K hs (C * F) (A * F), form_symm w b K hs (A * C * F) F,
    show ∀ x y : ℂ, x + x - y - y = 2 * (x - y) from fun x y => by ring,
    norm_mul, show ‖(2 : ℂ)‖ = (2 : ℝ) by simp, mul_assoc (H * L * M), ← sq] at h
  exact h

/-- Simultaneous perturbation of a stationary pair. It suffices to know
the two variational equations along the two actual perturbations. -/
theorem critical_value {E : Type*} [AddCommGroup E] (B : E →+ E →+ ℂ)
    (f g : E →+ ℂ) (x y e t : E) (he : B e y = f e) (ht : B x t = g t) :
    f x + g y - B x y =
    f (x + e) + g (y + t) - B (x + e) (y + t) + B e t := by
  simp only [map_add, AddMonoidHom.add_apply, he, ht]
  ring

end InverseScattering.TraceCommutator
