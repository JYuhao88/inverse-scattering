module

public import Mathlib.Analysis.Complex.AbsMax
public import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Tactic.Linarith

/-! # A maximum-modulus barrier on compact sets of continued sheets

A complex slice may ramify. Instead of a smooth chart of the whole slice we
only need one holomorphic disk through a putative maximizer and a strict
holomorphic upper support for the real barrier along that disk. -/

public section

open Set
set_option autoImplicit false

namespace InverseScattering

/-- Maximum modulus rules out a weighted maximum along one disk, including
a branched disk. P supports the real weight function from above. -/
theorem sheetBarrier_disk {U : Set ℂ} (ho : IsOpen U) (hc : IsPreconnected U)
    (h0 : 0 ∈ U) {h P : ℂ → ℂ} {χ : ℂ → ℝ} {a : ℝ} (ha : 0 < a)
    (hh : DifferentiableOn ℂ h U) (hp : DifferentiableOn ℂ P U)
    (hne : h 0 ≠ 0) (he : (P 0).re = χ 0)
    (hbound : ∀ z ∈ U, χ z ≤ (P z).re)
    (hstrict : ∃ z ∈ U, χ z < (P z).re) :
    ¬ IsMaxOn (fun z => ‖h z‖ * Real.exp (a * (1-χ z))) U 0 := by
  intro hmax
  let f := fun z => h z * Complex.exp ((a : ℂ) * (1 - P z))
  have hd : DifferentiableOn ℂ f U :=
    hh.mul (((differentiableOn_const (a : ℂ)).mul ((differentiableOn_const (1 : ℂ)).sub hp)).cexp)
  have hf (z : ℂ) : ‖f z‖ = ‖h z‖ * Real.exp (a * (1-(P z).re)) := by
    simp [f, Complex.norm_exp]
  have hm : IsMaxOn (norm ∘ f) U 0 := by
    intro z hz
    change ‖f z‖ ≤ ‖f 0‖
    rw [hf, hf, he]
    exact le_trans (mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr
      (mul_le_mul_of_nonneg_left (sub_le_sub_left (hbound z hz) _) ha.le))
      (norm_nonneg _)) (hmax hz)
  obtain ⟨z, hz, hlt⟩ := hstrict
  have eq : ‖f z‖ = ‖f 0‖ :=
    Complex.norm_eqOn_of_isPreconnected_of_isMaxOn hc ho hd h0 hm hz
  rw [hf, hf, he] at eq
  have hzpos : 0 < ‖h z‖ := by
    by_contra! hc'
    rw [le_antisymm hc' (norm_nonneg _), zero_mul] at eq
    exact (mul_pos (norm_pos_iff.mpr hne) (Real.exp_pos _)).ne eq
  exact (not_lt_of_ge (hmax hz)) (eq.symm.trans_lt
    (mul_lt_mul_of_pos_left (Real.exp_lt_exp.mpr
      (mul_lt_mul_of_pos_left (sub_lt_sub_left hlt _) ha)) hzpos))

/-- A nonvanishing test propagates from a seed to a contact in the slice.
The local disk and its strict upper support come from the geometry. -/
theorem sheetBarrier_contact {X : Type*} [TopologicalSpace X] {K E : Set X}
    {h : X → ℂ} {χ : X → ℝ} (hK : IsCompact K)
    (hh : ContinuousOn h K) (hc : ContinuousOn χ K)
    (seed : ∃ q ∈ K, h q ≠ 0 ∧ χ q < 1)
    (disk : ∀ p ∈ K, p ∉ E → h p ≠ 0 → χ p < 1 →
      ∃ (U : Set ℂ) (γ : ℂ → X) (P : ℂ → ℂ),
        IsOpen U ∧ IsPreconnected U ∧ 0 ∈ U ∧ γ 0 = p ∧ MapsTo γ U K ∧
        DifferentiableOn ℂ (h ∘ γ) U ∧ DifferentiableOn ℂ P U ∧
        (P 0).re = χ p ∧ (∀ z ∈ U, χ (γ z) ≤ (P z).re) ∧
        (∃ z ∈ U, χ (γ z) < (P z).re)) :
    ∃ p ∈ K, p ∈ E ∧ h p ≠ 0 ∧ χ p < 1 := by
  obtain ⟨q, hq, hn, hs⟩ := seed
  obtain ⟨u, hu, hm⟩ := hK.exists_isMaxOn ⟨q, hq⟩ hh.norm
  have hnq := norm_pos_iff.mpr hn
  have hnu : 0 < ‖h u‖ := hnq.trans_le (hm hq)
  let a := (‖h u‖ / ‖h q‖) / (1 - χ q)
  have ha : 0 < a := div_pos (div_pos hnu hnq) (sub_pos.mpr hs)
  let w := fun x => ‖h x‖ * Real.exp (a * (1 - χ x))
  have hw : ContinuousOn w K :=
    hh.norm.mul ((continuousOn_const.mul (continuousOn_const.sub hc)).rexp)
  have hg : ‖h u‖ < w q := by
    have hl : ‖h u‖ / ‖h q‖ < Real.exp (a * (1 - χ q)) := by
      apply lt_of_lt_of_le _ (Real.add_one_le_exp _)
      dsimp [a]
      rw [div_mul_cancel₀ _ (sub_pos.mpr hs).ne']
      exact lt_add_one _
    exact (div_lt_iff₀ hnq).mp hl |>.trans_eq (mul_comm _ _)
  obtain ⟨p, hp, hmax⟩ := hK.exists_isMaxOn ⟨q, hq⟩ hw
  have hwgt : ‖h u‖ < w p := hg.trans_le (hmax hq)
  have hnp : h p ≠ 0 := by
    intro hc'
    simp [w, hc'] at hwgt
    exact hnu.not_gt hwgt
  have hsmall : χ p < 1 := by
    by_contra! he
    have he' := Real.exp_le_one_iff.mpr
      (mul_nonpos_of_nonneg_of_nonpos ha.le (sub_nonpos.mpr he))
    exact hwgt.not_ge ((mul_le_of_le_one_right (norm_nonneg _) he').trans (hm hp))
  refine ⟨p, hp, ?_, hnp, hsmall⟩
  by_contra hpE
  obtain ⟨U, γ, P, hU, hconn, h0, hγ, hmaps, hd, hP, hbase, hup, hstrict⟩ :=
    disk p hp hpE hnp hsmall
  apply sheetBarrier_disk (χ := χ ∘ γ) hU hconn h0 ha hd hP
    (by simpa only [Function.comp_apply, hγ] using hnp)
    (by simpa only [Function.comp_apply, hγ] using hbase) hup hstrict
  intro z hz
  change w (γ z) ≤ w (γ 0)
  rw [hγ]
  exact hmax (hmaps hz)

end InverseScattering
