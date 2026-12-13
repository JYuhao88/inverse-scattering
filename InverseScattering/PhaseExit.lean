module

public import Mathlib.Basic.Real.Basic
public import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Finset.Max
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-! # A weighted matrix test for exits along equal-phase lines

The analytic inputs are a bound on the local shell maxima and a lower bound
from the trace on an inner wall cell. The finite argument permits nonsymmetric
matrices and vanishing entries, including entire zero columns.
-/

public section

set_option autoImplicit false
namespace InverseScattering

variable {ι : Type*} [Fintype ι]

/-- A coordinatewise comparison with a positive supersolution gives a uniform
bound without diagonalizing the interaction matrix. -/
theorem phaseExit_comparison (A : ι → ι → ℝ) (v M : ι → ℝ) (μ θ ε : ℝ)
    (hμ : 0 < μ) (hθ : θ < 1)
    (hv : ∀ i, μ ≤ v i) (hv' : ∀ i, v i ≤ 1)
    (hM : ∀ i, 0 ≤ M i) (hA : ∀ i j, 0 ≤ A i j)
    (hs : ∀ i, ∑ j, A i j * v j ≤ θ * v i)
    (hb : ∀ i, M i ≤ 18 * ε + ∑ j, A i j * M j)
    (i : ι) : μ * (1 - θ) * M i ≤ 18 * ε := by
  have hp (j : ι) : 0 < v j := hμ.trans_le (hv j)
  obtain ⟨k, _, hk⟩ := Finset.exists_max_image Finset.univ (fun j : ι => M j / v j)
    ⟨i, Finset.mem_univ i⟩
  let t := M k / v k
  have ht : 0 ≤ t := div_nonneg (hM k) (hp k).le
  have htv : t * v k = M k := div_mul_cancel₀ _ (hp k).ne'
  have hbound (j : ι) : M j ≤ t * v j :=
    (div_le_iff₀ (hp j)).mp (hk j (Finset.mem_univ j))
  have hsum : ∑ j, A k j * M j ≤ θ * M k := by
    calc
      _ ≤ ∑ j, A k j * (t * v j) :=
        Finset.sum_le_sum fun j _ => mul_le_mul_of_nonneg_left (hbound j) (hA k j)
      _ = t * ∑ j, A k j * v j := by
        rw [Finset.mul_sum]
        exact Finset.sum_congr rfl fun j _ => by ring
      _ ≤ t * (θ * v k) := mul_le_mul_of_nonneg_left (hs k) ht
      _ = θ * M k := by rw [mul_left_comm, htv]
  have hsmall : μ * M i ≤ M k := by
    have hi : M i ≤ t := (hbound i).trans (mul_le_of_le_one_right ht (hv' i))
    calc
      _ ≤ μ * t := mul_le_mul_of_nonneg_left hi hμ.le
      _ ≤ v k * t := mul_le_mul_of_nonneg_right (hv k) ht
      _ = M k := by rw [mul_comm, htv]
  have hstep := mul_le_mul_of_nonneg_left hsmall (sub_nonneg.mpr hθ.le)
  linarith only [hb k, hsum, hstep]

/-- The equilibrium probability on a maximal-capacity cell forces a positive
defect. The constants agree with the analytic test at wave number one. -/
theorem phaseExit_gap (A : ι → ι → ℝ) (v M : ι → ℝ) (μ θ ε S : ℝ)
    (hμ : 0 < μ) (hθ : θ < 1) (hS : 0 < S)
    (hv : ∀ i, μ ≤ v i) (hv' : ∀ i, v i ≤ 1)
    (hM : ∀ i, 0 ≤ M i) (hA : ∀ i j, 0 ≤ A i j)
    (hs : ∀ i, ∑ j, A i j * v j ≤ θ * v i)
    (hb : ∀ i, M i ≤ 18 * ε + ∑ j, A i j * M j)
    (htrace : ∃ i, (3 : ℝ) / 4 ≤ 25 * S * M i) :
    μ * (1 - θ) / (600 * S) ≤ ε := by
  obtain ⟨i, hi⟩ := htrace
  have hm := phaseExit_comparison A v M μ θ ε hμ hθ hv hv' hM hA hs hb i
  have ha := mul_le_mul_of_nonneg_left hi
    (mul_nonneg hμ.le (sub_nonneg.mpr hθ.le))
  have hc := mul_le_mul_of_nonneg_left hm hS.le
  apply (div_le_iff₀ (mul_pos (by norm_num : (0 : ℝ) < 600) hS)).mpr
  linarith only [ha, hc]

/-- A linear phase measured along a distant segment stays separated from
both axial frequencies if its slope correction is small compared to b². -/
theorem phaseExit_frequency_gap (b d α : ℝ) (hd : d^2 + b^2 = 1)
    (h₁ : α - d ≤ b^2 / 4) (h₂ : d - α ≤ b^2 / 4) :
    b^2 / 4 ≤ 1 - α ∧ b^2 / 4 ≤ 1 + α := by
  constructor
  · linarith only [hd, h₁, sq_nonneg (1 - d)]
  · linarith only [hd, h₂, sq_nonneg (1 + d)]

end InverseScattering
