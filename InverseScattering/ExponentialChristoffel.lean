module

public import InverseScattering.CylindricalChristoffel
public import InverseScattering.ExponentialMomentUniqueness
public import Mathlib.Analysis.InnerProductSpace.Projection.Submodule
import Mathlib.Algebra.Polynomial.Eval.SMul
import Mathlib.Analysis.Complex.Exponential
import Mathlib.Topology.Algebra.Polynomial
import Mathlib.Tactic.Ring

/-! # From power moment uniqueness to normalized polynomial filters -/

public section

open MeasureTheory Polynomial Set
open scoped RealInnerProductSpace InnerProductSpace ENNReal

namespace InverseScattering

/-- A positive exponential moment makes every power of the real variable integrable. -/
theorem integrable_real_pow_of_exponential_abs {μ : Measure ℝ} {a : ℝ}
    (ha : 0 < a) (hExp : Integrable (fun x => Real.exp (a * |x|)) μ) (n : ℕ) :
    Integrable (fun x : ℝ => x ^ n) μ := by
  let C₀ := (n.factorial : ℝ) / a ^ n
  have hfac : 0 < (n.factorial : ℝ) := by exact_mod_cast Nat.factorial_pos n
  have haN : 0 < a ^ n := pow_pos ha n
  have hC : 0 ≤ C₀ := div_nonneg hfac.le haN.le
  apply (hExp.const_mul C₀).mono (continuous_id.pow n).aestronglyMeasurable
  filter_upwards with x
  change ‖x ^ n‖ ≤ ‖C₀ * Real.exp (a * |x|)‖
  rw [Real.norm_eq_abs, Real.norm_eq_abs, abs_pow,
    abs_of_nonneg (mul_nonneg hC (Real.exp_pos _).le)]
  have h := (div_le_iff₀ hfac).mp
    (Real.pow_div_factorial_le_exp (a * |x|) (mul_nonneg ha.le (abs_nonneg x)) n)
  rw [mul_pow] at h
  calc
    |x| ^ n ≤ (Real.exp (a * |x|) * (n.factorial : ℝ)) / a ^ n :=
      (le_div_iff₀ haN).mpr (by simpa only [mul_comm (|x| ^ n)] using h)
    _ = C₀ * Real.exp (a * |x|) := by dsimp [C₀]; ring

/-- All real polynomial evaluations lie in L² when a positive exponential
moment is finite. -/
theorem memLp_polynomial_eval_of_exponential_abs {μ : Measure ℝ} {a : ℝ}
    (ha : 0 < a) (hExp : Integrable (fun x => Real.exp (a * |x|)) μ)
    (p : Polynomial ℝ) : MemLp p.eval 2 μ := by
  have hAll (q : Polynomial ℝ) : Integrable q.eval μ := by
    induction q using Polynomial.induction_on' with
    | add p' q' hp' hq' =>
      have hEq : (p' + q').eval = p'.eval + q'.eval := funext fun x => eval_add
      rw [hEq]
      exact hp'.add hq'
    | monomial n c =>
      simpa only [eval_monomial] using (integrable_real_pow_of_exponential_abs ha hExp n).const_mul c
  apply (memLp_two_iff_integrable_sq p.continuous.aestronglyMeasurable).mpr
  have hEq : (fun x : ℝ => (p ^ 2).eval x) = fun x => p.eval x ^ 2 :=
    funext fun x => eval_pow 2
  rw [← hEq]
  exact hAll (p ^ 2)

private noncomputable def polynomialToLp (μ : Measure ℝ)
    (hPoly : ∀ p : Polynomial ℝ, MemLp p.eval 2 μ) : Polynomial ℝ →ₗ[ℝ] Lp ℝ 2 μ where
  toFun p := (hPoly p).toLp p.eval
  map_add' p q := by
    rw [← MemLp.toLp_add (hPoly p) (hPoly q)]
    apply MemLp.toLp_congr
    exact Filter.Eventually.of_forall fun x => eval_add
  map_smul' c p := by
    rw [RingHom.id_apply, ← MemLp.toLp_const_smul c (hPoly p)]
    apply MemLp.toLp_congr
    exact Filter.Eventually.of_forall fun x => eval_smul c p x

