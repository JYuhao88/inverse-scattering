module

public import Mathlib.Algebra.MvPolynomial.PDeriv
public import Mathlib.Algebra.MvPolynomial.Rename
import Mathlib.Algebra.Order.Sub.Unbundled.Basic
import Lean.Elab.Tactic.Omega

/-! # Noncharacteristic double factors of polynomial solutions -/

public noncomputable section

set_option autoImplicit false

namespace InverseScattering

open MvPolynomial

/-- The constant-coefficient second-order part in coordinates adapted to a wall. -/
@[expose] def wallPrincipalPart {K ι : Type*} [CommRing K] [Fintype ι]
    (a : ι → ι → K) (p : MvPolynomial ι K) : MvPolynomial ι K :=
  ∑ jk : ι × ι, C (a jk.1 jk.2) * pderiv jk.2 (pderiv jk.1 p)

/-- Zero and first-order normal Taylor coefficients determine a polynomial
solution of the principal equation, provided the normal is noncharacteristic. -/
theorem eq_zero_of_wallPrincipalPart_of_lowCoeffs {K ι : Type*}
    [CommRing K] [IsDomain K] [CharZero K] [Fintype ι]
    {a : ι → ι → K} {p : MvPolynomial ι K} (i : ι) (hai : a i i ≠ 0)
    (hp : wallPrincipalPart a p = 0)
    (hwall : ∀ d : ι →₀ ℕ, d i < 2 → p.coeff d = 0) : p = 0 := by
  classical
  have hcoeff : ∀ n : ℕ, ∀ d : ι →₀ ℕ, d i = n → p.coeff d = 0 := by
    intro n
    induction n using Nat.strong_induction_on with
    | h n ih =>
      intro d hd
      by_cases hn : n < 2
      · exact hwall d (hd ▸ hn)
      -- Read the equation two normal orders below the target coefficient.
      let m := d - Finsupp.single i 2
      have hmi : m i + 2 = n := by
        simp only [m, Finsupp.tsub_apply, Finsupp.single_eq_same, hd]
        omega
      have hle : Finsupp.single i 2 ≤ d := by
        intro j
        by_cases hj : j = i
        · subst j
          simpa [hd] using (show 2 ≤ n by omega)
        · simp [Finsupp.single_eq_of_ne hj]
      have hshift : m + Finsupp.single i 1 + Finsupp.single i 1 = d := by
        calc
          _ = m + Finsupp.single i 2 := by
            rw [add_assoc, ← Finsupp.single_add]
          _ = d := tsub_add_cancel_of_le hle
      have he := congrArg (fun q : MvPolynomial ι K => q.coeff m) hp
      simp only [wallPrincipalPart, coeff_sum, coeff_C_mul, coeff_pderiv, AddMonoidAlgebra.coeff_zero] at he
      rw [Finset.sum_eq_single (i, i)] at he
      · rw [hshift] at he
        have hnz (d₀ : ℕ) : (↑d₀ + 1 : K) ≠ 0 := by
          exact_mod_cast (Nat.succ_ne_zero d₀)
        by_contra hz
        exact (mul_ne_zero hai
          (mul_ne_zero (mul_ne_zero hz (hnz ((m + Finsupp.single i 1 : ι →₀ ℕ) i)))
            (hnz (m i)))) he
      · rintro ⟨j, k⟩ _ hjk
        have hlt : (m + Finsupp.single k 1 + Finsupp.single j 1 : ι →₀ ℕ) i < n := by
          by_cases hj : j = i <;> by_cases hk : k = i
          · exact (hjk (Prod.ext hj hk)).elim
          all_goals
            simp only [Finsupp.add_apply, Finsupp.single_apply, hj, hk, ite_true, ite_false]
            omega
        rw [ih _ hlt _ rfl]
        simp
      · simp
  ext d
  simpa using hcoeff (d i) d rfl

/-- A polynomial satisfying the principal equation cannot have a double factor
in a noncharacteristic normal coordinate unless it is zero. -/
theorem eq_zero_of_wallPrincipalPart_of_sq_X_dvd {K ι : Type*}
    [CommRing K] [IsDomain K] [CharZero K] [Fintype ι]
    {a : ι → ι → K} {p : MvPolynomial ι K} (i : ι) (hai : a i i ≠ 0)
    (hp : wallPrincipalPart a p = 0) (hwall : X i ^ 2 ∣ p) : p = 0 := by
  classical
  apply eq_zero_of_wallPrincipalPart_of_lowCoeffs i hai hp
  rcases hwall with ⟨q, rfl⟩
  intro d hd
  have hle : ¬Finsupp.single i 2 ≤ d := by
    intro h
    have h' : Finsupp.single i 2 i ≤ d i := h i
    rw [Finsupp.single_eq_same] at h'
    omega
  rw [X_pow_eq_monomial, coeff_monomial_mul', ite_eq_right hle]

private theorem coeff_eq_zero_of_wallRestriction {K ι : Type*} [CommRing K]
    {p : MvPolynomial ι K} (i : ι)
    (hp : p.killCompl (Subtype.val_injective (p := fun j : ι => j ≠ i)) = 0)
    {d : ι →₀ ℕ} (hd : d i = 0) : p.coeff d = 0 := by
  classical
  let f : {j : ι // j ≠ i} → ι := Subtype.val
  have hf : Function.Injective f := Subtype.val_injective
  have hs : ↑d.support ⊆ Set.range f := by
    intro j hj
    have hji : j ≠ i := by
      intro hj'
      subst j
      exact (Finsupp.mem_support_iff.mp hj) hd
    exact ⟨⟨j, hji⟩, rfl⟩
  have he := congrArg (fun q : MvPolynomial {j : ι // j ≠ i} K =>
    q.coeff (d.comapDomain f hf.injOn)) hp
  rw [coeff_killCompl, d.mapDomain_comapDomain f hf hs, AddMonoidAlgebra.coeff_zero] at he
  exact he

/-- Restricting to the wall means setting the normal variable to zero.
If a polynomial and its normal derivative both restrict to zero, then
the principal equation in a noncharacteristic normal forces it to vanish. -/
theorem eq_zero_of_wallPrincipalPart_of_zero_traces {K ι : Type*}
    [CommRing K] [IsDomain K] [CharZero K] [Fintype ι]
    {a : ι → ι → K} {p : MvPolynomial ι K} (i : ι) (hai : a i i ≠ 0)
    (hp : wallPrincipalPart a p = 0)
    (hwall : p.killCompl (Subtype.val_injective (p := fun j : ι => j ≠ i)) = 0)
    (hderiv : (pderiv i p).killCompl (Subtype.val_injective (p := fun j : ι => j ≠ i)) = 0) :
    p = 0 := by
  classical
  refine eq_zero_of_wallPrincipalPart_of_lowCoeffs i hai hp fun d hd => ?_
  by_cases hz : d i = 0
  · exact coeff_eq_zero_of_wallRestriction i hwall hz
  · have h1 : d i = 1 := by omega
    let m := d - Finsupp.single i 1
    have hm : m i = 0 := by simp [m, Finsupp.tsub_apply, h1]
    have hle : Finsupp.single i 1 ≤ d := by
      intro j
      by_cases hj : j = i
      · subst j
        simp [h1]
      · simp [Finsupp.single_eq_of_ne hj]
    have hshift : m + Finsupp.single i 1 = d := tsub_add_cancel_of_le hle
    have h := coeff_eq_zero_of_wallRestriction i hderiv hm
    rw [coeff_pderiv, hshift, hm] at h
    simpa using h

end InverseScattering
