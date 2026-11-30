module

public import InverseScattering.EscapeRay
public import InverseScattering.SphericalBesselSigns
public import InverseScattering.SphericalQuadrupole
public import InverseScattering.SphericalLowWeights
public import Mathlib.Data.Nat.Factorial.DoubleFactorial
import Mathlib.Analysis.Real.Pi.Bounds

/-! # An enclosing-obstacle exclusion from the two spherical expansion identities -/

public section

open Set Finset

set_option autoImplicit false

namespace InverseScattering

/-- Equatorial Legendre weights at degrees 0, 2, and 2m for m≥2.
The regular spherical Bessel function in the last case is written in
its DLMF power series. -/
@[expose] noncomputable def equatorialSphereWeight (b : ℝ) : ℕ → ℝ
  | 0 => Real.sin b / b
  | 1 => (5/2) * (((3/b^2-1)*Real.sin b - (3/b)*Real.cos b) / b)
  | m+2 =>
    let n := m+2
    let l := 2*n
    (2*(l:ℝ)+1) * ((2*n).choose n : ℝ) / 4^n *
      (b^l / ((2*l+1).doubleFactorial : ℝ)) * regularSphericalSeries (2*(l:ℝ)+3) (b^2/2)

theorem equatorialSphereWeight_high_nonneg {b : ℝ} (hb : 0 < b)
    (hBand : b ≤ 2*Real.pi+1/20) (m : ℕ) : 0 ≤ equatorialSphereWeight b (m+2) := by
  have hUpper : b ≤ 127/20 := by linarith [Real.pi_lt_d2]
  have hs : b^2/2 ≤ 41/2 := by nlinarith [mul_self_le_mul_self hb.le hUpper]
  have hD : (11:ℝ) ≤ 2 * ((2*(m+2):ℕ):ℝ) + 3 := by push_cast; linarith
  have hPos := regularSphericalSeries_pos_high hD (by positivity : 0 ≤ b^2/2) hs
  dsimp only [equatorialSphereWeight]
  positivity

private theorem signed_mode_cost (w a : ℝ) (ha : a ≤ 1) :
    w*a ≤ w + max 0 (-w)*(1-a) := by
  by_cases hw : 0 ≤ w
  · rw [max_eq_left (neg_nonpos.mpr hw), zero_mul, add_zero]
    simpa using mul_le_mul_of_nonneg_left ha hw
  · rw [max_eq_right (neg_nonneg.mpr (le_of_not_ge hw))]
    linarith only [le_refl (w*a)]

