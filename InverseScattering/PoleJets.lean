module

public import Mathlib.RingTheory.PowerSeries.Derivative
public import Mathlib.Basic.Real.Basic
public import Mathlib.RingTheory.PowerSeries.NoZeroDivisors
public import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.Tactic.NormNum

/-! # Vanishing of axial jets at a common rotational pole -/

public section

open PowerSeries
open scoped PowerSeries

set_option autoImplicit false

namespace InverseScattering

/-- The Wronskian of a family of Taylor series, with successive radial
derivatives in the rows. The variable is displacement along the axis. -/
@[expose] noncomputable def axialWronskian {n : ℕ} (f : Fin n → PowerSeries ℝ) : PowerSeries ℝ :=
  (Matrix.of fun (i j : Fin n) => (d⁄dX^[i.val]) (f j)).det

private theorem pow_dvd_weighted_derivative {m : ℕ} {f : PowerSeries ℝ}
    (hf : (X : PowerSeries ℝ)^m ∣ f) (i : ℕ) :
    (X : PowerSeries ℝ)^m ∣ X^i * (d⁄dX^[i]) f := by
  apply X_pow_dvd_iff.mpr
  intro k hk
  rw [coeff_X_pow_mul']
  split_ifs with h
  · rw [coeff_iterate_derivative, Nat.sub_add_cancel h, X_pow_dvd_iff.mp hf k hk, mul_zero]
  · rfl

/-- Factoring the column orders loses at most the sum of the derivative
orders in the determinant. This also covers series that vanish identically. -/
theorem pow_dvd_axialWronskian {n q : ℕ} (f : Fin n → PowerSeries ℝ) (m : Fin n → ℕ)
    (hf : ∀ j, (X : PowerSeries ℝ)^(m j) ∣ f j)
    (hTotal : (∑ i : Fin n, i.val) + q ≤ ∑ j, m j) :
    (X : PowerSeries ℝ)^q ∣ axialWronskian f := by
  classical
  let W : Matrix (Fin n) (Fin n) (PowerSeries ℝ) :=
    Matrix.of fun i j => (d⁄dX^[i.val]) (f j)
  have hd (i j : Fin n) : (X : PowerSeries ℝ)^(m j) ∣ X^i.val * W i j :=
    pow_dvd_weighted_derivative (hf j) i.val
  choose A hA using hd
  have hmat : (Matrix.of fun i j : Fin n => (X : PowerSeries ℝ)^i.val * W i j) =
      Matrix.of fun i j => X^(m j) * A i j := by
    exact Matrix.ext (fun i j => hA i j)
  have heq := congrArg Matrix.det hmat
  rw [Matrix.det_mul_column _ W] at heq
  have hcol := Matrix.det_mul_row (fun j => (X : PowerSeries ℝ)^(m j)) (Matrix.of A)
  simp only [Matrix.of_apply] at hcol
  rw [hcol] at heq
  simp only [Finset.prod_pow_eq_pow_sum] at heq
  have hdvd : (X : PowerSeries ℝ)^(∑ j, m j) ∣ X^(∑ i : Fin n, i.val) * W.det := ⟨_, heq⟩
  have hLower := (pow_dvd_pow (X : PowerSeries ℝ) hTotal).trans hdvd
  rw [pow_add] at hLower
  exact (mul_dvd_mul_iff_left (pow_ne_zero _ PowerSeries.X_ne_zero)).mp hLower

/-- Four physical germs at a shared pole have an adapted basis with orders
at least 1, 3, 5 and 7. Its Wronskian has no terms below degree ten. -/
theorem poleWronskian_ten_dvd (f : Fin 4 → PowerSeries ℝ)
    (hf : ∀ j, (X : PowerSeries ℝ)^(2*j.val+1) ∣ f j) :
    (X : PowerSeries ℝ)^10 ∣ axialWronskian f := by
  apply pow_dvd_axialWronskian f _ hf
  decide

/-- In either equatorial parity sector the two independent scalar germs
can be chosen with orders at least one and three. -/
theorem equatorialWronskian_three_dvd (f : Fin 2 → PowerSeries ℝ)
    (hf : ∀ j, (X : PowerSeries ℝ)^(2*j.val+1) ∣ f j) :
    (X : PowerSeries ℝ)^3 ∣ axialWronskian f := by
  apply pow_dvd_axialWronskian f _ hf
  decide

/-- Each even coefficient at a common pole is determined by lower-order
coefficients. Thus in four coefficient directions there is a nonzero
combination annihilated by the entire jet through degree six. -/
theorem exists_nonzero_sixJet_kernel {V : Type*} [AddCommGroup V] [Module ℝ V]
    [FiniteDimensional ℝ V] (hV : 3 < Module.finrank ℝ V) (c : ℕ → V →ₗ[ℝ] ℝ)
    (hEven : ∀ (x : V) (j : ℕ), j ≤ 3 → (∀ i < 2*j, c i x = 0) → c (2*j) x = 0) :
    ∃ x : V, x ≠ 0 ∧ ∀ n ≤ 6, c n x = 0 := by
  let oddJets := LinearMap.pi (fun j : Fin 3 => c (2*j.val+1))
  have hker : LinearMap.ker oddJets ≠ ⊥ := LinearMap.ker_ne_bot_of_finrank_lt (by
    simpa using hV)
  obtain ⟨x, hx, hne⟩ := (LinearMap.ker oddJets).ne_bot_iff.mp hker
  have odd (j : Fin 3) : c (2*j.val+1) x = 0 :=
    congrFun (LinearMap.mem_ker.mp hx) j
  refine ⟨x, hne, fun n hn => ?_⟩
  induction n using Nat.strong_induction_on with
  | h n ih =>
    by_cases hp : n % 2 = 0
    · have he : 2*(n/2) = n := by omega
      rw [← he]
      exact hEven x (n/2) (by omega) (fun i hi => ih i (by omega) (by omega))
    · let j : Fin 3 := ⟨n/2, by omega⟩
      simpa only [show 2*j.val+1 = n by dsimp [j]; omega] using odd j

end InverseScattering
