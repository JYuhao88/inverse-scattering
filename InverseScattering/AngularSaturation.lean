module

public import Mathlib.Analysis.Complex.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-! # Exterior quadrature and the cost of suppressing both radial readings

Finite algebra used after the Helmholtz estimates. The Wronskian,
spherical addition formula and energy inequalities are analytic inputs.
-/

public section
set_option autoImplicit false
namespace InverseScattering

/-- Eliminating the second radial solution from two imperfect readings.
The multiplier is the radial Wronskian. -/
theorem angular_recover (j y dj dy a b u v : ℝ)
    (h₀ : j*a+y*b = u) (h₁ : dj*a+dy*b = v) :
    (j*dy-y*dj)*a = dy*u-y*v ∧ (j*dy-y*dj)*b = j*v-dj*u := by
  rw [← h₀, ← h₁]
  constructor <;> ring

/-- One of the two parity weights must be large, even without the
unit modulus hypothesis on the phase. -/
theorem angular_parity (w : ℂ) : 1 ≤ ‖1+w‖ ∨ 1 ≤ ‖1-w‖ := by
  have h := norm_add_le (1+w) (1-w)
  rw [show 1+w+(1-w) = (2:ℂ) by ring] at h
  norm_num at h
  by_cases hp : 1 ≤ ‖1+w‖
  · exact Or.inl hp
  · exact Or.inr (by linarith)

/-- q is the squared common prefactor after the spherical addition
formula. For either parity the first n selected blocks cost at least
q*n² in squared norm. -/
theorem angular_block_mass (F : ℕ → ℝ) (q : ℝ) (n : ℕ)
    (h : ∀ j < n, q*(2*(j:ℝ)+1) ≤ F j) :
    q*(n:ℝ)^2 ≤ ∑ j ∈ Finset.range n, F j := by
  induction n with
  | zero => simp
  | succ n ih =>
    have ha := ih (fun j hj => h j (Nat.lt_succ_of_lt hj))
    have hb := h n (Nat.lt_succ_self n)
    rw [Finset.sum_range_succ, Nat.cast_succ]
    linarith only [ha, hb]

/-- Paired, one-sided bounds for two combinations give a two-sided
bound on the weaker pressure. -/
theorem angular_paired_sign (a b δ ε : ℝ)
    (hp : a + b ≤ δ) (hn : -(a - b) ≤ δ) (hs : |b| ≤ ε) :
    |a| ≤ δ + ε := by
  have h := (abs_le.mp hs).1
  exact abs_le.mpr ⟨by linarith, by linarith⟩

/-- The optical inequality pays at least half the forward power out
of the tail once its low orders have been absorbed. -/
theorem angular_tail_cost (A B t L R C : ℝ)
    (hB : 0 ≤ B) (hA : A ≤ C*L*B + R)
    (ht : t*B^2 ≤ A) (hl : 2*C*L ≤ t*B) :
    t*B^2 ≤ 2*R := by
  have h := mul_le_mul_of_nonneg_right hl hB
  linarith only [hA, ht, h]

end InverseScattering
