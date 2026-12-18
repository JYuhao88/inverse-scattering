module

public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas

/-! # Point masses from arithmetic progressions of translations

Only the linear algebra of atomic coefficients is formalized here.
The measure decomposition and the PDE bound on the rank are separate.
-/

public section

set_option autoImplicit false
namespace InverseScattering.TranslationOrbit

variable {F V : Type*} [Field F] [AddCommGroup V] [Module F V]

/-- An initial orbit with as many steps as the dimension bound lies in
an invariant subspace of the coincidence space. -/
theorem invariant_core (T : Module.End F V) (x : V) (n : ℕ)
    (K : Submodule F V) [FiniteDimensional F K] (dim : Module.finrank F K ≤ n)
    (orbit : ∀ j ≤ n, (T ^ j) x ∈ K) :
    ∃ L : Submodule F V, L ≤ K ∧ x ∈ L ∧ ∀ y ∈ L, T y ∈ L := by
  induction n generalizing K with
  | zero =>
    have hx : x ∈ K := by simpa using orbit 0 le_rfl
    have heq : (⊥ : Submodule F V) = K :=
      Submodule.eq_of_le_of_finrank_le bot_le (by simpa using dim)
    refine ⟨⊥, bot_le, heq.symm ▸ hx, ?_⟩
    simp
  | succ n ih =>
    by_cases h : ∀ y ∈ K, T y ∈ K
    · exact ⟨K, le_rfl, by simpa using orbit 0 (Nat.zero_le _), h⟩
    let L := K ⊓ K.comap T
    have hlt : L < K := by
      refine lt_of_le_not_ge inf_le_left (fun he => h ?_)
      exact fun y hy => (show y ∈ K ⊓ K.comap T from he hy).2
    let _ : FiniteDimensional F L := Submodule.finiteDimensional_of_le hlt.le
    have hd : Module.finrank F L ≤ n :=
      Nat.le_of_lt_succ (lt_of_lt_of_le (Submodule.finrank_lt_finrank_of_lt hlt) dim)
    have ho : ∀ j ≤ n, (T ^ j) x ∈ L := by
      intro j hj
      refine ⟨orbit j (Nat.le_succ_of_le hj), ?_⟩
      change T ((T ^ j) x) ∈ K
      rw [← Module.End.mul_apply, ← pow_succ']
      exact orbit _ (Nat.succ_le_succ hj)
    obtain ⟨U, hu, hx, hi⟩ := ih L hd ho
    exact ⟨U, hu.trans hlt.le, hx, hi⟩

/-- An injective phase multiplier forces a matching vector supported at
each occupied coordinate. The index set may be infinite. -/
theorem single_coordinate {ι : Type*} (w : ι → F) (sep : Function.Injective w)
    (T : Module.End F (ι → F)) (diag : ∀ f i, T f i = w i * f i)
    (x : ι → F) (n : ℕ) (K : Submodule F (ι → F)) [FiniteDimensional F K]
    (dim : Module.finrank F K ≤ n) (orbit : ∀ j ≤ n, (T ^ j) x ∈ K)
    (i : ι) (hx : x i ≠ 0) :
    ∃ f ∈ K, f i ≠ 0 ∧ ∀ j, j ≠ i → f j = 0 := by
  obtain ⟨L, hL, hxl, stable⟩ := invariant_core T x n K dim orbit
  let _ : FiniteDimensional F L := Submodule.finiteDimensional_of_le hL
  let A : L →ₗ[F] L := T.restrict stable - w i • LinearMap.id
  have evalA (f : L) (j : ι) : (A f).val j = (w j - w i) * f.val j := by
    change T f.val j - w i * f.val j = _
    rw [diag, sub_mul]
  by_contra hn
  have inj : Function.Injective A := by
    apply (LinearMap.ker_eq_bot).mp
    apply LinearMap.ker_eq_bot'.mpr
    intro f hf
    have van (j : ι) (hj : j ≠ i) : f.val j = 0 := by
      have eq := evalA f j
      rw [hf] at eq
      exact (mul_eq_zero.mp eq.symm).resolve_left (sub_ne_zero.mpr (sep.ne hj))
    apply Subtype.ext
    funext j
    by_cases hj : j = i
    · subst j
      by_contra hi
      exact hn ⟨f.val, hL f.property, hi, van⟩
    · exact van j hj
  obtain ⟨f, hf⟩ := (LinearMap.injective_iff_surjective.mp inj) ⟨x, hxl⟩
  have eq := evalA f i
  rw [hf, sub_self, zero_mul] at eq
  exact hx eq

end InverseScattering.TranslationOrbit
