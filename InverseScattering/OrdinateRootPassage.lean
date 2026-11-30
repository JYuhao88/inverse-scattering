module

public import InverseScattering.MeridianCuspOrder
public import Mathlib.Data.Nat.GCD.Basic
public import Mathlib.Algebra.Ring.Parity
import Mathlib.Tactic.NormNum

/-! # Parity of an analytic signed-root passage -/

public section

open Filter
open scoped Topology

set_option autoImplicit false

namespace InverseScattering

/-- All solutions to equality of the lifted orders are common multiples
of the two orders obtained by dividing out the greatest common divisor. -/
theorem ordinateRootPassage_eq_iff_multiple {M d J K : ℕ}
    (hM : 0 < M) (hd : 0 < d) :
    J * M = d * K ↔
      ∃ q : ℕ, J = (d / M.gcd d) * q ∧ K = (M / M.gcd d) * q := by
  let g := M.gcd d
  let a := M / g
  let b := d / g
  have hg : 0 < g := Nat.gcd_pos_of_pos_left d hM
  have ha : a * g = M := Nat.div_mul_cancel (Nat.gcd_dvd_left M d)
  have hb : b * g = d := Nat.div_mul_cancel (Nat.gcd_dvd_right M d)
  have hbPos : 0 < b := Nat.pos_of_ne_zero fun hz => hd.ne' (by rw [← hb, hz, zero_mul])
  have hab : Nat.Coprime a b := Nat.coprime_div_gcd_div_gcd hg
  change J * M = d * K ↔ ∃ q : ℕ, J = b * q ∧ K = a * q
  constructor
  · intro h
    have h' : J * a = b * K := by
      refine Nat.eq_of_mul_eq_mul_left hg ?_
      calc
        g * (J * a) = J * (a * g) := by ac_rfl
        _ = d * K := by rw [ha, h]
        _ = g * (b * K) := by rw [← hb]; ac_rfl
    obtain ⟨q, hJ⟩ : b ∣ J :=
      hab.symm.dvd_of_dvd_mul_right (h'.symm ▸ dvd_mul_right b K)
    refine ⟨q, hJ, Nat.eq_of_mul_eq_mul_left hbPos ?_⟩
    calc
      b * K = J * a := h'.symm
      _ = b * (a * q) := by rw [hJ]; ac_rfl
  · rintro ⟨q, rfl, rfl⟩
    rw [← ha, ← hb]
    ac_rfl

/-- The horizontal reparametrization can have odd order while the signed
root has even order exactly when the reduced orders have the stated parity. -/
theorem ordinateRootPassage_exists_odd_even_iff {M d : ℕ} (hM : 0 < M) (hd : 0 < d) :
    (∃ J K : ℕ, Odd J ∧ Even K ∧ J * M = d * K) ↔
      Odd (d / M.gcd d) ∧ Even (M / M.gcd d) := by
  constructor
  · rintro ⟨J, K, hJ, hK, h⟩
    obtain ⟨q, hJ', hK'⟩ := (ordinateRootPassage_eq_iff_multiple hM hd).mp h
    rw [hJ'] at hJ
    rw [hK'] at hK
    obtain ⟨hb, hq⟩ := Nat.odd_mul.mp hJ
    refine ⟨hb, ?_⟩
    rcases Nat.even_or_odd (M / M.gcd d) with he | ho
    · exact he
    · exact ((Nat.not_even_iff_odd.mpr (ho.mul hq)) hK).elim
  · rintro ⟨hb, ha⟩
    refine ⟨d / M.gcd d, M / M.gcd d, hb, ha,
      (ordinateRootPassage_eq_iff_multiple hM hd).mpr ⟨1, by simp, by simp⟩⟩

/-- A positive integral power reparametrization multiplies the centered
analytic order, including the case of an identically zero centered germ. -/
theorem ordinateRootPassage_order_pow {f : ℝ → ℝ} {h₀ : ℝ} {J : ℕ}
    (hf : AnalyticAt ℝ f h₀) (hJ : 0 < J) :
    analyticOrderAt (fun t : ℝ => f (h₀ + t ^ J) - f h₀) 0 =
      analyticOrderAt (fun s : ℝ => f s - f h₀) h₀ * J := by
  let p := fun t : ℝ => h₀ + t ^ J
  have hp : AnalyticAt ℝ p 0 := by unfold p; fun_prop
  have hp₀ : p 0 = h₀ := by simp [p, hJ.ne']
  have hF : AnalyticAt ℝ f (p 0) := by rwa [hp₀]
  have hPow : analyticOrderAt (fun t : ℝ => t ^ J) 0 = J := by
    apply (AnalyticAt.analyticOrderAt_eq_natCast (by fun_prop)).2
    refine ⟨fun _ => 1, analyticAt_const, one_ne_zero, ?_⟩
    exact Filter.Eventually.of_forall fun t => by simp [smul_eq_mul]
  have hCenter : (fun t : ℝ => p t - p 0) = (fun t : ℝ => t ^ J) := by
    funext t
    rw [hp₀]
    simp [p, add_sub_cancel_left]
  have h := meridianGraph_order hp hF
    (EventuallyEq.rfl : (f ∘ p) =ᶠ[𝓝 (0 : ℝ)] f ∘ p)
  rw [hCenter, hPow] at h
  simpa only [Function.comp_apply, hp₀] using h

/-- Second-order ordinate contact admits passage through a regular incoming
root. Fourth-order contact admits passage through an incoming double root. -/
theorem ordinateRootPassage_second_and_fourth_examples :
    (∃ J K : ℕ, Odd J ∧ Even K ∧ J * 2 = 1 * K) ∧
      (∃ J K : ℕ, Odd J ∧ Even K ∧ J * 4 = 2 * K) := by
  exact ⟨⟨1, 2, by decide, by decide, by decide⟩, ⟨1, 2, by decide, by decide, by decide⟩⟩

/-- A second-order contact cannot make the signed passage through an
incoming fourth-order root. -/
theorem ordinateRootPassage_second_against_fourth_impossible :
    ¬ (∃ J K : ℕ, Odd J ∧ Even K ∧ J * 2 = 4 * K) := by
  rw [ordinateRootPassage_exists_odd_even_iff (by decide) (by decide)]
  decide

end InverseScattering