/-- Zero-moment uniqueness makes the orthogonal complement of the polynomial
evaluation range trivial, so the polynomial one-variable functions are dense in L². -/
theorem denseRange_polynomial_eval_of_power_moments
    {μ : Measure ℝ} (hPoly : ∀ p : Polynomial ℝ, MemLp p.eval 2 μ)
    (hUniq : ∀ h : ℝ → ℝ, MemLp h 2 μ →
      (∀ n : ℕ, (∫ x, x ^ n * h x ∂μ) = 0) → h =ᵐ[μ] 0) :
    DenseRange (fun p : Polynomial ℝ => (hPoly p).toLp p.eval) := by
  let L := polynomialToLp μ hPoly
  have hBot : L.rangeᗮ = ⊥ := by
    apply le_antisymm ?_ bot_le
    intro w hw
    rw [Submodule.mem_bot]
    have hMom (n : ℕ) : (∫ x, x ^ n * w x ∂μ) = 0 := by
      have hIn : L (X ^ n) ∈ L.range := ⟨X ^ n, rfl⟩
      have hInner := Submodule.inner_right_of_mem_orthogonal hIn hw
      rw [L2.inner_def] at hInner
      rw [← hInner]
      apply integral_congr_ae
      filter_upwards [(hPoly (X ^ n)).coeFn_toLp] with x hx
      change x ^ n * w x = ⟪((hPoly (X ^ n)).toLp (X ^ n).eval) x, w x⟫
      rw [hx, eval_X_pow, RCLike.inner_apply']
      rfl
    apply Lp.ext
    have hZero : ((0 : Lp ℝ 2 μ) : ℝ → ℝ) =ᵐ[μ] 0 := Lp.coeFn_zero ℝ 2 μ
    exact (hUniq w (Lp.memLp w) hMom).trans hZero.symm
  have hTop : L.range.topologicalClosure = ⊤ := by
    rw [← Submodule.orthogonal_orthogonal_eq_closure, hBot, Submodule.bot_orthogonal_eq_top]
  rw [DenseRange, dense_iff_closure_eq]
  change closure (L.range : Set (Lp ℝ 2 μ)) = univ
  rw [← Submodule.topologicalClosure_coe, hTop]
  rfl

/-- An exponential moment for the spectral measure is preserved when the
incident-frequency atom is inserted. -/
theorem integrable_exponential_abs_add_dirac {μ : Measure ℝ} {a k : ℝ}
    (hExp : Integrable (fun x => Real.exp (a * |x|)) μ) :
    Integrable (fun x => Real.exp (a * |x|)) (μ + Measure.dirac k) :=
  hExp.add_measure (integrable_dirac enorm_lt_top)

/-- Combine an exponential moment and the zero-moment uniqueness step on the
augmented measure to obtain the physical normalized filter. -/
theorem christoffel_exists_normalized_polynomial_of_exponential_and_moments
    {μ : Measure ℝ} {a k : ℝ} (ha : 0 < a)
    (hExp : Integrable (fun x => Real.exp (a * |x|)) μ) (hNull : μ {k} = 0)
    (hUniq : ∀ h : ℝ → ℝ, MemLp h 2 (μ + Measure.dirac k) →
      (∀ n : ℕ, (∫ x, x ^ n * h x ∂(μ + Measure.dirac k)) = 0) →
      h =ᵐ[μ + Measure.dirac k] 0)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ q : Polynomial ℝ, q.eval k = 1 ∧
      Integrable (fun x => q.eval x ^ 2) μ ∧ (∫ x, q.eval x ^ 2 ∂μ) < ε := by
  let hp := memLp_polynomial_eval_of_exponential_abs ha
    (integrable_exponential_abs_add_dirac (k := k) hExp)
  exact christoffel_exists_normalized_polynomial_of_denseRange hNull hp
    (denseRange_polynomial_eval_of_power_moments hp hUniq) hε

/-- An exponential moment and absence of a spectral atom at k give an
arbitrarily small normalized polynomial, with no separate density assumption. -/
theorem christoffel_exists_normalized_polynomial_of_exponential_abs
    {μ : Measure ℝ} {a k : ℝ} (ha : 0 < a)
    (hExp : Integrable (fun x => Real.exp (a * |x|)) μ) (hNull : μ {k} = 0)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ q : Polynomial ℝ, q.eval k = 1 ∧
      Integrable (fun x => q.eval x ^ 2) μ ∧ (∫ x, q.eval x ^ 2 ∂μ) < ε := by
  have hAug := integrable_exponential_abs_add_dirac (k := k) hExp
  have hOne : Integrable (fun _ : ℝ => (1 : ℝ)) (μ + Measure.dirac k) := by
    simpa only [pow_zero] using integrable_real_pow_of_exponential_abs ha hAug 0
  let : IsFiniteMeasure (μ + Measure.dirac k) :=
    (integrable_const_iff_isFiniteMeasure one_ne_zero).mp hOne
  exact christoffel_exists_normalized_polynomial_of_exponential_and_moments ha hExp hNull
    (fun _ hh hm => ae_eq_zero_of_exp_abs_and_memLp_two_and_power_moments_zero ha hAug hh hm) hε

/-- A square polynomial supplies the absolute-integral filter used by the
cylindrical contact estimate. -/
theorem christoffel_exists_normalized_abs_filter_of_exponential_abs
    {μ : Measure ℝ} {a k : ℝ} (ha : 0 < a)
    (hExp : Integrable (fun x => Real.exp (a * |x|)) μ) (hNull : μ {k} = 0)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ P : Polynomial ℝ, P.eval k = 1 ∧
      Integrable (fun x => |P.eval x|) μ ∧ (∫ x, |P.eval x| ∂μ) < ε := by
  obtain ⟨q, hq, hI, hlt⟩ :=
    christoffel_exists_normalized_polynomial_of_exponential_abs ha hExp hNull hε
  have hEq (x : ℝ) : |(q ^ 2).eval x| = q.eval x ^ 2 := by
    rw [eval_pow, abs_of_nonneg (sq_nonneg _)]
  exact ⟨q ^ 2, by rw [eval_pow, hq, one_pow], by simpa only [hEq] using hI,
    by simpa only [hEq] using hlt⟩

end InverseScattering
