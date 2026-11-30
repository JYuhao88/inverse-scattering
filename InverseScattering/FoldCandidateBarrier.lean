module

public import InverseScattering.WallIntersectionAngle
public import Mathlib.Analysis.Calculus.Deriv.Slope
import Mathlib.Analysis.Calculus.Deriv.Comp
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # The first-contact barrier for characteristic wall graphs -/

public section

open Filter Set Topology

set_option autoImplicit false

namespace InverseScattering

/-- The slope-modulus test without division. This also applies when one of
the zero directions is characteristic. -/
theorem characteristicJet_zero_direction_cross_norm_eq
    {m : ℕ} {c : ℕ → ℂ} {s₁ t₁ s₂ t₂ : ℂ}
    (hm : 0 < m) (hMix : characteristicMixedDerivativeZero m c)
    (hJet : ∃ j : ℕ, j ≤ m ∧ c j ≠ 0)
    (h₁ : characteristicHomogeneousJet m c s₁ t₁ = 0)
    (h₂ : characteristicHomogeneousJet m c s₂ t₂ = 0) :
    ‖s₁ * t₂‖ = ‖s₂ * t₁‖ := by
  have hPure : c m ≠ 0 ∨ c 0 ≠ 0 := by
    obtain ⟨j, hj, hne⟩ := hJet
    by_cases hjm : j = m
    · exact Or.inl (hjm ▸ hne)
    by_cases hj0 : j = 0
    · exact Or.inr (hj0 ▸ hne)
    exact False.elim (hne (characteristicJet_interior_coefficient_zero hMix
      (Nat.pos_of_ne_zero hj0) (lt_of_le_of_ne hj hjm)))
  rw [characteristicHomogeneousJet_eq_pure_powers hm hMix] at h₁ h₂
  have hcross : (s₁ * t₂) ^ m = (s₂ * t₁) ^ m := by
    rw [mul_pow, mul_pow]
    rcases hPure with hc | hc
    · apply mul_left_cancel₀ hc
      rw [← mul_assoc, ← mul_assoc, eq_neg_of_add_eq_zero_left h₁,
        eq_neg_of_add_eq_zero_left h₂]
      ring
    · apply mul_left_cancel₀ hc
      rw [mul_comm (s₁ ^ m), mul_comm (s₂ ^ m), ← mul_assoc, ← mul_assoc,
        eq_neg_of_add_eq_zero_left (by rwa [add_comm] : c 0 * t₂ ^ m + c m * s₂ ^ m = 0),
        eq_neg_of_add_eq_zero_left (by rwa [add_comm] : c 0 * t₁ ^ m + c m * s₁ ^ m = 0)]
      ring
  apply (pow_left_inj₀ (norm_nonneg _) (norm_nonneg _) hm.ne').1
  simpa only [norm_pow] using congrArg norm hcross

/-- The unnormalized real meridian velocities on a zero line are
either parallel to the reference direction or satisfy reciprocity. -/
theorem characteristicJet_foldVelocity_parallel_or_reciprocal
    {m : ℕ} {c : ℕ → ℂ} {u dρ dh : ℝ}
    (hm : 0 < m) (hMix : characteristicMixedDerivativeZero m c)
    (hJet : ∃ j : ℕ, j ≤ m ∧ c j ≠ 0)
    (hu : characteristicHomogeneousJet m c ((u - 1 : ℝ) : ℂ) ((u + 1 : ℝ) : ℂ) = 0)
    (hv : characteristicHomogeneousJet m c ((dρ - dh : ℝ) : ℂ) ((dρ + dh : ℝ) : ℂ) = 0) :
    dρ = u * dh ∨ u * dρ = dh := by
  have h := characteristicJet_zero_direction_cross_norm_eq hm hMix hJet hu hv
  simp only [← Complex.ofReal_mul, Complex.norm_real, Real.norm_eq_abs] at h
  rcases abs_eq_abs.mp h with hSame | hNeg
  · exact Or.inl (by nlinarith only [hSame])
  · exact Or.inr (by nlinarith only [hNeg])

/-- For the meridian direction vectors `(u - 1, u + 1)` and
`(v - 1, v + 1)`, the zero-direction test gives equality or reciprocity. -/
theorem characteristicJet_foldDerivatives_eq_or_mul_eq_one
    {m : ℕ} {c : ℕ → ℂ} {u v : ℝ}
    (hm : 0 < m) (hMix : characteristicMixedDerivativeZero m c)
    (hJet : ∃ j : ℕ, j ≤ m ∧ c j ≠ 0)
    (hu : characteristicHomogeneousJet m c ((u - 1 : ℝ) : ℂ) ((u + 1 : ℝ) : ℂ) = 0)
    (hv : characteristicHomogeneousJet m c ((v - 1 : ℝ) : ℂ) ((v + 1 : ℝ) : ℂ) = 0) :
    u = v ∨ u * v = 1 := by
  rcases characteristicJet_foldVelocity_parallel_or_reciprocal hm hMix hJet hu hv with heq | hrec
  · exact Or.inl (by simpa only [mul_one] using heq.symm)
  · exact Or.inr hrec

/-- Distinct zero directions are reciprocal. Neither can be characteristic,
since a characteristic direction forces the other to coincide with it. -/
theorem characteristicJet_foldDerivatives_mul_eq_one_of_ne
    {m : ℕ} {c : ℕ → ℂ} {u v : ℝ}
    (hm : 0 < m) (hMix : characteristicMixedDerivativeZero m c)
    (hJet : ∃ j : ℕ, j ≤ m ∧ c j ≠ 0) (hne : u ≠ v)
    (hu : characteristicHomogeneousJet m c ((u - 1 : ℝ) : ℂ) ((u + 1 : ℝ) : ℂ) = 0)
    (hv : characteristicHomogeneousJet m c ((v - 1 : ℝ) : ℂ) ((v + 1 : ℝ) : ℂ) = 0) :
    u * v = 1 ∧ u ≠ 1 ∧ u ≠ -1 ∧ v ≠ 1 ∧ v ≠ -1 := by
  have hProd := (characteristicJet_foldDerivatives_eq_or_mul_eq_one hm hMix hJet hu hv).resolve_left hne
  refine ⟨hProd, ?_, ?_, ?_, ?_⟩ <;> intro h <;> apply hne <;>
    rw [h] at hProd ⊢ <;> linarith only [hProd]

/-- At a reciprocal intersection the derivative of the candidate ordinate
minus the reference graph ordinate is strictly positive. -/
theorem foldCandidateGapDerivative_pos {u v : ℝ}
    (hu : 0 ≤ u) (hu₁ : u ≠ 1) (hProd : u * v = 1) :
    0 < v + 1 - ((u + 1) / (u - 1)) * (v - 1) := by
  have huPos : 0 < u := by
    refine lt_of_le_of_ne hu ?_
    intro h
    rw [← h, zero_mul] at hProd
    exact zero_ne_one hProd
  have hv : v = 1 / u := (eq_div_iff huPos.ne').2 (by simpa only [mul_comm] using hProd)
  have hvPos : 0 < v := hv ▸ div_pos zero_lt_one huPos
  have hGap : v + 1 - ((u + 1) / (u - 1)) * (v - 1) = 2 * (1 + v) := by
    field_simp [sub_ne_zero.mpr hu₁]
    nlinarith only [hProd]
  rw [hGap]
  exact mul_pos zero_lt_two (add_pos zero_lt_one hvPos)

/-- A zero reached from nonnegative left values of a differentiable gap has
nonpositive derivative. Only a left neighborhood is used. -/
theorem foldCandidateGap_derivative_nonpos_of_firstContact {g : ℝ → ℝ} {t d : ℝ}
    (hd : HasDerivAt g d t) (hZero : g t = 0)
    (hLeft : ∀ᶠ s in 𝓝[<] t, 0 ≤ g s) :
    d ≤ 0 := by
  let _ : NeBot (𝓝[<] t) := nhdsLT_neBot_of_exists_lt ⟨t - 1, sub_lt_self _ zero_lt_one⟩
  apply le_of_tendsto (hd.tendsto_slope.mono_left (nhdsLT_le_nhdsNE t))
  filter_upwards [hLeft, self_mem_nhdsWithin] with s hg hs
  rw [slope_def_field, hZero, sub_zero]
  exact div_nonpos_of_nonneg_of_nonpos hg (sub_nonpos.mpr (le_of_lt hs))

/-- An analytically represented reference graph cannot be reached for the
first time from above by a candidate with a distinct real meridian slope. -/
theorem foldCandidate_no_firstContact_of_distinct_jet_directions
    {m : ℕ} {c : ℕ → ℂ} {u v t : ℝ} {F S : ℝ → ℝ}
    (hm : 0 < m) (hMix : characteristicMixedDerivativeZero m c)
    (hJet : ∃ j : ℕ, j ≤ m ∧ c j ≠ 0) (hu : 0 ≤ u) (hne : u ≠ v)
    (hU : characteristicHomogeneousJet m c ((u - 1 : ℝ) : ℂ) ((u + 1 : ℝ) : ℂ) = 0)
    (hV : characteristicHomogeneousJet m c ((v - 1 : ℝ) : ℂ) ((v + 1 : ℝ) : ℂ) = 0)
    (hF : HasDerivAt F v t)
    (hS : HasDerivAt S ((u + 1) / (u - 1)) (F t - t))
    (hZero : F t + t = S (F t - t))
    (hLeft : ∀ᶠ s in 𝓝[<] t, S (F s - s) ≤ F s + s) :
    False := by
  obtain ⟨hProd, hu₁, _⟩ :=
    characteristicJet_foldDerivatives_mul_eq_one_of_ne hm hMix hJet hne hU hV
  have hx : HasDerivAt (fun s : ℝ => F s - s) (v - 1) t := hF.sub (hasDerivAt_id t)
  have hSx := HasDerivAt.comp (h := fun s : ℝ => F s - s) t hS hx
  have hDeriv : HasDerivAt (fun s : ℝ => F s + s - S (F s - s))
      (v + 1 - ((u + 1) / (u - 1)) * (v - 1)) t :=
    (hF.add (hasDerivAt_id t)).sub hSx
  have hNonpos := foldCandidateGap_derivative_nonpos_of_firstContact hDeriv
    (sub_eq_zero.mpr hZero) (hLeft.mono fun _ hs => sub_nonneg.mpr hs)
  exact (not_lt_of_ge hNonpos) (foldCandidateGapDerivative_pos hu hu₁ hProd)

/-- If the angular parameter increases through a reciprocal intersection,
a nonnegative reference radial tilt makes both the height velocity and the
derivative of the graph gap strictly positive. -/
theorem foldCandidateAngularGapDerivative_pos {ρ h u dρ dh : ℝ}
    (hu : 0 < u) (hu₁ : u ≠ 1) (hRadial : h ≤ ρ * u)
    (hTransverse : u * dρ = dh) (hAngular : 0 < ρ * dh - h * dρ) :
    0 < dh ∧ 0 < dρ + dh - ((u + 1) / (u - 1)) * (dρ - dh) := by
  have hFactor : 0 < (ρ * u - h) * dρ := by
    rw [← hTransverse] at hAngular
    convert hAngular using 1
    ring
  have hρ : 0 < dρ := by
    by_contra! hh
    exact (not_lt_of_ge (mul_nonpos_of_nonneg_of_nonpos (sub_nonneg.mpr hRadial) hh)) hFactor
  refine ⟨hTransverse ▸ mul_pos hu hρ, ?_⟩
  have hGap : dρ + dh - ((u + 1) / (u - 1)) * (dρ - dh) =
      2 * (u + 1) * dρ := by
    rw [← hTransverse]
    field_simp [sub_ne_zero.mpr hu₁]
    ring
  rw [hGap]
  exact mul_pos (mul_pos zero_lt_two (add_pos hu zero_lt_one)) hρ

/-- The angular barrier follows directly from the nonparallel jet directions;
no division by the candidate height velocity is required. -/
theorem foldCandidateAngularGapDerivative_pos_of_jet
    {m : ℕ} {c : ℕ → ℂ} {ρ h u dρ dh : ℝ}
    (hm : 0 < m) (hMix : characteristicMixedDerivativeZero m c)
    (hJet : ∃ j : ℕ, j ≤ m ∧ c j ≠ 0) (hu : 0 < u)
    (hU : characteristicHomogeneousJet m c ((u - 1 : ℝ) : ℂ) ((u + 1 : ℝ) : ℂ) = 0)
    (hV : characteristicHomogeneousJet m c ((dρ - dh : ℝ) : ℂ) ((dρ + dh : ℝ) : ℂ) = 0)
    (hne : dρ ≠ u * dh) (hRadial : h ≤ ρ * u) (hAngular : 0 < ρ * dh - h * dρ) :
    0 < dh ∧ 0 < dρ + dh - ((u + 1) / (u - 1)) * (dρ - dh) := by
  have hTransverse :=
    (characteristicJet_foldVelocity_parallel_or_reciprocal hm hMix hJet hU hV).resolve_left hne
  have hu₁ : u ≠ 1 := by
    intro h₁
    apply hne
    simpa only [h₁, one_mul] using hTransverse
  exact foldCandidateAngularGapDerivative_pos hu hu₁ hRadial hTransverse hAngular

end InverseScattering
