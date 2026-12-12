module

public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring

/-! # A second-order obstruction at a first circle contact

The linear map π forgets the radial and angular velocity. The functional r
is the signed radial speed. At a critical point, the clearance H has second
variation B along straight rays. The geometric construction of rays, the
Levi-form computation and Sard's theorem are separate inputs. -/

public section
open Filter Topology
set_option autoImplicit false

namespace InverseScattering

variable {E L : Type*} [AddCommGroup E] [Module ℝ E] [AddCommGroup L] [Module ℝ L]
  (π : E →ₗ[ℝ] L) (r : E →ₗ[ℝ] ℝ) (B : E →ₗ[ℝ] E →ₗ[ℝ] ℝ)

/-- A nonzero mixed variation with a flat angular diagonal forces a negative
direction, without any assumption on the other diagonal. -/
theorem contact_mixed_descent (hs : ∀ x y, B x y = B y x)
    {x y : E} (hy : B y y = 0) (hxy : B x y ≠ 0) :
    ∃ w : E, B w w < 0 := by
  let c := -(B x x + 1) / (2 * B x y)
  refine ⟨x + c • y, ?_⟩
  have he : B (x + c • y) (x + c • y) = -1 := by
    simp only [map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply,
      smul_eq_mul, hs y x, hy]
    unfold c
    field_simp
    ring
  rw [he]
  exact neg_lt_zero.mpr one_pos

/-- At fixed labels, the incoming half of each ray lies on the nonnegative
side, including tangential motion at the first radius. Thus B is positive
semidefinite on the entire label fiber. -/
theorem contact_ray_nonneg (H : E → ℝ)
    (hjet : ∀ w : E, Tendsto (fun t : ℝ => H (t • w) / t ^ 2)
      (𝓝[>] (0 : ℝ)) (𝓝 (B w w / 2)))
    (hsafe : ∀ w : E, π w = 0 → r w ≤ 0 →
      ∀ᶠ t : ℝ in 𝓝[>] (0 : ℝ), 0 ≤ H (t • w)) :
    ∀ w : E, π w = 0 → 0 ≤ B w w := by
  have ha (w : E) (hw : π w = 0) (hr : r w ≤ 0) : 0 ≤ B w w := by
    have h : 0 ≤ B w w / 2 := ge_of_tendsto (hjet w)
      ((hsafe w hw hr).mono fun t ht => div_nonneg ht (sq_nonneg t))
    linarith
  intro w hw
  rcases le_total (r w) 0 with h | h
  · exact ha w hw h
  · simpa using ha (-w) (by simp [hw]) (by simpa using h)

/-- A negative direction cannot be canceled in label space by a vector in
the radical. Equivalently, the projection of the radical misses a label. -/
theorem contact_radical_misses_label (hs : ∀ x y, B x y = B y x)
    (hf : ∀ w : E, π w = 0 → 0 ≤ B w w) (hn : ∃ x : E, B x x < 0) :
    ∃ l : L, ∀ v : E, (∀ z : E, B v z = 0) → π v ≠ l := by
  obtain ⟨x, hx⟩ := hn
  refine ⟨π x, ?_⟩
  intro v hv hp
  have h := hf (x - v) (by simp [hp])
  simp only [map_sub, LinearMap.sub_apply, hs x v, hv, sub_zero, sub_self] at h
  exact (not_lt_of_ge h) hx

/-- On any differentiable critical stratum, its tangent map into labels
is not surjective. Here the radical condition is the differentiated critical
equation. No smoothness of the entire critical set is needed. -/
theorem contact_stratum_not_submersive {D : Type*} (a : D → E)
    (hs : ∀ x y, B x y = B y x) (hc : ∀ b z, B (a b) z = 0)
    (H : E → ℝ)
    (hjet : ∀ w : E, Tendsto (fun t : ℝ => H (t • w) / t ^ 2)
      (𝓝[>] (0 : ℝ)) (𝓝 (B w w / 2)))
    (hsafe : ∀ w : E, π w = 0 → r w ≤ 0 →
      ∀ᶠ t : ℝ in 𝓝[>] (0 : ℝ), 0 ≤ H (t • w))
    (hn : ∃ x : E, B x x < 0) :
    ¬ Function.Surjective (fun b => π (a b)) := by
  obtain ⟨l, hl⟩ := contact_radical_misses_label π B hs
    (contact_ray_nonneg π r B H hjet hsafe) hn
  intro h
  obtain ⟨b, hb⟩ := h l
  exact hl (a b) (hc b) hb

end InverseScattering
