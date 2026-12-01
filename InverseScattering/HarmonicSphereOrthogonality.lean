module

public import InverseScattering.ExteriorRellich
public import InverseScattering.PolynomialRadiusNodal
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Tactic.LinearCombination

/-! # Lower-degree moments of a homogeneous harmonic on the unit sphere -/

public section

open MeasureTheory Set
open scoped BigOperators Laplacian ComplexConjugate

set_option autoImplicit false

namespace InverseScattering

private theorem homogeneous_radial_moment_derivatives
    {u : Space3 → ℂ} {m : ℕ} (p : UnitSphere3 → ℝ) (hp : Continuous p)
    (hC : ContDiff ℝ 2 u) (hhom : ∀ (r : ℝ) (x : Space3), u (r • x) = r ^ m • u x) :
    radialMomentFirst p u 1 = (m : ℝ) • radialMoment p u 1 ∧
    radialMomentSecond p u 1 = ((m : ℝ) * ((m - 1 : ℕ) : ℝ)) • radialMoment p u 1 := by
  let c := radialMoment p u 1
  have hrad : radialMoment p u = fun r : ℝ => r ^ m • c := by
    funext r
    simp only [c, radialMoment, one_smul, ← integral_smul]
    apply integral_congr_ae
    filter_upwards with ω
    rw [hhom, smul_comm]
  have hfirst : radialMomentFirst p u = fun r : ℝ => ((m : ℝ) * r ^ (m - 1)) • c := by
    funext r
    have h := hasDerivAt_radialMoment isOpen_univ (mem_univ r) hp
      (fun _ _ _ => hC.contDiffAt.of_le (by decide))
    rw [hrad] at h
    exact h.unique ((hasDerivAt_pow m r).smul_const c)
  constructor
  · simp [hfirst, c]
  · have h := hasDerivAt_radialMomentFirst isOpen_univ (mem_univ (1 : ℝ)) hp
      (fun _ _ _ => hC.contDiffAt)
    rw [hfirst] at h
    simpa [c] using h.unique (((hasDerivAt_pow (m - 1) (1 : ℝ)).const_mul (m : ℝ)).smul_const c)

