module

public import Mathlib.Analysis.Calculus.Deriv.Basic
public import Mathlib.Topology.UniformSpace.UniformApproximation
import Mathlib.Analysis.Calculus.Deriv.Add
import Mathlib.Topology.Order.OrderClosed
import Mathlib.Topology.Sequences
import Mathlib.Tactic.Linarith

/-! # Compact limits of critical configurations under uniform C¹ convergence -/

public section

open Filter Set
open scoped Topology

set_option autoImplicit false

namespace InverseScattering

/-- Characteristic value equality, criticality, and weak descending
orientation persist at limits of moving configurations. -/
theorem meridianCriticalLimit_of_tendsto
    {ι : Type*} {l : Filter ι} [NeBot l] {D : Set ℝ} {F : ℝ → ℝ}
    {Fₙ : ι → ℝ → ℝ} {sₙ tₙ : ι → ℝ} {s t : ℝ}
    (hF : ContinuousOn F D) (hF' : ContinuousOn (deriv F) D)
    (hunif : TendstoUniformlyOn Fₙ F l D)
    (hunif' : TendstoUniformlyOn (fun n => deriv (Fₙ n)) (deriv F) l D)
    (hs : s ∈ D) (ht : t ∈ D)
    (hsₙ : Tendsto sₙ l (𝓝[D] s)) (htₙ : Tendsto tₙ l (𝓝[D] t))
    (hConfig : ∀ᶠ n in l,
      DifferentiableAt ℝ (Fₙ n) (sₙ n) ∧ DifferentiableAt ℝ (Fₙ n) (tₙ n) ∧
      deriv (fun h => Fₙ n h - h) (sₙ n) = 0 ∧
      deriv (fun h => Fₙ n h + h) (tₙ n) ≤ 0 ∧
      Fₙ n (sₙ n) - sₙ n = Fₙ n (tₙ n) + tₙ n) :
    deriv F s = 1 ∧ F s - s = F t + t ∧ deriv F t ≤ -1 := by
  have hsd := hunif'.tendsto_comp (hF' s hs) hsₙ
  have htd := hunif'.tendsto_comp (hF' t ht) htₙ
  have hsv := (hunif.tendsto_comp (hF s hs) hsₙ).sub (hsₙ.mono_right nhdsWithin_le_nhds)
  have htv := (hunif.tendsto_comp (hF t ht) htₙ).add (htₙ.mono_right nhdsWithin_le_nhds)
  have hS : (fun n => deriv (Fₙ n) (sₙ n)) =ᶠ[l] fun _ => (1 : ℝ) := by
    filter_upwards [hConfig] with n hn
    have hx := ((hn.1.hasDerivAt).fun_sub (hasDerivAt_id' (sₙ n))).deriv
    have hz := hn.2.2.1
    rw [hx] at hz
    exact sub_eq_zero.mp hz
  have hT : ∀ᶠ n in l, deriv (Fₙ n) (tₙ n) ≤ (-1 : ℝ) := by
    filter_upwards [hConfig] with n hn
    have hy := ((hn.2.1.hasDerivAt).fun_add (hasDerivAt_id' (tₙ n))).deriv
    have hz := hn.2.2.2.1
    rw [hy] at hz
    linarith only [hz]
  exact ⟨tendsto_nhds_unique_of_eventuallyEq hsd tendsto_const_nhds hS,
    tendsto_nhds_unique_of_eventuallyEq hsv htv (hConfig.mono fun _ h => h.2.2.2.2),
    le_of_tendsto htd hT⟩

/-- A sequence of ordered characteristic coincidences in a fixed compact
interval has a limiting coincidence at two distinct, strictly ordered points.
Under nonresonance of the limiting field, its descending derivative is
strictly negative. -/
theorem meridianCriticalLimit_exists_on_interval
    {R : ℝ} {F : ℝ → ℝ} {Fₙ : ℕ → ℝ → ℝ} {sₙ tₙ : ℕ → ℝ}
    (hF : ContinuousOn F (Icc 0 R)) (hF' : ContinuousOn (deriv F) (Icc 0 R))
    (hunif : TendstoUniformlyOn Fₙ F atTop (Icc 0 R))
    (hunif' : TendstoUniformlyOn (fun n => deriv (Fₙ n)) (deriv F) atTop (Icc 0 R))
    (hRows : ∀ᶠ n in atTop, sₙ n ∈ Icc 0 R ∧ tₙ n ∈ Icc 0 R ∧ sₙ n ≤ tₙ n)
    (hConfig : ∀ᶠ n in atTop,
      DifferentiableAt ℝ (Fₙ n) (sₙ n) ∧ DifferentiableAt ℝ (Fₙ n) (tₙ n) ∧
      deriv (fun h => Fₙ n h - h) (sₙ n) = 0 ∧
      deriv (fun h => Fₙ n h + h) (tₙ n) ≤ 0 ∧
      Fₙ n (sₙ n) - sₙ n = Fₙ n (tₙ n) + tₙ n)
    (hNR : ∀ s ∈ Icc 0 R, ∀ t ∈ Icc 0 R, s < t →
      deriv F s = 1 → F s - s = F t + t → deriv F t ≠ -1) :
    ∃ s ∈ Icc 0 R, ∃ t ∈ Icc 0 R,
      s < t ∧ deriv F s = 1 ∧ F s - s = F t + t ∧ deriv F t < -1 := by
  obtain ⟨p, hp, φ, hφ, hLim⟩ :=
    (isCompact_Icc.prod isCompact_Icc : IsCompact (Icc 0 R ×ˢ Icc 0 R)).tendsto_subseq'
      (x := fun n => (sₙ n, tₙ n)) ((hRows.mono fun _ hn => ⟨hn.1, hn.2.1⟩).frequently)
  have hφt := hφ.tendsto_atTop
  have hS : Tendsto (sₙ ∘ φ) atTop (𝓝 p.1) := continuous_fst.continuousAt.tendsto.comp hLim
  have hT : Tendsto (tₙ ∘ φ) atTop (𝓝 p.2) := continuous_snd.continuousAt.tendsto.comp hLim
  have hRows' := hφt.eventually hRows
  have hLe : p.1 ≤ p.2 := le_of_tendsto_of_tendsto hS hT (hRows'.mono fun _ h => h.2.2)
  have hSin : Tendsto (sₙ ∘ φ) atTop (𝓝[Icc 0 R] p.1) :=
    tendsto_nhdsWithin_iff.mpr ⟨hS, hRows'.mono fun _ h => h.1⟩
  have hTin : Tendsto (tₙ ∘ φ) atTop (𝓝[Icc 0 R] p.2) :=
    tendsto_nhdsWithin_iff.mpr ⟨hT, hRows'.mono fun _ h => h.2.1⟩
  have hFu : TendstoUniformlyOn (Fₙ ∘ φ) F atTop (Icc 0 R) :=
    fun u hu => hφt.eventually (hunif u hu)
  have hFdu : TendstoUniformlyOn (fun n => deriv ((Fₙ ∘ φ) n)) (deriv F) atTop (Icc 0 R) :=
    fun u hu => hφt.eventually (hunif' u hu)
  obtain ⟨hCrit, hEqual, hDesc⟩ :=
    meridianCriticalLimit_of_tendsto hF hF' hFu hFdu hp.1 hp.2 hSin hTin
      (hφt.eventually hConfig)
  have hLt : p.1 < p.2 := lt_of_le_of_ne hLe (fun he => by
    rw [← he, hCrit] at hDesc
    linarith only [hDesc])
  exact ⟨p.1, hp.1, p.2, hp.2, hLt, hCrit, hEqual,
    lt_of_le_of_ne hDesc (hNR _ hp.1 _ hp.2 hLt hCrit hEqual)⟩

end InverseScattering
