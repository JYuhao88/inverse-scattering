module

public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Data.Int.Order.Basic

/-! Round 1501. Euler counting on components of a cut meridian surface.
The separation of zeros, topology and nodal graph estimates are inputs. -/

public section
set_option autoImplicit false
namespace InverseScattering.CornerCuts

/-- One parity can have very many sign changes. On each piece we can
choose the other parity independently. The Euler characteristic χ is
allowed to be negative. -/
theorem piece {a χ L t₀ t₁ N₀ N₁ : ℤ}
    (ha : 1 ≤ a) (hχ : χ ≤ 1) (hs : t₀ + t₁ ≤ a)
    (he₀ : 2*χ + L + t₀ ≤ 2*N₀) (hu₀ : N₀ ≤ a + t₀)
    (he₁ : 2*χ + L + t₁ ≤ 2*N₁) (hu₁ : N₁ ≤ a + t₁) :
    L ≤ 3*(a-χ) := by
  omega

/-- Each cut adds one to the total Euler characteristic and one
to the count of outer boundary intervals. -/
theorem bound {ι : Type*} (s : Finset ι) (a χ L t₀ t₁ N₀ N₁ : ι → ℤ)
    (ha : ∀ w ∈ s, 1 ≤ a w) (hχ : ∀ w ∈ s, χ w ≤ 1)
    (hs : ∀ w ∈ s, t₀ w + t₁ w ≤ a w)
    (he₀ : ∀ w ∈ s, 2*χ w + L w + t₀ w ≤ 2*N₀ w)
    (hu₀ : ∀ w ∈ s, N₀ w ≤ a w + t₀ w)
    (he₁ : ∀ w ∈ s, 2*χ w + L w + t₁ w ≤ 2*N₁ w)
    (hu₁ : ∀ w ∈ s, N₁ w ≤ a w + t₁ w)
    {cuts betti : ℤ} (hi : ∑ w ∈ s, a w = cuts + 1)
    (hc : ∑ w ∈ s, χ w = 1 - betti + cuts) :
    ∑ w ∈ s, L w ≤ 3*betti := by
  calc
    _ ≤ ∑ w ∈ s, 3*(a w - χ w) :=
      Finset.sum_le_sum fun w hw => piece (ha w hw) (hχ w hw) (hs w hw)
        (he₀ w hw) (hu₀ w hw) (he₁ w hw) (hu₁ w hw)
    _ = _ := by
      rw [← Finset.mul_sum, Finset.sum_sub_distrib, hi, hc]
      omega

/-- In genus zero, each hole needs two corners. Every corner forces
at least two interior nodal arcs and there is a public corner. -/
theorem planar {holes corners cost : ℤ}
    (h₁ : 0 < corners) (h₂ : 2*holes ≤ corners)
    (h₃ : 2*corners ≤ cost) (h₄ : cost ≤ 3*holes) : False := by
  omega

end InverseScattering.CornerCuts
