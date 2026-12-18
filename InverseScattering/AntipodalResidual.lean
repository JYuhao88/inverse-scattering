module

public import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Tactic.Linarith

/-!
# Antipodal residuals and stability of a truncated fit

The optical calculation uses the real inner product on a space of regular
amplitudes. The point evaluation need only be linear. The decomposition,
evaluation formula on the kernel, and optical theorem are inputs.

The norm estimates take a perturbation bound as input. They do not assume
an upper bound on the norm of the untruncated incident density.
-/

public section

open scoped InnerProductSpace

set_option autoImplicit false

namespace InverseScattering.AntipodalResidual

/-- Write the correction as its residual plus its component in the
regular kernel. The image of the forward evaluation vector under time
reversal has the same norm. Its mixed product cancels exactly. -/
theorem opticalCancellation {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    (probe : E →ₗ[ℝ] ℝ) (H r z qForward qBack image : E)
    (hsplit : H = r + z) (horth : ⟪r, z⟫_ℝ = 0)
    (hkernel : z = qBack - image) (hiso : ‖image‖ = ‖qForward‖)
    (heval : probe z = ⟪z, qBack⟫_ℝ)
    (hopt : 2 * probe H = ‖H‖ ^ 2) :
    2 * probe r - ‖r‖ ^ 2 = ‖qForward‖ ^ 2 - ‖qBack‖ ^ 2 := by
  rw [hsplit, map_add, heval, norm_add_sq_real, horth] at hopt
  have hcross : 2 * ⟪z, qBack⟫_ℝ - ‖z‖ ^ 2 = ‖qBack‖ ^ 2 - ‖qForward‖ ^ 2 := by
    rw [hkernel, inner_sub_left, real_inner_self_eq_norm_sq, norm_sub_sq_real,
      real_inner_comm qBack image, hiso]
    linarith
  linarith only [hopt, hcross]

variable {X Y : Type*} [NormedAddCommGroup X] [NormedAddCommGroup Y]

/-- A uniform lower bound on the fixed prefix persists for the perturbed
prefix. In particular no mode is lost by the new coordinate map. -/
theorem prefixStability (D U : X →+ Y) (a η : ℝ) (hgap : η < a)
    (hlower : ∀ p, a * ‖p‖ ≤ ‖D p‖) (herr : ∀ p, ‖U p - D p‖ ≤ η * ‖p‖) :
    (∀ p, (a - η) * ‖p‖ ≤ ‖U p‖) ∧ Function.Injective U := by
  have bound (p : X) : (a - η) * ‖p‖ ≤ ‖U p‖ := by
    have htri : ‖D p‖ ≤ ‖U p‖ + ‖U p - D p‖ := by
      simpa only [sub_sub_cancel] using norm_sub_le (U p) (U p - D p)
    rw [sub_mul]
    linarith only [hlower p, herr p, htri]
  refine ⟨bound, ?_⟩
  intro p q he
  have h := bound (p - q)
  rw [map_sub, he, sub_self, norm_zero] at h
  by_contra hne
  exact h.not_gt (mul_pos (sub_pos.mpr hgap) (norm_pos_iff.mpr (sub_ne_zero.mpr hne)))

/-- A bounded residual controls the fitted parameter using only the norm
of the data in the fixed prefix. -/
theorem parameterBound (U : X → Y) (p : X) (b : Y) (c B : ℝ)
    (hlower : c * ‖p‖ ≤ ‖U p‖) (hres : ‖b - U p‖ ≤ B) :
    c * ‖p‖ ≤ ‖b‖ + B := by
  have htri : ‖U p‖ ≤ ‖b‖ + ‖b - U p‖ := by
    simpa only [sub_sub_cancel] using norm_sub_le b (b - U p)
  exact hlower.trans (htri.trans (add_le_add le_rfl hres))

/-- Test each least residual at the other minimizer. The two parameter
norm bounds are independent of the full data norm. -/
theorem minimaDifference (U D : X → Y) (p q : X) (b : Y) (η M : ℝ)
    (hη : 0 ≤ η) (hp : ‖p‖ ≤ M) (hq : ‖q‖ ≤ M)
    (herr : ∀ v, ‖U v - D v‖ ≤ η * ‖v‖)
    (hU : ∀ v, ‖b - U p‖ ≤ ‖b - U v‖)
    (hD : ∀ v, ‖b - D q‖ ≤ ‖b - D v‖) :
    |‖b - U p‖ - ‖b - D q‖| ≤ η * M := by
  have h₁ := dist_triangle b (D q) (U q)
  have h₂ := dist_triangle b (U p) (D p)
  simp only [dist_eq_norm, norm_sub_rev (D q) (U q)] at h₁
  simp only [dist_eq_norm] at h₂
  have ep := (herr p).trans (mul_le_mul_of_nonneg_left hp hη)
  have eq := (herr q).trans (mul_le_mul_of_nonneg_left hq hη)
  refine abs_le.mpr ⟨?_, ?_⟩
  · linarith only [hD p, h₂, ep]
  · linarith only [hU q, h₁, eq]

end InverseScattering.AntipodalResidual
