module

public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.LinearAlgebra.Dimension.DivisionRing
public import Mathlib.LinearAlgebra.Pi

/-! # Rank bounds for finite vanishing-order filtrations -/

public section

set_option autoImplicit false

namespace InverseScattering

open Module

/-- Vectors whose coefficients of order strictly below `n` all vanish. -/
@[expose] def vanishingJetSpace {K V W : Type*} [Field K] [AddCommGroup V] [Module K V]
    [AddCommGroup W] [Module K W] (jet : ℕ → V →ₗ[K] W) (n : ℕ) : Submodule K V :=
  ⨅ i : Fin n, LinearMap.ker (jet i)

theorem mem_vanishingJetSpace {K V W : Type*} [Field K] [AddCommGroup V] [Module K V]
    [AddCommGroup W] [Module K W] (jet : ℕ → V →ₗ[K] W) (n : ℕ) (v : V) :
    v ∈ vanishingJetSpace jet n ↔ ∀ i < n, jet i v = 0 := by
  simp only [vanishingJetSpace, Submodule.mem_iInf, LinearMap.mem_ker]
  exact ⟨fun h i hi => h ⟨i, hi⟩, fun h i => h i i.isLt⟩

/-- If each leading homogeneous jet has rank at most one and can occur
only in positive degrees divisible by `q`, jets through order `N` detect
at most `N / q` independent directions. -/
theorem finrank_le_vanishingJetSpace_add_div
    {K V W : Type*} [Field K] [AddCommGroup V] [Module K V] [Module.Finite K V]
    [AddCommGroup W] [Module K W] (jet : ℕ → V →ₗ[K] W) {q : ℕ} (hq : 0 < q)
    (hZero : ∀ v, jet 0 v = 0)
    (hRank : ∀ n, Module.finrank K
        (LinearMap.range ((jet n).comp (vanishingJetSpace jet n).subtype)) ≤ 1)
    (hOrders : ∀ n, ¬ q ∣ n → ∀ v ∈ vanishingJetSpace jet n, jet n v = 0)
    (N : ℕ) : Module.finrank K V ≤
      Module.finrank K (vanishingJetSpace jet (N + 1)) + N / q := by
  have hStep (n : ℕ) : Module.finrank K (vanishingJetSpace jet n) =
      Module.finrank K
        (LinearMap.range ((jet n).comp (vanishingJetSpace jet n).subtype)) +
      Module.finrank K (vanishingJetSpace jet (n + 1)) := by
    have hle : vanishingJetSpace jet (n + 1) ≤ vanishingJetSpace jet n := by
      intro v hv
      rw [mem_vanishingJetSpace] at hv ⊢
      exact fun i hi => hv i (Nat.lt_succ_of_lt hi)
    have hker : LinearMap.ker ((jet n).comp (vanishingJetSpace jet n).subtype) =
        (vanishingJetSpace jet (n + 1)).comap (vanishingJetSpace jet n).subtype := by
      ext v
      change (jet n v = 0) ↔ (v : V) ∈ vanishingJetSpace jet (n + 1)
      rw [mem_vanishingJetSpace]
      refine ⟨fun h i hi => ?_, fun h => h n (Nat.lt_succ_self n)⟩
      rcases Nat.lt_or_eq_of_le (Nat.le_of_lt_succ hi) with hi | rfl
      · exact (mem_vanishingJetSpace jet n (v : V)).mp v.property i hi
      · exact h
    have hd := ((jet n).comp (vanishingJetSpace jet n).subtype).finrank_range_add_finrank_ker
    rw [hker, (Submodule.comapSubtypeEquivOfLe hle).finrank_eq] at hd
    exact hd.symm
  induction N with
  | zero =>
      have htop : vanishingJetSpace jet 1 = ⊤ := by
        apply eq_top_iff.mpr
        intro v _
        rw [mem_vanishingJetSpace]
        intro i hi
        have : i = 0 := by omega
        simpa [this] using hZero v
      change finrank K V ≤ finrank K (vanishingJetSpace jet 1) + 0 / q
      rw [htop, finrank_top, Nat.zero_div, add_zero]
  | succ N ih =>
      change finrank K V ≤ finrank K (vanishingJetSpace jet (N + 1 + 1)) + (N + 1) / q
      rw [hStep (N + 1)] at ih
      by_cases hd : q ∣ N + 1
      · obtain ⟨j, hj⟩ := hd
        have hdiv : N / q + 1 ≤ (N + 1) / q := by
          have hu : N / q < j := (Nat.div_lt_iff_lt_mul hq).2 (by
            rw [Nat.mul_comm j, ← hj]
            exact Nat.lt_succ_self N)
          have hv : (N + 1) / q = j := by rw [hj, Nat.mul_div_cancel_left _ hq]
          omega
        have hr := hRank (N + 1)
        omega
      · have hmap : (jet (N + 1)).comp (vanishingJetSpace jet (N + 1)).subtype = 0 := by
          ext v
          exact hOrders (N + 1) hd v v.property
        rw [hmap, LinearMap.range_zero, finrank_bot, zero_add] at ih
        have hdiv : N / q ≤ (N + 1) / q := Nat.div_le_div_right (Nat.le_succ N)
        omega