/-- The explicit two spherical series identities imply the quantitative
gap throughout the band. All signs and transfer estimates are internal. -/
theorem sphere_equatorial_margin_of_expansions {b t : ℝ} (hb : 0 < b)
    (hBand : b ≤ 2*Real.pi+1/20) (hbt : b < t) {u Z : ℂ}
    (hMass : HasSum (equatorialSphereWeight b) 1)
    (hSeries : HasSum (fun m => (equatorialSphereWeight b m : ℂ) *
      sphericalTransfer (2*m) b t) Z) (hEq : t*u.re = t-b*Z.re) :
    993/251200 * (1-b/t) ≤ u.re := by
  let w := equatorialSphereWeight b
  let A := fun m : ℕ => sphericalTransfer (2*m) b t
  have hTailW := (hasSum_nat_add_iff' 2).mpr hMass
  have hTailZ := (hasSum_nat_add_iff' 2).mpr hSeries
  have hTail := real_part_le_weight_sum (equatorialSphereWeight_high_nonneg hb hBand)
    (fun m => norm_normalized_outgoingSphericalHankel_le_one (2*(m+2)) hb hbt.le)
    hTailW hTailZ
  change (Z - ∑ m ∈ range 2, (w m : ℂ) * A m).re ≤ 1 - ∑ m ∈ range 2, w m at hTail
  simp only [sum_range_succ, sum_range_zero, zero_add, Complex.sub_re, Complex.add_re,
    Complex.mul_re, Complex.ofReal_re, Complex.ofReal_im, zero_mul, sub_zero] at hTail
  have hA (m : ℕ) : (A m).re ≤ 1 := (Complex.re_le_norm _).trans
    (norm_normalized_outgoingSphericalHankel_le_one (2*m) hb hbt.le)
  have h0 := signed_mode_cost (w 0) (A 0).re (hA 0)
  have h2 := signed_mode_cost (w 1) (A 1).re (hA 1)
  have hLoss : Z.re - 1 ≤ max 0 (-(w 0))*(1-(A 0).re) + max 0 (-(w 1))*(1-(A 1).re) := by
    linarith only [hTail,h0,h2]
  have hWeighted := mul_le_mul_of_nonneg_left hLoss hb.le
  rw [mul_add, ← mul_assoc, ← mul_assoc,
    show b * max 0 (-(w 0)) = scaledMonopoleNegativeWeight b from scaledMonopoleNegativeWeight_eq hb,
    show b * max 0 (-(w 1)) = scaledQuadrupoleNegativeWeight b from scaledQuadrupoleNegativeWeight_eq hb]
    at hWeighted
  have hBudget := scaledLowWeights_phaseLoss_le (loss₀ := 1-(A 0).re) (loss₂ := 1-(A 1).re)
    hb hBand (sub_nonneg.mpr hbt.le)
    ((sphericalTransfer_zero_loss hb hbt.le).trans
      (mul_le_mul_of_nonneg_right (by norm_num) (sub_nonneg.mpr hbt.le)))
    (fun hCut => sphericalTransfer_two_loss hCut hbt.le)
  have h := ray_margin_of_loss_budget (hb.trans hbt)
    (show (t-b)-b*(Z.re-1) ≤ t*u.re by rw [hEq]; linarith)
    (hWeighted.trans hBudget)
  norm_num at h ⊢
  exact h

/-- Applying the equatorial series on one closed escaping ray rules out a
physical nested match. The coefficient mass is recovered at the Dirichlet
endpoint. The center-dependent incident phase may be factored out. -/
theorem false_of_sphere_enclosing_match_of_expansions
    {k R a : ℝ} {d e : UnitSphere3} {Di Do : Set Space3} {u v si so : Space3 → ℂ}
    {f : UnitSphere3 → ℂ} (hk : 0 < k) (hR : 0 ≤ R) (ha : 0 < a) (hBand : k*a ≤ 2*Real.pi+1/20)
    (hOpen : IsOpen Do) (hNest : closure Di ⊆ Do) (hConn : IsPreconnected (closure Do)ᶜ)
    (hTail : {x | R < ‖x‖} ⊆ (closure Do)ᶜ) (hAccessible : frontier Do ⊆ closure (closure Do)ᶜ)
    (hu : SoundSoftPlaneWaveField k d Di u si f) (hv : SoundSoftPlaneWaveField k d Do v so f)
    {p : Space3} (hp : p ∈ frontier Di) (phase : ℂ)
    (hSeries : ∀ s ≥ 0, ∃ Z : ℂ,
      HasSum (fun m => (equatorialSphereWeight (k*a) m : ℂ) *
        sphericalTransfer (2*m) (k*a) (k*(a+s))) Z ∧
      k*(a+s)*(u (normalRay p e s)/phase).re = k*(a+s)-(k*a)*Z.re) : False := by
  have hb := mul_pos hk ha
  obtain ⟨V, hvSum, he0⟩ := hSeries 0 le_rfl
  have hA0 (j : ℕ) : sphericalTransfer j (k*a) (k*a) = 1 := by
    simp [sphericalTransfer, div_self hb.ne', outgoingSphericalHankel_ne_zero j hb]
  simp only [add_zero, hA0, mul_one] at hvSum
  simp only [add_zero, normalRay, zero_smul, hu.zeroBoundary hp, Pi.zero_apply, zero_div, Complex.zero_re,
    mul_zero] at he0
  have hOne : V.re = 1 := mul_left_cancel₀ hb.ne' (by linarith only [he0] : (k*a)*V.re = (k*a)*1)
  have hMass : HasSum (equatorialSphereWeight (k*a)) 1 := by
    simpa only [Complex.reCLM_apply, Complex.ofReal_re, hOne] using Complex.reCLM.hasSum hvSum
  obtain ⟨s, hs, _, hz⟩ := exists_ray_zero_of_same_farField hk hR hOpen hNest hConn hTail
    hAccessible hu hv (frontier_subset_closure hp) e
  obtain ⟨Z, hsz, he⟩ := hSeries s hs.le
  have hbt : k*a < k*(a+s) := mul_lt_mul_of_pos_left (by linarith) hk
  have hGap := sphere_equatorial_margin_of_expansions (mul_pos hk ha) hBand hbt hMass hsz he
  rw [hz, zero_div, Complex.zero_re] at hGap
  have hlt : k*a/(k*(a+s)) < 1 := (div_lt_one (mul_pos hk (add_pos ha hs))).mpr hbt
  exact (not_lt_of_ge hGap) (mul_pos (by norm_num) (sub_pos.mpr hlt))

end InverseScattering
