module

public import Mathlib.Analysis.Real.Sqrt
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.NormNum

/-! # Algebra at one supporting wall

The two horizontal eigenvalues of the mixed block are a and b. The
symmetric normal derivative has entries p, q, r. The proofs use the
support-width inequality and the differentiated normal-line equation
as inputs. No nonsingularity of the second fundamental form is needed.
-/

public section
set_option autoImplicit false
namespace InverseScattering

/-- The supporting chords would have to become perpendicular to their
normals if the horizontal block had rank one. -/
theorem wall_chord_gap (w R : ℝ) (hw : 0 < w) (hr : 0 < R)
    (h : ∀ t : ℝ, 0 < t → t < 1 → w ≤ R * t) : False := by
  let t := min (w / (2 * R)) (1 / 2)
  have ht : 0 < t := lt_min (div_pos hw (by positivity)) (by norm_num)
  have h1 : t < 1 := lt_of_le_of_lt (min_le_right _ _) (by norm_num)
  have h2 : t * (2 * R) ≤ w :=
    (le_div_iff₀ (by positivity : (0 : ℝ) < 2 * R)).mp (min_le_left _ _)
  linarith only [hw, h2, h t ht h1]

/-- DJ = QL in the diagonal frame forces a p + b r = 0 since
L DJ = L Q L is symmetric. This excludes either sign of definiteness. -/
theorem wall_pole_block (a b p q r x y z : ℝ)
    (hp : 0 ≤ p) (hr : 0 ≤ r) (hpsd : q ^ 2 ≤ p * r)
    (h11 : x * p + y * q = 0) (h12 : x * q + y * r = -a)
    (h21 : y * p + z * q = b) (h22 : y * q + z * r = 0) :
    a * b ≤ 0 := by
  have h : a * p + b * r = 0 := by
    linarith only [congrArg (fun u : ℝ => p * u) h12,
      congrArg (fun u : ℝ => q * u) h22,
      congrArg (fun u : ℝ => q * u) h11,
      congrArg (fun u : ℝ => r * u) h21]
  by_contra! hpos
  have h0 : a * (a * p + b * r) = 0 := by rw [h, mul_zero]
  have hr0 : r = 0 := by
    by_contra hn
    have ht := mul_pos hpos (lt_of_le_of_ne hr (Ne.symm hn))
    linarith only [h0, ht, mul_nonneg (sq_nonneg a) hp]
  have hq : q = 0 := by
    rw [hr0, mul_zero] at hpsd
    nlinarith only [hpsd]
  have ha : a = 0 := by simpa [hq, hr0] using h12.symm
  simp [ha] at hpos

/-- Four values of the shifted rank-one determinant suffice after the
polynomial identity has been extended from the projected patch. -/
theorem wall_shifted_pencil (x y z a : ℝ) (ha : a ≠ 0)
    (h : ∀ u v : ℝ, (x + a * u ^ 2) * (z + a * v ^ 2) -
      (y + a * u * v) ^ 2 = 0) : x = 0 ∧ y = 0 ∧ z = 0 := by
  have hx : a * x = 0 := by linarith only [h 0 0, h 0 1]
  have hy : a * y = 0 := by linarith only [h 0 0, h 1 0, h 0 1, h 1 1]
  have hz : a * z = 0 := by linarith only [h 0 0, h 1 0]
  exact ⟨(mul_eq_zero.mp hx).resolve_left ha, (mul_eq_zero.mp hy).resolve_left ha,
    (mul_eq_zero.mp hz).resolve_left ha⟩

/-- For a fixed target z = y + t v with v dot y' = -a, one has
t' = a and t v' = -y' - a v. The squared speed cannot vanish. -/
theorem wall_fixed_endpoint (a t speed : ℝ) (ha : 0 ≤ a) (ha1 : a < 1)
    (h : t ^ 2 * speed ^ 2 = 1 + 2 * a * (-a) + a ^ 2) : speed ≠ 0 := by
  intro he
  simp only [he, zero_pow (by decide : 2 ≠ 0), mul_zero] at h
  linarith only [h, mul_pos (sub_pos.mpr ha1) (by linarith : 0 < 1 + a)]

end InverseScattering
