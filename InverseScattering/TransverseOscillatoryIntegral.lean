module

public import Mathlib.Analysis.Complex.Basic
public import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Analysis.Complex.Trigonometric
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Tactic.Ring

/-! # Repeated nonstationary integration by parts on an interval -/

public noncomputable section

open MeasureTheory Set

set_option autoImplicit false

namespace InverseScattering

@[expose] def transverseOscillatoryPhase (k : ℝ) (φ : ℝ → ℝ) (t : ℝ) : ℂ :=
  Complex.exp ((↑(k * φ t) : ℂ) * Complex.I)

@[simp] theorem norm_transverseOscillatoryPhase (k : ℝ) (φ : ℝ → ℝ) (t : ℝ) :
    ‖transverseOscillatoryPhase k φ t‖ = 1 :=
  Complex.norm_exp_ofReal_mul_I (k * φ t)

private theorem transverseOscillatoryPhase_continuousOn {φ : ℝ → ℝ} {s : Set ℝ}
    (hφ : ContinuousOn φ s) (k : ℝ) : ContinuousOn (transverseOscillatoryPhase k φ) s := by
  unfold transverseOscillatoryPhase
  exact Complex.continuous_exp.comp_continuousOn
    ((Complex.continuous_ofReal.comp_continuousOn (continuousOn_const.mul hφ)).mul continuousOn_const)

private theorem hasDerivAt_transverseOscillatoryPhase {φ : ℝ → ℝ} {t q : ℝ}
    (hφ : HasDerivAt φ q t) (k : ℝ) :
    HasDerivAt (transverseOscillatoryPhase k φ)
      (((k : ℂ) * Complex.I) * (q : ℂ) * transverseOscillatoryPhase k φ t) t := by
  apply (((hφ.const_mul k).ofReal_comp).mul_const Complex.I).cexp.congr_deriv
  simp only [transverseOscillatoryPhase, Complex.ofReal_mul]
  ring

/-- A single integration by parts with its boundary contribution. The
factorization of `A₀` through the phase derivative is needed only in the open
interval. -/
theorem transverseOscillatoryIntegral_step_with_endpoints
    {φ q : ℝ → ℝ} {A₀ A₁ B : ℝ → ℂ} {a b k : ℝ} (hab : a ≤ b)
    (hφ : ContinuousOn φ (Icc a b))
    (hPhase : ∀ t ∈ Ioo a b, HasDerivAt φ (q t) t)
    (hA₀ : ContinuousOn A₀ (Icc a b)) (hA₁ : ContinuousOn A₁ (Icc a b))
    (hB : ContinuousOn B (Icc a b))
    (hFact : ∀ t ∈ Ioo a b, A₀ t = (q t : ℂ) * B t)
    (hNext : ∀ t ∈ Ioo a b, HasDerivAt B (-A₁ t) t) :
    ((k : ℂ) * Complex.I) * (∫ t in a..b, transverseOscillatoryPhase k φ t * A₀ t) =
      transverseOscillatoryPhase k φ b * B b - transverseOscillatoryPhase k φ a * B a +
        (∫ t in a..b, transverseOscillatoryPhase k φ t * A₁ t) := by
  let W := transverseOscillatoryPhase k φ
  let z : ℂ := (k : ℂ) * Complex.I
  have hW := transverseOscillatoryPhase_continuousOn hφ k
  have hI₀ : IntervalIntegrable (fun t => W t * A₀ t) volume a b :=
    (hW.mul hA₀).intervalIntegrable_of_Icc hab
  have hI₁ : IntervalIntegrable (fun t => W t * A₁ t) volume a b :=
    (hW.mul hA₁).intervalIntegrable_of_Icc hab
  have hDerivative (t : ℝ) (ht : t ∈ Ioo a b) :
      HasDerivAt (fun x => W x * B x)
        (z * (W t * A₀ t) - W t * A₁ t) t := by
    apply ((hasDerivAt_transverseOscillatoryPhase (hPhase t ht) k).fun_mul
      (hNext t ht)).congr_deriv
    rw [hFact t ht]
    dsimp [W, z]
    ring
  have hEndpoint : (∫ t in a..b, z * (W t * A₀ t) - W t * A₁ t) =
      W b * B b - W a * B a :=
    intervalIntegral.integral_eq_sub_of_hasDerivAt_of_le hab (hW.mul hB)
      hDerivative ((hI₀.const_mul z).sub hI₁)
  rw [intervalIntegral.integral_sub (hI₀.const_mul z) hI₁,
    intervalIntegral.integral_const_mul] at hEndpoint
  exact eq_add_of_sub_eq hEndpoint

