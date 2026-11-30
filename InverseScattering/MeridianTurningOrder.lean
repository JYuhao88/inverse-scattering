module

public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Data.Nat.Prime.Basic
public import Mathlib.Topology.Order.OrderClosed
import Mathlib.Algebra.Order.Ring.Basic

/-! # Two-adic order and two-sided signs at meridian turns -/

public section

open Filter Set
open scoped Topology

set_option autoImplicit false

namespace InverseScattering

/-- An odd reparametrization cannot supply any missing powers of two in
the geometric order. -/
theorem meridianTurningOrder_pow_two_dvd {n d J m : ℕ}
    (hn : 2 ^ n ∣ d) (hd : d ∣ J * m) (hJ : Odd J) : 2 ^ n ∣ m :=
  (Nat.Coprime.pow_left n hJ.coprime_two_left).dvd_of_dvd_mul_left (hn.trans hd)

/-- The two punctured-neighborhood signs of an even-order turn are precisely
the signs of its continuous nonvanishing unit at the center. -/
theorem meridianTurningOrder_punctured_sign
    {x u : ℝ → ℝ} {h₀ a : ℝ} {m : ℕ}
    (hm : 0 < m) (he : Even m) (hu : ContinuousAt u h₀) (hu₀ : u h₀ ≠ 0)
    (hFactor : (fun h => x h - a) =ᶠ[𝓝 h₀] fun h => (h - h₀) ^ m * u h) :
    x h₀ = a ∧
      ∀ᶠ h in 𝓝[≠] h₀, (a < x h ↔ 0 < u h₀) ∧ (x h < a ↔ u h₀ < 0) := by
  have hAt := hFactor.self_of_nhds
  simp only [sub_self, zero_pow hm.ne', zero_mul] at hAt
  refine ⟨sub_eq_zero.mp hAt, ?_⟩
  have hAway : ∀ᶠ h in 𝓝[≠] h₀, h ≠ h₀ :=
    self_mem_nhdsWithin
  have hF := hFactor.filter_mono (nhdsWithin_le_nhds (s := {h₀}ᶜ))
  rcases lt_or_gt_of_ne hu₀ with hneg | hpos
  · have hTail := (hu.tendsto.eventually_lt_const hneg).filter_mono
      (nhdsWithin_le_nhds (s := {h₀}ᶜ))
    filter_upwards [hAway, hF, hTail] with h hh hEq hU
    have hlt : x h < a := sub_neg.mp
      (hEq.symm ▸ mul_neg_of_pos_of_neg (he.pow_pos (sub_ne_zero.mpr hh)) hU)
    exact ⟨iff_of_false hlt.not_gt hneg.not_gt, iff_of_true hlt hneg⟩
  · have hTail := (hu.tendsto.eventually_const_lt hpos).filter_mono
      (nhdsWithin_le_nhds (s := {h₀}ᶜ))
    filter_upwards [hAway, hF, hTail] with h hh hEq hU
    have hlt : a < x h := sub_pos.mp
      (hEq.symm ▸ mul_pos (he.pow_pos (sub_ne_zero.mpr hh)) hU)
    exact ⟨iff_of_true hlt hpos, iff_of_false hlt.not_gt hpos.not_gt⟩

/-- A strict sign seen from any accumulating punctured side transfers to
both sides of the turning point. The two conclusions express strict local
minimum and strict local maximum, respectively. -/
theorem meridianTurningOrder_strict_extrema_of_side
    {x u : ℝ → ℝ} {h₀ a : ℝ} {m : ℕ} {side : Set ℝ}
    (hm : 0 < m) (he : Even m) (hu : ContinuousAt u h₀) (hu₀ : u h₀ ≠ 0)
    (hFactor : (fun h => x h - a) =ᶠ[𝓝 h₀] fun h => (h - h₀) ^ m * u h)
    (hSide : h₀ ∉ side) [NeBot (𝓝[side] h₀)] :
    ((∀ᶠ h in 𝓝[side] h₀, a < x h) →
      ∀ᶠ h in 𝓝[≠] h₀, x h₀ < x h) ∧
    ((∀ᶠ h in 𝓝[side] h₀, x h < a) →
      ∀ᶠ h in 𝓝[≠] h₀, x h < x h₀) := by
  obtain ⟨hAt, hSign⟩ := meridianTurningOrder_punctured_sign hm he hu hu₀ hFactor
  have hFilter : 𝓝[side] h₀ ≤ 𝓝[≠] h₀ := by
    apply nhdsWithin_mono
    intro h hh hh₀
    exact hSide ((mem_singleton_iff.mp hh₀) ▸ hh)
  have hSignSide := hSign.filter_mono hFilter
  constructor
  · intro hPos
    obtain ⟨_, hp, hs⟩ := (hPos.and hSignSide).exists
    have huPos := hs.1.mp hp
    rw [hAt]
    exact hSign.mono fun _ heq => heq.1.mpr huPos
  · intro hNeg
    obtain ⟨_, hn, hs⟩ := (hNeg.and hSignSide).exists
    have huNeg := hs.2.mp hn
    rw [hAt]
    exact hSign.mono fun _ heq => heq.2.mpr huNeg

end InverseScattering