/-- Every coordinate monomial of degree strictly below the homogeneity has zero
spherical moment against a twice differentiable Euclidean harmonic field. -/
theorem harmonic_radialMoment_monomial_eq_zero
    {u : Space3 → ℂ} {m : ℕ} (hC : ContDiff ℝ 2 u) (harm : ∀ x, Δ u x = 0)
    (hhom : ∀ (r : ℝ) (x : Space3), u (r • x) = r ^ m • u x)
    (d : Fin 3 →₀ ℕ) (hd : d.degree < m) : radialMoment (monomialTest d) u 1 = 0 := by
  classical
  suffices inductionClaim : ∀ n : ℕ, ∀ e : Fin 3 →₀ ℕ, e.degree = n → n < m →
      radialMoment (monomialTest e) u 1 = 0 from inductionClaim d.degree d rfl hd
  intro n
  induction n using Nat.strong_induction_on with
  | h n ih =>
    intro e hdeg hlt
    have hP := monomialProjectionIdentity_of_helmholtz (k := 0) (r := 1) (u := u)
      (fun ω => ⟨hC.contDiffAt, by simp [harm]⟩) e
    have hsum : (∑ i ∈ Finset.univ.filter (fun i => 2 ≤ e i),
        ((e i : ℂ) * ((e i : ℂ) - 1)) *
          radialMoment (monomialTest (e - Finsupp.single i 2)) u 1) = 0 := by
      apply Finset.sum_eq_zero
      intro i hi
      have hle : Finsupp.single i 2 ≤ e :=
        Finsupp.single_le_iff.mpr (Finset.mem_filter.mp hi).2
      have hs := congrArg Finsupp.degree (tsub_add_cancel_of_le hle)
      simp only [map_add, Finsupp.degree_single] at hs
      rw [ih _ (by omega) _ rfl (by omega), mul_zero]
    have hp : Continuous (monomialTest e) := (unitSpherePolynomial _).continuous
    obtain ⟨h1,h2⟩ := homogeneous_radial_moment_derivatives _ hp hC hhom
    rw [hsum, h1, h2, hdeg] at hP
    have hm : m ≠ 0 := by omega
    have hpred : ((m - 1 : ℕ) : ℂ) = (m : ℂ) - 1 := by
      rw [Nat.cast_sub (by omega : 1 ≤ m), Nat.cast_one]
    simp only [Complex.real_smul, Complex.ofReal_mul, Complex.ofReal_natCast, hpred,
      Complex.ofReal_zero, Complex.ofReal_one, zero_pow (by decide : 2 ≠ 0), one_pow, zero_mul, one_mul,
      zero_sub, add_zero] at hP
    have hf : ((m : ℂ) - (n : ℂ)) * ((m : ℂ) + (n : ℂ) + 1) *
        radialMoment (monomialTest e) u 1 = 0 := by linear_combination hP
    have hdiff : (m : ℂ) - (n : ℂ) ≠ 0 := sub_ne_zero.mpr (by exact_mod_cast hlt.ne')
    have hplus : (m : ℂ) + (n : ℂ) + 1 ≠ 0 := by exact_mod_cast (by omega : m+n+1 ≠ 0)
    exact (mul_eq_zero.mp hf).resolve_left (mul_ne_zero hdiff hplus)

/-- A lower-degree polynomial test, specified by its finite coordinate-monomial
expansion, is orthogonal to the harmonic. The coefficients may be complex. -/
theorem harmonic_integral_lower_polynomial_eq_zero
    {u : Space3 → ℂ} {m : ℕ} (hC : ContDiff ℝ 2 u) (harm : ∀ x, Δ u x = 0)
    (hhom : ∀ (r : ℝ) (x : Space3), u (r • x) = r ^ m • u x)
    (S : Finset (Fin 3 →₀ ℕ)) (a : (Fin 3 →₀ ℕ) → ℂ)
    (hlower : ∀ d ∈ S, d.degree < m) :
    (∫ ω : UnitSphere3, u (ω : Space3) * (∑ d ∈ S, a d * (monomialTest d ω : ℂ))
      ∂(volume : Measure Space3).toSphere) = 0 := by
  let term (d : Fin 3 →₀ ℕ) (ω : UnitSphere3) := (monomialTest d ω : ℂ) * u (ω : Space3)
  have hc (d : Fin 3 →₀ ℕ) : Continuous (term d) :=
    (Complex.continuous_ofReal.comp (unitSpherePolynomial _).continuous).mul
      (hC.continuous.comp continuous_subtype_val)
  have hterm (d) (hd : d ∈ S) :
      (∫ ω, term d ω ∂(volume : Measure Space3).toSphere) = 0 := by
    simpa [term, radialMoment, Complex.real_smul] using
      harmonic_radialMoment_monomial_eq_zero hC harm hhom d (hlower d hd)
  have heq (ω : UnitSphere3) : u (ω : Space3) * (∑ d ∈ S, a d * (monomialTest d ω : ℂ)) =
      ∑ d ∈ S, a d * term d ω := by
    rw [Finset.mul_sum]
    exact Finset.sum_congr rfl fun d _ => by dsimp [term]; ring
  simp_rw [heq]
  have hint (d) : Integrable (fun ω => a d * term d ω) (volume : Measure Space3).toSphere :=
    (continuous_const.mul (hc d)).integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  rw [integral_finsetSum S (fun d _ => hint d)]
  exact Finset.sum_eq_zero fun d hd => by rw [integral_const_mul, hterm d hd, mul_zero]

/-- A homogeneous harmonic with a nowhere-zero real factor on the unit sphere
and a lower-degree polynomial quotient has identically zero spherical trace. -/
theorem harmonic_sphere_trace_zero_of_lower_polynomial_factor
    {u : Space3 → ℂ} {m : ℕ} (hC : ContDiff ℝ 2 u) (harm : ∀ x, Δ u x = 0)
    (hhom : ∀ (r : ℝ) (x : Space3), u (r • x) = r ^ m • u x)
    {P : UnitSphere3 → ℝ} {T : UnitSphere3 → ℂ}
    (hP : Continuous P) (hT : Continuous T) (hnz : ∀ ω, P ω ≠ 0)
    (hfac : ∀ ω : UnitSphere3, u (ω : Space3) = (P ω : ℂ) * T ω)
    (S : Finset (Fin 3 →₀ ℕ)) (a : (Fin 3 →₀ ℕ) → ℂ)
    (hlower : ∀ d ∈ S, d.degree < m)
    (hexp : ∀ ω, conj (T ω) = ∑ d ∈ S, a d * (monomialTest d ω : ℂ)) :
    (fun ω : UnitSphere3 => u (ω : Space3)) = 0 := by
  apply zero_sphere_trace_of_real_factor_orthogonal hP hT hnz hfac
  simp_rw [hexp]
  exact harmonic_integral_lower_polynomial_eq_zero hC harm hhom S a hlower

end InverseScattering
