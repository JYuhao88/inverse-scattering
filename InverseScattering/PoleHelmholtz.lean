module

public import Mathlib.Basic.Real.Basic
public import Mathlib.RingTheory.PowerSeries.Derivative
public import Mathlib.RingTheory.PowerSeries.Substitution
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-! # The even coefficient pivot at a formal rotational nodal pole -/

public section

open PowerSeries
open scoped PowerSeries

set_option autoImplicit false

namespace InverseScattering

/-- The axial part of the Helmholtz operator acting on a real Taylor series. -/
@[expose] noncomputable def poleAxialHelmholtz (k : ℝ) (f : PowerSeries ℝ) :
    PowerSeries ℝ :=
  (d⁄dX) ((d⁄dX) f) + k ^ 2 • f

/-- A lower-order term in the axial operator cannot contribute to the
coefficient in question when all lower input coefficients vanish. -/
theorem coeff_poleAxialHelmholtz_iterate {k : ℝ} {f : PowerSeries ℝ} (a n : ℕ)
    (hf : ∀ i < n + 2 * a, coeff i f = 0) :
    coeff n ((poleAxialHelmholtz k)^[a] f) = coeff n ((d⁄dX)^[2 * a] f) := by
  induction a generalizing n with
  | zero => simp
  | succ a ih =>
    have hshift : (n + 1 + 1) + 2 * a = n + 2 * (a + 1) := by omega
    have h2 : 2 * (a + 1) = 2 + 2 * a := by omega
    rw [Function.iterate_succ_apply', poleAxialHelmholtz, map_add, coeff_smul, h2,
      Function.iterate_add_apply]
    have hd (g : PowerSeries ℝ) : (d⁄dX)^[2] g = (d⁄dX) ((d⁄dX) g) := by rfl
    rw [hd]
    simp only [coeff_derivative]
    rw [ih (n + 1 + 1) (by simpa only [hshift] using hf),
      ih n (fun i hi => hf i (by omega)),
      coeff_iterate_derivative f (2 * a) n, hf _ (by omega)]
    simp

/-- Scalar factor for the order-\(a\) term of the rotational Helmholtz
expansion in the squared cylindrical radius. -/
@[expose] noncomputable def poleRadialWeight (a : ℕ) : ℝ :=
  (-1 : ℝ) ^ a / (4 ^ a * (a.factorial : ℝ) ^ 2)

theorem poleRadialWeight_ne_zero (a : ℕ) : poleRadialWeight a ≠ 0 := by
  unfold poleRadialWeight
  have hden : (0 : ℝ) < 4 ^ a * (a.factorial : ℝ) ^ 2 := by positivity
  exact div_ne_zero (pow_ne_zero _ (by norm_num)) hden.ne'

private theorem poleAxialHelmholtz_smul (k c : ℝ) (f : PowerSeries ℝ) :
    poleAxialHelmholtz k (c • f) = c • poleAxialHelmholtz k f := by
  simp [poleAxialHelmholtz, smul_add, smul_smul, mul_comm]

private theorem poleRadialWeight_succ (a : ℕ) :
    poleRadialWeight (a + 1) = -(4 * ((a : ℝ) + 1) ^ 2)⁻¹ * poleRadialWeight a := by
  unfold poleRadialWeight
  rw [pow_succ (-1 : ℝ), pow_succ (4 : ℝ), Nat.factorial_succ]
  push_cast
  have hf : (a.factorial : ℝ) ≠ 0 := by positivity
  have ha : (a : ℝ) + 1 ≠ 0 := by positivity
  field_simp [hf, ha]

