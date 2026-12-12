module

public import Mathlib.Analysis.Normed.Module.FiniteDimension
public import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Analysis.Normed.Group.Constructions
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Angular moments and the sixth-order wall obstruction

The jet estimates start from an injective finite Taylor map, a remainder
bound and the negative-space cone. The scalar recurrence starts from the
exceptional coefficients in the periodic equation. No PDE is assumed as
an axiom or certified here.
-/

public noncomputable section
set_option autoImplicit false
namespace InverseScattering

section
variable {𝕜 E X : Type*} [NontriviallyNormedField 𝕜] [CompleteSpace 𝕜]
  [NormedAddCommGroup E] [NormedSpace 𝕜 E] [FiniteDimensional 𝕜 E]
  [NormedAddCommGroup X] [NormedSpace 𝕜 X]

/-- Remove the shared directions first. The remaining target subspace
and the full jet map have a quantitative joint inverse. -/
theorem aperture_jet_inverse (D : E →ₗ[𝕜] X) (T : Submodule 𝕜 X)
    [FiniteDimensional 𝕜 T] (hi : Function.Injective D)
    (hsep : ∀ z : E, D z ∈ T → D z = 0) :
    ∃ K : ℝ, 0 < K ∧ ∀ (z : E) (p : T),
      ‖(z,p)‖ ≤ K * ‖D z - (p : X)‖ := by
  let J : E × T →ₗ[𝕜] X := D.coprod (-T.subtype)
  have hJ : Function.Injective J := by
    rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
    rintro ⟨z,p⟩ h
    change D z + -(p : X) = 0 at h
    rw [← sub_eq_add_neg] at h
    have he : D z = (p : X) := sub_eq_zero.mp h
    have hz : D z = 0 := hsep z (he.symm ▸ p.property)
    exact Prod.ext (hi (hz.trans (map_zero D).symm))
      (Subtype.ext (he.symm.trans hz))
  obtain ⟨K, hK, h⟩ := J.injective_iff_antilipschitz.mp hJ
  refine ⟨K, by exact_mod_cast hK, ?_⟩
  intro z p
  have hm := h.le_mul_dist (z,p) 0
  rw [map_zero, dist_zero_right, dist_zero_right] at hm
  rw [sub_eq_add_neg]
  exact hm

end

section
variable {X : Type*} [NormedAddCommGroup X]

/-- The estimated moment norm H dominates the projected target norm.
The perturbation of the jet map is charged to H, not to the much larger
norm of the input density. -/
theorem aperture_jet_cutoff (x u p : X) {K ε δ H R : ℝ}
    (hk : 0 < K) (hd : 0 ≤ δ)
    (hs : K * (ε + 2*δ) ≤ 1/2) (hδ : δ ≤ 1/2)
    (hp : ‖p‖ ≤ H) (hi : H ≤ K * ‖u - p‖)
    (ht : ‖u - x‖ ≤ R + ε * H) (hc : ‖x - p‖ ≤ δ * ‖x‖) :
    ‖x‖ ≤ 4*K*R := by
  have hx : ‖x‖ ≤ 2 * H := by
    have h := norm_sub_le (x - p) (-p)
    rw [sub_neg_eq_add, sub_add_cancel, norm_neg] at h
    linarith only [hp, hc, h, mul_le_mul_of_nonneg_right hδ (norm_nonneg x)]
  have hb : ‖u - p‖ ≤ R + (ε + 2*δ)*H := by
    have h := norm_add_le (u - x) (x - p)
    rw [sub_add_sub_cancel] at h
    linarith only [h, ht, hc, mul_le_mul_of_nonneg_left hx hd]
  have hh : 0 ≤ H := (norm_nonneg p).trans hp
  linarith only [hx, hi, mul_le_mul_of_nonneg_left hb hk.le,
    mul_le_mul_of_nonneg_right hs hh]

end