/-- The bound expressed as the actual rank of the joint coefficient map. -/
theorem finrank_jointJet_le_div
    {K V W : Type*} [Field K] [AddCommGroup V] [Module K V] [Module.Finite K V]
    [AddCommGroup W] [Module K W] (jet : ℕ → V →ₗ[K] W) {q : ℕ} (hq : 0 < q)
    (hZero : ∀ v, jet 0 v = 0)
    (hRank : ∀ n, finrank K
        (LinearMap.range ((jet n).comp (vanishingJetSpace jet n).subtype)) ≤ 1)
    (hOrders : ∀ n, ¬ q ∣ n → ∀ v ∈ vanishingJetSpace jet n, jet n v = 0)
    (N : ℕ) : finrank K (LinearMap.range (LinearMap.pi
      (fun i : Fin (N + 1) => jet (i : ℕ)))) ≤ N / q := by
  let J : V →ₗ[K] (Fin (N + 1) → W) := LinearMap.pi (fun i => jet (i : ℕ))
  have hker : LinearMap.ker J = vanishingJetSpace jet (N + 1) := LinearMap.ker_pi _
  have hdim := J.finrank_range_add_finrank_ker
  rw [hker] at hdim
  have h := finrank_le_vanishingJetSpace_add_div jet hq hZero hRank hOrders N
  change finrank K (LinearMap.range J) ≤ N / q
  omega

/-- A four-dimensional family with no possible leading orders outside the
positive multiples of `q ≥ 2` has a nonzero combination whose seven-jet vanishes. -/
theorem vanishingJetSpace_eight_ne_bot
    {K V W : Type*} [Field K] [AddCommGroup V] [Module K V] [Module.Finite K V]
    [AddCommGroup W] [Module K W] (jet : ℕ → V →ₗ[K] W) {q : ℕ} (hq : 2 ≤ q)
    (hDim : 4 ≤ Module.finrank K V) (hZero : ∀ v, jet 0 v = 0)
    (hRank : ∀ n, Module.finrank K
        (LinearMap.range ((jet n).comp (vanishingJetSpace jet n).subtype)) ≤ 1)
    (hOrders : ∀ n, ¬ q ∣ n → ∀ v ∈ vanishingJetSpace jet n, jet n v = 0) :
    vanishingJetSpace jet 8 ≠ ⊥ := by
  have h := finrank_le_vanishingJetSpace_add_div jet (by omega : 0 < q)
    hZero hRank hOrders 7
  intro hbot
  rw [hbot, finrank_bot, zero_add] at h
  have hdiv : 7 / q < 4 := (Nat.div_lt_iff_lt_mul (by omega : 0 < q)).2 (by omega)
  omega

