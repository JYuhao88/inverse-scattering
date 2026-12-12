module

public import InverseScattering.SheetBarrier
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Linarith

/-! # Trapping a holomorphic slice with a reciprocal distance

The compact superlevel set is provided by the circle geometry. The last
lemma supplies the auxiliary harmonic upper support for a weighted
maximum on a slice. No unramified parametrization is required. -/

public section

open Set
open scoped ComplexConjugate
set_option autoImplicit false
namespace InverseScattering

/-- In the parallel and perpendicular coordinates relative to the imaginary
axis, the squared modulus factors as the two extreme squared distances. -/
theorem phaseSlice_factor (l r t : ℝ) :
    (l^2 + r^2 - t^2)^2 + (2*l*t)^2 =
    (l^2 + (r-t)^2) * (l^2 + (r+t)^2) := by ring

/-- A reciprocal superlevel gives a uniform bound even when the imaginary
axis is perpendicular to the incident direction. -/
theorem phaseSlice_bound {l r t δ ε : ℝ} (hr : 0 ≤ r) (ht : 0 ≤ t)
    (hclear : δ^2 ≤ l^2 + (r-t)^2)
    (hlevel : ε^2 * ((l^2 + r^2 - t^2)^2 + (2*l*t)^2) ≤ 1) :
    (ε*δ)^2 * (l^2 + r^2 + t^2) ≤ 1 := by
  rw [phaseSlice_factor] at hlevel
  rw [mul_pow, mul_assoc]
  apply le_trans _ hlevel
  exact mul_le_mul_of_nonneg_left
    (mul_le_mul hclear (by nlinarith [mul_nonneg hr ht]) (by positivity)
      (by positivity)) (sq_nonneg _)

private theorem phaseSlice_tangent (z w : ℂ) :
    ‖z‖^2 + ‖w‖^2 - (2 * conj w * z).re = ‖z-w‖^2 := by
  simp only [← Complex.normSq_eq_norm_sq, Complex.normSq_apply, Complex.mul_re,
    Complex.mul_im, Complex.conj_re, Complex.conj_im, Complex.sub_re, Complex.sub_im,
    show (2 : ℂ) = 1 + 1 by norm_num, Complex.add_re, Complex.add_im,
    Complex.one_re, Complex.one_im]
  ring

/-- A point above the level and with nonzero test forces a contact above
the level with nonzero test. On a holomorphic disk the coordinate g must
vary, and u supplies the harmonic level function via its real part.
A small positive a is chosen so that the strict seed inequality holds. -/
theorem phaseSlice_contact {X : Type*} [TopologicalSpace X] {K E : Set X}
    {u h g : X → ℂ} {r a ε : ℝ} (ha : 0 < a) (hk : IsCompact K)
    (hu : ContinuousOn u K) (hh : ContinuousOn h K) (hg : ContinuousOn g K)
    (hb : ∀ p ∈ K, ‖g p‖^2 ≤ r)
    (seed : ∃ p ∈ K, h p ≠ 0 ∧ ε + a * (r - ‖g p‖^2) < (u p).re)
    (disk : ∀ p ∈ K, p ∉ E → h p ≠ 0 → ε < (u p).re →
      ∃ (U : Set ℂ) (γ : ℂ → X), IsOpen U ∧ IsPreconnected U ∧ 0 ∈ U ∧
        γ 0 = p ∧ MapsTo γ U K ∧ DifferentiableOn ℂ (h ∘ γ) U ∧
        DifferentiableOn ℂ (u ∘ γ) U ∧ DifferentiableOn ℂ (g ∘ γ) U ∧
        ∃ z ∈ U, g (γ z) ≠ g p) :
    ∃ p ∈ K, p ∈ E ∧ h p ≠ 0 ∧ ε < (u p).re := by
  let χ := fun x => 1 + ε - (u x).re + a * (r - ‖g x‖^2)
  have hc : ContinuousOn χ K := by
    exact (continuousOn_const.sub (Complex.continuous_re.comp_continuousOn hu)).add
      (continuousOn_const.mul (continuousOn_const.sub (hg.norm.pow 2)))
  have hl (p : X) (hp : p ∈ K) (hχ : χ p < 1) : ε < (u p).re := by
    dsimp [χ] at hχ
    linarith [mul_nonneg ha.le (sub_nonneg.mpr (hb p hp))]
  have hs : ∃ q ∈ K, h q ≠ 0 ∧ χ q < 1 := by
    obtain ⟨q, hq, hn, hv⟩ := seed
    exact ⟨q, hq, hn, by dsimp [χ]; linarith⟩
  suffices ht : ∃ p ∈ K, p ∈ E ∧ h p ≠ 0 ∧ χ p < 1 by
    obtain ⟨p, hp, he, hn, hv⟩ := ht
    exact ⟨p, hp, he, hn, hl p hp hv⟩
  apply sheetBarrier_contact hk hh hc hs
  intro p hp he hn hv
  obtain ⟨U, γ, ho, hpc, h0, hγ, hm, hhd, hud, hgd, z, hz, hne⟩ :=
    disk p hp he hn (hl p hp hv)
  let P := fun y => ((1 + ε : ℝ) : ℂ) - u (γ y) +
    (a : ℂ) * (((r + ‖g p‖^2 : ℝ) : ℂ) - 2 * conj (g p) * g (γ y))
  have hd : DifferentiableOn ℂ P U :=
    (differentiableOn_const _ |>.sub hud).add
      ((differentiableOn_const _).mul ((differentiableOn_const _).sub
        ((differentiableOn_const _).mul hgd)))
  have hdiff (y : ℂ) : (P y).re - χ (γ y) = a * ‖g (γ y) - g p‖^2 := by
    rw [← phaseSlice_tangent]
    simp only [P, χ, Complex.add_re, Complex.sub_re, Complex.ofReal_re,
      Complex.re_ofReal_mul]
    ring
  refine ⟨U, γ, P, ho, hpc, h0, hγ, hm, hhd, hd, ?_, ?_, z, hz, ?_⟩
  · have hq := hdiff 0
    rw [hγ, sub_self, norm_zero] at hq
    linarith
  · intro y _
    exact sub_nonneg.mp ((hdiff y).symm ▸ mul_nonneg ha.le (sq_nonneg _))
  · exact sub_pos.mp ((hdiff z).symm ▸ mul_pos ha
      (sq_pos_of_pos (norm_pos_iff.mpr (sub_ne_zero.mpr hne))))

end InverseScattering