/-- Two independent finite sets of matching jets and conjugates fit
inside the real shell multiplicity after complexification. -/
theorem aperture_jet_budget {𝕜 E V : Type*} [Field 𝕜]
    [AddCommGroup E] [Module 𝕜 E] [FiniteDimensional 𝕜 E]
    [AddCommGroup V] [Module 𝕜 V] [FiniteDimensional 𝕜 V]
    (J : E × E →ₗ[𝕜] V) (h : Function.Injective J) :
    2 * Module.finrank 𝕜 E ≤ Module.finrank 𝕜 V := by
  simpa only [Module.finrank_prod, two_mul] using J.finrank_le_finrank_of_injective h

/-- Positive Fourier modes of the normalized periodic solution at the
exceptional pole. The negative modes are obtained by interchanging p,q. -/
def aperturePoleHalfMean (p q : ℝ) : ℝ :=
  let b := p+q
  let f22 := (p^2+1/3)/4
  let f31 := -(q*f22 + 2*p/3 + q/3 - b/4)
  let f3n := -(p*((q^2+1/3)/4) + 2*q/3 + p/3 - b/4)
  let f33 := -(p*f22 + p/3)/9
  let f42 := -(p*f31 + q*f33 - 2*f22/3 + b*p/4)/4
  let f51 := -q*f42 + 2*f31/3 + (f3n+f33)/3 + b*f22/4 + b/16
  q*f51 - f42/3 - b*f31/4 + b*p/16

/-- No vanishing sixth mean in the exceptional real-coefficient case. -/
theorem aperture_pole_sixth {p q : ℝ} (h : p*q = -1/3) :
    aperturePoleHalfMean p q + aperturePoleHalfMean q p = -(p+q)^2/162 := by
  have hp : p ≠ 0 := by intro he; rw [he, zero_mul] at h; norm_num at h
  have hq : q = (-1/3)/p := (eq_div_iff hp).mpr ((mul_comm q p).trans h)
  rw [hq]
  unfold aperturePoleHalfMean
  dsimp only
  field_simp
  ring

theorem aperture_pole_compatibility {p q b : ℝ} (h : p*q = -1/3) (hb : p+q=b)
    (hmean : aperturePoleHalfMean p q + aperturePoleHalfMean q p = 0) :
    b = 0 := by
  rw [aperture_pole_sixth h, hb] at hmean
  nlinarith


/-- On the dual of a truncated matching ideal let S multiply by
k²-k₀² and T by local coordinates. The weak Dirichlet Green identity
moves S to the other factor. Only on the common kernel of the
coordinate shifts do we require the chamber restriction to be faithful.
In particular we do not assume injectivity on all frequency jets. -/
theorem aperture_frequency_rigidity {ι E X : Type*}
    [Zero E] [NormedAddCommGroup X] [InnerProductSpace ℝ X]
    (S : E → E) (T : ι → E → E) (order : E → ℕ) (U : E → X)
    (hu : U 0 = 0)
    (hcomm : ∀ i b, S (T i b) = T i (S b))
    (hord : ∀ i b, T i b ≠ 0 → order (T i b) < order b)
    (hgreen : ∀ b c, inner ℝ (U (S b)) (U c) = inner ℝ (U b) (U (S c)))
    (hker : ∀ c, (∀ i, T i c = 0) → S c = 0 ∧ (U c = 0 → c = 0))
    (b : E) : S b = 0 := by
  suffices h : ∀ n : ℕ, ∀ w, order (S w) ≤ n → S w = 0 from h _ b le_rfl
  intro n
  induction n using Nat.strong_induction_on with
  | h n ih =>
    intro w hn
    have hzero : ∀ i, T i (S w) = 0 := by
      intro i
      by_contra hne
      have hl := lt_of_lt_of_le (hord i (S w) hne) hn
      have hh := ih _ hl (T i w) (by rw [hcomm])
      exact hne ((hcomm i w).symm.trans hh)
    obtain ⟨hs, hi⟩ := hker _ hzero
    apply hi
    have hw := hgreen w (S w)
    rw [hs, hu, inner_zero_right] at hw
    exact inner_self_eq_zero.mp hw

end InverseScattering