/-- Integration by parts for a quotient vanishing at the two endpoints. -/
theorem transverseOscillatoryIntegral_step
    {φ q : ℝ → ℝ} {A₀ A₁ B : ℝ → ℂ} {a b k : ℝ} (hab : a ≤ b)
    (hφ : ContinuousOn φ (Icc a b))
    (hPhase : ∀ t ∈ Ioo a b, HasDerivAt φ (q t) t)
    (hA₀ : ContinuousOn A₀ (Icc a b)) (hA₁ : ContinuousOn A₁ (Icc a b))
    (hB : ContinuousOn B (Icc a b)) (hBa : B a = 0) (hBb : B b = 0)
    (hFact : ∀ t ∈ Ioo a b, A₀ t = (q t : ℂ) * B t)
    (hNext : ∀ t ∈ Ioo a b, HasDerivAt B (-A₁ t) t) :
    ((k : ℂ) * Complex.I) * (∫ t in a..b, transverseOscillatoryPhase k φ t * A₀ t) =
      ∫ t in a..b, transverseOscillatoryPhase k φ t * A₁ t := by
  simpa [hBa, hBb] using
    (transverseOscillatoryIntegral_step_with_endpoints (k := k) hab hφ hPhase hA₀ hA₁
      hB hFact hNext)

