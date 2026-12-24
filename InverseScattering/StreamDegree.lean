module
public import Mathlib.Data.Int.Basic

/-! # Stream levels in a second eigenspace

Round 1497. The boundary degree formula, pressure classification,
and the trigonometric computation of the ray signs are analytic inputs.
-/
public section
set_option autoImplicit false
namespace InverseScattering.StreamDegree

def foldCount (w : ℤ) : ℤ := if w = 0 then 1 else 0

theorem wall {w : ℤ} (lo : -1 ≤ w) (hi : w ≤ 1) :
    foldCount w + w ≤ 1 ∧ foldCount w - w ≤ 1 ∧ foldCount w ≤ 1 := by
  unfold foldCount
  split <;> omega

/-- Degree of an arbitrary nonempty regular level, including levels
strictly between the two possibly distinct wall values. -/
theorem regular {u v plus minus p m components degree : ℤ} (i o : Bool)
    (ui : -1 ≤ u) (us : u ≤ 1) (vi : -1 ≤ v) (vs : v ≤ 1)
    (nv : plus + minus = foldCount u + foldCount v)
    (ind : plus - minus = v - u)
    (p0 : 0 ≤ p) (m0 : 0 ≤ m) (p1 : p ≤ plus) (m1 : m ≤ minus)
    (stokes : degree = p - m + (if i then u else 0) - (if o then v else 0))
    (nonempty : 1 ≤ components) (positive : components ≤ degree) :
    components = 1 ∧ degree = 1 := by
  have hu := wall ui us
  have hv := wall vi vs
  cases i <;> cases o <;> simp only [Bool.false_eq_true, ↓reduceIte] at stokes <;> omega

/-- A flow sign and a direction sign specify at most one crossing.
For p > 2 use the reflected last ray. For p = 2 it is the reflected
first ray. The signs below encode positive by 1 and negative by 0. -/
theorem mirror {M N p q lastFlow lastDir mirrorFlow mirrorDir : ℕ}
    (hp : q ≤ p)
    (oddGcdM : M % 2 = p % 2) (oddGcdN : N % 2 = q % 2)
    (lastI : lastFlow = (p - q) % 2)
    (lastS : lastDir = q % 2)
    (reflectI : mirrorFlow = if (M + N) % 2 = 1 then lastFlow else 1 - lastFlow)
    (reflectS : mirrorDir = if N % 2 = 1 then lastDir else 1 - lastDir) :
    mirrorFlow = 1 ∧ mirrorDir = 1 := by
  split at reflectI <;> split at reflectS <;> omega

end InverseScattering.StreamDegree
