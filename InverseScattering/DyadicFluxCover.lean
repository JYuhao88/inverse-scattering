module

public import Mathlib.Analysis.Complex.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-! # Closed rectangle tilings for a flux inequality

Coordinates are scaled so all reported dyadic endpoints are natural
numbers. Leaves contain the two bounds for the completed square.
The link to the actual spherical expansions is an external assumption.
-/

public section
set_option autoImplicit false
namespace InverseScattering

inductive FluxTree where
  | cell (a b c d u v : ℕ)
  | split (p q r s : FluxTree)

namespace FluxTree

def check (t D : ℕ) : FluxTree → ℕ → ℕ → ℕ → ℕ → Bool
  | cell i j k l u v, a, b, c, d =>
    i == a && j == b && k == c && l == d && decide (101*D*D + 1000*t*v < 1000*t*u)
  | split p q r s, a, b, c, d =>
    let m := (a+b)/2
    let n := (c+d)/2
    check t D p a m c n && check t D q a m n d &&
    check t D r m b c n && check t D s m b n d

def Encloses (U V : ℝ → ℝ → ℝ) (D : ℕ) : FluxTree → Prop
  | cell a b c d u v => ∀ x y : ℝ, (a:ℝ) ≤ x → x ≤ b → (c:ℝ) ≤ y → y ≤ d →
      (u:ℝ) ≤ (D:ℝ)*U x y ∧ (D:ℝ)*V x y ≤ (v:ℝ)
  | split p q r s =>
    Encloses U V D p ∧ Encloses U V D q ∧ Encloses U V D r ∧ Encloses U V D s

/-- Soundness of the leaf comparison with a lower bound for the multiplier. -/
theorem leaf_gap {D t u v : ℕ} {T A B : ℝ} (hd : 0 < D)
    (ht : (t:ℝ) ≤ (D:ℝ)*T) (hu : (u:ℝ) ≤ (D:ℝ)*A)
    (hv : (D:ℝ)*B ≤ (v:ℝ))
    (h : 101*D*D + 1000*t*v < 1000*t*u) :
    (101:ℝ)/1000 < T*(A-B) := by
  have hp : (0:ℝ) < D := by exact_mod_cast hd
  have he : (101:ℝ)*D*D + 1000*t*v < 1000*t*u := by exact_mod_cast h
  have h1 : (101:ℝ)*D*D < 1000*t*((D:ℝ)*(A-B)) := by
    linarith only [he, mul_le_mul_of_nonneg_left hu (Nat.cast_nonneg t),
      mul_le_mul_of_nonneg_left hv (Nat.cast_nonneg t)]
  have h2 : 0 < (D:ℝ)*(A-B) := by
    by_contra! hn
    have hx := mul_nonpos_of_nonneg_of_nonpos
      (show 0 ≤ (1000:ℝ)*t by positivity) hn
    exact (not_lt_of_ge hx) (lt_trans (by positivity) h1)
  have h3 := mul_le_mul_of_nonneg_right ht h2.le
  apply lt_of_mul_lt_mul_left _ (show 0 ≤ (D:ℝ)*D by positivity)
  linarith only [h1,h3]

/-- An exact kernel comparison covers the entire real rectangle,
including boundaries shared by adjacent boxes. -/
theorem sound {D t : ℕ} {T : ℝ} {U V : ℝ → ℝ → ℝ}
    (hd : 0 < D) (ht : (t:ℝ) ≤ (D:ℝ)*T)
    {tree : FluxTree} {a b c d : ℕ}
    (ok : check t D tree a b c d = true) (bound : Encloses U V D tree)
    {x y : ℝ} (hxa : (a:ℝ) ≤ x) (hxb : x ≤ b) (hyc : (c:ℝ) ≤ y) (hyd : y ≤ d) :
    (101:ℝ)/1000 < T*(U x y - V x y) := by
  induction tree generalizing a b c d with
  | cell i j k l u v =>
    simp [check] at ok
    rcases ok with ⟨⟨⟨⟨rfl,rfl⟩,rfl⟩,rfl⟩,h⟩
    rw [Encloses] at bound
    obtain ⟨hu,hv⟩ := bound x y hxa hxb hyc hyd
    exact leaf_gap hd ht hu hv h
  | split p q r s ip iq ir is' =>
    simp only [check, Bool.and_eq_true] at ok
    rw [Encloses] at bound
    obtain ⟨⟨⟨op,oq⟩,or'⟩,os⟩ := ok
    obtain ⟨bp,bq,br,bs⟩ := bound
    rcases le_total x ((((a+b)/2:ℕ)):ℝ) with hx|hx <;>
      rcases le_total y ((((c+d)/2:ℕ)):ℝ) with hy|hy
    · exact ip op bp hxa hx hyc hy
    · exact iq oq bq hxa hx hy hyd
    · exact ir or' br hx hxb hyc hy
    · exact is' os bs hx hxb hy hyd

end FluxTree
end InverseScattering
