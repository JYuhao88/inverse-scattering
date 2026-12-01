module

public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Topology.Algebra.Order.Field
import Mathlib.Order.Filter.AtTopBot.Ring
import Mathlib.Tactic.Ring

/-! # Escaping reciprocal roots of a finite Laurent sum -/

public section

set_option autoImplicit false

open Filter Topology
open scoped BigOperators

namespace InverseScattering

private theorem tendsto_scale_add_power_zero
    {ι : Type*} {l : Filter ι} {r t : ι → ℝ} {a : ℝ} {m n : ℕ}
    (ht : Tendsto t l atTop) (hm : Tendsto (fun i => r i / t i ^ m) l (𝓝 a))
    (hn : n ≠ 0) : Tendsto (fun i => r i / t i ^ (m + n)) l (𝓝 0) := by
  have hp : Tendsto (fun i => t i ^ n) l atTop := (tendsto_pow_atTop hn).comp ht
  have hi : Tendsto (fun i => (t i ^ n)⁻¹) l (𝓝 (0 : ℝ)) := tendsto_inv_atTop_zero.comp hp
  simpa only [mul_zero, pow_add, div_eq_mul_inv, mul_inv, mul_assoc] using hm.mul hi

/-- A common escaping radius cannot have two distinct power scales with
finite nonzero limits. The scales need only be defined along a nontrivial filter. -/
theorem azimuth_escape_exponent_eq_of_two_scales
    {ι : Type*} {l : Filter ι} [l.NeBot] {r t : ι → ℝ} {A B : ℝ} {M N : ℕ}
    (ht : Tendsto t l atTop) (hA : A ≠ 0) (hB : B ≠ 0)
    (hM : Tendsto (fun i => r i / t i ^ M) l (𝓝 A))
    (hN : Tendsto (fun i => r i / t i ^ N) l (𝓝 B)) : M = N := by
  rcases lt_trichotomy M N with hlt | heq | hgt
  · obtain ⟨j, hj⟩ := Nat.exists_eq_add_of_le hlt.le
    have hj0 : j ≠ 0 := fun h => hlt.ne (by simpa [h] using hj.symm)
    have hz := tendsto_scale_add_power_zero ht hM hj0
    rw [hj] at hN
    exact False.elim (hB (tendsto_nhds_unique hN hz))
  · exact heq
  · obtain ⟨j, hj⟩ := Nat.exists_eq_add_of_le hgt.le
    have hj0 : j ≠ 0 := fun h => hgt.ne (by simpa [h] using hj.symm)
    have hz := tendsto_scale_add_power_zero ht hN hj0
    rw [hj] at hM
    exact False.elim (hA (tendsto_nhds_unique hM hz))

/-- Complex scales, as obtained from the two reciprocal-root equations,
reduce to the real result by taking moduli. -/
theorem azimuth_complex_escape_exponent_eq
    {ι : Type*} {l : Filter ι} [l.NeBot] {r T : ι → ℂ} {A B : ℂ} {M N : ℕ}
    (hT : Tendsto (fun i => ‖T i‖) l atTop) (hA : A ≠ 0) (hB : B ≠ 0)
    (hM : Tendsto (fun i => r i / T i ^ M) l (𝓝 A))
    (hN : Tendsto (fun i => r i / T i ^ N) l (𝓝 B)) : M = N := by
  exact azimuth_escape_exponent_eq_of_two_scales hT (norm_ne_zero_iff.mpr hA)
    (norm_ne_zero_iff.mpr hB)
    (by simpa only [Complex.norm_div, Complex.norm_pow] using hM.norm)
    (by simpa only [Complex.norm_div, Complex.norm_pow] using hN.norm)

/-- With the negative powers in the Laurent root equations, equality of
the exponents also forces equality of the complex leading coefficients. -/
theorem azimuth_complex_escape_scales_eq
    {ι : Type*} {l : Filter ι} [l.NeBot] {r T : ι → ℂ} {A B : ℂ} {M N : ℕ}
    (hT : Tendsto (fun i => ‖T i‖) l atTop) (hA : A ≠ 0) (hB : B ≠ 0)
    (hM : Tendsto (fun i => r i * T i ^ (-(M : ℤ))) l (𝓝 A))
    (hN : Tendsto (fun i => r i * T i ^ (-(N : ℤ))) l (𝓝 B)) : M = N ∧ A = B := by
  have h := azimuth_complex_escape_exponent_eq hT hA hB
    (M := M) (N := N)
    (by simpa only [zpow_neg, zpow_natCast, div_eq_mul_inv] using hM)
    (by simpa only [zpow_neg, zpow_natCast, div_eq_mul_inv] using hN)
  subst N
  exact ⟨rfl, tendsto_nhds_unique hM hN⟩

