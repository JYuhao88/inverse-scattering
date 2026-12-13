module

public import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Nonvanishing under bisection of radial integrals

Coordinates of a complex mean are represented by two reals. At each
depth one bound on the distance between child means works for all
nodes. The depth is arbitrary. Analytic estimates providing those
bounds and the limit from interval means are outside this file.
-/

public section
set_option autoImplicit false

namespace InverseScattering

/-- A finite tree of equal-length bisections with squared leaf norms
at least m. Each entry in ds bounds sibling distance at its level. -/
def radialMeanTree (m : ℝ) : List ℝ → ℝ → ℝ → Prop
  | [], x, y => m ≤ x ^ 2 + y ^ 2
  | d :: ds, x, y =>
      ∃ u v w z : ℝ, x = (u + w) / 2 ∧ y = (v + z) / 2 ∧
        (u - w) ^ 2 + (v - z) ^ 2 ≤ d ^ 2 ∧
        radialMeanTree m ds u v ∧ radialMeanTree m ds w z

noncomputable def radialSquareSum : List ℝ → ℝ
  | [] => 0
  | d :: ds => d ^ 2 + radialSquareSum ds

noncomputable def radialTotal : List ℝ → ℝ
  | [] => 0
  | d :: ds => d + radialTotal ds

theorem radial_midpoint (u v w z : ℝ) :
    4 * (((u + w) / 2) ^ 2 + ((v + z) / 2) ^ 2) +
      ((u - w) ^ 2 + (v - z) ^ 2) =
    2 * (u ^ 2 + v ^ 2) + 2 * (w ^ 2 + z ^ 2) := by
  ring

/-- A single loss of d²/4 per level suffices independently of the
number of bisection intervals at that level. -/
theorem radial_tree_variance {m x y : ℝ} {ds : List ℝ}
    (h : radialMeanTree m ds x y) :
    4 * m ≤ 4 * (x ^ 2 + y ^ 2) + radialSquareSum ds := by
  induction ds generalizing x y with
  | nil =>
    rw [radialMeanTree] at h
    rw [radialSquareSum]
    linarith
  | cons d ds ih =>
    rw [radialMeanTree] at h
    obtain ⟨u, v, w, z, rfl, rfl, gap, left, right⟩ := h
    rw [radialSquareSum]
    linarith only [ih left, ih right, gap, radial_midpoint u v w z]

theorem radial_tree_loss {ds : List ℝ} {δ : ℝ}
    (h : ∀ d ∈ ds, 0 ≤ d ∧ d ≤ δ) :
    radialSquareSum ds ≤ δ * radialTotal ds := by
  induction ds with
  | nil =>
    rw [radialSquareSum, radialTotal, mul_zero]
  | cons d ds ih =>
    have hd := h d (List.mem_cons_self ..)
    have ht := ih (fun a ha => h a (List.mem_cons_of_mem d ha))
    rw [radialSquareSum, radialTotal]
    linarith only [ht, mul_le_mul_of_nonneg_right hd.2 hd.1]

theorem radial_mean_separated {m x y δ : ℝ} {ds : List ℝ}
    (tree : radialMeanTree m ds x y)
    (cap : ∀ d ∈ ds, 0 ≤ d ∧ d ≤ δ)
    (margin : 1 + δ * radialTotal ds ≤ 4 * m) :
    1 / 4 ≤ x ^ 2 + y ^ 2 := by
  linarith only [margin, radial_tree_loss cap, radial_tree_variance tree]

end InverseScattering
