module

public import Mathlib.Topology.Algebra.InfiniteSum.Real
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # A doubling threshold for sums of homogeneous harmonic energies

With mean-square normalization, a harmonic term of degree j gains a factor
4^j on doubling the radius. The three sums below are at 1/2, 1 and 2.
The analytic blow-up and orthogonality of distinct degrees are inputs. -/

public section

set_option autoImplicit false

namespace InverseScattering.HarmonicDoubling

variable {ι : Type*} {b w : ι → ℝ} {lo mid hi K : ℝ}

/-- The quadratic defect has an exact nonnegative series representation. -/
theorem defect (hlo : HasSum b lo) (hmid : HasSum (fun i => b i * w i) mid)
    (hhi : HasSum (fun i => b i * w i ^ 2) hi) (K : ℝ) :
    HasSum (fun i => b i * (w i - K) ^ 2) (hi - 2 * K * mid + K ^ 2 * lo) := by
  convert (hhi.sub (hmid.mul_left (2 * K))).add (hlo.mul_left (K ^ 2)) using 1
  funext i
  ring

/-- If the ratio crosses a threshold in the inward direction, all contributing
weights must sit exactly at that threshold. -/
theorem support (hb : ∀ i, 0 ≤ b i) (hlo : HasSum b lo)
    (hmid : HasSum (fun i => b i * w i) mid)
    (hhi : HasSum (fun i => b i * w i ^ 2) hi)
    (hK : 0 ≤ K) (hout : hi ≤ K * mid) (hin : K * lo ≤ mid) :
    ∀ i, w i ≠ K → b i = 0 := by
  have h := defect hlo hmid hhi K
  intro i hne
  have hterm : b i * (w i - K) ^ 2 ≤ 0 := by
    have ht := h.summable.le_tsum i (fun j _ => mul_nonneg (hb j) (sq_nonneg _))
    rw [h.tsum_eq] at ht
    exact ht.trans (by nlinarith [mul_le_mul_of_nonneg_left hin hK])
  exact (nonpos_of_mul_nonpos_left hterm (sq_pos_of_ne_zero (sub_ne_zero.mpr hne))).antisymm
    (hb i)

/-- In the harmonic expansion an off-spectrum upper bound propagates strictly
to the next smaller pair of radii. -/
theorem inward_strict {a : ℕ → ℝ} (ha : ∀ j, 0 ≤ a j)
    (hlo : HasSum a lo) (hmid : HasSum (fun j => a j * (4 : ℝ) ^ j) mid)
    (hhi : HasSum (fun j => a j * ((4 : ℝ) ^ j) ^ 2) hi)
    (hpos : 0 < mid) (hK : 0 ≤ K) (hoff : ∀ j : ℕ, (4 : ℝ) ^ j ≠ K)
    (hout : hi ≤ K * mid) : mid < K * lo := by
  by_contra! hin
  have hz := support ha hlo hmid hhi hK hout hin
  have hall : a = fun _ => 0 := funext fun j => hz j (hoff j)
  rw [hall] at hmid
  have hzero := hmid.tsum_eq
  simp only [zero_mul, tsum_zero] at hzero
  exact (ne_of_gt hpos) hzero.symm

end InverseScattering.HarmonicDoubling
