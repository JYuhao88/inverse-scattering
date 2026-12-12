module

public import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Balanced radial capacity estimate

These inequalities start after Kato comparison and spherical integration.
The capacity, the geometric lower bound for the wall mass, and the bounds
for trigonometric constants are analytic inputs, not Lean assumptions on
the inverse problem itself.
-/

public section
set_option autoImplicit false
namespace InverseScattering

/-- Triangle loss after multiplying by the positive common denominator.
Here v is the modulus of the two-term sum and p its relative cosine. -/
theorem balanced_triangle_loss (s v p : ℝ) (hs : 0 ≤ s)
    (hv : v^2 = 1 + s^2 + 2*s*p) :
    s*(1-p)/(1+s) ≤ 1+s-v := by
  apply (div_le_iff₀ (by positivity : 0 < 1+s)).2
  nlinarith only [hv, sq_nonneg (1+s-v)]

/-- Parallelogram and the two separate Cauchy bounds, with input
squared masses e and 1-e for the two parities. -/
theorem balanced_parity_average (u v a b e z : ℝ) (hz : 0 ≤ z)
    (hp : u^2 + v^2 = 2*(a+b)) (ha : a ≤ e*z^2)
    (hb : b ≤ (1-e)*z^2) : (u+v)/2 ≤ z := by
  have hh : ((u+v)/2)^2 ≤ z^2 := by
    nlinarith only [hp, ha, hb, sq_nonneg (u-v)]
  nlinarith

/-- The scalar comparison used twice, once in the pair distance
and once in the mass. -/
theorem balanced_shift (x y c m p : ℝ) (hx : 0 < x) (hxy : x ≤ y)
    (hc : 0 ≤ c) (hm : 0 ≤ m) (hp : p ≤ m) :
    m/y - p/(y+c) ≤ m/x - p/(x+c) := by
  have hy := hx.trans_le hxy
  have h : p*(y-x)/((x+c)*(y+c)) ≤ m*(y-x)/(x*y) :=
    div_le_div₀ (mul_nonneg hm (sub_nonneg.mpr hxy))
      (mul_le_mul_of_nonneg_right hp (sub_nonneg.mpr hxy)) (by positivity)
      (mul_le_mul (by linarith) (by linarith) hy.le (by positivity))
  have e₁ : p/(x+c) - p/(y+c) = p*(y-x)/((x+c)*(y+c)) := by
    field_simp
    ring
  have e₂ : m/x - m/y = m*(y-x)/(x*y) := by
    field_simp
  linarith only [h,e₁,e₂]

/-- After bounding the integral loss from below by p/(S+t+L),
the largest value is at t=L and at the lower endpoint of S. -/
theorem balanced_plateau (t L S T h m p : ℝ) (hL : 0 < L)
    (ht : 0 ≤ t) (hT : 0 < T) (hS : T ≤ S) (hp : 0 ≤ p)
    (hm : p ≤ m) (hh : p ≤ h) :
    h / max t L + m/S - p/(S+t+L) ≤ h/L + m/T - p/(T+L+L) := by
  have hpos := hT.trans_le hS
  have hmass := balanced_shift T S (L+L) m p hT hS (by positivity) (hp.trans hm) hm
  rw [← add_assoc T, ← add_assoc S] at hmass
  rcases le_total t L with htl | hlt
  · rw [max_eq_right htl]
    have hmove := div_le_div_of_nonneg_left hp
      (by positivity : 0 < S+t+L) (show S+t+L ≤ S+L+L by linarith)
    linarith only [hmass, hmove]
  · rw [max_eq_left hlt]
    have hmove := balanced_shift L t (S+L) h p hL hlt (by positivity) (hp.trans hh) hh
    rw [show L+(S+L)=S+L+L by ring, show t+(S+L)=S+t+L by ring] at hmove
    linarith only [hmass, hmove]

/-- Endpoint arithmetic with rational enclosures of the constants.
The first input h represents 2m/L, the second the total mass 2m−1. -/
theorem balanced_endpoint (h a p L T : ℝ) (hh : h ≤ 1.4551)
    (ha : a ≤ 1.7438) (hp : 1.3718*0.239+0.2118*0.09 ≤ p)
    (hL : 0 < L) (hL' : L ≤ 1.886) (hT : 3.958 ≤ T) :
    h + a/T - p/(T+L+L) < 50/27 := by
  have ht : 0 < T := by linarith
  have h₁ := div_le_div₀ (by norm_num : (0:ℝ) ≤ 1.7438) ha ht le_rfl
  have h₂ := div_le_div₀ (by linarith : 0 ≤ p) hp (by positivity : 0 < T+L+L)
    (show T+L+L ≤ T+3.772 by linarith)
  have h₃ := balanced_shift 3.958 T 3.772 1.7438 (1.3718*0.239+0.2118*0.09)
    (by norm_num) hT (by norm_num) (by norm_num) (by norm_num)
  norm_num at h₃
  linarith only [hh,h₁,h₂,h₃]

theorem balanced_capacity_threshold (c E : ℝ) (hc : 0 < c)
    (he : 1/c ≤ E) (hu : E < 50/27) : 27/50 < c := by
  have h := (div_lt_iff₀ hc).mp (he.trans_lt hu)
  linarith

end InverseScattering
