module

public import Mathlib.Analysis.InnerProductSpace.Adjoint
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Module
import Mathlib.Tactic.Linarith

/-! # The boundary residual multiplier

The endomorphisms D and X model derivatives and coordinate multiplication.
Commutation and the scalar Helmholtz equation are explicit hypotheses.
There is no eigenvalue gap assumption in the resonance identity.
-/

public section
set_option autoImplicit false
namespace InverseScattering

variable {ι V : Type*} [Fintype ι] [AddCommGroup V] [Module ℂ V]

/-- The gradient defect is computed before taking a boundary trace. -/
noncomputable def waveGradientDefect (D : ι → Module.End ℂ V)
    (z : ι → ℂ) (f : V) (j : ι) : V :=
  D j f - z j • f

/-- The action of z xᵀ + x zᵀ − (z · x) I, with bilinear contractions. -/
noncomputable def waveMoment (X : ι → Module.End ℂ V)
    (z : ι → ℂ) (R : ι → V) (i : ι) : V :=
  ∑ j, (z i • X j (R j) + z j • X i (R j) - z j • X j (R i))

/-- The cancellation also records the error off the characteristic quadric. -/
theorem wave_moment_first_order (D : ι → Module.End ℂ V) (z : ι → ℂ)
    (f : V) (hc : ∀ i j, D i (D j f) = D j (D i f)) (i : ι) :
    waveMoment D z (waveGradientDefect D z f) i =
      z i • (∑ j, D j (D j f)) - (∑ j, z j ^ 2) • D i f := by
  rw [waveMoment, Finset.smul_sum, Finset.sum_smul, ← Finset.sum_sub_distrib]
  refine Finset.sum_congr rfl ?_
  intro j _
  simp only [waveGradientDefect, map_sub, map_smul]
  rw [hc i j]
  module

/-- The commutator of the scalar Helmholtz operator with a coordinate. -/
theorem wave_coordinate_commutator [DecidableEq ι]
    (D X : ι → Module.End ℂ V) (a : ℂ)
    (hx : ∀ i j u, D j (X i u) = X i (D j u) + if j = i then u else 0)
    (i : ι) (u : V) :
    (∑ j, D j (D j (X i u))) + a • X i u =
      X i ((∑ j, D j (D j u)) + a • u) + (2 : ℂ) • D i u := by
  have h (j : ι) : D j (D j (X i u)) =
      X i (D j (D j u)) + if j = i then (2 : ℂ) • D i u else 0 := by
    by_cases he : j = i
    · subst j
      simp only [hx, ite_true, map_add]
      module
    · simp [hx, he]
  simp_rw [h]
  rw [Finset.sum_add_distrib, map_add, map_sum, map_smul]
  simp only [Finset.sum_ite_eq', Finset.mem_univ, ite_true]
  module

/-- For H = Δ + a, a = k², the exact identity H(M R) = 2a R.
It holds over the full complex characteristic quadric. -/
theorem wave_moment_helmholtz (D X : ι → Module.End ℂ V) (H : Module.End ℂ V)
    (z : ι → ℂ) (a : ℂ) (f : V)
    (hc : ∀ i j, D i (D j f) = D j (D i f))
    (hx : ∀ i u, H (X i u) = X i (H u) + (2 : ℂ) • D i u)
    (hd : ∀ i, H (D i f) = D i (H f))
    (hf : H f = 0) (hLap : (∑ j, D j (D j f)) = -a • f)
    (hz : (∑ j, z j ^ 2) = -a) (i : ι) :
    H (waveMoment X z (waveGradientDefect D z f) i) =
      (2 * a) • waveGradientDefect D z f i := by
  have hR (j : ι) : H (waveGradientDefect D z f j) = 0 := by
    simp [waveGradientDefect, hd, hf]
  calc
    _ = (2 : ℂ) • waveMoment D z (waveGradientDefect D z f) i := by
      rw [waveMoment, waveMoment, map_sum, Finset.smul_sum]
      refine Finset.sum_congr rfl ?_
      intro j _
      simp only [map_sub, map_add, map_smul, hx, hR, map_zero]
      module
    _ = _ := by
      rw [wave_moment_first_order D z f hc i, hLap, hz, waveGradientDefect]
      module

/-- At exact resonance the boundary pairing is sufficient even though
the unweighted equation has lost its volume term. -/
theorem wave_moment_resonant_pairing (a u v b : ℂ)
    (ha : a ≠ 0) (hg : (2*a)*u = (a-a)*v - b) :
    u = -b / (2*a) := by
  rw [eq_div_iff (mul_ne_zero (by norm_num : (2 : ℂ) ≠ 0) ha), mul_comm]
  simpa using hg

/-- Scalar consequence of the integrated Rellich and current identities
for a tuple of possibly noncommuting Hermitian direction matrices. -/
theorem wave_rellich_vanishing (a mass energy flux defect slack : ℝ)
    (hbal : energy = a^2 * mass)
    (hcur : flux = a * mass)
    (hsq : defect = energy + a^2 * mass - slack - 2 * a * flux)
    (hn : 0 ≤ defect) (hp : 0 ≤ slack) :
    defect = 0 ∧ slack = 0 := by
  rw [hbal, hcur] at hsq
  constructor <;> linarith

/-- Near/far spectral splitting with the volume term absorbed.
The cluster estimates supplying the two inequalities are analytic inputs. -/
theorem wave_moment_absorb (u n f c b : ℝ)
    (h : u ≤ n + f) (hn : n ≤ u / 2 + c * b) (hf : f ≤ c * b) :
    u ≤ 4 * c * b := by
  linarith

/-- Recovery on the characteristic set at an exact resonance.
Unlike a bare Helmholtz projection, this requires no division by the
difference of squared frequencies. -/
theorem wave_moment_zero_projection {W : Type*}
    [AddCommGroup W] [Module ℂ W]
    (H : Module.End ℂ V) (A : V →ₗ[ℂ] W) (a : ℂ)
    (r m : V) (ha : a ≠ 0) (hm : H m = (2*a) • r)
    (hg : A (H m) = 0) : A r = 0 := by
  rw [hm, map_smul] at hg
  exact (smul_eq_zero.mp hg).resolve_left (mul_ne_zero (by norm_num) ha)

end InverseScattering