/-- One inverse-power gain with both endpoint costs and the (L^1) norm
of the derivative of the quotient. No pointwise bound on that derivative is
needed. -/
theorem transverseOscillatoryIntegral_norm_bound_with_endpoints
    {φ q : ℝ → ℝ} {A B B' : ℝ → ℂ} {a b k : ℝ} (hab : a ≤ b)
    (hφ : ContinuousOn φ (Icc a b))
    (hPhase : ∀ t ∈ Ioo a b, HasDerivAt φ (q t) t)
    (hA : ContinuousOn A (Icc a b)) (hB : ContinuousOn B (Icc a b))
    (hB' : ContinuousOn B' (Icc a b))
    (hFact : ∀ t ∈ Ioo a b, A t = (q t : ℂ) * B t)
    (hDeriv : ∀ t ∈ Ioo a b, HasDerivAt B (B' t) t) :
    |k| * ‖∫ t in a..b, transverseOscillatoryPhase k φ t * A t‖ ≤
      ‖B b‖ + ‖B a‖ + (∫ t in a..b, ‖B' t‖) := by
  let W := transverseOscillatoryPhase k φ
  have h := transverseOscillatoryIntegral_step_with_endpoints (k := k)
    hab hφ hPhase hA hB'.neg hB hFact (fun t ht => by simpa using hDeriv t ht)
  calc
    _ = ‖((k : ℂ) * Complex.I) * (∫ t in a..b, W t * A t)‖ := by
      simp only [W, norm_mul, Complex.norm_real, Complex.norm_I, mul_one, Real.norm_eq_abs]
    _ = ‖(W b * B b - W a * B a) + (∫ t in a..b, W t * -B' t)‖ := by
      simpa only [W, Pi.neg_apply] using congrArg norm h
    _ ≤ ‖W b * B b‖ + ‖W a * B a‖ + (∫ t in a..b, ‖W t * -B' t‖) :=
      (norm_add_le _ _).trans <| add_le_add (norm_sub_le _ _)
        (intervalIntegral.norm_integral_le_integral_norm hab)
    _ = _ := by simp only [W, norm_mul, norm_transverseOscillatoryPhase, one_mul, norm_neg]

/-- Iterating the integration by parts identity gives the full inverse-power
gain, with the norm of the terminal amplitude on the right-hand side. -/
theorem transverseOscillatoryIntegral_norm_bound
    {φ q : ℝ → ℝ} {A B : ℕ → ℝ → ℂ} {a b k : ℝ} (hab : a ≤ b) (N : ℕ)
    (hφ : ContinuousOn φ (Icc a b))
    (hPhase : ∀ t ∈ Ioo a b, HasDerivAt φ (q t) t)
    (hA : ∀ j ≤ N, ContinuousOn (A j) (Icc a b))
    (hB : ∀ j < N, ContinuousOn (B j) (Icc a b))
    (hEnds : ∀ j < N, B j a = 0 ∧ B j b = 0)
    (hFact : ∀ j < N, ∀ t ∈ Ioo a b, A j t = (q t : ℂ) * B j t)
    (hNext : ∀ j < N, ∀ t ∈ Ioo a b, HasDerivAt (B j) (-A (j + 1) t) t) :
    |k| ^ N * ‖∫ t in a..b, transverseOscillatoryPhase k φ t * A 0 t‖ ≤
      ∫ t in a..b, ‖A N t‖ := by
  let z : ℂ := (k : ℂ) * Complex.I
  let J := fun j => ∫ t in a..b, transverseOscillatoryPhase k φ t * A j t
  have hStep (j : ℕ) (hj : j < N) : z * J j = J (j + 1) :=
    transverseOscillatoryIntegral_step hab hφ hPhase (hA j hj.le) (hA (j + 1) hj)
      (hB j hj) (hEnds j hj).1 (hEnds j hj).2 (hFact j hj) (hNext j hj)
  have hIter : ∀ j ≤ N, z ^ j * J 0 = J j := by
    intro j
    induction j with
    | zero => intro _; simp
    | succ j ih =>
      intro hj
      calc
        _ = z * (z ^ j * J 0) := by rw [pow_succ', mul_assoc]
        _ = z * J j := by rw [ih (Nat.le_of_succ_le hj)]
        _ = J (j + 1) := hStep j hj
  have hNorm := congrArg norm (hIter N le_rfl)
  have hNormZ : ‖z‖ = |k| := by
    simp only [z, norm_mul, Complex.norm_real, Complex.norm_I, mul_one, Real.norm_eq_abs]
  rw [norm_mul, norm_pow, hNormZ] at hNorm
  change |k| ^ N * ‖J 0‖ ≤ _
  rw [hNorm]
  calc
    _ ≤ ∫ t in a..b, ‖transverseOscillatoryPhase k φ t * A N t‖ :=
      intervalIntegral.norm_integral_le_integral_norm hab
    _ = _ := by simp_rw [norm_mul, norm_transverseOscillatoryPhase, one_mul]

/-- Nonstationary version with the usual quotient by the phase derivative.
Only the interior needs a nonzero derivative. -/
theorem transverseOscillatoryIntegral_norm_bound_of_quotient
    {φ q : ℝ → ℝ} {A : ℕ → ℝ → ℂ} {a b k : ℝ} (hab : a ≤ b) (N : ℕ)
    (hφ : ContinuousOn φ (Icc a b))
    (hPhase : ∀ t ∈ Ioo a b, HasDerivAt φ (q t) t)
    (hNonstationary : ∀ t ∈ Ioo a b, q t ≠ 0)
    (hA : ∀ j ≤ N, ContinuousOn (A j) (Icc a b))
    (hB : ∀ j < N, ContinuousOn (fun t => A j t / (q t : ℂ)) (Icc a b))
    (hEnds : ∀ j < N, A j a = 0 ∧ A j b = 0)
    (hNext : ∀ j < N, ∀ t ∈ Ioo a b,
      HasDerivAt (fun u => A j u / (q u : ℂ)) (-A (j + 1) t) t) :
    |k| ^ N * ‖∫ t in a..b, transverseOscillatoryPhase k φ t * A 0 t‖ ≤
      ∫ t in a..b, ‖A N t‖ := by
  refine transverseOscillatoryIntegral_norm_bound hab N hφ hPhase hA hB ?_ ?_ hNext
  · intro j hj
    simp [(hEnds j hj).1, (hEnds j hj).2]
  · intro j _ t ht
    rw [mul_comm, div_mul_cancel₀ _ (Complex.ofReal_ne_zero.mpr (hNonstationary t ht))]

end InverseScattering
