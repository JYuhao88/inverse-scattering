module

public import Mathlib.Basic.Real.Basic
public import Mathlib.Data.List.Nodup
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! Two algebraic steps for the branch and wall tests. The existence of
the generating loops and the continuation of the field are paper proofs. -/

public section
set_option autoImplicit false

namespace InverseScattering.WallSweep

variable {E X : Type*}

private theorem fixes (p : E → X → X) (x : X) (l : List E)
    (h : ∀ e ∈ l, p e x = x) :
    l.foldl (fun y e => p e y) x = x := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    rw [List.foldl_cons, h a (by simp)]
    exact ih fun e he => h e (by simp [he])

private theorem injectiveWord (p : E → X → X) (hp : ∀ e, Function.Injective (p e))
    (l : List E) : Function.Injective (fun x => l.foldl (fun y e => p e y) x) := by
  induction l with
  | nil => exact fun _ _ h => h
  | cons a l ih => exact fun _ _ h => hp a (ih h)

/-- A product fixing the physical sheet cannot have just one moving factor. -/
theorem anotherMover (p : E → X → X) (hp : ∀ e, Function.Injective (p e))
    (x : X) (left right : List E) (e : E) (he : e ∉ left ++ right)
    (moves : p e x ≠ x)
    (prod : (left ++ e :: right).foldl (fun y i => p i y) x = x) :
    ∃ j ∈ left ++ right, j ≠ e ∧ p j x ≠ x := by
  by_contra none
  have fixed : ∀ j ∈ left ++ right, p j x = x := by
    intro j hj
    by_contra bad
    exact none ⟨j, hj, fun h => he (h ▸ hj), bad⟩
  have a := fixes p x left (fun j hj => fixed j (List.mem_append_left _ hj))
  have b := fixes p x right (fun j hj => fixed j (List.mem_append_right _ hj))
  rw [List.foldl_append, a, List.foldl_cons] at prod
  exact moves (injectiveWord p hp right (prod.trans b.symm))

/-- A real source on the circle swept by the imaginary ellipse parameter
lies beyond the focal hyperbola. The square of the focal distance is A²-B². -/
theorem focalCap (A B s h l : ℝ) (hB : 0 < B) (hA : B < A) (hs : 1 ≤ s)
    (hit : (A*s-h)^2 + l^2 = B^2*(s^2-1)) :
    0 < h ∧ (A^2-B^2)*(l^2+B^2) ≤ B^2*h^2 := by
  constructor
  · by_contra hn
    have hb : 0 < B*s := mul_pos hB (by linarith)
    have ha : B*s < A*s-h := by
      linarith [mul_lt_mul_of_pos_right hA (show 0 < s by linarith)]
    have ht := mul_pos (sub_pos.mpr ha) (show 0 < A*s-h+B*s by linarith)
    nlinarith only [ht, hit, sq_nonneg l, sq_nonneg B]
  · have idn : (A*h-(A^2-B^2)*s)^2 + (A^2-B^2)*(l^2+B^2) - B^2*h^2 =
        (A^2-B^2)*((A*s-h)^2 + l^2 - B^2*(s^2-1)) := by ring
    rw [hit, sub_self, mul_zero] at idn
    linarith only [idn, sq_nonneg (A*h-(A^2-B^2)*s)]

end InverseScattering.WallSweep