/-- Nonzero initial value and the three-term recurrence rule out consecutive zeros. -/
theorem recurrence_one_apart_not_both_zero {K : Type*} [Field K] [CharZero K]
    (P : ℕ → K) (x : K) (hInit : P 0 ≠ 0)
    (hRec : ∀ n : ℕ, (↑n + 2) * P (n + 2) =
      (2 * ↑n + 3) * x * P (n + 1) - (↑n + 1) * P n)
    (n : ℕ) (hfirst : P n = 0) : P (n + 1) ≠ 0 := by
  induction n with
  | zero => exact (hInit hfirst).elim
  | succ n ih =>
      intro hlast
      have h := hRec n
      rw [hlast, hfirst, mul_zero, mul_zero, zero_sub] at h
      have hc : ((n : K) + 1) ≠ 0 := by exact_mod_cast (show n + 1 ≠ 0 by omega)
      have hzero : P n = 0 := by
        have hm : ((n : K) + 1) * P n = 0 := neg_eq_zero.mp h.symm
        exact (mul_eq_zero.mp hm).resolve_left hc
      exact ih hzero hfirst

/-- At a nonzero abscissa, common zeros of a Legendre recurrence cannot
occur in degrees two apart. -/
theorem recurrence_two_apart_not_both_zero {K : Type*} [Field K] [CharZero K]
    (P : ℕ → K) {x : K} (hx : x ≠ 0) (hInit : P 0 ≠ 0)
    (hRec : ∀ n : ℕ, (↑n + 2) * P (n + 2) =
      (2 * ↑n + 3) * x * P (n + 1) - (↑n + 1) * P n)
    (n : ℕ) (hfirst : P n = 0) : P (n + 2) ≠ 0 := by
  intro hlast
  have h := hRec n
  rw [hfirst, hlast, mul_zero, mul_zero, sub_zero] at h
  have hc : (2 * (n : K) + 3) ≠ 0 := by exact_mod_cast (show 2 * n + 3 ≠ 0 by omega)
  exact (mul_ne_zero (mul_ne_zero hc hx) (recurrence_one_apart_not_both_zero P x hInit hRec n hfirst)) h.symm

/-- Four orders sharing a nonzero Legendre root cannot all lie below degree eleven. -/
theorem fourth_recurrence_zero_ge_eleven {K : Type*} [Field K] [CharZero K]
    (P : ℕ → K) {x : K} (hx : x ≠ 0) (hInit : P 0 ≠ 0) (hFirst : P 1 = x)
    (hRec : ∀ n : ℕ, (↑n + 2) * P (n + 2) =
      (2 * ↑n + 3) * x * P (n + 1) - (↑n + 1) * P n)
    {a b c d : ℕ} (hab : a < b) (hbc : b < c) (hcd : c < d)
    (ha : P a = 0) (hb : P b = 0) (hc : P c = 0) (hd : P d = 0) : 11 ≤ d := by
  have hstart : 2 ≤ a := by
    have h₀ : a ≠ 0 := fun he => hInit (he ▸ ha)
    have h₁ : a ≠ 1 := fun he => hx (hFirst.symm ▸ (he ▸ ha))
    omega
  have hGap {m n : ℕ} (hlt : m < n) (hm : P m = 0) (hn : P n = 0) : m + 3 ≤ n := by
    have h₁ : n ≠ m + 1 := fun he =>
      recurrence_one_apart_not_both_zero P x hInit hRec m hm (he ▸ hn)
    have h₂ : n ≠ m + 2 := fun he =>
      recurrence_two_apart_not_both_zero P hx hInit hRec m hm (he ▸ hn)
    omega
  have h₁ := hGap hab ha hb
  have h₂ := hGap hbc hb hc
  have h₃ := hGap hcd hc hd
  omega

end InverseScattering
