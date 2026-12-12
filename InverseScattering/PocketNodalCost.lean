module

public import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Scalar bounds for overlapping obstacles and for the third mode

The pocket proof assumes the three integral inequalities from the positive
extension argument. The spectral proof assumes the coarea and perimeter
estimates. Neither argument assumes a numerically computed eigenvalue.
-/

public section
set_option autoImplicit false
namespace InverseScattering

/-- Here X is the integral of f on all pockets divided by 4πS.
The right side has already used S ≥ 3.958 and R ≤ 12/25. -/
theorem pocket_overlap_gap {X c : ℝ}
    (hc : 0 < c)
    (hvol : X ≤ (0.48:ℝ)^3 / (3*3.958) + 0.48^2/2 * (1+X))
    (henergy : 1/c ≤ 1.4551 + 1.7438/3.958 + 1.29*X) :
    12/25 < c := by
  have h : 1/c < 25/12 := by linarith only [hvol,henergy]
  have := (div_lt_iff₀ hc).mp h
  linarith

/-- The local test after taking the maximum on the carrier. -/
theorem pocket_local_sparse {J γ a m D B p : ℝ}
    (hJ : 0 ≤ J) (ha : 0 ≤ a) (hp : 0 < p) (hB : p ≤ B)
    (hγ : γ < 1) (hmajor : B ≤ D * J)
    (hsource : D ≤ a + 2*m*B + γ*D) :
    1 ≤ (2*m + a/p) * J + γ := by
  have hh : (1-γ)*B ≤ (a+2*m*B)*J := by
    have h₁ := mul_le_mul_of_nonneg_left hmajor (sub_nonneg.mpr hγ.le)
    have h₂ := mul_le_mul_of_nonneg_right hsource hJ
    linarith only [h₁,h₂]
  have h₃ := mul_le_mul_of_nonneg_right hB (mul_nonneg ha hJ)
  apply le_of_mul_le_mul_right _ (hp.trans_le hB)
  field_simp
  linarith only [mul_le_mul_of_nonneg_left hh hp.le,h₃]

/-- Loss after optimizing the radial derivative of one sign part. -/
noncomputable def nodalPerimeterCost (t : ℝ) : ℝ :=
  (3/4)*(2*t+t^2)/(3/4+2*t+t^2)

theorem nodal_perimeter_square (z e t : ℝ) (ht : 0 ≤ t) :
    nodalPerimeterCost t * e^2 ≤ (3/4)*(z-e)^2 + (2*t+t^2)*z^2 := by
  unfold nodalPerimeterCost
  rw [div_mul_eq_mul_div]
  apply (div_le_iff₀ (by positivity : 0 < (3:ℝ)/4+2*t+t^2)).2
  nlinarith only [sq_nonneg (((3:ℝ)/4+2*t+t^2)*z-3/4*e)]

theorem nodal_perimeter_mono {x y : ℝ} (hx : 0 ≤ x) (hxy : x ≤ y) :
    nodalPerimeterCost x ≤ nodalPerimeterCost y := by
  have hy := hx.trans hxy
  unfold nodalPerimeterCost
  apply (div_le_div_iff₀ (by positivity) (by positivity)).2
  nlinarith only [hxy, mul_self_le_mul_self hx hxy]

/-- Each row bounds a two-thirds power by cubing, then bounds the
normalized perimeter excess and finally its cost. -/
def nodalChordRow (x b t u : ℝ) : Prop :=
  b^3 < (0.494 - 4*x)^2 ∧
  t*1.003 < 3*0.6316+b+1.5874-4*1.00134*(1-2*x/3) ∧
  u < nodalPerimeterCost t

theorem nodal_chord_table :
    (0.6316:ℝ)^3 < 0.502^2 ∧ (1.5874:ℝ)^3 < 2^2 ∧
    (1.004:ℝ)^2 < 1.003^3 ∧ (1.002:ℝ)^2 < 1.00134^3 ∧
    nodalChordRow 0 0.6249 0.101 0.165 ∧
    nodalChordRow 0.02 0.5554 0.085 0.143 ∧
    nodalChordRow 0.04 0.4813 0.064 0.112 ∧
    nodalChordRow 0.06 0.4010 0.037 0.068 ∧
    nodalChordRow 0.08 0.3116 0.002 0.003 := by
  norm_num [nodalChordRow, nodalPerimeterCost]

theorem nodal_chord_volume {W I : ℝ}
    (hchord : (0.01:ℝ)*(0.165+2*0.143+2*0.112+2*0.068+0.003) ≤ I)
    (hray : (2:ℝ)/3 * 0.999 * I ≤ 4/3*(W-2)) :
    501/250 < W := by
  linarith

end InverseScattering