/-- The radial coefficient recurrence for the rotational Helmholtz equation
has the stated closed form in terms of its axis coefficient. -/
theorem poleRadialCoefficient_eq_iterate (k : ℝ) (g : ℕ → PowerSeries ℝ)
    (hrec : ∀ a : ℕ, (4 * ((a : ℝ) + 1) ^ 2) • g (a + 1) =
      -poleAxialHelmholtz k (g a)) (a : ℕ) :
    g a = poleRadialWeight a • ((poleAxialHelmholtz k)^[a] (g 0)) := by
  induction a with
  | zero => simp [poleRadialWeight]
  | succ a ih =>
    rw [poleRadialWeight_succ, Function.iterate_succ_apply']
    have hden : 4 * ((a : ℝ) + 1) ^ 2 ≠ 0 := by positivity
    calc
      g (a + 1) = (4 * ((a : ℝ) + 1) ^ 2)⁻¹ • ((4 * ((a : ℝ) + 1) ^ 2) • g (a + 1)) := by
        rw [smul_smul, inv_mul_cancel₀ hden, one_smul]
      _ = _ := by
        rw [hrec, ih, poleAxialHelmholtz_smul, ← neg_smul, smul_smul, mul_neg, neg_mul]

/-- Truncating the expansion after \(s^j\) suffices for its \(j\)-th coefficient
on a formal rotational graph. The graph is \(z=z_0+H(s)\) with \(H(0)=0\). -/
@[expose] noncomputable def poleBoundaryTruncation (k : ℝ) (f H : PowerSeries ℝ)
    (j : ℕ) : PowerSeries ℝ :=
  ∑ a ∈ Finset.range (j + 1),
    X ^ a * (poleRadialWeight a • ((poleAxialHelmholtz k)^[a] f).subst H)

/-- If the coefficients below \(2j\) vanish on the axis, then the \(j\)-th
boundary coefficient contains only the constant term of the top radial mode. -/
theorem coeff_poleBoundaryTruncation {k : ℝ} {f H : PowerSeries ℝ} {j : ℕ}
    (hH : H.constantCoeff = 0) (hf : ∀ i < 2 * j, coeff i f = 0) :
    coeff j (poleBoundaryTruncation k f H j) =
      poleRadialWeight j * ((2 * j).factorial * coeff (2 * j) f) := by
  classical
  rw [poleBoundaryTruncation, map_sum]
  rw [Finset.sum_eq_single_of_mem j (Finset.mem_range.mpr (by omega))]
  · rw [coeff_X_pow_mul', ite_eq_left le_rfl, Nat.sub_self, coeff_smul,
      coeff_zero_eq_constantCoeff_apply, constantCoeff_eq,
      constantCoeff_subst_of_constantCoeff_zero hH]
    have hf' : ∀ i < 0 + 2 * j, coeff i f = 0 := by simpa only [Nat.zero_add] using hf
    have hmain := coeff_poleAxialHelmholtz_iterate (k := k) j 0 hf'
    rw [coeff_zero_eq_constantCoeff_apply, coeff_zero_eq_constantCoeff_apply,
      constantCoeff_iterate_derivative] at hmain
    rw [Algebra.algebraMap_self_apply, hmain]
    rfl
  · intro a ha haj
    have ha' : a < j := by have := Finset.mem_range.mp ha; omega
    rw [coeff_X_pow_mul', ite_eq_left ha'.le, coeff_smul]
    have ho : (↑(2 * j - 2 * a) : ℕ∞) ≤ ((poleAxialHelmholtz k)^[a] f).order := by
      apply nat_le_order_iff.mpr
      intro n hn
      rw [coeff_poleAxialHelmholtz_iterate a n (fun i hi => hf i (by omega)),
        coeff_iterate_derivative f (2 * a) n, hf _ (by omega), mul_zero]
    have hos : (↑(2 * j - 2 * a) : ℕ∞) ≤
        PowerSeries.order (((poleAxialHelmholtz k)^[a] f).subst H) :=
      ho.trans (le_order_subst_left' hH)
    have hj : (↑(j - a) : ℕ∞) < (↑(2 * j - 2 * a) : ℕ∞) := by
      exact_mod_cast (show j - a < 2 * j - 2 * a by omega)
    rw [coeff_of_lt_order _ (hj.trans_le hos), smul_zero]

/-- At a nodal pole graph the axial germ cannot have a finite even leading
order. Each even coefficient vanishes if all the preceding ones do. -/
theorem pole_even_coefficient_eq_zero {k : ℝ} {f H : PowerSeries ℝ} {j : ℕ}
    (hH : H.constantCoeff = 0) (hf : ∀ i < 2 * j, coeff i f = 0)
    (hzero : coeff j (poleBoundaryTruncation k f H j) = 0) :
    coeff (2 * j) f = 0 := by
  rw [coeff_poleBoundaryTruncation hH hf] at hzero
  have hfactorial : ((2 * j).factorial : ℝ) ≠ 0 := by positivity
  have hz := (mul_eq_zero.mp hzero).resolve_left (poleRadialWeight_ne_zero j)
  exact (mul_eq_zero.mp hz).resolve_left hfactorial

/-- The even pivot stated directly for formal radial coefficients satisfying
the rotational Helmholtz recurrence and the vanishing boundary coefficient. -/
theorem pole_even_coefficient_eq_zero_of_radial_recurrence {k : ℝ}
    {g : ℕ → PowerSeries ℝ} {H : PowerSeries ℝ} {j : ℕ}
    (hrec : ∀ a : ℕ, (4 * ((a : ℝ) + 1) ^ 2) • g (a + 1) =
      -poleAxialHelmholtz k (g a)) (hH : H.constantCoeff = 0)
    (hf : ∀ i < 2 * j, coeff i (g 0) = 0)
    (hzero : coeff j (∑ a ∈ Finset.range (j + 1), X ^ a * (g a).subst H) = 0) :
    coeff (2 * j) (g 0) = 0 := by
  apply pole_even_coefficient_eq_zero hH hf (k := k)
  have heq : poleBoundaryTruncation k (g 0) H j =
      ∑ a ∈ Finset.range (j + 1), X ^ a * (g a).subst H := by
    unfold poleBoundaryTruncation
    apply Finset.sum_congr rfl
    intro a _
    rw [poleRadialCoefficient_eq_iterate k g hrec a,
      subst_smul (HasSubst.of_constantCoeff_zero' hH)]
  rwa [heq]

/-- The formal rotational Helmholtz equation in squared radius \(s=\rho^2\)
and axial displacement \(z-z_0\). The outer series variable is \(s\). -/
@[expose] def SolvesFormalPoleHelmholtz (k : ℝ) (U : PowerSeries (PowerSeries ℝ)) : Prop :=
  (4 : ℝ) • (X * (d⁄dX) ((d⁄dX) U) + (d⁄dX) U) +
    PowerSeries.mk (fun a => poleAxialHelmholtz k (coeff a U)) = 0

private theorem coeff_formal_pole_radial_part (U : PowerSeries (PowerSeries ℝ)) (a : ℕ) :
    coeff a (X * (d⁄dX) ((d⁄dX) U) + (d⁄dX) U) =
      ((a : ℝ) + 1) ^ 2 • coeff (a + 1) U := by
  rw [map_add]
  cases a with
  | zero =>
    have h0 : coeff 0 (X * (d⁄dX) ((d⁄dX) U)) = 0 := by
      simp [coeff_zero_eq_constantCoeff_apply]
    rw [h0, zero_add, coeff_derivative]
    simp
  | succ a =>
    have hShift : coeff (a + 1) (X * (d⁄dX) ((d⁄dX) U)) =
        coeff a ((d⁄dX) ((d⁄dX) U)) := by
      simpa only [pow_one] using coeff_X_pow_mul ((d⁄dX) ((d⁄dX) U)) 1 a
    rw [hShift]
    simp only [coeff_derivative]
    simp only [smul_eq_C_mul, map_pow, map_add, map_natCast, map_one]
    push_cast
    ring

/-- Coefficient extraction in \(s\) gives the radial recurrence. -/
theorem SolvesFormalPoleHelmholtz.radial_recurrence {k : ℝ}
    {U : PowerSeries (PowerSeries ℝ)} (hU : SolvesFormalPoleHelmholtz k U) (a : ℕ) :
    (4 * ((a : ℝ) + 1) ^ 2) • coeff (a + 1) U =
      -poleAxialHelmholtz k (coeff a U) := by
  unfold SolvesFormalPoleHelmholtz at hU
  have h := congrArg (coeff a) hU
  rw [map_add, coeff_smul, coeff_formal_pole_radial_part, smul_smul, coeff_mk, map_zero] at h
  exact eq_neg_iff_add_eq_zero.mpr h

/-- Formal restriction to \(z-z_0=H(s)\). Its coefficient of degree \(j\)
uses only the radial coefficients through degree \(j\). -/
@[expose] noncomputable def formalPoleGraphRestriction
    (U : PowerSeries (PowerSeries ℝ)) (H : PowerSeries ℝ) : PowerSeries ℝ :=
  PowerSeries.mk fun j =>
    coeff j (∑ a ∈ Finset.range (j + 1), X ^ a * (coeff a U).subst H)

/-- The even axial coefficient vanishes when all preceding axial coefficients
vanish and the corresponding formal graph coefficient is zero. -/
theorem pole_even_coefficient_eq_zero_of_formal_pde {k : ℝ}
    {U : PowerSeries (PowerSeries ℝ)} {H : PowerSeries ℝ} {j : ℕ}
    (hU : SolvesFormalPoleHelmholtz k U) (hH : H.constantCoeff = 0)
    (hf : ∀ i < 2 * j, coeff i (coeff 0 U) = 0)
    (hzero : coeff j (formalPoleGraphRestriction U H) = 0) :
    coeff (2 * j) (coeff 0 U) = 0 := by
  apply pole_even_coefficient_eq_zero_of_radial_recurrence
    (g := fun a => coeff a U) (j := j) hU.radial_recurrence hH hf
  simpa only [formalPoleGraphRestriction, coeff_mk] using hzero

/-- At a rotational nodal graph, the axial restriction of a formal solution
cannot have any finite even order. -/
theorem pole_axisOrder_ne_even_of_formal_pde {k : ℝ}
    {U : PowerSeries (PowerSeries ℝ)} {H : PowerSeries ℝ}
    (hU : SolvesFormalPoleHelmholtz k U) (hH : H.constantCoeff = 0)
    (hzero : formalPoleGraphRestriction U H = 0) (j : ℕ) :
    (coeff 0 U).order ≠ (↑(2 * j) : ℕ∞) := by
  intro horder
  obtain ⟨hne, hlow⟩ := order_eq_nat.mp horder
  exact hne (pole_even_coefficient_eq_zero_of_formal_pde hU hH hlow (by simp [hzero]))

end InverseScattering
