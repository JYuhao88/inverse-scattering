module

public import InverseScattering.MeridianContactStability
public import InverseScattering.MeridianCriticalLimit
public import Mathlib.Topology.MetricSpace.Pseudo.Basic
import Mathlib.Analysis.Calculus.Deriv.Add
import Mathlib.Topology.Order.OrderClosed
import Mathlib.Tactic.Linarith

/-! # Local exclusion from a converging two-wall critical configuration -/

public section

open Filter Set
open scoped Topology

set_option autoImplicit false

namespace InverseScattering

/-- A sequence of wall pairs approaching the same reference profile in uniform
(C^1) cannot obey the stated reflection implication at a nonresonant limit.
The implication supplies a minimum of the receiver abscissa if the receiver
ordinate drops below the donor contact value after a transverse contact. -/
theorem meridian_local_exclusion_of_tendsto
    {ι : Type*} {l : Filter ι} [NeBot l] {R s t : ℝ}
    {F : ℝ → ℝ} {Fₙ Gₙ : ι → ℝ → ℝ} {sₙ Hₙ : ι → ℝ}
    (hF : ContinuousOn F (Icc 0 R)) (hF' : ContinuousOn (deriv F) (Icc 0 R))
    (hFu : TendstoUniformlyOn Fₙ F l (Icc 0 R))
    (hFdu : TendstoUniformlyOn (fun n => deriv (Fₙ n)) (deriv F) l (Icc 0 R))
    (hGu : TendstoUniformlyOn Gₙ F l (Icc 0 R))
    (hGdu : TendstoUniformlyOn (fun n => deriv (Gₙ n)) (deriv F) l (Icc 0 R))
    (hs : s ∈ Icc 0 R) (ht : t ∈ Icc 0 R) (htR : t < R)
    (hsₙ : Tendsto sₙ l (𝓝[Icc 0 R] s)) (hHₙ : Tendsto Hₙ l (𝓝[Icc 0 R] t))
    (hConfig : ∀ᶠ n in l,
      DifferentiableAt ℝ (Fₙ n) (sₙ n) ∧ DifferentiableAt ℝ (Fₙ n) (Hₙ n) ∧
      deriv (fun h => Fₙ n h - h) (sₙ n) = 0 ∧
      deriv (fun h => Fₙ n h + h) (Hₙ n) ≤ 0 ∧
      Fₙ n (sₙ n) - sₙ n = Fₙ n (Hₙ n) + Hₙ n)
    (hNR : deriv F s = 1 → F s - s = F t + t → deriv F t ≠ -1)
    (hGdiff : ∀ᶠ n in l, ∀ u ∈ Icc 0 R, DifferentiableAt ℝ (Gₙ n) u)
    (hReflect : ∀ᶠ n in l, ∀ T ∈ Icc 0 R, Hₙ n < T →
      deriv (fun h => Fₙ n h + h) (Hₙ n) < 0 →
      Gₙ n T + T < Fₙ n (Hₙ n) + Hₙ n →
      ∃ u ∈ Ioo (Hₙ n) T, IsLocalMin (fun h => Gₙ n h - h) u) : False := by
  obtain ⟨hCrit, hEqual, hWeak⟩ :=
    meridianCriticalLimit_of_tendsto hF hF' hFu hFdu hs ht hsₙ hHₙ hConfig
  have hStrict := lt_of_le_of_ne hWeak (hNR hCrit hEqual)
  let η : ℝ := (-1 - deriv F t) / 3
  have hη : 0 < η := by dsimp [η]; linarith
  obtain ⟨δ, hδ, hLoc⟩ := Metric.continuousWithinAt_iff.mp (hF' t ht) η hη
  let T := t + min δ (R - t) / 2
  have hHalfPos : 0 < min δ (R - t) / 2 :=
    div_pos (lt_min hδ (sub_pos.mpr htR)) (by norm_num)
  have hHT : t < T := by dsimp [T]; linarith
  have hTin : T ∈ Icc 0 R := by
    have hle := min_le_right δ (R - t)
    change 0 ≤ T ∧ T ≤ R
    constructor
    · exact ht.1.trans hHT.le
    · dsimp [T]; linarith
  have hTNear : T < t + δ := by
    have hle := min_le_left δ (R - t)
    dsimp [T]
    linarith
  have hHH := tendsto_nhdsWithin_iff.mp hHₙ
  have hHlo : ∀ᶠ n in l, t - δ < Hₙ n :=
    tendsto_const_nhds.eventually_lt hHH.1 (by linarith)
  have hHhi : ∀ᶠ n in l, Hₙ n < T :=
    hHH.1.eventually_lt tendsto_const_nhds hHT
  have hDonorSlope :=
    (hFdu.tendsto_comp (hF' t ht) hHₙ).eventually_lt
      (g := fun _ => (-1 : ℝ)) tendsto_const_nhds hStrict
  have hGnear := Metric.tendstoUniformlyOn_iff.mp hGdu η hη
  have hGap :
      Tendsto (fun n => Gₙ n (Hₙ n) + Hₙ n - (Fₙ n (Hₙ n) + Hₙ n)) l (𝓝 0) := by
    have hGv := (hGu.tendsto_comp (hF t ht) hHₙ).add hHH.1
    have hFv := (hFu.tendsto_comp (hF t ht) hHₙ).add hHH.1
    simpa only [sub_self] using hGv.sub hFv
  have hWidth : Tendsto (fun n => η * (T - Hₙ n)) l (𝓝 (η * (T - t))) :=
    tendsto_const_nhds.mul (tendsto_const_nhds.sub hHH.1)
  have hGapEventually := hGap.eventually_lt hWidth (mul_pos hη (sub_pos.mpr hHT))
  have hBad : ∀ᶠ n in l, False := by
    filter_upwards [hConfig, hReflect, hGdiff, hHlo, hHhi, hHH.2, hDonorSlope, hGnear,
      hGapEventually] with n hC hRefl hDiff hLo hHi hHmem hSlope hNear hExcess
    have hSubset : Icc (Hₙ n) T ⊆ Icc 0 R :=
      fun _ hu => ⟨hHmem.1.trans hu.1, hu.2.trans hTin.2⟩
    have hD : ∀ u ∈ Ioo (Hₙ n) T,
        HasDerivAt (Gₙ n) (deriv (Gₙ n) u) u ∧ deriv (Gₙ n) u + 1 ≤ -η := by
      intro u hu
      have huD := hSubset (Ioo_subset_Icc_self hu)
      have huNear : dist u t < δ := by
        rw [Real.dist_eq, abs_lt]
        constructor
        · linarith only [hLo, hu.1]
        · linarith only [hTNear, hu.2]
      have hLoc' := hLoc huD huNear
      have hNear' := hNear u huD
      rw [Real.dist_eq, abs_lt] at hLoc' hNear'
      exact ⟨(hDiff u huD).hasDerivAt, by dsimp [η] at *; linarith only [hLoc'.2, hNear'.1]⟩
    obtain ⟨hBelow, hNoMin⟩ :=
      meridian_ordinate_descends_without_minimum hHi hη hExcess
        (fun u hu => ((hDiff u (hSubset hu)).continuousAt).continuousWithinAt) hD
    have hDonor : deriv (fun h => Fₙ n h + h) (Hₙ n) < 0 := by
      rw [(hC.2.1.hasDerivAt.fun_add (hasDerivAt_id' (Hₙ n))).deriv]
      linarith only [hSlope]
    obtain ⟨u, hu, hMin⟩ := hRefl T hTin hHi hDonor hBelow
    exact hNoMin u hu hMin
  exact hBad.exists.elim fun _ h => h

/-- Compactness supplies the critical limit when the candidate heights are
confined to a smaller interval than the available (C^1) data. -/
theorem meridian_local_exclusion_on_compact
    {R₀ R : ℝ} {F : ℝ → ℝ} {Fₙ Gₙ : ℕ → ℝ → ℝ} {sₙ Hₙ : ℕ → ℝ}
    (hRR : R₀ < R)
    (hF : ContinuousOn F (Icc 0 R)) (hF' : ContinuousOn (deriv F) (Icc 0 R))
    (hFu : TendstoUniformlyOn Fₙ F atTop (Icc 0 R))
    (hFdu : TendstoUniformlyOn (fun n => deriv (Fₙ n)) (deriv F) atTop (Icc 0 R))
    (hGu : TendstoUniformlyOn Gₙ F atTop (Icc 0 R))
    (hGdu : TendstoUniformlyOn (fun n => deriv (Gₙ n)) (deriv F) atTop (Icc 0 R))
    (hRows : ∀ᶠ n in atTop, sₙ n ∈ Icc 0 R₀ ∧ Hₙ n ∈ Icc 0 R₀ ∧ sₙ n ≤ Hₙ n)
    (hConfig : ∀ᶠ n in atTop,
      DifferentiableAt ℝ (Fₙ n) (sₙ n) ∧ DifferentiableAt ℝ (Fₙ n) (Hₙ n) ∧
      deriv (fun h => Fₙ n h - h) (sₙ n) = 0 ∧
      deriv (fun h => Fₙ n h + h) (Hₙ n) ≤ 0 ∧
      Fₙ n (sₙ n) - sₙ n = Fₙ n (Hₙ n) + Hₙ n)
    (hNR : ∀ s ∈ Icc 0 R₀, ∀ t ∈ Icc 0 R₀, s < t →
      deriv F s = 1 → F s - s = F t + t → deriv F t ≠ -1)
    (hGdiff : ∀ᶠ n in atTop, ∀ u ∈ Icc 0 R, DifferentiableAt ℝ (Gₙ n) u)
    (hReflect : ∀ᶠ n in atTop, ∀ T ∈ Icc 0 R, Hₙ n < T →
      deriv (fun h => Fₙ n h + h) (Hₙ n) < 0 →
      Gₙ n T + T < Fₙ n (Hₙ n) + Hₙ n →
      ∃ u ∈ Ioo (Hₙ n) T, IsLocalMin (fun h => Gₙ n h - h) u) : False := by
  obtain ⟨p, hp, φ, hφ, hLim⟩ :=
    (isCompact_Icc.prod isCompact_Icc : IsCompact (Icc 0 R₀ ×ˢ Icc 0 R₀)).tendsto_subseq'
      (x := fun n => (sₙ n, Hₙ n)) ((hRows.mono fun _ hn => ⟨hn.1, hn.2.1⟩).frequently)
  have hφt := hφ.tendsto_atTop
  have hS : Tendsto (sₙ ∘ φ) atTop (𝓝 p.1) :=
    continuous_fst.continuousAt.tendsto.comp hLim
  have hT : Tendsto (Hₙ ∘ φ) atTop (𝓝 p.2) :=
    continuous_snd.continuousAt.tendsto.comp hLim
  have hSub : Icc (0 : ℝ) R₀ ⊆ Icc 0 R := fun _ h => ⟨h.1, h.2.trans hRR.le⟩
  have hRows' := hφt.eventually hRows
  have hLe : p.1 ≤ p.2 := le_of_tendsto_of_tendsto hS hT (hRows'.mono fun _ h => h.2.2)
  have hSin : Tendsto (sₙ ∘ φ) atTop (𝓝[Icc 0 R] p.1) :=
    tendsto_nhdsWithin_iff.mpr ⟨hS, hRows'.mono fun _ h => hSub h.1⟩
  have hTin : Tendsto (Hₙ ∘ φ) atTop (𝓝[Icc 0 R] p.2) :=
    tendsto_nhdsWithin_iff.mpr ⟨hT, hRows'.mono fun _ h => hSub h.2.1⟩
  refine meridian_local_exclusion_of_tendsto hF hF'
    (Fₙ := Fₙ ∘ φ) (Gₙ := Gₙ ∘ φ)
    (fun u hu => hφt.eventually (hFu u hu)) (fun u hu => hφt.eventually (hFdu u hu))
    (fun u hu => hφt.eventually (hGu u hu)) (fun u hu => hφt.eventually (hGdu u hu))
    (hSub hp.1) (hSub hp.2) (hp.2.2.trans_lt hRR) hSin hTin (hφt.eventually hConfig)
    ?_ (hφt.eventually hGdiff) (hφt.eventually hReflect)
  intro hCrit hEqual hTcrit
  have hLt : p.1 < p.2 := lt_of_le_of_ne hLe (fun he => by
    rw [← he, hCrit] at hTcrit
    norm_num at hTcrit)
  exact hNR _ hp.1 _ hp.2 hLt hCrit hEqual hTcrit

end InverseScattering