private theorem norm_zpow_le_of_norm_mem_annulus {ε R : ℝ} (hε : 0 < ε)
    {z : ℂ} (hzlo : ε ≤ ‖z‖) (hzhi : ‖z‖ ≤ R) (m : ℤ) :
    ‖z ^ m‖ ≤ (max 1 (max R ε⁻¹)) ^ m.natAbs := by
  rw [Complex.norm_zpow]
  cases m with
  | ofNat n =>
    change ‖z‖ ^ n ≤ (max 1 (max R ε⁻¹)) ^ n
    exact pow_le_pow_left₀ (norm_nonneg _) (hzhi.trans
      ((le_max_left _ _).trans (le_max_right _ _))) _
  | negSucc n =>
    rw [zpow_negSucc, ← inv_pow]
    change (‖z‖⁻¹) ^ (n + 1) ≤ (max 1 (max R ε⁻¹)) ^ (n + 1)
    exact pow_le_pow_left₀ (inv_nonneg.mpr (norm_nonneg _))
      ((inv_anti₀ hε hzlo).trans ((le_max_right _ _).trans (le_max_right _ _))) _

/-- A finite Laurent sum with vanishing noncentral coefficients converges
uniformly to its central limit on each compact annulus away from zero. -/
theorem eventually_norm_laurent_sub_lt_on_annulus
    {ι : Type*} {l : Filter ι} (S : Finset ℤ) {c : ι → ℤ → ℂ} {b : ℂ}
    (h0 : Tendsto (fun i => c i 0) l (𝓝 b))
    (hS : ∀ m ∈ S.erase 0, Tendsto (fun i => c i m) l (𝓝 0))
    {ε R δ : ℝ} (hε : 0 < ε) (hδ : 0 < δ) :
    ∀ᶠ i in l, ∀ z : ℂ, ε ≤ ‖z‖ → ‖z‖ ≤ R →
      ‖(c i 0 + ∑ m ∈ S.erase 0, c i m * z ^ m) - b‖ < δ := by
  let B : ℝ := max 1 (max R ε⁻¹)
  have hcentre : Tendsto (fun i => ‖c i 0 - b‖) l (𝓝 (0 : ℝ)) := by
    simpa using (h0.sub (tendsto_const_nhds (x := b))).norm
  have hsum : Tendsto (fun i => ∑ m ∈ S.erase 0, ‖c i m‖ * B ^ m.natAbs) l (𝓝 (0 : ℝ)) := by
    have h := tendsto_finsetSum (s := S.erase 0) (f := fun m i => ‖c i m‖ * B ^ m.natAbs)
      (a := fun _ => (0 : ℝ)) (fun m hm => by
        simpa only [norm_zero, zero_mul] using (hS m hm).norm.mul_const (B ^ m.natAbs))
    simpa using h
  have hBudget : Tendsto (fun i => ‖c i 0 - b‖ + ∑ m ∈ S.erase 0, ‖c i m‖ * B ^ m.natAbs)
      l (𝓝 (0 : ℝ)) := by simpa only [zero_add] using hcentre.add hsum
  filter_upwards [hBudget.eventually (eventually_lt_nhds hδ)] with i hi
  intro z hzlo hzhi
  rw [add_sub_right_comm]
  refine (norm_add_le _ _).trans_lt ?_
  refine (add_le_add (le_refl _) ((norm_sum_le _ _).trans (Finset.sum_le_sum ?_))).trans_lt hi
  intro m _
  rw [norm_mul]
  exact mul_le_mul_of_nonneg_left (norm_zpow_le_of_norm_mem_annulus hε hzlo hzhi m) (norm_nonneg _)

/-- If the central limit is nonzero, the annular dominance requires any
selected Laurent root with modulus at least one to escape to infinity. -/
theorem tendsto_norm_azimuth_laurent_root_atTop
    {ι : Type*} {l : Filter ι} (S : Finset ℤ) {c : ι → ℤ → ℂ} {b : ℂ} {T : ι → ℂ}
    (hb : b ≠ 0) (h0 : Tendsto (fun i => c i 0) l (𝓝 b))
    (hS : ∀ m ∈ S.erase 0, Tendsto (fun i => c i m) l (𝓝 0))
    (hT : ∀ᶠ i in l, 1 ≤ ‖T i‖ ∧ c i 0 + ∑ m ∈ S.erase 0, c i m * T i ^ m = 0) :
    Tendsto (fun i => ‖T i‖) l atTop := by
  apply tendsto_atTop.mpr
  intro R
  have hAnn := eventually_norm_laurent_sub_lt_on_annulus S h0 hS (ε := 1) (R := R)
    zero_lt_one (norm_pos_iff.mpr hb)
  filter_upwards [hT, hAnn] with i hi ha
  apply le_of_lt
  apply lt_of_not_ge
  intro hz
  have h := ha (T i) hi.1 hz
  simp only [hi.2, zero_sub, norm_neg, lt_self_iff_false] at h

end InverseScattering
