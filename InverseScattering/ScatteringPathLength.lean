module

public import Mathlib.Topology.Algebra.InfiniteSum.Order
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Scattering paths, Fourier deficit, and a quantitative endpoint bound -/

public section

open scoped Filter

set_option autoImplicit false

namespace InverseScattering

/-- For period one and the first-argument-linear area convention the
exceptional nonconstant mode is the clockwise mode of frequency minus one. -/
theorem pathFourierWeight_nonneg (n : ℤ) : 0 ≤ (n : ℝ) * (n + 1) := by
  rcases le_or_gt 0 n with hn | hn
  · exact mul_nonneg (by exact_mod_cast hn) (by positivity)
  · have h : n + 1 ≤ 0 := by omega
    exact mul_nonneg_of_nonpos_of_nonpos (by exact_mod_cast hn.le) (by exact_mod_cast h)

/-- Parseval reduces the signed isoperimetric deficit to this nonnegative
sum. Its equality case discards every Fourier coefficient except 0 and -1. -/
theorem pathFourierDeficit_eq_zero_iff (mass : ℤ → ℝ) (hpos : ∀ n, 0 ≤ mass n)
    (hs : Summable (fun n : ℤ => (n : ℝ) * (n + 1) * mass n)) :
    (∑' n : ℤ, (n : ℝ) * (n + 1) * mass n) = 0 ↔
      ∀ n : ℤ, n ≠ 0 → n ≠ -1 → mass n = 0 := by
  constructor
  · intro h n hn hm
    have hterm := hs.le_tsum n (fun j _ => mul_nonneg (pathFourierWeight_nonneg j) (hpos j))
    rw [h] at hterm
    have he := le_antisymm hterm (mul_nonneg (pathFourierWeight_nonneg n) (hpos n))
    have hw : (n : ℝ) * (n + 1) ≠ 0 := by
      apply mul_ne_zero
      · exact_mod_cast hn
      · have hne : n + 1 ≠ 0 := by omega
        exact_mod_cast hne
    exact (mul_eq_zero.mp he).resolve_left hw
  · intro h
    have hall (n : ℤ) : (n : ℝ) * (n + 1) * mass n = 0 := by
      by_cases hz : n = 0
      · simp [hz]
      by_cases hm : n = -1
      · simp [hm]
      simp [h n hz hm]
    simp [hall]

/-- Fourier energy minus clockwise signed area in normalized units. -/
theorem pathFourierDeficit_identity (mass : ℤ → ℝ)
    (hkin : Summable (fun n : ℤ => (n : ℝ)^2 * mass n))
    (harea : Summable (fun n : ℤ => (n : ℝ) * mass n)) :
    (∑' n : ℤ, (n : ℝ)^2 * mass n) + (∑' n : ℤ, (n : ℝ) * mass n) =
       ∑' n : ℤ, (n : ℝ) * (n + 1) * mass n := by
  rw [← hkin.tsum_add harea]
  apply tsum_congr
  intro n
  ring

/-- At a noncircular return the effective angular length must exceed one
turn as soon as the speed-work Cauchy bound is available. -/
theorem scatteringPath_effectiveLength_gt {E L effective : ℝ} (he : 0 < E)
    (harea : 2 * Real.pi * E < L^2) (hspeed : L^2 ≤ E * effective) :
    2 * Real.pi < effective := by
  exact (mul_lt_mul_iff_left₀ he).mp (by simpa [mul_comm E] using harea.trans_le hspeed)

/-- The chord-closed estimate gives a gap even at nonmatching endpoints.
The rationalized positive root is well-conditioned near zero deficit. -/
theorem scatteringPath_endpoint_lower {P C a d : ℝ} (hp : 0 < P) (hc : 0 ≤ C)
    (ha : 0 < a) (hd : 0 ≤ d) (hchord : P ≤ C * d + a * d^2) :
    2 * P / (C + Real.sqrt (C^2 + 4*a*P)) ≤ d := by
  have hrad : 0 < C^2 + 4*a*P := by positivity
  have hs := Real.sq_sqrt hrad.le
  have hdn : 0 < C + Real.sqrt (C^2 + 4*a*P) :=
    add_pos_of_nonneg_of_pos hc (Real.sqrt_pos.2 hrad)
  have hroot : Real.sqrt (C^2 + 4*a*P) ≤ C + 2*a*d := by
    apply le_of_sq_le_sq _ (by positivity)
    rw [hs]
    nlinarith [mul_nonneg ha.le (sub_nonneg.mpr hchord)]
  apply (div_le_iff₀ hdn).2
  have hmul := mul_le_mul_of_nonneg_right hroot hdn.le
  nlinarith [hmul]

/-- A circle-valued coefficient for the vanishing wall gives the same
modulus relation at each swept point without dividing by the outgoing field. -/
theorem scatteringPath_circle_wall {u w c b center : ℂ} {radius : ℝ}
    (hzero : u + (c-b)*w = 0) (hc : ‖c-center‖ = radius) :
    ‖u + (center-b)*w‖ = radius * ‖w‖ := by
  have h : u + (center-b)*w = -(c-center)*w := by
    linear_combination hzero
  rw [h, norm_mul, norm_neg, hc]

/-- At infinity a continued circle identity with a decaying outgoing
field requires the prescribed incident modulus to tend to zero. -/
theorem scatteringPath_circle_limit_impossible {α : Type*} {l : Filter α} [l.NeBot]
    {v w : α → ℝ} {q m : ℝ} (hm : m ≠ 0)
    (hv : Filter.Tendsto v l (nhds m)) (hw : Filter.Tendsto w l (nhds 0))
    (hid : v =ᶠ[l] fun x => q * w x) : False := by
  have hz : Filter.Tendsto (fun x => q * w x) l (nhds 0) := by
    simpa using hw.const_mul q
  exact hm (tendsto_nhds_unique hv (hz.congr' hid.symm))

/-- The weight off the circular modes is at least two, giving a quantitative
deficit that bounds the energy outside any candidate circular Fourier fit. -/
theorem pathFourierDeficit_ge_offModes (mass : ℤ → ℝ) (hpos : ∀ n, 0 ≤ mass n)
    (hs : Summable (fun n : ℤ => (n : ℝ) * (n + 1) * mass n))
    (ho : Summable (fun n : ℤ => if n = 0 ∨ n = -1 then 0 else 2 * mass n)) :
    (∑' n : ℤ, if n = 0 ∨ n = -1 then 0 else 2 * mass n) ≤
      ∑' n : ℤ, (n : ℝ) * (n + 1) * mass n := by
  apply ho.tsum_le_tsum _ hs
  intro n
  split_ifs with h
  · exact mul_nonneg (pathFourierWeight_nonneg n) (hpos n)
  · apply mul_le_mul_of_nonneg_right _ (hpos n)
    have hsq : 2 ≤ n * (n+1) := by
      rcases le_or_gt 0 n with hn | hn
      · have h₁ : 1 ≤ n := by omega
        nlinarith [sq_nonneg (n-1)]
      · have h₂ : n ≤ -2 := by omega
        nlinarith [sq_nonneg (n+2)]
    exact_mod_cast hsq

/-- A bounded forward meridian amplitude cannot solve the rank-one
Jacobian equation on an entire arc unless its initial value is zero. -/
theorem scatteringPath_meridian_amplitude_zero {a : ℝ} {g g' : ℝ → ℝ}
    (ha : a < 1) (hc : ContinuousOn g (Set.Icc a 1))
    (hd : ∀ x ∈ Set.Ioo a 1, HasDerivAt g (g' x) x)
    (heq : ∀ x ∈ Set.Ioo a 1, g x + (x-1) * g' x = 0) : g a = 0 := by
  let p (x : ℝ) := (1-x) * g x
  have hp : ContinuousOn p (Set.Icc a 1) :=
    (continuousOn_const.sub continuousOn_id).mul hc
  have hp' (x : ℝ) (hx : x ∈ Set.Ioo a 1) : HasDerivAt p 0 x := by
    have hh := ((hasDerivAt_const x (1 : ℝ)).sub (hasDerivAt_id x)).mul (hd x hx)
    have he : (0 - 1) * g x + (1 - x) * g' x = 0 := by nlinarith [heq x hx]
    rw [← he]
    exact hh
  obtain ⟨_, _, hh⟩ := exists_hasDerivAt_eq_slope p (fun _ => 0) ha hp hp'
  have hne : 1 - a ≠ 0 := by linarith
  have hz := (eq_div_iff hne).1 hh
  simp only [p, sub_self, zero_mul, zero_sub, zero_eq_neg] at hz
  exact (mul_eq_zero.mp hz).resolve_left hne

end InverseScattering
